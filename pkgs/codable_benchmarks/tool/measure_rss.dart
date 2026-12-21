// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:args/args.dart';
import 'package:codable_benchmarks/src/data/embedded_datasets.dart';
import 'package:path/path.dart' as p;

const List<String> _canonicalDatasets = [
  'coordinates',
  'canada',
  'citm_catalog',
  'small',
  'twitter',
];

const Set<String> _nonTrivialDatasets = {
  'coordinates',
  'canada',
  'citm_catalog',
  'twitter',
};

const List<String> _variants = ['json_serializable', 'codable'];

const double _bytesPerKiB = 1024.0;
const double _bytesPerMiB = 1024.0 * 1024.0;
const int _minNetBaselineBytes = 512 * 1024; // 0.50 MiB noise floor

typedef RssSample = ({int medianBytes, List<int> trialsBytes});
typedef ModeRssMap = Map<String, Map<String, RssSample>>;

ArgParser _buildParser() => ArgParser()
  ..addOption(
    'dataset',
    abbr: 'w',
    help:
        'Comma-separated subset of datasets to measure '
        '(coordinates, canada, citm_catalog, small, twitter).',
  )
  ..addOption(
    'mode',
    abbr: 'm',
    allowed: ['all', 'decode', 'encode'],
    defaultsTo: 'all',
    help: 'Workload mode(s) to measure.',
  )
  ..addOption(
    'iterations',
    abbr: 'n',
    defaultsTo: '5',
    help: 'Number of iterations per isolated AOT process.',
  )
  ..addOption(
    'trials',
    abbr: 't',
    defaultsTo: '5',
    help: 'Isolated OS process launches per (dataset, mode, variant) median.',
  )
  ..addOption(
    'output-markdown',
    abbr: 'o',
    help: 'Optional path to write the Markdown summary report.',
  )
  ..addOption(
    'output-json',
    help: 'Optional path to write raw JSON peak RSS measurements.',
  )
  ..addFlag(
    'require-clean',
    negatable: false,
    help: 'Exit non-zero if git working tree has uncommitted changes.',
  )
  ..addFlag('help', abbr: 'h', negatable: false, help: 'Print usage.');

Future<void> main(List<String> args) async {
  final parser = _buildParser();
  final results = parser.parse(args);
  if (results.flag('help')) {
    print('Usage: dart run tool/measure_rss.dart [options]');
    print(parser.usage);
    return;
  }

  final datasets = _parseDatasets(results.option('dataset'));
  final modes = _parseModes(results.option('mode')!);
  final iterations = _parsePositiveInt(
    results.option('iterations')!,
    'iterations',
  );
  final trials = _parsePositiveInt(results.option('trials')!, 'trials');

  final scriptFile = File(Platform.script.toFilePath());
  final pkgDir = p.normalize(scriptFile.parent.parent.path);
  final workspaceRoot = p.normalize(p.dirname(p.dirname(pkgDir)));
  final packageConfigPath = _resolvePackageConfig(pkgDir);
  final commitSha = _readGitSha(
    workspaceRoot,
    requireClean: results.flag('require-clean'),
  );
  final hostPlatform = _detectHostPlatform();
  final useUsrBinTime = Platform.isLinux && File('/usr/bin/time').existsSync();

  final tempDir = Directory.systemTemp.createTempSync('codable_rss_');
  try {
    final datasetFiles = _materializeDatasets(tempDir, datasets);
    final workerExe = await _compileWorker(tempDir, packageConfigPath);
    final run = await _runMeasurements(
      workerExe: workerExe,
      datasets: datasets,
      datasetFiles: datasetFiles,
      modes: modes,
      iterations: iterations,
      trials: trials,
      useUsrBinTime: useUsrBinTime,
    );

    final markdown = _renderMarkdown(
      baselines: run.baselines,
      measurements: run.modes,
      datasets: datasets,
      modes: modes,
      iterations: iterations,
      trials: trials,
      commitSha: commitSha,
      hostPlatform: hostPlatform,
      useUsrBinTime: useUsrBinTime,
    );
    stdout.write(markdown);
    _writeOptionalOutputs(
      results: results,
      markdown: markdown,
      run: run,
      datasets: datasets,
      modes: modes,
      iterations: iterations,
      trials: trials,
      commitSha: commitSha,
      hostPlatform: hostPlatform,
      useUsrBinTime: useUsrBinTime,
    );
  } finally {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  }
}

