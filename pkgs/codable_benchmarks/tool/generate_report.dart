// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:args/args.dart';
import 'package:md_live/md_live.dart';
import 'package:path/path.dart' as p;

const List<String> canonicalTargets = ['aot', 'js', 'wasm'];

const List<String> canonicalDatasets = [
  'coordinates',
  'canada',
  'citm_catalog',
  'small',
  'twitter',
];

const Map<String, String> datasetNames = {
  'coordinates': '10k Coordinates (0.42 MB)',
  'canada': 'canada.json (2.25 MB)',
  'citm_catalog': 'citm_catalog.json (1.73 MB)',
  'small': 'small.json (0.55 KB)',
  'twitter': 'twitter.json (0.63 MB)',
};

enum ReportTierMode { fourTier, stockOnly, nativeOnly }

ArgParser _buildReportArgParser() => ArgParser()
  ..addOption(
    'input',
    abbr: 'i',
    defaultsTo: 'benchmark_results.json',
    help: 'Path to bench_press output JSON file.',
  )
  ..addOption(
    'expect-sdk',
    help:
        'Path to the Dart SDK the caller intends these results to '
        'describe. The report is refused if it disagrees with '
        'environment.dart_version.',
  )
  ..addOption(
    'expect-stock-sdk',
    help:
        'Path to the Stock Dart SDK the caller intends these results to '
        'describe, checked against environment.stock_dart_version.',
  )
  ..addOption(
    'output-report',
    abbr: 'r',
    defaultsTo: 'BENCHMARK_REPORT.md',
    help: 'Path to write formatted Markdown report.',
  )
  ..addOption(
    'output-unified',
    abbr: 'u',
    defaultsTo: 'benchmark_results_unified.json',
    help: 'Path to write unified simplified telemetry JSON.',
  )
  ..addOption(
    'metric',
    abbr: 'm',
    allowed: ['min', 'median'],
    defaultsTo: 'median',
    help: 'Metric to extract for reporting (min or median).',
  )
  ..addFlag(
    'streaming',
    negatable: false,
    help:
        'Generate streaming benchmark report (decode_stream / encode_stream).',
  )
  ..addFlag(
    'stock-only',
    negatable: false,
    help:
        'Generate a Stock-SDK-only report (Tier 0 vs Tier 2) without native '
        'Tier 1/3 rows or columns.',
  )
  ..addFlag('help', abbr: 'h', negatable: false, help: 'Print usage.');

({File inputFile, File unifiedFile, File reportFile}) _resolveReportFiles(
  ArgResults argResults, {
  required bool streaming,
}) {
  final defaultInputPath =
      streaming && File('streaming_benchmark_results.json').existsSync()
      ? 'streaming_benchmark_results.json'
      : 'benchmark_results.json';
  final inputPath = argResults.wasParsed('input')
      ? argResults.option('input')!
      : defaultInputPath;
  final unifiedPath = argResults.wasParsed('output-unified')
      ? argResults.option('output-unified')!
      : (streaming
            ? 'streaming_benchmark_results_unified.json'
            : 'benchmark_results_unified.json');
  final reportPath = argResults.wasParsed('output-report')
      ? argResults.option('output-report')!
      : (streaming ? 'STREAMING_BENCHMARK_REPORT.md' : 'BENCHMARK_REPORT.md');
  return (
    inputFile: File(inputPath),
    unifiedFile: File(unifiedPath),
    reportFile: File(reportPath),
  );
}

void main(List<String> args) {
  final parser = _buildReportArgParser();
  final argResults = parser.parse(args);
  if (argResults.flag('help')) {
    print('Usage: dart run tool/generate_report.dart [options]');
    print(parser.usage);
    return;
  }

  final streaming = argResults.flag('streaming');
  final stockOnly = argResults.flag('stock-only');
  final (:inputFile, :unifiedFile, :reportFile) = _resolveReportFiles(
    argResults,
    streaming: streaming,
  );
  if (!inputFile.existsSync()) {
    stderr.writeln('Error: Input file ${inputFile.path} does not exist.');
    exit(1);
  }

  final dynamic jsonRoot = jsonDecode(inputFile.readAsStringSync());
  _assertMeasuredSdkMatchesReported(
    jsonRoot,
    expectSdk: argResults.option('expect-sdk'),
    expectStockSdk: argResults.option('expect-stock-sdk'),
  );
  final benchmarksList = _extractBenchmarksList(jsonRoot, inputFile.path);
  final metricFlag = argResults.option('metric')!;

  final unifiedToSave = extractUnifiedResults(
    benchmarksList,
    metric: metricFlag,
    streaming: streaming,
    existingUnifiedFile: !streaming && !stockOnly && unifiedFile.existsSync()
        ? unifiedFile
        : null,
  );
  final reportResults = streaming
      ? extractUnifiedResults(benchmarksList, metric: metricFlag)
      : unifiedToSave;

  final report = _renderOrProjectReportFile(
    reportFile: reportFile,
    inputFile: inputFile,
    results: reportResults,
    jsonRoot: jsonRoot,
    metric: metricFlag,
    benchmarksList: benchmarksList,
    streaming: streaming,
    stockOnly: stockOnly,
  );
  print(report);

  reportFile.writeAsStringSync(report);
  print('💾 Markdown report saved to ${reportFile.path}');

  unifiedFile.writeAsStringSync(
    '${const JsonEncoder.withIndent('  ').convert(unifiedToSave)}\n',
  );
  print('💾 Unified telemetry saved to ${unifiedFile.path}');
}

List<dynamic> _extractBenchmarksList(dynamic jsonRoot, String path) {
  if (jsonRoot is Map<String, dynamic> && jsonRoot['benchmarks'] is List) {
    return jsonRoot['benchmarks'] as List<dynamic>;
  }
  if (jsonRoot is List) {
    return jsonRoot;
  }
  stderr.writeln('Error: Unrecognized JSON structure in $path.');
  exit(1);
}

/// Extracts and merges benchmark latencies (in microseconds) keyed by
/// `results[target][workloadGroup][candidateKey]`.
///
/// Entries with `coordinates.sdk == 'stock'` are stored under
/// `'stock_<candidate>'` (e.g. `'stock_json_serializable'`, `'stock_codable'`),
/// while `native_kernels` entries are stored under `'<candidate>'`.
///
/// When [streaming] is non-null, only groups matching `*_stream` (`true`) or
/// monolithic groups (`false`) are included.
Map<String, Map<String, Map<String, double>>> extractUnifiedResults(
  List<dynamic> benchmarksList, {
  required String metric,
  File? existingUnifiedFile,
  bool? streaming,
}) {
  final rawResults = <String, Map<String, Map<String, double>>>{
    for (final target in canonicalTargets) target: {},
  };

  if (existingUnifiedFile != null) {
    _preloadExistingUnified(
      existingUnifiedFile,
      rawResults,
      streaming: streaming,
    );
  }

  for (final raw in benchmarksList) {
    if (raw is! Map<String, dynamic>) continue;
    _ingestBenchmarkEntry(raw, metric, rawResults, streaming: streaming);
  }

  return _sortUnifiedResults(rawResults);
}

void _preloadExistingUnified(
  File file,
  Map<String, Map<String, Map<String, double>>> out, {
  bool? streaming,
}) {
  try {
    final decoded = jsonDecode(file.readAsStringSync());
    if (decoded is! Map<String, dynamic>) return;
    for (final target in canonicalTargets) {
      final targetMap = decoded[target];
      if (targetMap is Map<String, dynamic>) {
        _preloadTargetGroups(targetMap, out[target]!, streaming: streaming);
      }
    }
  } on Object {
    // Ignore unreadable existing file.
  }
}

void _preloadTargetGroups(
  Map<String, dynamic> targetMap,
  Map<String, Map<String, double>> targetOut, {
  bool? streaming,
}) {
  for (final groupEntry in targetMap.entries) {
    if (streaming != null && groupEntry.key.endsWith('_stream') != streaming) {
      continue;
    }
    final candMap = groupEntry.value;
    if (candMap is! Map<String, dynamic>) continue;
    final dest = targetOut.putIfAbsent(groupEntry.key, () => {});
    for (final candEntry in candMap.entries) {
      final v = candEntry.value;
      if (v is num) dest[candEntry.key] = v.toDouble();
    }
  }
}

void _ingestBenchmarkEntry(
  Map<String, dynamic> entry,
  String metric,
  Map<String, Map<String, Map<String, double>>> out, {
  bool? streaming,
}) {
  final target = entry['target'] as String?;
  if (target == null || !out.containsKey(target)) return;

  final candidate = entry['name'] as String?;
  if (candidate == null) return;

  final coords = entry['coordinates'] as Map<String, dynamic>?;
  final group = coords?['group'] as String?;
  if (group == null) return;
  if (streaming != null && group.endsWith('_stream') != streaming) return;

  final metrics = entry['metrics'] as Map<String, dynamic>?;
  final valNs = _extractMetricNs(metrics, metric);
  if (valNs == null) return;

  final sdk = coords?['sdk'] as String?;
  final candidateKey = sdk == 'stock' ? 'stock_$candidate' : candidate;
  out[target]!.putIfAbsent(group, () => {})[candidateKey] = valNs / 1000.0;
}

double? _extractMetricNs(Map<String, dynamic>? metrics, String metric) {
  if (metrics == null) return null;
  if (metric == 'min') {
    return (metrics['min_ns'] as num?)?.toDouble() ??
        (metrics['median_ns'] as num?)?.toDouble() ??
        (metrics['mean_ns'] as num?)?.toDouble();
  }
  return (metrics['median_ns'] as num?)?.toDouble() ??
      (metrics['mean_ns'] as num?)?.toDouble();
}

/// Candidate that is not one of the compared implementations. Its movement
/// between the SDK passes bounds the measurement drift for the same run.
///
/// Note: This is *not* a pure null experiment. Even if the source on this
/// path is identical in both SDKs, the SDK under test may perform code motion
/// across library boundaries that causes snapshot or layout shifts underneath
/// the control (e.g., relocating JSON code into `dart:_internal` which links
/// into everything). Measured deviation bounds the combination of codebase
/// layout collateral and environmental noise.
const _controlCandidate = 'json_serializable_literal';

/// Encode-side counterpart to [_controlCandidate].
///
/// Like the decode control, this is not a pure null experiment when the SDK
/// under test contains broad code layout shifts. Moreover, there is no JSON
/// encode path that is source-identical across the two SDKs — the fork
/// relocates `JsonEncoder` out of `json.dart` — so the encode control has to
/// be a non-JSON codec. `sdk/lib/convert/utf8.dart` is source-identical but
/// its performance may still drift due to the same layout collateral.
const _encodeControlCandidate = 'utf8_encode_control';

String _candidateKeyFor(String candidate, String? sdk) =>
    sdk == 'stock' ? 'stock_$candidate' : candidate;

/// Cell keys (`'<target>|<group>|<candidateKey>'`) the harness flagged as not
/// robustly stable. Ratios derived from these cells are not resolvable at this
/// trial count.
Set<String> collectUnstableCells(List<dynamic> benchmarksList) {
  final unstable = <String>{};
  for (final raw in benchmarksList) {
    if (raw is! Map<String, dynamic>) continue;
    final metrics = raw['metrics'] as Map<String, dynamic>?;
    if (metrics == null || metrics['is_robust_stable'] != false) continue;
    final target = raw['target'] as String?;
    final candidate = raw['name'] as String?;
    final coords = raw['coordinates'] as Map<String, dynamic>?;
    final group = coords?['group'] as String?;
    if (target == null || candidate == null || group == null) continue;
    final key = _candidateKeyFor(candidate, coords?['sdk'] as String?);
    unstable.add('$target|$group|$key');
  }
  return unstable;
}

