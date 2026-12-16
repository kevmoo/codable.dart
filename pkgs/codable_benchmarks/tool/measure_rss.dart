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

const Map<String, String> _datasetLabels = {
  'coordinates': '10k Coordinates (0.39 MB)',
  'canada': 'canada.json (2.25 MB)',
  'citm_catalog': 'citm_catalog.json (1.73 MB)',
  'small': 'small.json (0.55 KB)',
  'twitter': 'twitter.json (0.62 MB)',
};

const List<String> _variants = ['json_serializable', 'codable'];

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
    defaultsTo: '10',
    help: 'Number of iterations per isolated AOT process.',
  )
  ..addOption(
    'trials',
    abbr: 't',
    defaultsTo: '3',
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
  final pkgDir = scriptFile.parent.parent.path;
  final packageConfigPath = _resolvePackageConfig(pkgDir);
  final useUsrBinTime = Platform.isLinux && File('/usr/bin/time').existsSync();

  final tempDir = Directory.systemTemp.createTempSync('codable_rss_');
  try {
    final datasetFiles = _materializeDatasets(tempDir, datasets);
    final workerExe = await _compileWorker(tempDir, packageConfigPath);
    final measurements = await _runMeasurements(
      workerExe: workerExe,
      datasets: datasets,
      datasetFiles: datasetFiles,
      modes: modes,
      iterations: iterations,
      trials: trials,
      useUsrBinTime: useUsrBinTime,
    );

    final markdown = _renderMarkdown(
      measurements: measurements,
      datasets: datasets,
      modes: modes,
      iterations: iterations,
      trials: trials,
      useUsrBinTime: useUsrBinTime,
    );
    stdout.write(markdown);

    final mdOut = results.option('output-markdown');
    if (mdOut != null && mdOut.isNotEmpty) {
      File(mdOut).writeAsStringSync(markdown);
      stderr.writeln('💾 RSS Markdown report saved to $mdOut');
    }

    final jsonOut = results.option('output-json');
    if (jsonOut != null && jsonOut.isNotEmpty) {
      final payload = _buildJsonPayload(
        measurements: measurements,
        datasets: datasets,
        modes: modes,
        iterations: iterations,
        trials: trials,
        useUsrBinTime: useUsrBinTime,
      );
      File(jsonOut).writeAsStringSync(
        '${const JsonEncoder.withIndent('  ').convert(payload)}\n',
      );
      stderr.writeln('💾 RSS JSON telemetry saved to $jsonOut');
    }
  } finally {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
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

Future<
  Map<
    String,
    Map<String, Map<String, ({int medianBytes, List<int> trialsBytes})>>
  >
>
_runMeasurements({
  required String workerExe,
  required List<String> datasets,
  required Map<String, String> datasetFiles,
  required List<String> modes,
  required int iterations,
  required int trials,
  required bool useUsrBinTime,
}) async {
  final out =
      <
        String,
        Map<String, Map<String, ({int medianBytes, List<int> trialsBytes})>>
      >{};
  for (final mode in modes) {
    final modeMap =
        <String, Map<String, ({int medianBytes, List<int> trialsBytes})>>{};
    for (final ds in datasets) {
      final dsMap = <String, ({int medianBytes, List<int> trialsBytes})>{};
      for (final variant in _variants) {
        final samples = <int>[];
        for (var t = 0; t < trials; t++) {
          final rssBytes = await _measureSingleProcess(
            workerExe: workerExe,
            mode: mode,
            dataset: ds,
            variant: variant,
            inputFile: datasetFiles[ds]!,
            iterations: iterations,
            useUsrBinTime: useUsrBinTime,
          );
          samples.add(rssBytes);
        }
        dsMap[variant] = (
          medianBytes: _medianInt(samples),
          trialsBytes: samples,
        );
      }
      modeMap[ds] = dsMap;
    }
    out[mode] = modeMap;
  }
  return out;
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
  required Map<
    String,
    Map<String, Map<String, ({int medianBytes, List<int> trialsBytes})>>
  >
  measurements,
  required List<String> datasets,
  required List<String> modes,
  required int iterations,
  required int trials,
  required bool useUsrBinTime,
}) {
  final collector = useUsrBinTime
      ? '/usr/bin/time -f %M (OS ru_maxrss)'
      : 'ProcessInfo.maxRss';
  final buf = StringBuffer()
    ..writeln('### 🧠 Peak RSS Memory Comparison (AOT Isolated Processes)\n')
    ..writeln('- **Dart SDK**: `${Platform.version}`')
    ..writeln(
      '- **Measurement**: `$collector` — median of `$trials` isolated AOT '
      'process launches × `$iterations` iterations each',
    )
    ..writeln(
      '- **Entrypoints**: `JsonCodableDecoder.decodeBytes` / '
      '`JsonCodableEncoder.encodeBytes` (mock substrate) vs '
      '`dart:convert` + `json_serializable`\n',
    );

  for (final mode in modes) {
    _writeModeRssTable(
      buf,
      mode: mode,
      datasets: datasets,
      modeMeasurements: measurements[mode]!,
    );
  }

  buf.writeln(
    '> **Reading this table**: Lower RSS is better (`RSS Ratio < 1.00x` and '
    'negative delta mean `package:codable` uses less peak resident memory than '
    '`json_serializable`). Encode peak RSS captures the full process '
    'high-water mark, including one-time model hydration via each library\'s '
    'decoder followed by `$iterations` encode iterations.\n',
  );
  return buf.toString();
}

void _writeModeRssTable(
  StringBuffer buf, {
  required String mode,
  required List<String> datasets,
  required Map<String, Map<String, ({int medianBytes, List<int> trialsBytes})>>
  modeMeasurements,
}) {
  final modeTitle = mode == 'decode'
      ? '📥 Decode Peak RSS'
      : '📤 Encode Peak RSS';
  buf
    ..writeln('#### $modeTitle\n')
    ..writeln(
      '| Workload / Dataset | Pre-Change (`json_serializable`) | '
      'Post-Change (`package:codable`) | Absolute Delta | Delta (%) | '
      'RSS Ratio |',
    )
    ..writeln('| :--- | :---: | :---: | :---: | :---: | :---: |');

  final ratios = <double>[];
  for (final ds in datasets) {
    final before = modeMeasurements[ds]!['json_serializable']!.medianBytes;
    final after = modeMeasurements[ds]!['codable']!.medianBytes;
    final (:line, :ratio) = _formatRssDatasetRow(ds, before, after);
    buf.writeln(line);
    if (ratio > 0) ratios.add(ratio);
  }

  if (ratios.isNotEmpty) {
    buf.writeln(_formatRssGeoMeanRow(ratios));
  }
  buf.writeln();
}

({String line, double ratio}) _formatRssDatasetRow(
  String ds,
  int beforeBytes,
  int afterBytes,
) {
  final beforeMiB = beforeBytes / (1024 * 1024);
  final afterMiB = afterBytes / (1024 * 1024);
  final deltaMiB = afterMiB - beforeMiB;
  final deltaPct = beforeBytes > 0
      ? (afterBytes - beforeBytes) / beforeBytes * 100.0
      : 0.0;
  final ratio = beforeBytes > 0 ? afterBytes / beforeBytes : 0.0;
  final sign = deltaMiB >= 0 ? '+' : '';
  final pctSign = deltaPct >= 0 ? '+' : '';
  final line =
      '| **${_datasetLabels[ds]}** | ${beforeMiB.toStringAsFixed(2)} MiB | '
      '**${afterMiB.toStringAsFixed(2)} MiB** | '
      '$sign${deltaMiB.toStringAsFixed(2)} MiB | '
      '$pctSign${deltaPct.toStringAsFixed(1)}% | '
      '**${ratio.toStringAsFixed(2)}x** |';
  return (line: line, ratio: ratio);
}

String _formatRssGeoMeanRow(List<double> ratios) {
  final geoRatio = _geomean(ratios);
  final geoDeltaPct = (geoRatio - 1.0) * 100.0;
  final pctSign = geoDeltaPct >= 0 ? '+' : '';
  return '| **Geometric Mean** | — | — | — | '
      '$pctSign${geoDeltaPct.toStringAsFixed(1)}% | '
      '**${geoRatio.toStringAsFixed(2)}x** |';
}

double _geomean(List<double> values) {
  final product = values.fold(1.0, (acc, v) => acc * v);
  return pow(product, 1.0 / values.length).toDouble();
}

String _sanitizeHost(String hostname) {
  final trimmed = hostname.trim();
  return trimmed.isEmpty || trimmed.contains('.')
      ? Platform.operatingSystem
      : trimmed;
}

Map<String, Object?> _buildJsonPayload({
  required Map<
    String,
    Map<String, Map<String, ({int medianBytes, List<int> trialsBytes})>>
  >
  measurements,
  required List<String> datasets,
  required List<String> modes,
  required int iterations,
  required int trials,
  required bool useUsrBinTime,
}) => {
  'timestamp': DateTime.now().toUtc().toIso8601String(),
  'environment': {
    'dart_version': Platform.version,
    'os': Platform.operatingSystem,
    'host': _sanitizeHost(Platform.localHostname),
    'collector': useUsrBinTime ? '/usr/bin/time -f %M' : 'ProcessInfo.maxRss',
  },
  'iterations': iterations,
  'trials': trials,
  'results': {
    for (final mode in modes)
      mode: {
        for (final ds in datasets)
          ds: {
            for (final variant in _variants)
              variant: {
                'median_bytes': measurements[mode]![ds]![variant]!.medianBytes,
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
  final bytes = File(args[3]).readAsBytesSync();
  final iterations = int.parse(args[4]);

  if (mode == 'decode') {
    _runDecode(dataset, variant, bytes, iterations);
  } else if (mode == 'encode') {
    _runEncode(dataset, variant, bytes, iterations);
  } else {
    throw ArgumentError.value(mode, 'mode');
  }

  stdout.writeln('SINK_HASH=${_sink.hashCode}');
  stdout.writeln('RSS_BYTES=${ProcessInfo.maxRss}');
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

void _runDecode(String dataset, String variant, Uint8List bytes, int iters) {
  for (var i = 0; i < iters; i++) {
    _sink = variant == 'codable'
        ? _decodeCodable(dataset, bytes)
        : _decodeJs(dataset, bytes);
  }
}

List<int> _encodeJs(String dataset, Object model) => switch (dataset) {
  'coordinates' => _utf8JsonEncoder.convert(
    (model as List<js_coord.Coordinate>).map((e) => e.toJson()).toList(),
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

void _runEncode(String dataset, String variant, Uint8List bytes, int iters) {
  final model = variant == 'codable'
      ? _decodeCodable(dataset, bytes)
      : _decodeJs(dataset, bytes);
  for (var i = 0; i < iters; i++) {
    _sink = variant == 'codable'
        ? _encodeCodable(dataset, model)
        : _encodeJs(dataset, model);
  }
}
''';