void _writeOptionalOutputs({
  required ArgResults results,
  required String markdown,
  required ({Map<String, RssSample> baselines, Map<String, ModeRssMap> modes})
  run,
  required List<String> datasets,
  required List<String> modes,
  required int iterations,
  required int trials,
  required String commitSha,
  required String hostPlatform,
  required bool useUsrBinTime,
}) {
  final mdOut = results.option('output-markdown');
  if (mdOut != null && mdOut.isNotEmpty) {
    File(mdOut).writeAsStringSync(markdown);
    stderr.writeln('💾 RSS Markdown report saved to $mdOut');
  }

  final jsonOut = results.option('output-json');
  if (jsonOut != null && jsonOut.isNotEmpty) {
    final payload = _buildJsonPayload(
      baselines: run.baselines,
      measurements: run.modes,
      datasets: datasets,
      modes: modes,
      iterations: iterations,
      trials: trials,
      commitSha: commitSha,
      hostPlatform: hostPlatform,
      useUsrBinTime: useUsrBinTime,
    );
    File(jsonOut).writeAsStringSync(
      '${const JsonEncoder.withIndent('  ').convert(payload)}\n',
    );
    stderr.writeln('💾 RSS JSON telemetry saved to $jsonOut');
  }
}

List<String> _parseDatasets(String? raw) {
  if (raw == null || raw.trim().isEmpty) return _canonicalDatasets;
  final requested = raw
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();
  for (final ds in requested) {
    if (!_canonicalDatasets.contains(ds)) {
      stderr.writeln(
        'Error: Unknown dataset "$ds". '
        'Supported: ${_canonicalDatasets.join(', ')}.',
      );
      exit(1);
    }
  }
  return requested;
}

List<String> _parseModes(String raw) => switch (raw) {
  'decode' => const ['decode'],
  'encode' => const ['encode'],
  _ => const ['decode', 'encode'],
};

int _parsePositiveInt(String raw, String name) {
  final value = int.tryParse(raw);
  if (value == null || value <= 0) {
    stderr.writeln('Error: --$name must be a positive integer (got "$raw").');
    exit(1);
  }
  return value;
}

String _resolvePackageConfig(String pkgDir) {
  final candidates = [
    p.join(pkgDir, '.dart_tool', 'package_config.json'),
    p.join(p.dirname(p.dirname(pkgDir)), '.dart_tool', 'package_config.json'),
  ];
  for (final candidate in candidates) {
    if (File(candidate).existsSync()) return candidate;
  }
  stderr.writeln(
    'Error: Could not find .dart_tool/package_config.json. '
    'Run `dart pub get` first.',
  );
  exit(1);
}

const Set<String> _generatedOutputBasenames = {
  'benchmark_results.json',
  'benchmark_results_unified.json',
  'streaming_benchmark_results.json',
  'streaming_benchmark_results_unified.json',
  'BENCHMARK_REPORT.md',
  'STREAMING_BENCHMARK_REPORT.md',
  'BINARY_SIZE_REPORT.md',
};

const String _benchmarkSummaryReadmePath = 'pkgs/codable_benchmarks/README.md';

bool _isGeneratedOutputLine(String porcelainLine) {
  if (porcelainLine.length < 4) return false;
  final rawPath = porcelainLine.substring(3).trim();
  final cleanPath = rawPath.contains(' -> ')
      ? rawPath.split(' -> ').last
      : rawPath;
  if (cleanPath == _benchmarkSummaryReadmePath) return true;
  return _generatedOutputBasenames.contains(cleanPath.split('/').last);
}

String _readGitSha(String workspaceRoot, {required bool requireClean}) {
  final rev = Process.runSync('git', [
    'rev-parse',
    '--short',
    'HEAD',
  ], workingDirectory: workspaceRoot);
  if (rev.exitCode != 0) return 'unknown';
  final sha = (rev.stdout as String).trim();
  final status = Process.runSync('git', [
    'status',
    '--porcelain',
  ], workingDirectory: workspaceRoot);
  final dirtyLines = status.exitCode == 0
      ? (status.stdout as String)
            .split('\n')
            .where((l) => l.trim().isNotEmpty && !_isGeneratedOutputLine(l))
            .toList()
      : const <String>[];
  final isDirty = dirtyLines.isNotEmpty;
  if (isDirty && requireClean) {
    stderr.writeln(
      'Error: --require-clean passed but working tree has uncommitted code '
      'changes:\n  ${dirtyLines.join('\n  ')}',
    );
    exit(1);
  }
  return isDirty ? '$sha-dirty' : sha;
}

/// Returns an unconditionally sanitized `<os>-<arch>` platform string (never
/// emits local machine hostnames).
String _detectHostPlatform() {
  final match = RegExp(r'on "([^"]+)"').firstMatch(Platform.version);
  if (match != null) {
    return match.group(1)!.replaceAll('_', '-');
  }
  return '${Platform.operatingSystem}-unknown';
}

String _datasetLabel(String ds) {
  final bytes = getDatasetBytes(ds).length;
  final sizeStr = bytes >= _bytesPerMiB
      ? '${(bytes / _bytesPerMiB).toStringAsFixed(2)} MiB'
      : '${(bytes / _bytesPerKiB).toStringAsFixed(1)} KiB';
  return switch (ds) {
    'coordinates' => '10k Coordinates ($sizeStr)',
    'small' => 'small.json ($sizeStr — VM floor check)',
    _ => '$ds.json ($sizeStr)',
  };
}