/// Per-target Tier 1 / Tier 0 ratios for [candidate], across the canonical
/// workloads of [mode].
///
/// [mode] is a group suffix such as `decode`, `encode`, `decode_stream` or
/// `encode_stream`. [candidate] defaults to the decode control; pass
/// [_encodeControlCandidate] for the encode tables.
Map<String, List<double>> extractControlRatios(
  List<dynamic> benchmarksList,
  String metric, {
  String mode = 'decode',
  String candidate = _controlCandidate,
}) {
  final byKey = <String, double>{};
  for (final raw in benchmarksList) {
    if (raw is! Map<String, dynamic>) continue;
    if (raw['name'] != candidate) continue;
    final target = raw['target'] as String?;
    final coords = raw['coordinates'] as Map<String, dynamic>?;
    final group = coords?['group'] as String?;
    final sdk = coords?['sdk'] as String?;
    final value = _extractMetricNs(
      raw['metrics'] as Map<String, dynamic>?,
      metric,
    );
    if (target == null || group == null || sdk == null || value == null) {
      continue;
    }
    byKey['$target|$group|$sdk'] = value;
  }

  final out = <String, List<double>>{};
  for (final target in canonicalTargets) {
    final ratios = <double>[];
    for (final ds in canonicalDatasets) {
      final stock = byKey['$target|${ds}_$mode|stock'];
      final fork = byKey['$target|${ds}_$mode|native_kernels'];
      if (stock != null && fork != null && fork > 0) ratios.add(stock / fork);
    }
    if (ratios.isNotEmpty) out[target] = ratios;
  }
  return out;
}

Map<String, Map<String, Map<String, double>>> _sortUnifiedResults(
  Map<String, Map<String, Map<String, double>>> raw,
) {
  final orderedGroups = <String>[
    for (final mode in ['decode', 'encode', 'decode_stream', 'encode_stream'])
      for (final ds in canonicalDatasets) '${ds}_$mode',
  ];

  final sorted = <String, Map<String, Map<String, double>>>{};
  for (final target in canonicalTargets) {
    final targetGroups = raw[target] ?? {};
    final sortedGroups = <String, Map<String, double>>{};
    final allGroups = <String>{...orderedGroups, ...targetGroups.keys};
    for (final group in allGroups) {
      final cands = targetGroups[group];
      if (cands == null || cands.isEmpty) continue;
      final sortedCands = <String, double>{};
      final sortedKeys = cands.keys.toList()..sort();
      for (final k in sortedKeys) {
        sortedCands[k] = cands[k]!;
      }
      sortedGroups[group] = sortedCands;
    }
    sorted[target] = sortedGroups;
  }
  return sorted;
}

Set<String> _collectCandidateKeys(
  Map<String, Map<String, Map<String, double>>> results, {
  required bool streaming,
}) {
  final keys = <String>{};
  for (final target in canonicalTargets) {
    final targetMap = results[target];
    if (targetMap == null) continue;
    for (final entry in targetMap.entries) {
      if (entry.key.endsWith('_stream') == streaming) {
        keys.addAll(entry.value.keys);
      }
    }
  }
  if (keys.isNotEmpty || streaming) return keys;
  for (final target in canonicalTargets) {
    final targetMap = results[target];
    if (targetMap == null) continue;
    for (final groupMap in targetMap.values) {
      keys.addAll(groupMap.keys);
    }
  }
  return keys;
}

ReportTierMode _detectReportTierMode(
  Map<String, Map<String, Map<String, double>>> results, {
  required bool streaming,
  bool stockOnly = false,
}) {
  if (stockOnly) return ReportTierMode.stockOnly;
  final keys = _collectCandidateKeys(results, streaming: streaming);
  final hasStock =
      keys.contains('stock_json_serializable') &&
      keys.contains('stock_codable');
  final hasNative =
      keys.contains('json_serializable') && keys.contains('codable');
  if (hasStock && hasNative) return ReportTierMode.fourTier;
  if (hasStock) return ReportTierMode.stockOnly;
  return ReportTierMode.nativeOnly;
}

bool _isDatasetPresent(
  Map<String, Map<String, Map<String, double>>> results,
  String ds,
  List<String> suffixes,
) {
  for (final target in canonicalTargets) {
    final tMap = results[target];
    if (tMap == null) continue;
    for (final suffix in suffixes) {
      if (tMap['$ds$suffix']?.isNotEmpty ?? false) return true;
    }
  }
  return false;
}

List<String> _resolveActiveDatasets(
  Map<String, Map<String, Map<String, double>>> results, {
  required bool streaming,
}) {
  final suffixes = streaming
      ? const ['_decode_stream', '_encode_stream']
      : const ['_decode', '_encode'];
  final found = [
    for (final ds in canonicalDatasets)
      if (_isDatasetPresent(results, ds, suffixes)) ds,
  ];
  if (found.isNotEmpty) return found;
  return streaming ? const ['coordinates', 'canada'] : canonicalDatasets;
}

bool _existingReportMatchesMode(String existingMd, ReportTierMode tierMode) {
  final isExistingFourTier =
      existingMd.contains('The 4 Dart Serialization Tiers') ||
      existingMd.contains('Tier 1: New + json_serial');
  final isExistingStockOnly = existingMd.contains(
    'Stock Dart Serialization Tiers',
  );
  return switch (tierMode) {
    ReportTierMode.fourTier => isExistingFourTier && !isExistingStockOnly,
    ReportTierMode.stockOnly => isExistingStockOnly && !isExistingFourTier,
    ReportTierMode.nativeOnly => !isExistingFourTier && !isExistingStockOnly,
  };
}

const _supplementaryStartMarker = '<!-- codable-supplementary-start -->';
const _supplementaryEndMarker = '<!-- codable-supplementary-end -->';

String? _extractSupplementaryBlock(String markdown) {
  final start = markdown.indexOf(_supplementaryStartMarker);
  if (start == -1) return null;
  final end = markdown.indexOf(_supplementaryEndMarker, start);
  if (end == -1) return null;
  return markdown.substring(start, end + _supplementaryEndMarker.length);
}

String _insertSupplementaryBlock(String report, String block) {
  final footerIdx = report.indexOf('### 🔬 Methodology');
  if (footerIdx == -1) return '$report\n$block\n';
  return '${report.substring(0, footerIdx)}'
      '$block\n\n'
      '${'-' * 72}\n\n'
      '${report.substring(footerIdx)}';
}

String _renderOrProjectReportFile({
  required File reportFile,
  required File inputFile,
  required Map<String, Map<String, Map<String, double>>> results,
  required dynamic jsonRoot,
  required String metric,
  required List<dynamic> benchmarksList,
  required bool streaming,
  bool stockOnly = false,
}) {
  final srcFilePath = p.relative(inputFile.path, from: reportFile.parent.path);
  final tierMode = _detectReportTierMode(
    results,
    streaming: streaming,
    stockOnly: stockOnly,
  );
  String? preservedSupplementary;
  if (reportFile.existsSync()) {
    final existingMd = reportFile.readAsStringSync();
    final namespaces = extractSentinelNamespaces(existingMd);
    if (namespaces.isNotEmpty &&
        _existingReportMatchesMode(existingMd, tierMode)) {
      final (:customTableRows, :inlineValues) = buildReportMdLiveProjection(
        results,
        jsonRoot,
        metric,
        benchmarksList: benchmarksList,
        streaming: streaming,
        stockOnly: stockOnly,
      );
      final jsonByPath = jsonRoot is Map<String, dynamic>
          ? <String, Map<String, dynamic>>{srcFilePath: jsonRoot}
          : const <String, Map<String, dynamic>>{};
      return projectSentinelMarkdown(
        existingMd,
        namespace: namespaces.first,
        jsonByPath: jsonByPath,
        customTableRows: customTableRows,
        inlineValues: inlineValues,
      );
    }
    preservedSupplementary = _extractSupplementaryBlock(existingMd);
  }
  final rendered = generateMarkdownReport(
    results,
    jsonRoot,
    metric,
    benchmarksList: benchmarksList,
    streaming: streaming,
    stockOnly: stockOnly,
    srcFilePath: srcFilePath,
  );
  return preservedSupplementary == null
      ? rendered
      : _insertSupplementaryBlock(rendered, preservedSupplementary);
}

List<Map<String, dynamic>> _filterActiveBenchmarks(
  List<dynamic> benchmarksList, {
  required bool streaming,
}) => [
  for (final raw in benchmarksList)
    if (raw is Map<String, dynamic> &&
        ((raw['coordinates'] as Map<String, dynamic>?)?['group'] as String? ??
                    '')
                .endsWith('_stream') ==
            streaming)
      raw,
];

Set<String> _renderedCandidateKeysForMode(ReportTierMode tierMode) =>
    switch (tierMode) {
      ReportTierMode.fourTier => const {
        'stock_json_serializable',
        'json_serializable',
        'stock_codable',
        'codable',
      },
      ReportTierMode.stockOnly => const {
        'stock_json_serializable',
        'stock_codable',
      },
      ReportTierMode.nativeOnly => const {'json_serializable', 'codable'},
    };

bool _isRenderedBenchmarkEntry(
  Map<String, dynamic> raw, {
  required Set<String> allowedCandidates,
  required Set<String> allowedGroups,
}) {
  final target = raw['target'] as String?;
  if (target == null || !canonicalTargets.contains(target)) return false;
  final name = raw['name'] as String?;
  final coords = raw['coordinates'] as Map<String, dynamic>?;
  final group = coords?['group'] as String?;
  if (name == null || group == null || !allowedGroups.contains(group)) {
    return false;
  }
  final key = _candidateKeyFor(name, coords?['sdk'] as String?);
  return allowedCandidates.contains(key);
}

List<Map<String, dynamic>> _filterRenderedBenchmarks(
  List<Map<String, dynamic>> activeBenchmarks, {
  required ReportTierMode tierMode,
  required List<String> activeDatasets,
  required String decodeMode,
  required String encodeMode,
}) {
  final allowedCandidates = _renderedCandidateKeysForMode(tierMode);
  final allowedGroups = <String>{
    for (final ds in activeDatasets) ...[
      '${ds}_$decodeMode',
      '${ds}_$encodeMode',
    ],
  };
  return [
    for (final raw in activeBenchmarks)
      if (_isRenderedBenchmarkEntry(
        raw,
        allowedCandidates: allowedCandidates,
        allowedGroups: allowedGroups,
      ))
        raw,
  ];
}

List<List<String>> _buildSummaryRowsForMode(
  ReportTierMode tierMode,
  Map<String, Map<String, Map<String, double>>> results, {
  required String decodeMode,
  required String encodeMode,
  required List<String> datasets,
  required Set<String> unstable,
  String? nodeVersion,
}) => switch (tierMode) {
  ReportTierMode.fourTier => _buildFourTierSummaryRows(
    results,
    decodeMode: decodeMode,
    encodeMode: encodeMode,
    datasets: datasets,
    unstable: unstable,
    nodeVersion: nodeVersion,
  ),
  ReportTierMode.stockOnly => _buildStockOnlySummaryRows(
    results,
    decodeMode: decodeMode,
    encodeMode: encodeMode,
    datasets: datasets,
    unstable: unstable,
    nodeVersion: nodeVersion,
  ),
  ReportTierMode.nativeOnly => _buildTwoTierSummaryRows(
    results,
    decodeMode: decodeMode,
    encodeMode: encodeMode,
    datasets: datasets,
    unstable: unstable,
    nodeVersion: nodeVersion,
  ),
};

void _populateTargetModeTables(
  ReportTierMode tierMode, {
  required String decodeMode,
  required String encodeMode,
  required List<String> activeDatasets,
  required Map<String, Map<String, Map<String, double>>> results,
  required Set<String> unstable,
  required Map<String, List<List<String>>> customTableRows,
  required Map<String, Object> inlineValues,
}) {
  for (final target in canonicalTargets) {
    for (final mode in [decodeMode, encodeMode]) {
      final tableId = '$target-${mode.replaceAll('_', '-')}';
      switch (tierMode) {
        case ReportTierMode.fourTier:
          final (:rows, :flagged, :measuredCount) = _buildFourTierModeTableData(
            target,
            mode,
            results,
            unstable,
            datasets: activeDatasets,
          );
          customTableRows[tableId] = rows;
          inlineValues['$tableId-unstable'] = flagged;
          inlineValues['$tableId-datasets'] = measuredCount > 0
              ? measuredCount
              : activeDatasets.length;
        case ReportTierMode.stockOnly:
          final (
            :rows,
            :flagged,
            :measuredCount,
          ) = _buildStockOnlyModeTableData(
            target,
            mode,
            results,
            unstable,
            datasets: activeDatasets,
          );
          customTableRows[tableId] = rows;
          inlineValues['$tableId-unstable'] = flagged;
          inlineValues['$tableId-datasets'] = measuredCount > 0
              ? measuredCount
              : activeDatasets.length;
        case ReportTierMode.nativeOnly:
          customTableRows[tableId] = _buildTwoTierModeRows(
            target,
            mode,
            results,
            datasets: activeDatasets,
          );
      }
    }
  }
}