Map<String, String> _materializeDatasets(
  Directory tempDir,
  List<String> datasets,
) {
  final paths = <String, String>{};
  for (final ds in datasets) {
    final file = File(p.join(tempDir.path, '$ds.json'));
    file.writeAsBytesSync(getDatasetBytes(ds), flush: true);
    paths[ds] = file.path;
  }
  return paths;
}

Future<String> _compileWorker(
  Directory tempDir,
  String packageConfigPath,
) async {
  final workerDart = File(p.join(tempDir.path, 'rss_worker.dart'));
  workerDart.writeAsStringSync(_workerSource);
  final workerExe = p.join(
    tempDir.path,
    Platform.isWindows ? 'rss_worker.exe' : 'rss_worker',
  );

  stderr.writeln('🔨 Compiling isolated AOT RSS worker...');
  final compile = await Process.run(Platform.resolvedExecutable, [
    'compile',
    'exe',
    '--packages',
    packageConfigPath,
    workerDart.path,
    '-o',
    workerExe,
  ]);
  if (compile.exitCode != 0) {
    stderr.writeln('Error: Failed to compile AOT RSS worker:');
    stderr.writeln(compile.stdout);
    stderr.writeln(compile.stderr);
    exit(compile.exitCode);
  }
  return workerExe;
}

Future<({Map<String, RssSample> baselines, Map<String, ModeRssMap> modes})>
_runMeasurements({
  required String workerExe,
  required List<String> datasets,
  required Map<String, String> datasetFiles,
  required List<String> modes,
  required int iterations,
  required int trials,
  required bool useUsrBinTime,
}) async {
  final baselines = <String, RssSample>{};
  for (final ds in datasets) {
    baselines[ds] = await _measureTrials(
      workerExe: workerExe,
      mode: 'read_only',
      dataset: ds,
      variant: 'baseline',
      inputFile: datasetFiles[ds]!,
      iterations: 1,
      trials: trials,
      useUsrBinTime: useUsrBinTime,
    );
  }

  final out = <String, ModeRssMap>{};
  for (final mode in modes) {
    final modeMap = <String, Map<String, RssSample>>{};
    for (final ds in datasets) {
      final dsMap = <String, RssSample>{};
      for (final variant in _variants) {
        dsMap[variant] = await _measureTrials(
          workerExe: workerExe,
          mode: mode,
          dataset: ds,
          variant: variant,
          inputFile: datasetFiles[ds]!,
          iterations: iterations,
          trials: trials,
          useUsrBinTime: useUsrBinTime,
        );
      }
      modeMap[ds] = dsMap;
    }
    out[mode] = modeMap;
  }
  return (baselines: baselines, modes: out);
}

Future<RssSample> _measureTrials({
  required String workerExe,
  required String mode,
  required String dataset,
  required String variant,
  required String inputFile,
  required int iterations,
  required int trials,
  required bool useUsrBinTime,
}) async {
  final samples = <int>[];
  for (var t = 0; t < trials; t++) {
    final rssBytes = await _measureSingleProcess(
      workerExe: workerExe,
      mode: mode,
      dataset: dataset,
      variant: variant,
      inputFile: inputFile,
      iterations: iterations,
      useUsrBinTime: useUsrBinTime,
    );
    samples.add(rssBytes);
  }
  return (medianBytes: _medianInt(samples), trialsBytes: samples);
}

Future<int> _measureSingleProcess({
  required String workerExe,
  required String mode,
  required String dataset,
  required String variant,
  required String inputFile,
  required int iterations,
  required bool useUsrBinTime,
}) async {
  final workerArgs = [mode, dataset, variant, inputFile, '$iterations'];
  final ProcessResult proc;
  if (useUsrBinTime) {
    proc = await Process.run('/usr/bin/time', [
      '-f',
      '%M',
      workerExe,
      ...workerArgs,
    ]);
  } else {
    proc = await Process.run(workerExe, workerArgs);
  }
  if (proc.exitCode != 0) {
    stderr.writeln(
      'Error: RSS worker failed for ($mode, $dataset, $variant): '
      'exit ${proc.exitCode}\n${proc.stderr}',
    );
    exit(proc.exitCode);
  }

  if (useUsrBinTime) {
    final parsedKiB = _parseTrailingInt(proc.stderr.toString());
    if (parsedKiB != null) return parsedKiB * 1024;
  }
  final fallback = _parseWorkerMaxRss(proc.stdout.toString());
  if (fallback != null) return fallback;
  stderr.writeln(
    'Error: Could not parse peak RSS for ($mode, $dataset, $variant).',
  );
  exit(1);
}

int? _parseTrailingInt(String text) {
  final lines = text
      .split('\n')
      .map((l) => l.trim())
      .where((l) => l.isNotEmpty)
      .toList();
  if (lines.isEmpty) return null;
  return int.tryParse(lines.last);
}