/// Computes `customTableRows` and `inlineValues` for either
/// `BENCHMARK_REPORT.md` (`streaming: false`) or
/// `STREAMING_BENCHMARK_REPORT.md` (`streaming: true`).
({
  Map<String, List<List<String>>> customTableRows,
  Map<String, Object> inlineValues,
})
buildReportMdLiveProjection(
  Map<String, Map<String, Map<String, double>>> results,
  dynamic jsonRoot,
  String metric, {
  List<dynamic> benchmarksList = const [],
  bool streaming = false,
  bool stockOnly = false,
}) {
  final tierMode = _detectReportTierMode(
    results,
    streaming: streaming,
    stockOnly: stockOnly,
  );
  final activeDatasets = _resolveActiveDatasets(results, streaming: streaming);
  final (decodeMode, encodeMode, prefix, inlinePrefix) = streaming
      ? ('decode_stream', 'encode_stream', 'stream-', 'stream_')
      : ('decode', 'encode', '', '');
  final activeBenchmarks = _filterActiveBenchmarks(
    benchmarksList,
    streaming: streaming,
  );
  final renderedBenchmarks = _filterRenderedBenchmarks(
    activeBenchmarks,
    tierMode: tierMode,
    activeDatasets: activeDatasets,
    decodeMode: decodeMode,
    encodeMode: encodeMode,
  );
  final unstable = collectUnstableCells(renderedBenchmarks);
  final unstableAll = collectUnstableCells(benchmarksList);
  final nodeVersion = _extractNodeVersion(jsonRoot);

  final customTableRows = <String, List<List<String>>>{
    '${prefix}runtime-summary': _buildSummaryRowsForMode(
      tierMode,
      results,
      decodeMode: decodeMode,
      encodeMode: encodeMode,
      datasets: activeDatasets,
      unstable: unstable,
      nodeVersion: nodeVersion,
    ),
    if (tierMode != ReportTierMode.stockOnly) ...{
      '${prefix}decode-control': _buildControlRows(
        extractControlRatios(benchmarksList, metric, mode: decodeMode),
      ),
      '${prefix}encode-control': _buildControlRows(
        extractControlRatios(
          benchmarksList,
          metric,
          mode: encodeMode,
          candidate: _encodeControlCandidate,
        ),
      ),
    },
  };

  final inlineValues = _extractProvenanceInlineValues(jsonRoot);
  final totalCells = renderedBenchmarks.length;
  final pct = (unstable.length / max(1, totalCells) * 100).toStringAsFixed(0);
  inlineValues['${inlinePrefix}unstable_cells'] = unstable.length;
  inlineValues['${inlinePrefix}total_cells'] = totalCells;
  inlineValues['${inlinePrefix}unstable_pct'] = '$pct%';

  _populateTargetModeTables(
    tierMode,
    decodeMode: decodeMode,
    encodeMode: encodeMode,
    activeDatasets: activeDatasets,
    results: results,
    unstable: unstable,
    customTableRows: customTableRows,
    inlineValues: inlineValues,
  );

  if (streaming) {
    final streamVsMono = tierMode == ReportTierMode.stockOnly
        ? _buildStockOnlyStreamingVsMonolithicRows(
            results,
            activeDatasets,
            unstableAll,
          )
        : _buildStreamingVsMonolithicRows(results, activeDatasets, unstableAll);
    if (streamVsMono.isNotEmpty) {
      customTableRows['stream-vs-mono'] = streamVsMono;
    }
  }

  return (customTableRows: customTableRows, inlineValues: inlineValues);
}

String? _extractNodeVersion(dynamic jsonRoot) {
  if (jsonRoot is! Map<String, dynamic>) return null;
  final env = jsonRoot['environment'] as Map<String, dynamic>?;
  final raw = (env?['node_version'] ?? env?['node']) as String?;
  if (raw == null || raw.trim().isEmpty) return null;
  return raw.trim();
}