int? _parseWorkerMaxRss(String stdoutText) {
  final match = RegExp(
    r'^RSS_BYTES=(\d+)$',
    multiLine: true,
  ).firstMatch(stdoutText);
  return match == null ? null : int.tryParse(match.group(1)!);
}

int _medianInt(List<int> values) {
  final sorted = [...values]..sort();
  final mid = sorted.length ~/ 2;
  if (sorted.length.isOdd) return sorted[mid];
  return (sorted[mid - 1] + sorted[mid]) ~/ 2;
}

String _renderMarkdown({
  required Map<String, RssSample> baselines,
  required Map<String, ModeRssMap> measurements,
  required List<String> datasets,
  required List<String> modes,
  required int iterations,
  required int trials,
  required String commitSha,
  required String hostPlatform,
  required bool useUsrBinTime,
}) {
  final collector = useUsrBinTime
      ? '/usr/bin/time -f %M (OS ru_maxrss)'
      : 'ProcessInfo.maxRss';
  final buf = StringBuffer()
    ..writeln('### 🧠 Peak RSS Memory Comparison (AOT Isolated Processes)\n')
    ..writeln('- **Dart SDK**: `${Platform.version}`')
    ..writeln('- **Commit**: `$commitSha`')
    ..writeln('- **Platform**: `$hostPlatform`')
    ..writeln(
      '- **Measurement**: `$collector` — median of `$trials` isolated AOT '
      'process launches × `$iterations` iterations each (`_sink = null` '
      'cleared between iterations to avoid 2× concurrent graph retention)',
    )
    ..writeln(
      '- **Entrypoints**: `JsonCodableDecoder.decodeBytes` / '
      '`JsonCodableEncoder.encodeBytes` (mock substrate) vs '
      '`dart:convert` + `json_serializable` (encode hydrates `json_serializable` '
      'models by mirroring `codable`-decoded objects with zero JSON DOM '
      'allocation and drops the raw input buffer before encoding)\n',
    );

  for (final mode in modes) {
    _writeModeRssTable(
      buf,
      mode: mode,
      datasets: datasets,
      baselines: baselines,
      modeMeasurements: measurements[mode]!,
    );
  }

  buf.writeln(
    '> **Reading this table**: Lower RSS is better (`Ratio < 1.00x` and '
    'negative delta mean `package:codable` uses less peak resident memory than '
    '`json_serializable`). `read_only` measures the empty Dart AOT VM + '
    'dataset file-load floor (~10–12 MiB); **Net RSS** subtracts `read_only` '
    'to isolate serialization heap overhead. The headline Geometric Mean '
    'aggregates the 4 non-trivial datasets (`coordinates`, `canada`, '
    '`citm_catalog`, `twitter`); `small.json` (~0.5 KiB) is retained as a '
    'static VM floor sanity check.\n',
  );
  return buf.toString();
}

void _writeModeRssTable(
  StringBuffer buf, {
  required String mode,
  required List<String> datasets,
  required Map<String, RssSample> baselines,
  required ModeRssMap modeMeasurements,
}) {
  final modeTitle = mode == 'decode'
      ? '📥 Decode Peak RSS'
      : '📤 Encode Peak RSS';
  buf
    ..writeln('#### $modeTitle\n')
    ..writeln(
      '| Workload / Dataset | `read_only` Floor | '
      'Before (`json_serializable`) | After (`package:codable`) | '
      'Total Delta | Total Ratio | Net Before | Net After | Net Ratio |',
    )
    ..writeln(
      '| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |',
    );

  final totalRatios = <double>[];
  final netRatios = <double>[];
  for (final ds in datasets) {
    final base = baselines[ds]!.medianBytes;
    final before = modeMeasurements[ds]!['json_serializable']!.medianBytes;
    final after = modeMeasurements[ds]!['codable']!.medianBytes;
    final row = _formatRssDatasetRow(ds, base, before, after);
    buf.writeln(row.line);
    if (_nonTrivialDatasets.contains(ds)) {
      if (row.totalRatio > 0) totalRatios.add(row.totalRatio);
      if (row.netRatio != null) netRatios.add(row.netRatio!);
    }
  }

  if (totalRatios.isNotEmpty) {
    buf.writeln(_formatRssGeoMeanRow(totalRatios, netRatios));
  }
  buf.writeln();
}

({String line, double totalRatio, double? netRatio}) _formatRssDatasetRow(
  String ds,
  int baseBytes,
  int beforeBytes,
  int afterBytes,
) {
  final baseMiB = baseBytes / _bytesPerMiB;
  final beforeMiB = beforeBytes / _bytesPerMiB;
  final afterMiB = afterBytes / _bytesPerMiB;
  final deltaMiB = afterMiB - beforeMiB;
  final totalRatio = beforeBytes > 0 ? afterBytes / beforeBytes : 0.0;
  final netBeforeBytes = max(0, beforeBytes - baseBytes);
  final netAfterBytes = max(0, afterBytes - baseBytes);
  final netBeforeMiB = netBeforeBytes / _bytesPerMiB;
  final netAfterMiB = netAfterBytes / _bytesPerMiB;
  final isNonTrivial =
      _nonTrivialDatasets.contains(ds) &&
      netBeforeBytes >= _minNetBaselineBytes;
  final netRatio = isNonTrivial ? netAfterBytes / netBeforeBytes : null;
  final sign = deltaMiB >= 0 ? '+' : '';
  final netRatioStr = netRatio == null
      ? '—'
      : '**${netRatio.toStringAsFixed(2)}x**';
  final line =
      '| **${_datasetLabel(ds)}** | ${baseMiB.toStringAsFixed(2)} MiB | '
      '${beforeMiB.toStringAsFixed(2)} MiB | '
      '**${afterMiB.toStringAsFixed(2)} MiB** | '
      '$sign${deltaMiB.toStringAsFixed(2)} MiB | '
      '**${totalRatio.toStringAsFixed(2)}x** | '
      '${netBeforeMiB.toStringAsFixed(2)} MiB | '
      '${netAfterMiB.toStringAsFixed(2)} MiB | '
      '$netRatioStr |';
  return (line: line, totalRatio: totalRatio, netRatio: netRatio);
}

String _formatRssGeoMeanRow(List<double> totalRatios, List<double> netRatios) {
  final geoTotal = _geomean(totalRatios);
  final geoTotalPct = (geoTotal - 1.0) * 100.0;
  final totalSign = geoTotalPct >= 0 ? '+' : '';
  final netCell = netRatios.isEmpty
      ? '—'
      : '**${_geomean(netRatios).toStringAsFixed(2)}x**';
  return '| **Geometric Mean (${totalRatios.length} non-trivial)** | — | — | '
      '— | $totalSign${geoTotalPct.toStringAsFixed(1)}% | '
      '**${geoTotal.toStringAsFixed(2)}x** | — | — | $netCell |';
}

double _geomean(List<double> values) {
  final product = values.fold(1.0, (acc, v) => acc * v);
  return pow(product, 1.0 / values.length).toDouble();
}

Map<String, Object?> _buildJsonPayload({
  required Map<String, RssSample> baselines,
  required Map<String, ModeRssMap> measurements,
  required List<String> datasets,
  required List<String> modes,
  required int iterations,
  required int trials,
  required String commitSha,
  required String hostPlatform,
  required bool useUsrBinTime,
}) => {
  'timestamp': DateTime.now().toUtc().toIso8601String(),
  'environment': {
    'dart_version': Platform.version,
    'commit': commitSha,
    'os': Platform.operatingSystem,
    'host': hostPlatform,
    'collector': useUsrBinTime ? '/usr/bin/time -f %M' : 'ProcessInfo.maxRss',
  },
  'iterations': iterations,
  'trials': trials,
  'read_only_baselines': {
    for (final ds in datasets)
      ds: {
        'median_bytes': baselines[ds]!.medianBytes,
        'trials_bytes': baselines[ds]!.trialsBytes,
      },
  },
  'results': {
    for (final mode in modes)
      mode: {
        for (final ds in datasets)
          ds: {
            for (final variant in _variants)
              variant: {
                'median_bytes': measurements[mode]![ds]![variant]!.medianBytes,
                'net_median_bytes': max(
                  0,
                  measurements[mode]![ds]![variant]!.medianBytes -
                      baselines[ds]!.medianBytes,
                ),
                'trials_bytes': measurements[mode]![ds]![variant]!.trialsBytes,
              },
          },
      },
  },
};