String? _formatCompilerFlags(Object? rawFlags) {
  if (rawFlags is String) {
    final trimmed = rawFlags.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
  if (rawFlags is Map) {
    final entries = [for (final e in rawFlags.entries) '${e.key}: ${e.value}'];
    return entries.isEmpty ? null : entries.join(', ');
  }
  return null;
}

Map<String, Object> _extractProvenanceInlineValues(dynamic jsonRoot) {
  if (jsonRoot is! Map<String, dynamic>) return <String, Object>{};
  final env = jsonRoot['environment'] as Map<String, dynamic>?;
  final nodeVersion = _extractNodeVersion(jsonRoot);
  final compilerFlags = _formatCompilerFlags(env?['compiler_flags']);
  return <String, Object>{
    'timestamp': jsonRoot['timestamp'] as String? ?? 'unknown',
    'dart_version': env?['dart_version'] as String? ?? 'unknown',
    'stock_dart_version': env?['stock_dart_version'] as String? ?? 'unknown',
    'commit': env?['commit'] as String? ?? 'unknown',
    'host': env?['host'] as String? ?? 'unknown',
    'os': env?['os'] as String? ?? 'unknown',
    'trial_count': _extractTrialCount(jsonRoot['benchmarks']),
    'process_count': _extractProcessCount(jsonRoot['benchmarks']),
    'node_version': ?nodeVersion,
    'compiler_flags': ?compilerFlags,
  };
}

bool _isJsTwitterExcluded(
  Map<String, Map<String, Map<String, double>>> results, {
  required List<String> activeDatasets,
  required String decodeMode,
  required String encodeMode,
}) {
  if (!activeDatasets.contains('twitter')) return false;
  final jsMap = results['js'];
  return jsMap?['twitter_$decodeMode'] == null ||
      jsMap?['twitter_$encodeMode'] == null;
}

const String _jsTwitterSummaryFootnote =
    '> **JS (`dart2js`) Scope (`4/5` datasets)**: `twitter.json` is excluded '
    'on `dart2js` because its 64-bit Snowflake IDs (e.g. '
    '`505874924095815700 > 2^53 - 1`, already rounded by IEEE-754 from '
    '`id_str: "505874924095815681"`) intentionally throw `CodableException` in '
    'JS DOM `readInt()`\'s 53-bit safe-integer guard. AOT and `dart2wasm` '
    'streaming UTF-8 decode all `5/5` datasets with lossless 64-bit `int` '
    'precision.\n';

const String _jsTwitterTargetFootnote =
    '> **Note (`4/5` datasets)**: `twitter.json` is `N/A` on `dart2js` '
    'because 64-bit Snowflake IDs (`> 2^53 - 1`) trigger `CodableException` '
    'in JS DOM `readInt()`. JS Geometric Mean aggregates the 4 valid '
    'datasets.\n';

void _writeSummarySection(
  StringBuffer buf,
  ReportTierMode tierMode, {
  required bool streaming,
  required String namespace,
  required String prefix,
  required String src,
  required List<List<String>> rows,
  bool jsTwitterExcluded = false,
}) {
  switch (tierMode) {
    case ReportTierMode.fourTier:
      _writeFourTierLegendSection(buf, streaming: streaming);
      buf.writeln(
        '### 📊 3-Runtime Summary '
        '(4-Tier Relative Efficiency & GeoMean Speedups)\n',
      );
      _writeSentinelTable(
        buf,
        namespace: namespace,
        sentinelId: '${prefix}runtime-summary',
        src: src,
        headers: _fourTierSummaryHeaders,
        alignments: _fourTierSummaryAlignments,
        rows: rows,
      );
    case ReportTierMode.stockOnly:
      _writeStockOnlyLegendSection(buf, streaming: streaming);
      buf.writeln(
        '### 📊 3-Runtime Summary '
        '(Stock Dart: Tier 0 vs Tier 2)\n',
      );
      _writeSentinelTable(
        buf,
        namespace: namespace,
        sentinelId: '${prefix}runtime-summary',
        src: src,
        headers: _stockOnlySummaryHeaders,
        alignments: _stockOnlySummaryAlignments,
        rows: rows,
      );
    case ReportTierMode.nativeOnly:
      buf.writeln('### 📊 3-Runtime Summary (Relative Efficiency Index)\n');
      _writeSentinelTable(
        buf,
        namespace: namespace,
        sentinelId: '${prefix}runtime-summary',
        src: src,
        headers: _twoTierSummaryHeaders,
        alignments: _twoTierSummaryAlignments,
        rows: rows,
      );
  }
  if (jsTwitterExcluded) {
    buf.writeln(_jsTwitterSummaryFootnote);
  }
}

void _writeDiagnosticsSection(
  StringBuffer buf,
  ReportTierMode tierMode, {
  required String namespace,
  required String src,
  required String prefix,
  required String inlinePrefix,
  required Map<String, List<List<String>>> customTableRows,
  required Map<String, Object> inlineValues,
}) {
  if (tierMode == ReportTierMode.stockOnly) {
    _writeStockOnlyStabilitySection(
      buf,
      inlinePrefix: inlinePrefix,
      inlineValues: inlineValues,
    );
    return;
  }
  _writeControlAndStabilitySection(
    buf,
    namespace: namespace,
    src: src,
    prefix: prefix,
    inlinePrefix: inlinePrefix,
    customTableRows: customTableRows,
    inlineValues: inlineValues,
  );
}

String generateMarkdownReport(
  Map<String, Map<String, Map<String, double>>> results,
  dynamic jsonRoot,
  String metric, {
  List<dynamic> benchmarksList = const [],
  bool streaming = false,
  bool stockOnly = false,
  String srcFilePath = 'benchmark_results.json',
}) {
  final buf = StringBuffer();
  final namespace = streaming ? 'bench-stream' : 'bench';
  final src = '$srcFilePath#benchmarks';
  final tierMode = _detectReportTierMode(
    results,
    streaming: streaming,
    stockOnly: stockOnly,
  );
  final decodeMode = streaming ? 'decode_stream' : 'decode';
  final encodeMode = streaming ? 'encode_stream' : 'encode';
  final activeDatasets = _resolveActiveDatasets(results, streaming: streaming);
  final jsTwitterExcluded = _isJsTwitterExcluded(
    results,
    activeDatasets: activeDatasets,
    decodeMode: decodeMode,
    encodeMode: encodeMode,
  );
  final activeBenchmarks = _filterActiveBenchmarks(
    benchmarksList,
    streaming: streaming,
  );
  final (:customTableRows, :inlineValues) = buildReportMdLiveProjection(
    results,
    jsonRoot,
    metric,
    benchmarksList: benchmarksList,
    streaming: streaming,
    stockOnly: stockOnly,
  );
  final prefix = streaming ? 'stream-' : '';

  if (streaming) {
    buf.writeln(
      '## 🌊 Streaming Benchmark Report '
      '(`ChunkedConversionSink` / `ByteConversionSink`)\n',
    );
  }

  _writeProvenanceSection(buf, jsonRoot, metric, tierMode, inlineValues);
  _writeSummarySection(
    buf,
    tierMode,
    streaming: streaming,
    namespace: namespace,
    prefix: prefix,
    src: src,
    rows: customTableRows['${prefix}runtime-summary']!,
    jsTwitterExcluded: jsTwitterExcluded,
  );
  buf
    ..writeln(_efficiencyIndexCallout())
    ..writeln('${'-' * 72}\n');

  if (activeBenchmarks.isNotEmpty) {
    _writeDiagnosticsSection(
      buf,
      tierMode,
      namespace: namespace,
      src: src,
      prefix: prefix,
      inlinePrefix: streaming ? 'stream_' : '',
      customTableRows: customTableRows,
      inlineValues: inlineValues,
    );
  }

  for (final target in canonicalTargets) {
    _writeTargetSection(
      buf,
      target,
      namespace: namespace,
      src: src,
      tierMode: tierMode,
      decodeMode: decodeMode,
      encodeMode: encodeMode,
      customTableRows: customTableRows,
      inlineValues: inlineValues,
      jsTwitterExcluded: jsTwitterExcluded,
    );
  }

  if (streaming && customTableRows.containsKey('stream-vs-mono')) {
    _writeStreamingVsMonolithicSection(
      buf,
      namespace: namespace,
      src: src,
      tierMode: tierMode,
      rows: customTableRows['stream-vs-mono']!,
    );
  }

  buf.writeln(
    tierMode == ReportTierMode.stockOnly
        ? _stockOnlyMethodologyFooter(
            metric,
            streaming: streaming,
            trialCount: inlineValues['trial_count'] as String?,
            processCount: inlineValues['process_count'] as String?,
          )
        : _methodologyFooter(
            metric,
            streaming: streaming,
            trialCount: inlineValues['trial_count'] as String?,
            processCount: inlineValues['process_count'] as String?,
          ),
  );
  return buf.toString();
}

void _writeSentinelTable(
  StringBuffer buf, {
  required String namespace,
  required String sentinelId,
  required String src,
  required List<String> headers,
  required List<String> alignments,
  required List<List<String>> rows,
}) {
  buf
    ..writeln(
      renderSentinelTableBlock(
        namespace: namespace,
        sentinelId: sentinelId,
        src: src,
        headers: headers,
        alignments: alignments,
        rows: rows,
      ),
    )
    ..writeln();
}

const List<String> _controlTableAlignments = [':---', ':---:', ':---'];

void _writeControlAndStabilitySection(
  StringBuffer buf, {
  required String namespace,
  required String src,
  required String prefix,
  required String inlinePrefix,
  required Map<String, List<List<String>>> customTableRows,
  required Map<String, Object> inlineValues,
}) {
  buf.writeln('### 🎛️ Measurement Controls & Resolution Floor\n');
  buf.writeln(
    'These diagnostics bound how much of the tables above is signal. '
    'Read them before crediting any ratio.\n',
  );

  _writeSentinelTable(
    buf,
    namespace: namespace,
    sentinelId: '${prefix}decode-control',
    src: src,
    headers: const [
      'Target Runtime',
      'Decode Control Drift (Tier 1 / Tier 0)',
      'Per-Dataset Control Ratios',
    ],
    alignments: _controlTableAlignments,
    rows: customTableRows['${prefix}decode-control']!,
  );
  _writeSentinelTable(
    buf,
    namespace: namespace,
    sentinelId: '${prefix}encode-control',
    src: src,
    headers: const [
      'Target Runtime',
      'Encode Control Drift (Tier 1 / Tier 0)',
      'Per-Dataset Control Ratios',
    ],
    alignments: _controlTableAlignments,
    rows: customTableRows['${prefix}encode-control']!,
  );

  buf.writeln(
    '> **Decode control**: `$_controlCandidate` calls `jsonDecode(String)` '
    'plus `.fromJson()` hydration. On AOT and JS the fork alters only the '
    'UTF-8 *byte* parser (`_JsonUtf8Parser`), leaving this String path '
    'source-identical.\n'
    '>\n'
    '> **Encode control**: `$_encodeControlCandidate` calls '
    '`utf8.encode(String)`. There is no JSON encode path that is '
    'source-identical across the two SDKs — the fork relocates '
    '`JsonEncoder`, `_JsonEncoderSink` and `_JsonStringStringifier` out of '
    '`json.dart` — so the encode control must be a non-JSON codec. '
    '`sdk/lib/convert/utf8.dart` is untouched and no `convert_patch.dart` '
    'references `_Utf8Encoder`.\n'
    '>\n'
    '> **Codebase Layout Collateral**: The source on those paths is '
    'identical in both SDKs. However, because SDK forks often relocate '
    'hundreds of lines across libraries (e.g., into `dart:_internal`), '
    'measurements may drift due to snapshot alignment and cross-library '
    'code layout shifts underneath the control. A moving control is NOT '
    'by itself proof of a contaminated run — rather, its ratio bounds '
    '**layout collateral + environmental noise**.\n'
    '>\n'
    '> ⚠️ **Actionable Rule: Compare each cell against its own '
    'runtime\'s control band, never a pooled band.** Control spread is '
    'not a fixed property of a backend, and it does not necessarily '
    'track how much of that backend the fork edited — a run in which '
    'the least-edited backend shows the widest spread and the '
    'most-edited the narrowest is evidence of apparatus noise rather '
    'than of the patch. Re-derive the band per runtime from the '
    'current run instead of carrying numbers forward from a previous '
    'one, and treat per-tier maxima from small samples as weak '
    'statistics.',
  );

  buf.writeln(
    '>\n'
    '> **Which comparisons the control actually bounds.** Tier 0 and Tier 2 '
    'run on the stock `dart` binary; Tier 1 and Tier 3 run on the fork '
    'binary. Two binaries cannot share a process, so per-build and '
    'per-process bias falls entirely on the **cross-pass** ratios — '
    '*Tier 1 vs Tier 0*, *Tier 3 vs Tier 0*, and any Tier 2 vs Tier 1/3 '
    'comparison. It **cancels** in the **same-pass** ratios: '
    '*Tier 3 vs Tier 1* (both fork) and *Tier 2 vs Tier 0* (both stock). '
    'Do not discount same-pass figures on control-drift grounds.',
  );

  final unstableCount = inlineValues['${inlinePrefix}unstable_cells'] as int;
  if (unstableCount > 0) {
    final uSpan = renderLiveSpan(
      '${inlinePrefix}unstable_cells',
      unstableCount,
    );
    final tSpan = renderLiveSpan(
      '${inlinePrefix}total_cells',
      inlineValues['${inlinePrefix}total_cells']!,
    );
    final pSpan = renderLiveSpan(
      '${inlinePrefix}unstable_pct',
      inlineValues['${inlinePrefix}unstable_pct']!,
    );
    buf.writeln(
      '>\n> **Sample stability**: $uSpan of $tSpan rendered '
      'cells ($pSpan) are flagged `is_robust_stable: false` by the harness. '
      'Ratios involving them are marked ⚠️ in both summary and breakdown '
      'tables and must not be quoted as standalone measurements.',
    );
  }
  buf.writeln();
}

List<List<String>> _buildControlRows(Map<String, List<double>> ratios) => [
  for (final target in canonicalTargets)
    if (ratios[target] case final targetRatios? when targetRatios.isNotEmpty)
      [
        '**${target.toUpperCase()}**',
        '**${_geomean(targetRatios).toStringAsFixed(3)}x**',
        '`[${targetRatios.map((r) => r.toStringAsFixed(3)).join(', ')}]`',
      ]
    else
      ['**${target.toUpperCase()}**', 'N/A', 'N/A'],
];

void _writeStockOnlyStabilitySection(
  StringBuffer buf, {
  required String inlinePrefix,
  required Map<String, Object> inlineValues,
}) {
  buf.writeln('### 🎛️ Measurement Stability & Resolution Floor\n');
  final unstableCount = inlineValues['${inlinePrefix}unstable_cells'] as int;
  final uSpan = renderLiveSpan('${inlinePrefix}unstable_cells', unstableCount);
  final tSpan = renderLiveSpan(
    '${inlinePrefix}total_cells',
    inlineValues['${inlinePrefix}total_cells']!,
  );
  final pSpan = renderLiveSpan(
    '${inlinePrefix}unstable_pct',
    inlineValues['${inlinePrefix}unstable_pct']!,
  );
  final trialPrefix = _resolutionTrialPrefix(
    inlineValues['trial_count'] as String?,
    inlineValues['process_count'] as String?,
  );
  buf.writeln(
    '> **Same-pass comparison (no cross-SDK build drift).** Tier 0 '
    '(`Stock + json_serializable`) and Tier 2 (`Stock + Codable [Mock]`) '
    'compile and execute in the same unmodified Stock Dart pass. Cross-SDK '
    'Tier 1 / Tier 0 control drift tables do not apply and are omitted.\n'
    '>\n'
    '> **Sample stability**: $uSpan of $tSpan rendered cells ($pSpan) are '
    'flagged `is_robust_stable: false` by the harness. Ratios involving '
    'flagged cells are marked ⚠️ in both summary and breakdown tables and '
    'must not be quoted as standalone measurements; Stable-Only Geometric '
    'Means are emitted alongside All-Cells Geometric Means whenever any '
    'workload in a group is unstable.\n'
    '>\n'
    '> **Resolution floor**: Treat latency ratios between `0.90x` and `1.10x` '
    '${trialPrefix}as within measurement noise.\n',
  );
}

void _writeProvenanceSection(
  StringBuffer buf,
  dynamic jsonRoot,
  String metric,
  ReportTierMode tierMode,
  Map<String, Object> inlineValues,
) {
  buf.writeln('### 📝 Provenance\n');
  if (jsonRoot is! Map<String, dynamic>) return;

  final dartVersion = inlineValues['dart_version'] as String;
  final commit = inlineValues['commit'] as String;
  final env = jsonRoot['environment'] as Map<String, dynamic>?;
  final stockDartVersion = env?['stock_dart_version'] as String?;

  if (dartVersion == 'unknown' || commit == 'unknown') {
    stderr.writeln(
      'Warning: Provenance data (timestamp, sdk, commit, host) is missing or '
      'unknown. Did you run patch_environment.dart?',
    );
  }

  buf.writeln('<!-- prettier-ignore-start -->');
  buf.writeln(
    '- **Run Timestamp**: '
    '${renderLiveSpan('timestamp', inlineValues['timestamp']!)}',
  );
  switch (tierMode) {
    case ReportTierMode.fourTier when stockDartVersion != null:
      buf.writeln(
        '- **Stock Dart SDK (Tier 0 & Tier 2)**: '
        '${renderLiveSpan('stock_dart_version', stockDartVersion)}',
      );
      buf.writeln(
        '- **New Dart SDK (Tier 1 & Tier 3)**: '
        '${renderLiveSpan('dart_version', dartVersion)}',
      );
    case ReportTierMode.stockOnly:
      final reportedStock = stockDartVersion ?? dartVersion;
      final spanKey = stockDartVersion != null
          ? 'stock_dart_version'
          : 'dart_version';
      buf.writeln(
        '- **Stock Dart SDK (Tier 0 & Tier 2)**: '
        '${renderLiveSpan(spanKey, reportedStock)}',
      );
      buf.writeln(
        '- **Substrate**: `mock` (pure Dart on unmodified Stock Dart; Tier 1 '
        '& Tier 3 require the private `dart-sdk-json-utf8-kernels` fork)',
      );
    case _:
      buf.writeln(
        '- **SDK Version**: ${renderLiveSpan('dart_version', dartVersion)}',
      );
  }
  buf.writeln('- **Repo Commit**: ${renderLiveSpan('commit', commit)}');
  buf.writeln(
    '- **Host OS**: ${renderLiveSpan('os', inlineValues['os']!)}, '
    'Hostname: ${renderLiveSpan('host', inlineValues['host']!)}',
  );
  if (inlineValues['node_version'] case final nodeVersion?) {
    buf.writeln(
      '- **JS/Wasm Engine**: Node '
      '${renderLiveSpan('node_version', nodeVersion)}',
    );
  }
  if (inlineValues['compiler_flags'] case final compilerFlags?) {
    buf.writeln(
      '- **Compiler Flags**: '
      '${renderLiveSpan('compiler_flags', compilerFlags)}',
    );
  }
  buf.writeln(
    '- **Trials**: '
    '${renderLiveSpan('trial_count', inlineValues['trial_count']!)} '
    '(processes: '
    '${renderLiveSpan('process_count', inlineValues['process_count']!)}, '
    'reporting `$metric` latency)',
  );
  buf.writeln('<!-- prettier-ignore-end -->\n');
}

String _formatPositiveIntRange(Iterable<int> values, {required String empty}) {
  final list = values.toList();
  if (list.isEmpty) return empty;
  final minVal = list.reduce(min);
  final maxVal = list.reduce(max);
  return minVal == maxVal ? '$minVal' : '$minVal–$maxVal';
}

int? _entryTrialCount(Object? raw) {
  if (raw is! Map<String, dynamic>) return null;
  final rawTrials = raw['raw_trials_ns'];
  final count = rawTrials is List
      ? rawTrials.length
      : (raw['samples'] as num?)?.toInt();
  return (count != null && count > 0) ? count : null;
}

String _extractTrialCount(dynamic benchmarks) {
  if (benchmarks is! List) return '0';
  return _formatPositiveIntRange([
    for (final raw in benchmarks) ?_entryTrialCount(raw),
  ], empty: '0');
}

String _extractProcessCount(dynamic benchmarks) {
  if (benchmarks is! List) return '1';
  return _formatPositiveIntRange([
    for (final raw in benchmarks)
      if (raw is Map<String, dynamic>) (raw['processes'] as num?)?.toInt() ?? 1,
  ], empty: '1');
}

const String _streamingCaveatCallout =
    '> ⚠️ **Streaming Architecture Caveat**: '
    '`JsonCodableDecoder.startChunkedConversion` currently buffers incoming '
    '`32 KB` chunks in `ScratchByteAccumulator` (reusing a pooled buffer up to '
    '`4 MB`) and runs monolithic `decodeBytes` inside `close()`, rather than '
    'performing genuine incremental chunk-by-chunk parsing like '
    '`dart:convert`\'s `utf8.decoder.fuse(json.decoder).startChunkedConversion`.\n';

void _writeFourTierLegendSection(StringBuffer buf, {bool streaming = false}) {
  buf.writeln('### 🏛️ The 4 Dart Serialization Tiers\n');
  if (streaming) {
    buf.writeln(
      '- **Tier 0 (`Stock Dart + json_serializable [Chunked Sink]`)**: '
      'Out-of-the-box status-quo baseline compiled & executed on unmodified '
      'Stock Dart (`utf8.decoder.fuse(json.decoder).startChunkedConversion` '
      'on 32 KB input chunks, and `json.encoder.fuse(utf8.encoder)'
      '.startChunkedConversion` for output).\n'
      '- **Tier 1 (`New Dart + json_serializable [Chunked Sink]`)**: '
      'Unmodified `json_serializable` chunked converter pipeline running on '
      'the upgraded `dart-sdk-json-next` SDK.\n'
      '- **Tier 2 (`Stock Dart + Codable [Mock Substrate]`)**: '
      '`package:codable` running on unmodified Stock Dart '
      '(`JsonCodableDecoder.startChunkedConversion` buffering 32 KB chunks '
      'in `ScratchByteAccumulator` before `decodeBytes` in `close()`, and '
      '`JsonCodableEncoder.startChunkedConversion` streaming 32 KB chunks).\n'
      '- **Tier 3 (`New Dart + Codable [Native Substrate]`)**: Full end-to-end '
      'streaming stack (`package:codable` + `dart:convert` Layer 1 native '
      '`JsonTokenReader` / `JsonUtf8TokenWriter` chunked sink substrate).\n',
    );
    buf.writeln(_streamingCaveatCallout);
    return;
  }
  buf.writeln(
    '- **Tier 0 (`Stock Dart + json_serializable`)**: Out-of-the-box '
    'status-quo baseline compiled & executed on unmodified Stock Dart '
    '(`dart:convert` DOM + `json_serializable`).\n'
    '- **Tier 1 (`New Dart + json_serializable`)**: Unmodified '
    '`json_serializable` running on the upgraded `dart-sdk-json-next` SDK '
    '(15->16 digit double fast-path, 32 KB stringifier buffers, and '
    'Eisel-Lemire float parser). Measures the zero-public-API-change speedup '
    'for existing `json_serializable` users.\n'
    '- **Tier 2 (`Stock Dart + Codable [Mock Substrate]`)**: `package:codable` '
    'running on unmodified Stock Dart using the pure-Dart mock substrate '
    '(`_MockJsonTokenReader` + 64-bit Eisel-Lemire + '
    '`AdaptiveJsonTokenWriter`). Measures what `package:codable` delivers if '
    'published on Stock Dart today with zero SDK changes.\n'
    '- **Tier 3 (`New Dart + Codable [Native Substrate]`)**: Full end-to-end '
    'stack (`package:codable` + `dart:convert` Layer 1 native '
    '`JsonTokenReader` / `JsonUtf8TokenWriter` substrate).\n',
  );
}

void _writeStockOnlyLegendSection(StringBuffer buf, {bool streaming = false}) {
  buf.writeln('### 🏛️ Stock Dart Serialization Tiers (Tier 0 vs Tier 2)\n');
  if (streaming) {
    buf.writeln(
      '- **Tier 0 (`Stock Dart + json_serializable [Chunked Sink]`)**: '
      'Status-quo baseline on unmodified Stock Dart '
      '(`utf8.decoder.fuse(json.decoder).startChunkedConversion` on 32 KB '
      'input chunks, and `json.encoder.fuse(utf8.encoder)'
      '.startChunkedConversion` for output).\n'
      '- **Tier 2 (`Stock Dart + Codable [Mock Substrate]`)**: '
      '`package:codable` on unmodified Stock Dart '
      '(`JsonCodableDecoder.startChunkedConversion` and '
      '`JsonCodableEncoder.startChunkedConversion`).\n'
      '- **Omitted Native Tiers (Tier 1 & Tier 3)**: Require the private '
      '`dart-sdk-json-utf8-kernels` SDK fork and are not measured in '
      '`--stock-only` runs.\n',
    );
    buf.writeln(_streamingCaveatCallout);
    return;
  }
  buf.writeln(
    '- **Tier 0 (`Stock Dart + json_serializable`)**: Out-of-the-box '
    'status-quo baseline compiled & executed on unmodified Stock Dart '
    '(`dart:convert` UTF-8 + DOM + `json_serializable`).\n'
    '- **Tier 2 (`Stock Dart + Codable [Mock Substrate]`)**: '
    '`package:codable` running on unmodified Stock Dart using the pure-Dart '
    'mock substrate (`JsonCodableDecoder.decodeBytes` / '
    '`JsonCodableEncoder.encodeBytes`). Measures what `package:codable` '
    'delivers on Stock Dart today with zero SDK changes.\n'
    '- **Omitted Native Tiers (Tier 1 & Tier 3)**: Native SDK kernel tiers '
    '(`New Dart + json_serializable` and `New Dart + Codable [Native]`) '
    'require the private `dart-sdk-json-utf8-kernels` SDK fork and are '
    'omitted from Stock-SDK-only runs.\n'
    '- **Stock-SDK Trade-offs**: Even without native SDK kernels, '
    '`package:codable` avoids intermediate DOM `Map`/`List` allocations '
    '(lower AOT peak RSS), speeds up AOT/JS/Wasm encoding, and '
    'provides a format-agnostic `Codable` abstraction across JSON, CBOR, '
    'MessagePack, TOML, and YAML. Pure-Dart pull decoding on Stock Dart can '
    'incur per-field dispatch overhead compared to SDK-internal `dart:convert` '
    '(`_ChunkedJsonParser` / `_JsonUtf8Parser`) decoding on key-heavy flat '
    'payloads like `twitter.json`.\n',
  );
}

const List<String> _stockOnlySummaryHeaders = [
  'Target Runtime',
  'Tier / Configuration',
  '📥 Decode Efficiency<br/>[ Worst / GeoMean / Best ]',
  '📥 Decode GeoMean<br/>(vs Tier 0)',
  '📤 Encode Efficiency<br/>[ Worst / GeoMean / Best ]',
  '📤 Encode GeoMean<br/>(vs Tier 0)',
];

const List<String> _stockOnlySummaryAlignments = [
  ':---',
  ':---',
  ':---:',
  ':---:',
  ':---:',
  ':---:',
];

const List<String> _stockOnlyTierKeys = [
  'stock_json_serializable',
  'stock_codable',
];

typedef _SpeedupStats = ({
  double? allGeo,
  double? stableGeo,
  int totalCount,
  int stableCount,
});

String _formatSummarySpeedup(_SpeedupStats stats) {
  final allGeo = stats.allGeo;
  if (allGeo == null || stats.totalCount == 0) return 'N/A';
  if (stats.stableCount == stats.totalCount) {
    return '**${allGeo.toStringAsFixed(2)}x**';
  }
  final stableGeo = stats.stableGeo;
  if (stableGeo == null || stats.stableCount == 0) {
    return '**${allGeo.toStringAsFixed(2)}x** ⚠️ _(0/${stats.totalCount} stable)_';
  }
  return '**${allGeo.toStringAsFixed(2)}x** ⚠️ '
      '_(stable: **${stableGeo.toStringAsFixed(2)}x**, '
      '${stats.stableCount}/${stats.totalCount})_';
}

List<List<String>> _buildStockOnlySummaryRows(
  Map<String, Map<String, Map<String, double>>> results, {
  String decodeMode = 'decode',
  String encodeMode = 'encode',
  List<String> datasets = canonicalDatasets,
  Set<String> unstable = const {},
  String? nodeVersion,
}) {
  const tierSpecs = [
    (
      key: 'stock_json_serializable',
      label: '**Tier 0: `Stock + json_serial`**',
    ),
    (key: 'stock_codable', label: '**Tier 2: `Stock + Codable [Mock]`**'),
  ];
  final rows = <List<String>>[];
  for (final target in canonicalTargets) {
    final targetLabel = _formatTargetLabel(target, nodeVersion: nodeVersion);
    for (final tier in tierSpecs) {
      final decEff = _computeEfficiencySummary(
        results,
        target,
        decodeMode,
        tier.key,
        unstable,
        datasets: datasets,
        tierKeys: _stockOnlyTierKeys,
      );
      final encEff = _computeEfficiencySummary(
        results,
        target,
        encodeMode,
        tier.key,
        unstable,
        datasets: datasets,
        tierKeys: _stockOnlyTierKeys,
      );
      final decVsT0 = _computeModeSpeedupStats(
        results,
        target,
        decodeMode,
        'stock_json_serializable',
        tier.key,
        unstable,
        datasets: datasets,
      );
      final encVsT0 = _computeModeSpeedupStats(
        results,
        target,
        encodeMode,
        'stock_json_serializable',
        tier.key,
        unstable,
        datasets: datasets,
      );
      rows.add([
        targetLabel,
        tier.label,
        _formatEfficiencyTriplet(decEff.scores, unstable: decEff.hasUnstable),
        _formatSummarySpeedup(decVsT0),
        _formatEfficiencyTriplet(encEff.scores, unstable: encEff.hasUnstable),
        _formatSummarySpeedup(encVsT0),
      ]);
    }
  }
  return rows;
}

const List<String> _fourTierSummaryHeaders = [
  'Target Runtime',
  'Tier / Configuration',
  '📥 Decode Efficiency<br/>[ Worst / GeoMean / Best ]',
  '📥 Decode GeoMean<br/>(vs Tier 0 / vs Tier 1)',
  '📤 Encode Efficiency<br/>[ Worst / GeoMean / Best ]',
  '📤 Encode GeoMean<br/>(vs Tier 0 / vs Tier 1)',
];

const List<String> _fourTierSummaryAlignments = [
  ':---',
  ':---',
  ':---:',
  ':---:',
  ':---:',
  ':---:',
];

List<List<String>> _buildFourTierSummaryRows(
  Map<String, Map<String, Map<String, double>>> results, {
  String decodeMode = 'decode',
  String encodeMode = 'encode',
  List<String> datasets = canonicalDatasets,
  Set<String> unstable = const {},
  String? nodeVersion,
}) {
  const tierSpecs = [
    (
      key: 'stock_json_serializable',
      label: '**Tier 0: `Stock + json_serial`**',
    ),
    (key: 'json_serializable', label: '**Tier 1: `New + json_serial`**'),
    (key: 'stock_codable', label: '**Tier 2: `Stock + Codable [Mock]`**'),
    (key: 'codable', label: '**Tier 3: `New + Codable [Native]`**'),
  ];
  final rows = <List<String>>[];
  for (final target in canonicalTargets) {
    final targetLabel = _formatTargetLabel(target, nodeVersion: nodeVersion);
    for (final tier in tierSpecs) {
      final decEff = _computeEfficiencySummary(
        results,
        target,
        decodeMode,
        tier.key,
        unstable,
        datasets: datasets,
      );
      final encEff = _computeEfficiencySummary(
        results,
        target,
        encodeMode,
        tier.key,
        unstable,
        datasets: datasets,
      );
      final decVsT0 = _computeModeSpeedupStats(
        results,
        target,
        decodeMode,
        'stock_json_serializable',
        tier.key,
        unstable,
        datasets: datasets,
      );
      final decVsT1 = _computeModeSpeedupStats(
        results,
        target,
        decodeMode,
        'json_serializable',
        tier.key,
        unstable,
        datasets: datasets,
      );
      final encVsT0 = _computeModeSpeedupStats(
        results,
        target,
        encodeMode,
        'stock_json_serializable',
        tier.key,
        unstable,
        datasets: datasets,
      );
      final encVsT1 = _computeModeSpeedupStats(
        results,
        target,
        encodeMode,
        'json_serializable',
        tier.key,
        unstable,
        datasets: datasets,
      );
      rows.add([
        targetLabel,
        tier.label,
        _formatEfficiencyTriplet(decEff.scores, unstable: decEff.hasUnstable),
        '${_formatSummarySpeedup(decVsT0)} / ${_formatSummarySpeedup(decVsT1)}',
        _formatEfficiencyTriplet(encEff.scores, unstable: encEff.hasUnstable),
        '${_formatSummarySpeedup(encVsT0)} / ${_formatSummarySpeedup(encVsT1)}',
      ]);
    }
  }
  return rows;
}

const List<String> _allFourTierKeys = [
  'stock_json_serializable',
  'json_serializable',
  'stock_codable',
  'codable',
];

({List<double> scores, bool hasUnstable}) _computeEfficiencySummary(
  Map<String, Map<String, Map<String, double>>> results,
  String target,
  String mode,
  String tierKey,
  Set<String> unstable, {
  List<String> datasets = canonicalDatasets,
  List<String> tierKeys = _allFourTierKeys,
}) {
  final scores = <double>[];
  var hasUnstable = false;
  for (final ds in datasets) {
    final groupKey = '${ds}_$mode';
    final group = results[target]?[groupKey];
    final val = group?[tierKey];
    if (group == null || val == null || val <= 0) continue;
    final best = _findBestTierEntry(group, tierKeys);
    if (best == null) continue;
    scores.add((best.value / val) * 100.0);
    if (unstable.contains('$target|$groupKey|$tierKey') ||
        unstable.contains('$target|$groupKey|${best.key}')) {
      hasUnstable = true;
    }
  }
  return (scores: scores, hasUnstable: hasUnstable);
}

({String key, double value})? _findBestTierEntry(
  Map<String, double> group,
  List<String> tierKeys,
) {
  String? bestKey;
  double? bestVal;
  for (final k in tierKeys) {
    final v = group[k];
    if (v == null || v <= 0) continue;
    if (bestVal == null || v < bestVal) {
      bestVal = v;
      bestKey = k;
    }
  }
  if (bestKey == null || bestVal == null) return null;
  return (key: bestKey, value: bestVal);
}

_SpeedupStats _computeModeSpeedupStats(
  Map<String, Map<String, Map<String, double>>> results,
  String target,
  String mode,
  String baseKey,
  String candKey,
  Set<String> unstable, {
  List<String> datasets = canonicalDatasets,
}) {
  final allRatios = <double>[];
  final stableRatios = <double>[];
  for (final ds in datasets) {
    final groupKey = '${ds}_$mode';
    final group = results[target]?[groupKey];
    final baseVal = group?[baseKey];
    final candVal = group?[candKey];
    if (baseVal == null || candVal == null || candVal <= 0) continue;
    final ratio = baseVal / candVal;
    allRatios.add(ratio);
    final isUnstable =
        unstable.contains('$target|$groupKey|$baseKey') ||
        unstable.contains('$target|$groupKey|$candKey');
    if (!isUnstable) stableRatios.add(ratio);
  }
  return (
    allGeo: allRatios.isEmpty ? null : _geomean(allRatios),
    stableGeo: stableRatios.isEmpty ? null : _geomean(stableRatios),
    totalCount: allRatios.length,
    stableCount: stableRatios.length,
  );
}

const List<String> _twoTierSummaryHeaders = [
  'Target Runtime',
  'Dart Configuration',
  '📥 Decode Efficiency<br/>[ Worst / GeoMean / Best ]',
  '📤 Encode Efficiency<br/>[ Worst / GeoMean / Best ]',
];

const List<String> _twoTierSummaryAlignments = [
  ':---',
  ':---',
  ':---:',
  ':---:',
];

List<List<String>> _buildTwoTierSummaryRows(
  Map<String, Map<String, Map<String, double>>> results, {
  String decodeMode = 'decode',
  String encodeMode = 'encode',
  List<String> datasets = canonicalDatasets,
  Set<String> unstable = const {},
  String? nodeVersion,
}) {
  final rows = <List<String>>[];
  for (final target in canonicalTargets) {
    final decEff = _computeEfficiencySummary(
      results,
      target,
      decodeMode,
      'codable',
      unstable,
      datasets: datasets,
    );
    final encEff = _computeEfficiencySummary(
      results,
      target,
      encodeMode,
      'codable',
      unstable,
      datasets: datasets,
    );
    rows.add([
      _formatTargetLabel(target, nodeVersion: nodeVersion),
      '**`New Dart + Codable`**',
      _formatEfficiencyTriplet(decEff.scores, unstable: decEff.hasUnstable),
      _formatEfficiencyTriplet(encEff.scores, unstable: encEff.hasUnstable),
    ]);
  }
  return rows;
}

String _formatTargetLabel(String target, {String? nodeVersion}) {
  final nodeLabel = nodeVersion != null ? 'Node $nodeVersion' : 'Node';
  return switch (target) {
    'aot' => '**AOT (`dart compile exe`)**',
    'js' => '**JS (`dart2js` / $nodeLabel)**',
    'wasm' => '**WASM (`dart2wasm` / $nodeLabel)**',
    _ => target,
  };
}

String _formatEfficiencyTriplet(List<double> scores, {bool unstable = false}) {
  if (scores.isEmpty) return 'N/A';
  final geo = _geomean(scores);
  final worst = scores.reduce(min);
  final best = scores.reduce(max);
  final roundedGeo = geo.round();
  final badge = roundedGeo >= 100
      ? '🥇'
      : (geo >= 90.0 ? '🟢' : (geo >= 70.0 ? '🟡' : '🔴'));
  final suffix = unstable ? ' ⚠️' : '';
  return '$badge `[ ${worst.round()} / $roundedGeo / ${best.round()} ]`$suffix';
}

double _geomean(List<double> list) {
  if (list.isEmpty) return 0.0;
  final prod = list.fold(1.0, (acc, v) => acc * v);
  return pow(prod, 1.0 / list.length).toDouble();
}

String _efficiencyIndexCallout() =>
    '> **Scoring Metric**: **Relative Throughput Efficiency** '
    '(`100` = Peak Speed across all measured tiers). Calculated as '
    '`round((MinLatency / Latency) * 100)` per workload, aggregated across '
    'benchmarks using the **Geometric Mean** (Fleming & Wallace 1986).\n'
    '> - **`[ Worst / GeoMean / Best ]`**: Range from lowest score '
    '(worst workload) to the geometric mean and peak dataset score\n'
    '>   across the active canonical benchmarks.\n'
    '> - **Badges**: 🥇 Peak across all workloads (`100`) • '
    '🟢 `≥ 90` (Within 10% of peak) • 🟡 `70–89` (Good / moderate) • '
    '🔴 `< 70` (Significant performance gap).\n';

const List<String> _fourTierModeHeaders = [
  'Workload / Dataset',
  'Tier 0: Stock + json_serial',
  'Tier 1: New + json_serial',
  'Tier 2: Stock + Codable [Mock]',
  'Tier 3: New + Codable [Native]',
  'Tier 1 vs Tier 0 (SDK + Substrate Build)',
  'Tier 2 vs Tier 0 (Codable on Stock)',
  'Speedup vs Tier 0 (Stock json_serial)',
  'Speedup vs Tier 1 (New json_serial)',
];

const List<String> _fourTierModeAlignments = [
  ':---',
  ':---:',
  ':---:',
  ':---:',
  ':---:',
  ':---:',
  ':---:',
  ':---:',
  ':---:',
];

const List<String> _stockOnlyModeHeaders = [
  'Workload / Dataset',
  'Tier 0: Stock + json_serial',
  'Tier 2: Stock + Codable [Mock]',
  'Tier 2 vs Tier 0 (Codable on Stock)',
];

const List<String> _stockOnlyModeAlignments = [
  ':---',
  ':---:',
  ':---:',
  ':---:',
];

const List<String> _twoTierModeHeaders = [
  'Workload / Dataset',
  'json_serializable',
  'package:codable',
  'Speedup vs json_serializable',
];

const List<String> _twoTierModeAlignments = [':---', ':---:', ':---:', ':---:'];

List<String> _modeHeadersFor(ReportTierMode tierMode) => switch (tierMode) {
  ReportTierMode.fourTier => _fourTierModeHeaders,
  ReportTierMode.stockOnly => _stockOnlyModeHeaders,
  ReportTierMode.nativeOnly => _twoTierModeHeaders,
};

List<String> _modeAlignmentsFor(ReportTierMode tierMode) => switch (tierMode) {
  ReportTierMode.fourTier => _fourTierModeAlignments,
  ReportTierMode.stockOnly => _stockOnlyModeAlignments,
  ReportTierMode.nativeOnly => _twoTierModeAlignments,
};

void _writeTargetSection(
  StringBuffer buf,
  String target, {
  required String namespace,
  required String src,
  required ReportTierMode tierMode,
  required String decodeMode,
  required String encodeMode,
  required Map<String, List<List<String>>> customTableRows,
  required Map<String, Object> inlineValues,
  bool jsTwitterExcluded = false,
}) {
  final upper = target.toUpperCase();
  final showStability = tierMode != ReportTierMode.nativeOnly;
  buf.writeln('### 🎯 $upper Target Detailed Breakdown\n');
  if (target == 'js' && jsTwitterExcluded) {
    buf.writeln(_jsTwitterTargetFootnote);
  }

  for (final mode in [decodeMode, encodeMode]) {
    final modeCap = switch (mode) {
      'decode_stream' => 'Decode Stream (32 KB Chunks)',
      'encode_stream' => 'Encode Stream (BytesBuilder / ByteConversionSink)',
      _ => '${mode[0].toUpperCase()}${mode.substring(1)}',
    };
    final tableId = '$target-${mode.replaceAll('_', '-')}';
    buf.writeln('#### Detailed Breakdown: $upper $modeCap\n');
    _writeSentinelTable(
      buf,
      namespace: namespace,
      sentinelId: tableId,
      src: src,
      headers: _modeHeadersFor(tierMode),
      alignments: _modeAlignmentsFor(tierMode),
      rows: customTableRows[tableId]!,
    );
    if (showStability) {
      final flagged = inlineValues['$tableId-unstable'] as int? ?? 0;
      if (flagged > 0) {
        final fSpan = renderLiveSpan('$tableId-unstable', flagged);
        final dSpan = renderLiveSpan(
          '$tableId-datasets',
          inlineValues['$tableId-datasets']!,
        );
        buf.writeln(
          '> ⚠️ $fSpan of $dSpan workloads in this table '
          'draw on samples flagged `is_robust_stable: false`. The Geometric '
          'Mean includes them and inherits their uncertainty.\n',
        );
      }
      buf.writeln();
    }
  }
  buf.writeln('${'-' * 72}\n');
}

typedef _FourTierRatioSample = ({double? ratio, bool unstable});

_FourTierRatioSample _ratioSample(
  double? baseVal,
  double? candVal, {
  required bool unstable,
}) => (
  ratio: (baseVal != null && candVal != null && candVal > 0)
      ? baseVal / candVal
      : null,
  unstable: unstable,
);

({
  List<String> row,
  bool isFlagged,
  bool hasData,
  _FourTierRatioSample t1VsT0,
  _FourTierRatioSample t2VsT0,
  _FourTierRatioSample t3VsT0,
  _FourTierRatioSample t3VsT1,
})
_evaluateFourTierDatasetRow(
  String target,
  String groupKey,
  String ds,
  Map<String, double>? group,
  Set<String> unstable,
) {
  final t0 = group?['stock_json_serializable'];
  final t1 = group?['json_serializable'];
  final t2 = group?['stock_codable'];
  final t3 = group?['codable'];
  final u0 = unstable.contains('$target|$groupKey|stock_json_serializable');
  final u1 = unstable.contains('$target|$groupKey|json_serializable');
  final u2 = unstable.contains('$target|$groupKey|stock_codable');
  final u3 = unstable.contains('$target|$groupKey|codable');
  final u01 = u0 || u1;
  final u02 = u0 || u2;
  final u03 = u0 || u3;
  final u13 = u1 || u3;

  return (
    row: [
      '**${datasetNames[ds]}**',
      _formatNullableTime(t0),
      _formatNullableTime(t1),
      _formatNullableTime(t2),
      '**${_formatNullableTime(t3)}**',
      formatSpeedupRatio(t0, t1, unstable: u01),
      formatSpeedupRatio(t0, t2, unstable: u02),
      formatSpeedupRatio(t0, t3, unstable: u03),
      formatSpeedupRatio(t1, t3, unstable: u13),
    ],
    isFlagged: u0 || u1 || u2 || u3,
    hasData: t0 != null || t1 != null || t2 != null || t3 != null,
    t1VsT0: _ratioSample(t0, t1, unstable: u01),
    t2VsT0: _ratioSample(t0, t2, unstable: u02),
    t3VsT0: _ratioSample(t0, t3, unstable: u03),
    t3VsT1: _ratioSample(t1, t3, unstable: u13),
  );
}

final class _RatioAccumulator {
  final List<double> all = [];
  final List<double> stable = [];
  bool hasUnstable = false;

  void add(double? ratio, {required bool unstable}) {
    if (ratio == null) return;
    all.add(ratio);
    if (unstable) {
      hasUnstable = true;
    } else {
      stable.add(ratio);
    }
  }

  String formatAll() => _formatRatioGeoMean(all, unstable: hasUnstable);

  String formatStableOnly() =>
      _formatStableOnlyRatioGeoMean(stable, all.length);
}

({List<List<String>> rows, int flagged, int measuredCount})
_buildFourTierModeTableData(
  String target,
  String mode,
  Map<String, Map<String, Map<String, double>>> results,
  Set<String> unstable, {
  List<String> datasets = canonicalDatasets,
}) {
  final rows = <List<String>>[];
  final t1VsT0 = _RatioAccumulator();
  final t2VsT0 = _RatioAccumulator();
  final t3VsT0 = _RatioAccumulator();
  final t3VsT1 = _RatioAccumulator();
  var flagged = 0;
  var measuredCount = 0;

  for (final ds in datasets) {
    final groupKey = '${ds}_$mode';
    final eval = _evaluateFourTierDatasetRow(
      target,
      groupKey,
      ds,
      results[target]?[groupKey],
      unstable,
    );
    rows.add(eval.row);
    if (eval.hasData) measuredCount++;
    if (eval.isFlagged) flagged++;
    t1VsT0.add(eval.t1VsT0.ratio, unstable: eval.t1VsT0.unstable);
    t2VsT0.add(eval.t2VsT0.ratio, unstable: eval.t2VsT0.unstable);
    t3VsT0.add(eval.t3VsT0.ratio, unstable: eval.t3VsT0.unstable);
    t3VsT1.add(eval.t3VsT1.ratio, unstable: eval.t3VsT1.unstable);
  }

  final geoLabel = measuredCount > 0 && measuredCount < datasets.length
      ? '**Geometric Mean ($measuredCount/${datasets.length})**'
      : '**Geometric Mean**';
  rows.add([
    geoLabel,
    '—',
    '—',
    '—',
    '—',
    t1VsT0.formatAll(),
    t2VsT0.formatAll(),
    t3VsT0.formatAll(),
    t3VsT1.formatAll(),
  ]);
  if (flagged > 0) {
    rows.add([
      '**Geometric Mean (Stable Only)**',
      '—',
      '—',
      '—',
      '—',
      t1VsT0.formatStableOnly(),
      t2VsT0.formatStableOnly(),
      t3VsT0.formatStableOnly(),
      t3VsT1.formatStableOnly(),
    ]);
  }
  return (rows: rows, flagged: flagged, measuredCount: measuredCount);
}

String _formatBoldNullableTime(double? us) =>
    us == null ? 'N/A' : '**${_formatTime(us)}**';

({List<List<String>> rows, int flagged, int measuredCount})
_buildStockOnlyModeTableData(
  String target,
  String mode,
  Map<String, Map<String, Map<String, double>>> results,
  Set<String> unstable, {
  List<String> datasets = canonicalDatasets,
}) {
  final rows = <List<String>>[];
  final t2VsT0 = _RatioAccumulator();
  var flagged = 0;

  for (final ds in datasets) {
    final groupKey = '${ds}_$mode';
    final group = results[target]?[groupKey];
    final t0 = group?['stock_json_serializable'];
    final t2 = group?['stock_codable'];
    final u0 = unstable.contains('$target|$groupKey|stock_json_serializable');
    final u2 = unstable.contains('$target|$groupKey|stock_codable');
    final isUnstable = u0 || u2;
    rows.add([
      '**${datasetNames[ds]}**',
      _formatNullableTime(t0),
      _formatBoldNullableTime(t2),
      formatSpeedupRatio(t0, t2, unstable: isUnstable),
    ]);
    if (isUnstable) flagged++;
    if (t0 != null && t2 != null && t2 > 0) {
      t2VsT0.add(t0 / t2, unstable: isUnstable);
    }
  }

  final measuredCount = t2VsT0.all.length;
  final geoLabel = measuredCount > 0 && measuredCount < datasets.length
      ? '**Geometric Mean ($measuredCount/${datasets.length})**'
      : '**Geometric Mean**';
  rows.add([geoLabel, '—', '—', t2VsT0.formatAll()]);
  if (flagged > 0) {
    rows.add([
      '**Geometric Mean (Stable Only)**',
      '—',
      '—',
      t2VsT0.formatStableOnly(),
    ]);
  }
  return (rows: rows, flagged: flagged, measuredCount: measuredCount);
}

List<List<String>> _buildTwoTierModeRows(
  String target,
  String mode,
  Map<String, Map<String, Map<String, double>>> results, {
  List<String> datasets = canonicalDatasets,
}) => [
  for (final ds in datasets)
    if ((
          results[target]?['${ds}_$mode']?['json_serializable'],
          results[target]?['${ds}_$mode']?['codable'],
        )
        case (final jsVal?, final codableVal?))
      [
        '**${datasetNames[ds]}**',
        _formatTime(jsVal),
        '**${_formatTime(codableVal)}**',
        formatSpeedupRatio(jsVal, codableVal),
      ]
    else
      ['**${datasetNames[ds]}**', 'N/A', 'N/A', 'N/A'],
];

String _formatStreamVsMonoRatio(
  Map<String, double> monoGroup,
  Map<String, double> streamGroup,
  String key, {
  required String target,
  required String monoGroupKey,
  required String streamGroupKey,
  required Set<String> unstableAll,
}) {
  final m = monoGroup[key];
  final s = streamGroup[key];
  if (m == null || s == null || m <= 0) return 'N/A';
  final isUnstable =
      unstableAll.contains('$target|$monoGroupKey|$key') ||
      unstableAll.contains('$target|$streamGroupKey|$key');
  final suffix = isUnstable ? ' ⚠️' : '';
  return '`${(s / m).toStringAsFixed(2)}x` '
      '(${_formatTime(s)} vs ${_formatTime(m)})$suffix';
}

List<List<String>> _buildStreamingVsMonolithicRows(
  Map<String, Map<String, Map<String, double>>> results,
  List<String> datasets,
  Set<String> unstableAll,
) {
  final rows = <List<String>>[];
  for (final target in canonicalTargets) {
    final upper = target.toUpperCase();
    for (final baseMode in ['decode', 'encode']) {
      final modeLabel = baseMode == 'decode' ? '📥 Decode' : '📤 Encode';
      for (final ds in datasets) {
        final monoKey = '${ds}_$baseMode';
        final streamKey = '${ds}_${baseMode}_stream';
        final monoGroup = results[target]?[monoKey];
        final streamGroup = results[target]?[streamKey];
        if (monoGroup == null || streamGroup == null) continue;
        rows.add([
          '**$upper**',
          '$modeLabel `${datasetNames[ds]}`',
          _formatStreamVsMonoRatio(
            monoGroup,
            streamGroup,
            'stock_json_serializable',
            target: target,
            monoGroupKey: monoKey,
            streamGroupKey: streamKey,
            unstableAll: unstableAll,
          ),
          _formatStreamVsMonoRatio(
            monoGroup,
            streamGroup,
            'json_serializable',
            target: target,
            monoGroupKey: monoKey,
            streamGroupKey: streamKey,
            unstableAll: unstableAll,
          ),
          _formatStreamVsMonoRatio(
            monoGroup,
            streamGroup,
            'stock_codable',
            target: target,
            monoGroupKey: monoKey,
            streamGroupKey: streamKey,
            unstableAll: unstableAll,
          ),
          '**${_formatStreamVsMonoRatio(monoGroup, streamGroup, 'codable', target: target, monoGroupKey: monoKey, streamGroupKey: streamKey, unstableAll: unstableAll)}**',
        ]);
      }
    }
  }
  return rows;
}

List<List<String>> _buildStockOnlyStreamingVsMonolithicRows(
  Map<String, Map<String, Map<String, double>>> results,
  List<String> datasets,
  Set<String> unstableAll,
) {
  final rows = <List<String>>[];
  for (final target in canonicalTargets) {
    final upper = target.toUpperCase();
    for (final baseMode in ['decode', 'encode']) {
      final modeLabel = baseMode == 'decode' ? '📥 Decode' : '📤 Encode';
      for (final ds in datasets) {
        final monoKey = '${ds}_$baseMode';
        final streamKey = '${ds}_${baseMode}_stream';
        final monoGroup = results[target]?[monoKey];
        final streamGroup = results[target]?[streamKey];
        if (monoGroup == null || streamGroup == null) continue;
        rows.add([
          '**$upper**',
          '$modeLabel `${datasetNames[ds]}`',
          _formatStreamVsMonoRatio(
            monoGroup,
            streamGroup,
            'stock_json_serializable',
            target: target,
            monoGroupKey: monoKey,
            streamGroupKey: streamKey,
            unstableAll: unstableAll,
          ),
          '**${_formatStreamVsMonoRatio(monoGroup, streamGroup, 'stock_codable', target: target, monoGroupKey: monoKey, streamGroupKey: streamKey, unstableAll: unstableAll)}**',
        ]);
      }
    }
  }
  return rows;
}

void _writeStreamingVsMonolithicSection(
  StringBuffer buf, {
  required String namespace,
  required String src,
  required ReportTierMode tierMode,
  required List<List<String>> rows,
}) {
  buf.writeln(
    '### 🔄 Streaming vs. Monolithic Single-Buffer Overhead '
    '(`Stream / Sink` vs. `Single Buffer`)\n',
  );
  buf.writeln(
    'Compares the chunked conversion sink latency (`32 KB` slices) against the '
    'in-memory single-buffer latency (`Stream Latency / Monolithic Latency`; '
    '`1.00x` = zero streaming overhead, `< 1.00x` = streaming is faster than '
    'monolithic allocation).\n',
  );
  final isStockOnly = tierMode == ReportTierMode.stockOnly;
  _writeSentinelTable(
    buf,
    namespace: namespace,
    sentinelId: 'stream-vs-mono',
    src: src,
    headers: isStockOnly
        ? const [
            'Target',
            'Mode & Dataset',
            'Tier 0 Ratio (Stream / Mono)',
            'Tier 2 Ratio (Stream / Mono)',
          ]
        : const [
            'Target',
            'Mode & Dataset',
            'Tier 0 Ratio (Stream / Mono)',
            'Tier 1 Ratio (Stream / Mono)',
            'Tier 2 Ratio (Stream / Mono)',
            'Tier 3 Ratio (Stream / Mono)',
          ],
    alignments: isStockOnly
        ? const [':---', ':---', ':---:', ':---:']
        : const [':---', ':---', ':---:', ':---:', ':---:', ':---:'],
    rows: rows,
  );
  if (rows.any((r) => r.any((c) => c.contains('⚠️')))) {
    buf.writeln(
      '> ⚠️ Cells marked ⚠️ draw on a monolithic and/or streaming sample '
      'flagged `is_robust_stable: false` and must not be quoted as standalone '
      'measurements.\n',
    );
  }
  buf.writeln('${'-' * 72}\n');
}

String _launchScopeBullet(String? processCount) {
  if (processCount == null || processCount == '1') {
    return '- **Single invocation**: every cell comes from one process launch '
        'per target. Workloads whose launch-to-launch distribution is '
        'multimodal need repeated process launches (`--processes N`).';
  }
  return '- **Multi-process launches**: aggregated across **$processCount** '
      'independent OS process launches per target (`bench_press` `ABBA BAAB` '
      'interleaving).';
}

String _entrypointsBullet({required bool streaming}) => streaming
    ? '- **Canonical streaming entrypoints**: Codable streaming decode '
          'benchmarks measure `JsonCodableDecoder.startChunkedConversion` '
          '(buffering `32 KB` chunks in `ScratchByteAccumulator` before '
          '`decodeBytes` in `close()`), and streaming encode benchmarks '
          'measure `JsonCodableEncoder.startChunkedConversion` (materializing '
          'the final `Uint8List` via `BytesBuilder.takeBytes()`).'
    : '- **Canonical entrypoints**: Codable decode benchmarks measure '
          '`JsonCodableDecoder.decodeBytes` (including `StreamingPathTracker` '
          'and EOF validation), and encode benchmarks measure '
          '`JsonCodableEncoder.encodeBytes`.';

const String _sharedFairnessDisclosures =
    '- **Workload parity & pure codegen**: All 5 canonical models compare '
    '100% pure generated `@codable` (`codable_builder`) against 100% pure '
    'generated `@JsonSerializable(includeIfNull: false)` (`json_serializable`) '
    'with verified `0 B` UTF-8 encode wire-byte diff across all 5 datasets '
    '(`test/model_parity_test.dart`).\n'
    '- **Scalar `no-retain` sink policy (`kevmoo/bench_press#95`)**: Every '
    'benchmark variant returns a cheap scalar `int` (element count or encoded '
    'byte length) consumed by `Blackhole` rather than pinning full decoded '
    'object graphs across batch iterations.\n'
    '- **Harness & platform caveats (`bench_press 0.4.2`)**: `bench_press` '
    'compiles `dart2js` at `-O4` and `dart2wasm` at `-O2` '
    '(`kevmoo/bench_press#93`), and Node `dart2js` timing is subject to 1 ms '
    'timer quantization (`kevmoo/bench_press#92`).';

String _resolutionTrialPrefix(String? trialCount, String? processCount) {
  if (trialCount == null || trialCount.isEmpty || trialCount == '0') {
    return '';
  }
  if (processCount != null && processCount.isNotEmpty && processCount != '1') {
    return 'at $trialCount trials ($processCount processes) ';
  }
  return 'at $trialCount trials ';
}

String _stockOnlyMethodologyFooter(
  String metric, {
  bool streaming = false,
  String? trialCount,
  String? processCount,
}) {
  final trialPrefix = _resolutionTrialPrefix(trialCount, processCount);
  return '''
### 🔬 Methodology & Caveats (Stock Dart SDK)

- Every cell is the **$metric** of the trial count listed in the provenance
  header.
  - **Tier 0 (`Stock Dart + json_serializable`)** and **Tier 2 (`Stock Dart + Codable [Mock]`)** are compiled and executed in the same unmodified Stock Dart pass with `substrate.dart` switched to `mock`.
  - **Tier 1 (`New Dart + json_serializable`)** and **Tier 3 (`New Dart + Codable [Native]`)** require the private `dart-sdk-json-utf8-kernels` fork and are omitted from Stock-SDK-only runs.
${_entrypointsBullet(streaming: streaming)}
$_sharedFairnessDisclosures
- **Use `median`, not `min`.** `min` reports whichever configuration drew the single luckiest trial; `--metric median` is the default.
- **Stability gate**: cells the harness flagged `is_robust_stable: false` have their derived ratios marked ⚠️ in both summary and breakdown tables and must not be quoted as standalone measurements; Stable-Only Geometric Means are reported alongside All-Cells Geometric Means whenever any cell is flagged.
- **Resolution limit**: ${trialPrefix}this harness cannot reliably resolve latency deltas below roughly **10%**. Treat any ratio between `0.90x` and `1.10x` as *no measured difference*.
${_launchScopeBullet(processCount)}
''';
}

String _methodologyFooter(
  String metric, {
  bool streaming = false,
  String? trialCount,
  String? processCount,
}) {
  final trialPrefix = _resolutionTrialPrefix(trialCount, processCount);
  return '''
### 🔬 Methodology & Caveats

- Every cell is the **$metric** of the trial count listed in the provenance
  header.
  - **Tier 0 (`Stock Dart + json_serializable`)** and **Tier 2 (`Stock Dart + Codable [Mock]`)** are compiled and executed in a dedicated Stock Dart pass with `substrate.dart` switched to `mock`.
  - **Tier 1 (`New Dart + json_serializable`)** and **Tier 3 (`New Dart + Codable [Native]`)** are compiled and executed in the `native_kernels` pass with `substrate.dart` switched to `native`.
${_entrypointsBullet(streaming: streaming)}
$_sharedFairnessDisclosures
- **Use `median`, not `min`.** `min` reports whichever configuration drew the
  single luckiest trial. On multimodal workloads that is enough to flip the
  sign of a comparison, so `--metric median` is the default. Regenerating this
  report with `--metric min` is a diagnostic, not a publication.
- **`Tier 1 vs Tier 0` is not an SDK-only comparison.** The two passes differ by
  SDK *and* by substrate build (`mock` vs `native`), because the native
  substrate re-exports symbols that only exist in the forked SDK and cannot be
  compiled by stock Dart. The binaries therefore differ in retained code and
  layout even for candidates that never call the substrate. Read that column as
  *SDK + build configuration*, never as an isolated SDK delta.
- **Stability gate**: cells the harness flagged `is_robust_stable: false` have
  their derived ratios marked ⚠️ in both summary and breakdown tables. A marked
  ratio is not a measurement; Stable-Only Geometric Means are reported alongside
  All-Cells Geometric Means whenever any cell is flagged. See the
  *Measurement Controls & Resolution Floor* section for the run-wide count and
  the unchanged-code control drift.
- **Dual Speedup Baselines**:
  - **Speedup vs Tier 0 (`Stock Dart + json_serializable`)**: Measures total end-to-end speedup over out-of-the-box Stock Dart.
  - **Speedup vs Tier 1 (`New Dart + json_serializable`)**: Measures the isolated streaming vs. DOM mapping speedup on the identical upgraded SDK.
- **Resolution limit**: ${trialPrefix}this harness cannot reliably resolve
  latency deltas below roughly **10%**. Run-to-run drift is large enough to
  flip the sign of small effects. Treat any speedup between `0.90x` and
  `1.10x` as *no measured difference*.
${_launchScopeBullet(processCount)}
''';
}

String _formatNullableTime(double? us) => us == null ? 'N/A' : _formatTime(us);

String _formatTime(double us) {
  if (us < 1000) {
    return '${us.toStringAsFixed(1)} µs';
  }
  return '${(us / 1000).toStringAsFixed(2)} ms';
}

String _formatRatioGeoMean(List<double> ratios, {bool unstable = false}) =>
    ratios.isEmpty
    ? 'N/A'
    : formatSpeedupRatio(_geomean(ratios), 1, unstable: unstable);

String _formatStableOnlyRatioGeoMean(
  List<double> stableRatios,
  int totalMeasured,
) {
  if (totalMeasured == 0) return 'N/A';
  if (stableRatios.isEmpty) return 'N/A (0/$totalMeasured stable)';
  return '**${_geomean(stableRatios).toStringAsFixed(2)}x** '
      '(${stableRatios.length}/$totalMeasured stable)';
}

/// Refuses to emit a report when the SDK that produced the measurements
/// disagrees with the SDK stamped into the results.
///
/// `environment.dart_version` is written by whichever `dart` *launched* the
/// harness, which is not necessarily the SDK bench_press compiled and ran.
/// When those diverge the report describes one SDK while claiming another,
/// silently invalidating any A/B built on it.
///
/// [expectSdk] and [expectStockSdk] are the SDKs the caller says these results
/// describe. They are the authoritative check: unlike bench_press's build
/// cache, they cannot be removed by cleaning `.dart_tool`, so a report
/// generated after `rm -rf .dart_tool/bench_press/build` is still verified.
///
/// The build cache is still consulted as a secondary signal when present.
void _assertMeasuredSdkMatchesReported(
  dynamic jsonRoot, {
  String? expectSdk,
  String? expectStockSdk,
}) {
  final problems = collectSdkMismatchProblems(
    jsonRoot,
    expectSdk: expectSdk,
    expectStockSdk: expectStockSdk,
  );
  if (problems.isEmpty) return;

  stderr.writeln(
    '\nERROR: SDK mismatch — this report would describe measurements taken '
    'with a different SDK than it claims.\n',
  );
  for (final problem in problems) {
    stderr.writeln('  $problem');
  }
  stderr.writeln(
    '\nbench_press compiles against its config\'s `sdk` axis, which outranks '
    'CODABLE_NATIVE_SDK and DART_SDK. Point the config at the SDK you intend '
    'to measure, delete .dart_tool/bench_press/build, and re-run.\n'
    'Refusing to generate a report.',
  );
  exit(1);
}

/// Collects human-readable descriptions of any disagreements between the SDKs
/// stamped in [jsonRoot]'s `environment` block, the caller-declared SDK paths
/// ([expectSdk], [expectStockSdk]), and any surviving `bench_press`
/// `.cache_key` build artifacts under [buildDir].
List<String> collectSdkMismatchProblems(
  dynamic jsonRoot, {
  String? expectSdk,
  String? expectStockSdk,
  Directory? buildDir,
  String? Function(String dartExe) probeVersion = _probeDartVersion,
}) {
  if (jsonRoot is! Map<String, dynamic>) return const [];
  final env = jsonRoot['environment'] as Map<String, dynamic>?;
  final reported = env?['dart_version'] as String?;

  final problems = <String>[];

  void checkDeclared(String? sdkPath, String? stamped, String label) {
    if (sdkPath == null || sdkPath.isEmpty) return;
    final version = probeVersion(_dartBinFor(sdkPath));
    if (version == null) {
      problems.add(
        '$label: could not run the declared SDK to determine its version: '
        '$sdkPath',
      );
      return;
    }
    if (stamped == null || stamped.isEmpty) {
      problems.add(
        '$label: results carry no version stamp to compare against '
        '$version (did patch_environment.dart run?)',
      );
      return;
    }
    if (!_matchesStampedVersion(stamped, version)) {
      problems.add(
        '$label:\n'
        '    declared by caller: $version ($sdkPath)\n'
        '    stamped in results: $stamped',
      );
    }
  }

  checkDeclared(expectSdk, reported, 'native SDK');
  checkDeclared(
    expectStockSdk,
    env?['stock_dart_version'] as String?,
    'stock SDK',
  );

  // Secondary signal: whatever bench_press last compiled against, if its build
  // cache survives. Absent after a clean, which is why it cannot be the only
  // check.
  if (reported != null && reported.isNotEmpty) {
    final effectiveBuildDir =
        buildDir ?? Directory(p.join('.dart_tool', 'bench_press', 'build'));
    if (effectiveBuildDir.existsSync()) {
      final measured = <String, String>{};
      for (final entity in effectiveBuildDir.listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.cache_key')) continue;
        for (final line in entity.readAsLinesSync()) {
          if (!line.startsWith('dartExe:')) continue;
          final dartExe = line.substring('dartExe:'.length).trim();
          if (dartExe.isEmpty || !File(dartExe).existsSync()) break;
          final version = probeVersion(dartExe);
          if (version != null) measured[dartExe] = version;
          break;
        }
      }
      for (final e in measured.entries) {
        if (!_matchesStampedVersion(reported, e.value)) {
          problems.add(
            'compiled artifact:\n'
            '    built against:      ${e.value} (${e.key})\n'
            '    stamped in results: $reported',
          );
        }
      }
    }
  }

  return problems;
}

bool _matchesStampedVersion(String stamped, String probed) =>
    stamped == probed || stamped.startsWith('$probed ');

/// Resolves [sdkPath] to a `dart` executable, accepting either an SDK root or
/// the executable itself.
String _dartBinFor(String sdkPath) {
  if (sdkPath.endsWith('${p.separator}dart') || sdkPath.endsWith('/dart')) {
    return sdkPath;
  }
  return p.join(sdkPath, 'bin', 'dart');
}

String? _probeDartVersion(String dartExe) {
  try {
    final result = Process.runSync(dartExe, ['--version']);
    if (result.exitCode != 0) return null;
    final text = '${result.stdout}\n${result.stderr}'.trim();
    final match = RegExp(
      r'^Dart SDK version:\s*(.+)$',
      multiLine: true,
    ).firstMatch(text);
    return match?.group(1)?.trim();
  } on ProcessException {
    return null;
  }
}