const String _workerSource = r'''
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:codable/codable.dart';
import 'package:codable/codable_json.dart';
import 'package:codable_benchmarks/src/models/codable/canada.dart'
    as codable_canada;
import 'package:codable_benchmarks/src/models/codable/citm_catalog.dart'
    as codable_citm;
import 'package:codable_benchmarks/src/models/codable/coordinate.dart'
    as codable_coord;
import 'package:codable_benchmarks/src/models/codable/small.dart'
    as codable_small;
import 'package:codable_benchmarks/src/models/codable/twitter.dart'
    as codable_twitter;
import 'package:codable_benchmarks/src/models/json_serializable/canada.dart'
    as js_canada;
import 'package:codable_benchmarks/src/models/json_serializable/citm_catalog.dart'
    as js_citm;
import 'package:codable_benchmarks/src/models/json_serializable/coordinate.dart'
    as js_coord;
import 'package:codable_benchmarks/src/models/json_serializable/small.dart'
    as js_small;
import 'package:codable_benchmarks/src/models/json_serializable/twitter.dart'
    as js_twitter;

final _utf8JsonDecoder = utf8.decoder.fuse(json.decoder);
final _utf8JsonEncoder = json.encoder.fuse(utf8.encoder);

final _coordinatesListEncodable =
    Encodable<List<codable_coord.Coordinate>>.fromFunction((list, encoder) {
      final unkeyed = encoder.unkeyed();
      for (final model in list) {
        unkeyed.encodeElement(model, const codable_coord.CoordinateCodable());
      }
    });

Object? _sink;

void main(List<String> args) {
  final mode = args[0];
  final dataset = args[1];
  final variant = args[2];
  final inputPath = args[3];
  final iterations = int.parse(args[4]);

  switch (mode) {
    case 'read_only':
      _runReadOnly(inputPath);
    case 'decode':
      _runDecode(dataset, variant, inputPath, iterations);
    case 'encode':
      _runEncode(dataset, variant, inputPath, iterations);
    default:
      throw ArgumentError.value(mode, 'mode');
  }

  stdout.writeln('SINK_HASH=${_sink.hashCode}');
  stdout.writeln('RSS_BYTES=${ProcessInfo.maxRss}');
}

void _runReadOnly(String inputPath) {
  final bytes = File(inputPath).readAsBytesSync();
  _sink = bytes.length;
}

Object _decodeJs(String dataset, Uint8List bytes) {
  final dynamic jsonAst = _utf8JsonDecoder.convert(bytes);
  return switch (dataset) {
    'coordinates' => (jsonAst as List<dynamic>)
        .map((e) => js_coord.Coordinate.fromJson(e as Map<String, dynamic>))
        .toList(),
    'canada' => js_canada.CanadaFeatureCollection.fromJson(
      jsonAst as Map<String, dynamic>,
    ),
    'citm_catalog' => js_citm.CitmCatalog.fromJson(
      jsonAst as Map<String, dynamic>,
    ),
    'small' => js_small.SmallDocument.fromJson(jsonAst as Map<String, dynamic>),
    'twitter' => js_twitter.TwitterResponse.fromJson(
      jsonAst as Map<String, dynamic>,
    ),
    _ => throw ArgumentError.value(dataset, 'dataset'),
  };
}

Object _decodeCodable(String dataset, Uint8List bytes) => switch (dataset) {
  'coordinates' => JsonCodableDecoder.decodeBytes(
    bytes,
    const codable_coord.CoordinateCodable().list,
  ),
  'canada' => JsonCodableDecoder.decodeBytes(
    bytes,
    const codable_canada.CanadaFeatureCollectionCodable(),
  ),
  'citm_catalog' => JsonCodableDecoder.decodeBytes(
    bytes,
    const codable_citm.CitmCatalogCodable(),
  ),
  'small' => JsonCodableDecoder.decodeBytes(
    bytes,
    const codable_small.SmallDocumentCodable(),
  ),
  'twitter' => JsonCodableDecoder.decodeBytes(
    bytes,
    const codable_twitter.TwitterResponseCodable(),
  ),
  _ => throw ArgumentError.value(dataset, 'dataset'),
};

void _runDecode(String dataset, String variant, String inputPath, int iters) {
  final bytes = File(inputPath).readAsBytesSync();
  for (var i = 0; i < iters; i++) {
    _sink = null;
    _sink = variant == 'codable'
        ? _decodeCodable(dataset, bytes)
        : _decodeJs(dataset, bytes);
  }
}

/// Hydrates the encode target model inside its own stack frame so the raw input
/// [Uint8List] is released before encoding starts. For `json_serializable`,
/// mirrors the `codable`-decoded graph directly (zero `dart:convert` JSON DOM
/// allocation) so decode pollution never inflates encode Peak RSS.
@pragma('vm:never-inline')
Object _hydrateEncodeModel(String dataset, String variant, String inputPath) {
  final bytes = File(inputPath).readAsBytesSync();
  final codableModel = _decodeCodable(dataset, bytes);
  if (variant == 'codable') return codableModel;
  return _mirrorToJsModel(dataset, codableModel);
}

Object _mirrorToJsModel(String dataset, Object model) => switch (dataset) {
  'coordinates' => (model as List<codable_coord.Coordinate>)
      .map(
        (c) => js_coord.Coordinate(
          latitude: c.latitude,
          longitude: c.longitude,
        ),
      )
      .toList(),
  'canada' => _mirrorCanada(model as codable_canada.CanadaFeatureCollection),
  'citm_catalog' => _mirrorCitm(model as codable_citm.CitmCatalog),
  'small' => _mirrorSmall(model as codable_small.SmallDocument),
  'twitter' => _mirrorTwitter(model as codable_twitter.TwitterResponse),
  _ => throw ArgumentError.value(dataset, 'dataset'),
};

js_canada.CanadaFeatureCollection _mirrorCanada(
  codable_canada.CanadaFeatureCollection src,
) => js_canada.CanadaFeatureCollection(
  type: src.type,
  features: [
    for (final f in src.features)
      js_canada.CanadaFeature(
        type: f.type,
        properties: js_canada.CanadaProperties(name: f.properties.name),
        geometry: js_canada.CanadaGeometry(
          type: f.geometry.type,
          coordinates: f.geometry.coordinates,
        ),
      ),
  ],
);

js_small.SmallDocument _mirrorSmall(codable_small.SmallDocument src) =>
    js_small.SmallDocument(
      id: src.id,
      uuid: src.uuid,
      name: src.name,
      email: src.email,
      isActive: src.isActive,
      balance: src.balance,
      age: src.age,
      roles: src.roles,
      metadata: js_small.SmallMetadata(
        loginCount: src.metadata.loginCount,
        lastLogin: src.metadata.lastLogin,
        location: js_small.SmallLocation(
          latitude: src.metadata.location.latitude,
          longitude: src.metadata.location.longitude,
          city: src.metadata.location.city,
          country: src.metadata.location.country,
        ),
      ),
      tags: src.tags,
    );

js_citm.CitmCatalog _mirrorCitm(codable_citm.CitmCatalog src) =>
    js_citm.CitmCatalog(
      areaNames: src.areaNames,
      audienceSubCategoryNames: src.audienceSubCategoryNames,
      blockNames: src.blockNames,
      events: {
        for (final e in src.events.entries)
          e.key: js_citm.CitmEvent(
            description: e.value.description,
            id: e.value.id,
            logo: e.value.logo,
            name: e.value.name,
            subTopicIds: e.value.subTopicIds,
            subjectCode: e.value.subjectCode,
            subtitle: e.value.subtitle,
            topicIds: e.value.topicIds,
          ),
      },
      performances: [
        for (final perf in src.performances)
          js_citm.CitmPerformance(
            eventId: perf.eventId,
            id: perf.id,
            logo: perf.logo,
            name: perf.name,
            prices: [
              for (final pr in perf.prices)
                js_citm.CitmPrice(
                  amount: pr.amount,
                  audienceSubCategoryId: pr.audienceSubCategoryId,
                  seatCategoryId: pr.seatCategoryId,
                ),
            ],
            seatCategories: [
              for (final sc in perf.seatCategories)
                js_citm.CitmSeatCategory(
                  areas: [
                    for (final a in sc.areas)
                      js_citm.CitmArea(
                        areaId: a.areaId,
                        blockIds: a.blockIds,
                      ),
                  ],
                  seatCategoryId: sc.seatCategoryId,
                ),
            ],
            start: perf.start,
            venueCode: perf.venueCode,
          ),
      ],
      seatCategoryNames: src.seatCategoryNames,
      subTopicNames: src.subTopicNames,
      subjectNames: src.subjectNames,
      topicNames: src.topicNames,
      topicSynced: src.topicSynced,
      venueNames: src.venueNames,
    );

js_twitter.TwitterResponse _mirrorTwitter(
  codable_twitter.TwitterResponse src,
) => js_twitter.TwitterResponse(
  statuses: [for (final s in src.statuses) _mirrorTwitterStatus(s)],
  searchMetadata: js_twitter.TwitterSearchMetadata(
    completedIn: src.searchMetadata.completedIn,
    maxId: src.searchMetadata.maxId,
    maxIdStr: src.searchMetadata.maxIdStr,
    nextResults: src.searchMetadata.nextResults,
    query: src.searchMetadata.query,
    refreshUrl: src.searchMetadata.refreshUrl,
    count: src.searchMetadata.count,
    sinceId: src.searchMetadata.sinceId,
    sinceIdStr: src.searchMetadata.sinceIdStr,
  ),
);

js_twitter.TwitterStatus _mirrorTwitterStatus(
  codable_twitter.TwitterStatus s,
) => js_twitter.TwitterStatus(
  metadata: s.metadata == null
      ? null
      : js_twitter.TwitterMetadata(
          resultType: s.metadata!.resultType,
          isoLanguageCode: s.metadata!.isoLanguageCode,
        ),
  createdAt: s.createdAt,
  id: s.id,
  idStr: s.idStr,
  text: s.text,
  source: s.source,
  truncated: s.truncated,
  inReplyToStatusId: s.inReplyToStatusId,
  inReplyToStatusIdStr: s.inReplyToStatusIdStr,
  inReplyToUserId: s.inReplyToUserId,
  inReplyToUserIdStr: s.inReplyToUserIdStr,
  inReplyToScreenName: s.inReplyToScreenName,
  user: s.user == null ? null : _mirrorTwitterUser(s.user!),
  retweetCount: s.retweetCount,
  favoriteCount: s.favoriteCount,
  entities: s.entities == null
      ? null
      : js_twitter.TwitterEntities(
          urls: [for (final u in s.entities!.urls) _mirrorTwitterUrl(u)],
          userMentions: [
            for (final m in s.entities!.userMentions)
              js_twitter.TwitterUserMention(
                screenName: m.screenName,
                name: m.name,
                id: m.id,
                idStr: m.idStr,
                indices: m.indices,
              ),
          ],
        ),
  favorited: s.favorited,
  retweeted: s.retweeted,
  possiblySensitive: s.possiblySensitive,
  lang: s.lang,
  retweetedStatus: s.retweetedStatus == null
      ? null
      : _mirrorTwitterStatus(s.retweetedStatus!),
);

js_twitter.TwitterUrl _mirrorTwitterUrl(codable_twitter.TwitterUrl u) =>
    js_twitter.TwitterUrl(
      url: u.url,
      expandedUrl: u.expandedUrl,
      displayUrl: u.displayUrl,
      indices: u.indices,
    );

js_twitter.TwitterUser _mirrorTwitterUser(codable_twitter.TwitterUser u) =>
    js_twitter.TwitterUser(
      id: u.id,
      idStr: u.idStr,
      name: u.name,
      screenName: u.screenName,
      location: u.location,
      description: u.description,
      url: u.url,
      entities: u.entities == null
          ? null
          : js_twitter.TwitterUserEntities(
              url: u.entities!.url == null
                  ? null
                  : js_twitter.TwitterEntitiesUrls(
                      urls: [
                        for (final e in u.entities!.url!.urls)
                          _mirrorTwitterUrl(e),
                      ],
                    ),
              description: u.entities!.description == null
                  ? null
                  : js_twitter.TwitterEntitiesUrls(
                      urls: [
                        for (final e in u.entities!.description!.urls)
                          _mirrorTwitterUrl(e),
                      ],
                    ),
            ),
      protected: u.protected,
      followersCount: u.followersCount,
      friendsCount: u.friendsCount,
      listedCount: u.listedCount,
      createdAt: u.createdAt,
      favouritesCount: u.favouritesCount,
      utcOffset: u.utcOffset,
      timeZone: u.timeZone,
      geoEnabled: u.geoEnabled,
      verified: u.verified,
      statusesCount: u.statusesCount,
      lang: u.lang,
      contributorsEnabled: u.contributorsEnabled,
      isTranslator: u.isTranslator,
      isTranslationEnabled: u.isTranslationEnabled,
      profileBackgroundColor: u.profileBackgroundColor,
      profileBackgroundImageUrl: u.profileBackgroundImageUrl,
      profileBackgroundImageUrlHttps: u.profileBackgroundImageUrlHttps,
      profileBackgroundTile: u.profileBackgroundTile,
      profileImageUrl: u.profileImageUrl,
      profileImageUrlHttps: u.profileImageUrlHttps,
      profileBannerUrl: u.profileBannerUrl,
      profileLinkColor: u.profileLinkColor,
      profileSidebarBorderColor: u.profileSidebarBorderColor,
      profileSidebarFillColor: u.profileSidebarFillColor,
      profileTextColor: u.profileTextColor,
      profileUseBackgroundImage: u.profileUseBackgroundImage,
      defaultProfile: u.defaultProfile,
      defaultProfileImage: u.defaultProfileImage,
      following: u.following,
      followRequestSent: u.followRequestSent,
      notifications: u.notifications,
    );

List<int> _encodeJs(String dataset, Object model) => switch (dataset) {
  'coordinates' => _utf8JsonEncoder.convert(
    model as List<js_coord.Coordinate>,
  ),
  'canada' => _utf8JsonEncoder.convert(
    (model as js_canada.CanadaFeatureCollection).toJson(),
  ),
  'citm_catalog' => _utf8JsonEncoder.convert(
    (model as js_citm.CitmCatalog).toJson(),
  ),
  'small' => _utf8JsonEncoder.convert(
    (model as js_small.SmallDocument).toJson(),
  ),
  'twitter' => _utf8JsonEncoder.convert(
    (model as js_twitter.TwitterResponse).toJson(),
  ),
  _ => throw ArgumentError.value(dataset, 'dataset'),
};

Uint8List _encodeCodable(String dataset, Object model) => switch (dataset) {
  'coordinates' => JsonCodableEncoder.encodeBytes(
    model as List<codable_coord.Coordinate>,
    _coordinatesListEncodable,
  ),
  'canada' => JsonCodableEncoder.encodeBytes(
    model as codable_canada.CanadaFeatureCollection,
    const codable_canada.CanadaFeatureCollectionCodable(),
  ),
  'citm_catalog' => JsonCodableEncoder.encodeBytes(
    model as codable_citm.CitmCatalog,
    const codable_citm.CitmCatalogCodable(),
  ),
  'small' => JsonCodableEncoder.encodeBytes(
    model as codable_small.SmallDocument,
    const codable_small.SmallDocumentCodable(),
  ),
  'twitter' => JsonCodableEncoder.encodeBytes(
    model as codable_twitter.TwitterResponse,
    const codable_twitter.TwitterResponseCodable(),
  ),
  _ => throw ArgumentError.value(dataset, 'dataset'),
};

void _runEncode(String dataset, String variant, String inputPath, int iters) {
  final model = _hydrateEncodeModel(dataset, variant, inputPath);
  for (var i = 0; i < iters; i++) {
    _sink = null;
    _sink = variant == 'codable'
        ? _encodeCodable(dataset, model)
        : _encodeJs(dataset, model);
  }
}
''';
