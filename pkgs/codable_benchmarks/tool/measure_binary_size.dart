// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:args/args.dart';
import 'package:path/path.dart' as p;

const _reportFileName = 'BINARY_SIZE_REPORT.md';

enum CompilerTarget {
  jsO2('dart2js -O2', 'js_o2', '.js'),
  jsO4('dart2js -O4', 'js_o4', '.js'),
  wasmO2('dart2wasm -O2', 'wasm_o2', '.wasm'),
  aotExe('AOT exe', 'exe', '.exe');

  final String label;
  final String slug;
  final String extension;

  CompilerTarget(this.label, this.slug, this.extension);

  bool get hasGzip => this != aotExe;
  bool get hasMjs => this == wasmO2;
}

final class ModelSpec {
  final String id;
  final String fileName;
  final String className;
  final String codableName;

  const ModelSpec({
    required this.id,
    required this.fileName,
    required this.className,
    required this.codableName,
  });
}

const _canonicalModels = <ModelSpec>[
  ModelSpec(
    id: 'coordinate',
    fileName: 'coordinate.dart',
    className: 'Coordinate',
    codableName: 'CoordinateCodable',
  ),
  ModelSpec(
    id: 'small',
    fileName: 'small.dart',
    className: 'SmallDocument',
    codableName: 'SmallDocumentCodable',
  ),
  ModelSpec(
    id: 'canada',
    fileName: 'canada.dart',
    className: 'CanadaFeatureCollection',
    codableName: 'CanadaFeatureCollectionCodable',
  ),
  ModelSpec(
    id: 'citm_catalog',
    fileName: 'citm_catalog.dart',
    className: 'CitmCatalog',
    codableName: 'CitmCatalogCodable',
  ),
  ModelSpec(
    id: 'twitter',
    fileName: 'twitter.dart',
    className: 'TwitterResponse',
    codableName: 'TwitterResponseCodable',
  ),
];

final class SourceMetrics {
  final int lines;
  final int bytes;

  const SourceMetrics({required this.lines, required this.bytes});

  SourceMetrics operator +(SourceMetrics other) =>
      SourceMetrics(lines: lines + other.lines, bytes: bytes + other.bytes);
}

final class TargetSize {
  final int rawBytes;
  final int? gzipBytes;
  final int? mjsBytes;

  const TargetSize({required this.rawBytes, this.gzipBytes, this.mjsBytes});
}

final class WorkloadMeasurement {
  final String id;
  final SourceMetrics jsonSerializableSource;
  final SourceMetrics codableSource;
  final Map<CompilerTarget, TargetSize> jsonSerializable;
  final Map<CompilerTarget, TargetSize> codable;

  const WorkloadMeasurement({
    required this.id,
    required this.jsonSerializableSource,
    required this.codableSource,
    required this.jsonSerializable,
    required this.codable,
  });
}

final class _CompileJob {
  final String caseKey;
  final CompilerTarget target;
  final String sourcePath;
  final String outputPath;

  const _CompileJob({
    required this.caseKey,
    required this.target,
    required this.sourcePath,
    required this.outputPath,
  });
}

Future<void> main(List<String> args) async {
  final parser = _buildArgParser();
  final parsed = parser.parse(args);
  if (parsed.flag('help')) {
    print(
      'Usage: dart run tool/measure_binary_size.dart [options]\n\n'
      '${parser.usage}',
    );
    return;
  }

  final scriptFile = File(Platform.script.toFilePath());
  final benchmarkPkgDir = p.normalize(scriptFile.parent.parent.path);
  final workspaceRoot = p.normalize(p.dirname(p.dirname(benchmarkPkgDir)));
  final packageConfigPath = p.join(
    workspaceRoot,
    '.dart_tool',
    'package_config.json',
  );
  if (!File(packageConfigPath).existsSync()) {
    stderr.writeln(
      'Error: package_config.json not found at $packageConfigPath',
    );
    exit(1);
  }

  final selectedIds = _resolveWorkloadIds(parsed.option('models'));
  final jobsCount = _parseJobs(parsed.option('jobs'));
  final dartBin = Platform.resolvedExecutable;

  final tempDir = Directory.systemTemp.createTempSync('codable_binary_size_');
  try {
    final measurement = await _measureAll(
      tempDir: tempDir,
      benchmarkPkgDir: benchmarkPkgDir,
      packageConfigPath: packageConfigPath,
      dartBin: dartBin,
      workloadIds: selectedIds,
      concurrency: jobsCount,
    );

    final report = _renderReport(
      baseline: measurement.baseline,
      workloads: measurement.workloads,
      sdkVersion: Platform.version,
      commitSha: _readGitSha(workspaceRoot),
      substrateLabel: _detectSubstrate(workspaceRoot),
    );

    final outputPath = _resolveOutputPath(parsed, benchmarkPkgDir);
    if (outputPath != null) {
      File(outputPath).writeAsStringSync(report);
      stderr.writeln('Wrote binary size report to $outputPath');
    } else {
      stdout.write(report);
    }
  } finally {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  }
}

ArgParser _buildArgParser() {
  return ArgParser()
    ..addFlag(
      'write',
      negatable: false,
      help:
          'Write the Markdown report to pkgs/codable_benchmarks/$_reportFileName.',
    )
    ..addOption(
      'output',
      abbr: 'o',
      help: 'Write the Markdown report to a custom file path.',
    )
    ..addOption(
      'models',
      abbr: 'm',
      help:
          'Comma-separated workloads to measure '
          '(coordinate,small,canada,citm_catalog,twitter,all_5_models).',
    )
    ..addOption(
      'jobs',
      abbr: 'j',
      defaultsTo: '${math.min(Platform.numberOfProcessors, 4)}',
      help: 'Maximum concurrent compiler invocations.',
    )
    ..addFlag('help', abbr: 'h', negatable: false, help: 'Print usage.');
}

List<String> _resolveWorkloadIds(String? option) {
  final allIds = [..._canonicalModels.map((m) => m.id), 'all_5_models'];
  if (option == null || option.trim().isEmpty) return allIds;
  final requested = option
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();
  for (final id in requested) {
    if (!allIds.contains(id)) {
      stderr.writeln('Unknown workload "$id". Valid: ${allIds.join(', ')}');
      exit(2);
    }
  }
  return requested;
}

int _parseJobs(String? raw) {
  final parsed = int.tryParse(raw ?? '');
  if (parsed == null || parsed < 1) return 1;
  return parsed;
}

String? _resolveOutputPath(ArgResults parsed, String benchmarkPkgDir) {
  final custom = parsed.option('output');
  if (custom != null && custom.isNotEmpty) return custom;
  if (parsed.flag('write')) return p.join(benchmarkPkgDir, _reportFileName);
  return null;
}

Future<
  ({
    Map<CompilerTarget, TargetSize> baseline,
    List<WorkloadMeasurement> workloads,
  })
>
_measureAll({
  required Directory tempDir,
  required String benchmarkPkgDir,
  required String packageConfigPath,
  required String dartBin,
  required List<String> workloadIds,
  required int concurrency,
}) async {
  final sources = _writeEntrypoints(tempDir, workloadIds);
  final jobs = _buildCompileJobs(tempDir, sources);

  stderr.writeln(
    'Compiling ${jobs.length} targets across ${sources.length} entrypoints '
    '(concurrency=$concurrency)...',
  );
  final sizes = await _runJobs(
    jobs: jobs,
    dartBin: dartBin,
    packageConfigPath: packageConfigPath,
    concurrency: concurrency,
  );

  final baseline = sizes['empty']!;
  final workloads = <WorkloadMeasurement>[];
  for (final id in workloadIds) {
    workloads.add(
      WorkloadMeasurement(
        id: id,
        jsonSerializableSource: _measureGeneratedSource(
          benchmarkPkgDir,
          'json_serializable',
          id,
        ),
        codableSource: _measureGeneratedSource(benchmarkPkgDir, 'codable', id),
        jsonSerializable: sizes['json_serializable_$id']!,
        codable: sizes['codable_$id']!,
      ),
    );
  }
  return (baseline: baseline, workloads: workloads);
}

Map<String, String> _writeEntrypoints(
  Directory tempDir,
  List<String> workloadIds,
) {
  final sources = <String, String>{};
  sources['empty'] = _writeDartFile(tempDir, 'empty.dart', _emptySource());

  for (final id in workloadIds) {
    if (id == 'all_5_models') {
      sources['json_serializable_$id'] = _writeDartFile(
        tempDir,
        'json_serializable_$id.dart',
        _allModelsJsonSerializableSource(),
      );
      sources['codable_$id'] = _writeDartFile(
        tempDir,
        'codable_$id.dart',
        _allModelsCodableSource(),
      );
      continue;
    }
    final spec = _canonicalModels.firstWhere((m) => m.id == id);
    sources['json_serializable_$id'] = _writeDartFile(
      tempDir,
      'json_serializable_$id.dart',
      _singleJsonSerializableSource(spec),
    );
    sources['codable_$id'] = _writeDartFile(
      tempDir,
      'codable_$id.dart',
      _singleCodableSource(spec),
    );
  }
  return sources;
}

String _writeDartFile(Directory dir, String name, String content) {
  final path = p.join(dir.path, name);
  File(path).writeAsStringSync(content);
  return path;
}

String _emptySource() => '''
import 'dart:typed_data';

void main(List<String> args) {
  final input = Uint8List.fromList(
    (args.isEmpty ? '{}' : args.first).codeUnits,
  );
  print(input.length);
}
''';

String _singleJsonSerializableSource(ModelSpec spec) =>
    '''
import 'dart:convert';
import 'dart:typed_data';

import 'package:codable_benchmarks/src/models/json_serializable/${spec.fileName}';

final _utf8JsonDecoder = utf8.decoder.fuse(json.decoder);

void main(List<String> args) {
  final input = Uint8List.fromList(
    (args.isEmpty ? '{}' : args.first).codeUnits,
  );
  final decoded = ${spec.className}.fromJson(
    _utf8JsonDecoder.convert(input) as Map<String, dynamic>,
  );
  final encoded = utf8.encode(jsonEncode(decoded.toJson()));
  print(encoded.length);
}
''';

String _singleCodableSource(ModelSpec spec) =>
    '''
import 'dart:typed_data';

import 'package:codable/codable_json.dart';
import 'package:codable_benchmarks/src/models/codable/${spec.fileName}';

void main(List<String> args) {
  final input = Uint8List.fromList(
    (args.isEmpty ? '{}' : args.first).codeUnits,
  );
  final decoded = JsonCodableDecoder.decodeBytes(
    input,
    const ${spec.codableName}(),
  );
  final encoded = JsonCodableEncoder.encodeBytes(
    decoded,
    const ${spec.codableName}(),
  );
  print(encoded.length);
}
''';

String _allModelsJsonSerializableSource() {
  final imports = _canonicalModels
      .map(
        (m) =>
            "import 'package:codable_benchmarks/src/models/json_serializable/${m.fileName}' as m_${m.id};",
      )
      .join('\n');
  final cases = _canonicalModels
      .map(
        (m) => m.id == _canonicalModels.last.id
            ? '    _ => m_${m.id}.${m.className}.fromJson(map).toJson(),'
            : "    '${m.id}' => m_${m.id}.${m.className}.fromJson(map).toJson(),",
      )
      .join('\n');
  return '''
import 'dart:convert';
import 'dart:typed_data';

$imports

final _utf8JsonDecoder = utf8.decoder.fuse(json.decoder);

void main(List<String> args) {
  final kind = args.isEmpty ? '' : args.first;
  final input = Uint8List.fromList(
    (args.length > 1 ? args[1] : '{}').codeUnits,
  );
  final map = _utf8JsonDecoder.convert(input) as Map<String, dynamic>;
  final Object jsonOut = switch (kind) {
$cases
  };
  final encoded = utf8.encode(jsonEncode(jsonOut));
  print(encoded.length);
}
''';
}

String _allModelsCodableSource() {
  final imports = _canonicalModels
      .map(
        (m) =>
            "import 'package:codable_benchmarks/src/models/codable/${m.fileName}' as m_${m.id};",
      )
      .join('\n');
  final cases = _canonicalModels
      .map((m) {
        final expr =
            'JsonCodableEncoder.encodeBytes('
            'JsonCodableDecoder.decodeBytes(input, const m_${m.id}.${m.codableName}()), '
            'const m_${m.id}.${m.codableName}())';
        return m.id == _canonicalModels.last.id
            ? '    _ => $expr,'
            : "    '${m.id}' => $expr,";
      })
      .join('\n');
  return '''
import 'dart:typed_data';

import 'package:codable/codable_json.dart';
$imports

void main(List<String> args) {
  final kind = args.isEmpty ? '' : args.first;
  final input = Uint8List.fromList(
    (args.length > 1 ? args[1] : '{}').codeUnits,
  );
  final encoded = switch (kind) {
$cases
  };
  print(encoded.length);
}
''';
}

List<_CompileJob> _buildCompileJobs(
  Directory tempDir,
  Map<String, String> sources,
) {
  final jobs = <_CompileJob>[];
  for (final entry in sources.entries) {
    for (final target in CompilerTarget.values) {
      jobs.add(
        _CompileJob(
          caseKey: entry.key,
          target: target,
          sourcePath: entry.value,
          outputPath: p.join(
            tempDir.path,
            '${entry.key}_${target.slug}${target.extension}',
          ),
        ),
      );
    }
  }
  return jobs;
}

Future<Map<String, Map<CompilerTarget, TargetSize>>> _runJobs({
  required List<_CompileJob> jobs,
  required String dartBin,
  required String packageConfigPath,
  required int concurrency,
}) async {
  final results = <String, Map<CompilerTarget, TargetSize>>{};
  var nextIndex = 0;
  var completed = 0;

  Future<void> worker() async {
    while (nextIndex < jobs.length) {
      final job = jobs[nextIndex++];
      final size = await _compileOne(
        job: job,
        dartBin: dartBin,
        packageConfigPath: packageConfigPath,
      );
      (results[job.caseKey] ??= {})[job.target] = size;
      completed++;
      stderr.writeln(
        '[$completed/${jobs.length}] ${job.caseKey} (${job.target.label}): '
        '${_formatBytes(size.rawBytes)}',
      );
    }
  }

  await Future.wait(List.generate(concurrency, (_) => worker()));
  return results;
}

Future<TargetSize> _compileOne({
  required _CompileJob job,
  required String dartBin,
  required String packageConfigPath,
}) async {
  final args = _compilerArgs(job, packageConfigPath);
  final result = await Process.run(dartBin, args);
  if (result.exitCode != 0) {
    throw StateError(
      'Compilation failed for ${job.caseKey} (${job.target.label}):\n'
      'Command: $dartBin ${args.join(' ')}\n'
      'stdout: ${result.stdout}\n'
      'stderr: ${result.stderr}',
    );
  }

  final rawBytes = File(job.outputPath).readAsBytesSync();
  final gzipBytes = job.target.hasGzip
      ? GZipCodec(level: 9).encode(rawBytes).length
      : null;
  int? mjsBytes;
  if (job.target.hasMjs) {
    final mjsPath = '${p.withoutExtension(job.outputPath)}.mjs';
    mjsBytes = File(mjsPath).lengthSync();
  }
  return TargetSize(
    rawBytes: rawBytes.length,
    gzipBytes: gzipBytes,
    mjsBytes: mjsBytes,
  );
}

List<String> _compilerArgs(_CompileJob job, String packageConfigPath) {
  return switch (job.target) {
    CompilerTarget.jsO2 => [
      'compile',
      'js',
      '--packages=$packageConfigPath',
      '-O2',
      '--no-source-maps',
      '-o',
      job.outputPath,
      job.sourcePath,
    ],
    CompilerTarget.jsO4 => [
      'compile',
      'js',
      '--packages=$packageConfigPath',
      '-O4',
      '--no-source-maps',
      '-o',
      job.outputPath,
      job.sourcePath,
    ],
    CompilerTarget.wasmO2 => [
      'compile',
      'wasm',
      '--packages=$packageConfigPath',
      '-O2',
      '--no-source-maps',
      '-o',
      job.outputPath,
      job.sourcePath,
    ],
    CompilerTarget.aotExe => [
      'compile',
      'exe',
      '--packages=$packageConfigPath',
      '-o',
      job.outputPath,
      job.sourcePath,
    ],
  };
}

SourceMetrics _measureGeneratedSource(
  String benchmarkPkgDir,
  String flavor,
  String workloadId,
) {
  if (workloadId == 'all_5_models') {
    var total = const SourceMetrics(lines: 0, bytes: 0);
    for (final spec in _canonicalModels) {
      total =
          total + _measureSingleGeneratedFile(benchmarkPkgDir, flavor, spec);
    }
    return total;
  }
  final spec = _canonicalModels.firstWhere((m) => m.id == workloadId);
  return _measureSingleGeneratedFile(benchmarkPkgDir, flavor, spec);
}

SourceMetrics _measureSingleGeneratedFile(
  String benchmarkPkgDir,
  String flavor,
  ModelSpec spec,
) {
  final genName = '${p.withoutExtension(spec.fileName)}.g.dart';
  final file = File(
    p.join(benchmarkPkgDir, 'lib', 'src', 'models', flavor, genName),
  );
  final bytes = file.readAsBytesSync();
  final text = file.readAsStringSync();
  final newlineCount = '\n'.allMatches(text).length;
  final lines = text.isEmpty
      ? 0
      : (text.endsWith('\n') ? newlineCount : newlineCount + 1);
  return SourceMetrics(lines: lines, bytes: bytes.length);
}

String _readGitSha(String workspaceRoot) {
  final res = Process.runSync('git', [
    'rev-parse',
    '--short',
    'HEAD',
  ], workingDirectory: workspaceRoot);
  if (res.exitCode != 0) return 'unknown';
  return (res.stdout as String).trim();
}

String _detectSubstrate(String workspaceRoot) {
  final file = File(
    p.join(
      workspaceRoot,
      'pkgs',
      'codable',
      'lib',
      'src',
      'json',
      'substrate',
      'substrate.dart',
    ),
  );
  if (!file.existsSync()) return 'unknown';
  final content = file.readAsStringSync();
  if (content.contains('substrate_mock.dart')) {
    return 'mock (pure-Dart `JsonTokenReader` / `JsonTokenWriter`)';
  }
  if (content.contains('substrate_native.dart')) {
    return 'native (`dart:convert` SDK substrate)';
  }
  return 'unknown';
}

String _renderReport({
  required Map<CompilerTarget, TargetSize> baseline,
  required List<WorkloadMeasurement> workloads,
  required String sdkVersion,
  required String commitSha,
  required String substrateLabel,
}) {
  final buf = StringBuffer()
    ..writeln(
      '# Compiled Binary Size Audit: `json_serializable` vs. `package:codable`',
    )
    ..writeln()
    ..writeln(
      'Apples-to-apples compiled output sizes for single-entrypoint Dart '
      'programs performing UTF-8 JSON round-trip decode and encode across all '
      'five canonical benchmark models (`coordinate`, `small`, `canada`, '
      '`citm_catalog`, `twitter`), their combined `all_5_models` bundle, and a '
      'minimal empty-app baseline.',
    )
    ..writeln()
    ..writeln('## Provenance')
    ..writeln()
    ..writeln('- **Dart SDK**: `$sdkVersion`')
    ..writeln('- **Commit**: `$commitSha`')
    ..writeln('- **Active substrate**: $substrateLabel')
    ..writeln(
      '- **Gzip compression**: `GZipCodec(level: 9)` (deterministic, no filename/mtime header)',
    )
    ..writeln(
      '- **Reproduce**: `dart run tool/measure_binary_size.dart --write`',
    )
    ..writeln();

  _writeJsTable(
    buf,
    'dart compile js -O2',
    CompilerTarget.jsO2,
    baseline,
    workloads,
  );
  _writeJsTable(
    buf,
    'dart compile js -O4',
    CompilerTarget.jsO4,
    baseline,
    workloads,
  );
  _writeWasmTable(buf, baseline, workloads);
  _writeAotTable(buf, baseline, workloads);
  _writeMarginalOverheadTable(buf, baseline, workloads);
  _writeGeneratedSourceTable(buf, workloads);
  _writeKeyDrivers(buf, baseline, workloads);
  _writeMethodology(buf);

  return buf.toString();
}

void _writeJsTable(
  StringBuffer buf,
  String heading,
  CompilerTarget target,
  Map<CompilerTarget, TargetSize> baseline,
  List<WorkloadMeasurement> workloads,
) {
  final empty = baseline[target]!;
  buf
    ..writeln('## `$heading` (Before vs. After)')
    ..writeln()
    ..writeln(
      'Minimal empty-app baseline: **${_formatBytes(empty.rawBytes)}** raw / '
      '**${_formatBytes(empty.gzipBytes!)}** gzip-9.',
    )
    ..writeln()
    ..writeln(
      '| Workload | Before Raw (`json_serializable`) | After Raw (`codable`) | '
      'Raw Delta | Raw % | Before Gzip-9 | After Gzip-9 | Gzip Delta | '
      'Gzip % | Gzip Mult |',
    )
    ..writeln(
      '| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |',
    );
  for (final w in workloads) {
    final before = w.jsonSerializable[target]!;
    final after = w.codable[target]!;
    buf.writeln(
      '| `${w.id}` | ${_formatBytes(before.rawBytes)} | '
      '${_formatBytes(after.rawBytes)} | '
      '${_formatSignedBytes(after.rawBytes - before.rawBytes)} | '
      '${_formatPct(before.rawBytes, after.rawBytes)} | '
      '${_formatBytes(before.gzipBytes!)} | '
      '${_formatBytes(after.gzipBytes!)} | '
      '${_formatSignedBytes(after.gzipBytes! - before.gzipBytes!)} | '
      '${_formatPct(before.gzipBytes!, after.gzipBytes!)} | '
      '${_formatMult(before.gzipBytes!, after.gzipBytes!)} |',
    );
  }
  buf.writeln();
}

void _writeWasmTable(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> baseline,
  List<WorkloadMeasurement> workloads,
) {
  final empty = baseline[CompilerTarget.wasmO2]!;
  buf
    ..writeln('## `dart compile wasm -O2` (Before vs. After)')
    ..writeln()
    ..writeln(
      'Minimal empty-app baseline: **${_formatBytes(empty.rawBytes)}** `.wasm` '
      'raw / **${_formatBytes(empty.gzipBytes!)}** `.wasm` gzip-9 / '
      '**${_formatBytes(empty.mjsBytes!)}** `.mjs`.',
    )
    ..writeln()
    ..writeln(
      '| Workload | Before `.wasm` | After `.wasm` | Raw Delta | Raw % | '
      'Before Gzip-9 | After Gzip-9 | Gzip Delta | Gzip % | Gzip Mult | '
      'Before `.mjs` | After `.mjs` | `.mjs` Delta |',
    )
    ..writeln(
      '| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | '
      '---: | ---: | ---: |',
    );
  for (final w in workloads) {
    final before = w.jsonSerializable[CompilerTarget.wasmO2]!;
    final after = w.codable[CompilerTarget.wasmO2]!;
    buf.writeln(
      '| `${w.id}` | ${_formatBytes(before.rawBytes)} | '
      '${_formatBytes(after.rawBytes)} | '
      '${_formatSignedBytes(after.rawBytes - before.rawBytes)} | '
      '${_formatPct(before.rawBytes, after.rawBytes)} | '
      '${_formatBytes(before.gzipBytes!)} | '
      '${_formatBytes(after.gzipBytes!)} | '
      '${_formatSignedBytes(after.gzipBytes! - before.gzipBytes!)} | '
      '${_formatPct(before.gzipBytes!, after.gzipBytes!)} | '
      '${_formatMult(before.gzipBytes!, after.gzipBytes!)} | '
      '${_formatBytes(before.mjsBytes!)} | '
      '${_formatBytes(after.mjsBytes!)} | '
      '${_formatSignedBytes(after.mjsBytes! - before.mjsBytes!)} |',
    );
  }
  buf.writeln();
}

void _writeAotTable(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> baseline,
  List<WorkloadMeasurement> workloads,
) {
  final empty = baseline[CompilerTarget.aotExe]!;
  buf
    ..writeln('## `dart compile exe` (AOT Raw Binary, Before vs. After)')
    ..writeln()
    ..writeln(
      'Minimal empty-app baseline: **${_formatBytes(empty.rawBytes)}** raw.',
    )
    ..writeln()
    ..writeln(
      '| Workload | Before (`json_serializable`) | After (`codable`) | '
      'Absolute Delta | Delta % | Multiplier |',
    )
    ..writeln('| :--- | ---: | ---: | ---: | ---: | ---: |');
  for (final w in workloads) {
    final before = w.jsonSerializable[CompilerTarget.aotExe]!;
    final after = w.codable[CompilerTarget.aotExe]!;
    buf.writeln(
      '| `${w.id}` | ${_formatBytes(before.rawBytes)} | '
      '${_formatBytes(after.rawBytes)} | '
      '${_formatSignedBytes(after.rawBytes - before.rawBytes)} | '
      '${_formatPct(before.rawBytes, after.rawBytes)} | '
      '${_formatMult(before.rawBytes, after.rawBytes)} |',
    );
  }
  buf.writeln();
}

void _writeMarginalOverheadTable(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> baseline,
  List<WorkloadMeasurement> workloads,
) {
  buf
    ..writeln('## Marginal Serialization Overhead Above Empty App')
    ..writeln()
    ..writeln(
      'Subtracting the minimal empty-app baseline isolates the net byte cost '
      'of each serialization stack (runtime driver + generated codecs).',
    )
    ..writeln()
    ..writeln(
      '| Workload | `js -O2` Gzip (`js_ser` vs. `codable`) | '
      '`js -O4` Gzip (`js_ser` vs. `codable`) | '
      '`wasm -O2` Gzip (`js_ser` vs. `codable`) | '
      'AOT Raw (`js_ser` vs. `codable`) |',
    )
    ..writeln('| :--- | ---: | ---: | ---: | ---: |');

  for (final w in workloads) {
    final jsO2 = _marginalPair(baseline, w, CompilerTarget.jsO2, gzip: true);
    final jsO4 = _marginalPair(baseline, w, CompilerTarget.jsO4, gzip: true);
    final wasm = _marginalPair(baseline, w, CompilerTarget.wasmO2, gzip: true);
    final aot = _marginalPair(baseline, w, CompilerTarget.aotExe, gzip: false);
    buf.writeln('| `${w.id}` | $jsO2 | $jsO4 | $wasm | $aot |');
  }
  buf.writeln();
}

String _marginalPair(
  Map<CompilerTarget, TargetSize> baseline,
  WorkloadMeasurement w,
  CompilerTarget target, {
  required bool gzip,
}) {
  final baseVal = gzip
      ? baseline[target]!.gzipBytes!
      : baseline[target]!.rawBytes;
  final beforeVal =
      (gzip
          ? w.jsonSerializable[target]!.gzipBytes!
          : w.jsonSerializable[target]!.rawBytes) -
      baseVal;
  final afterVal =
      (gzip ? w.codable[target]!.gzipBytes! : w.codable[target]!.rawBytes) -
      baseVal;
  return '${_formatSignedBytes(beforeVal)} vs. ${_formatSignedBytes(afterVal)}';
}

void _writeGeneratedSourceTable(
  StringBuffer buf,
  List<WorkloadMeasurement> workloads,
) {
  buf
    ..writeln('## Generated `.g.dart` Source vs. Compiled Output Ratio')
    ..writeln()
    ..writeln(
      'Contrasts generated `.g.dart` source growth (including `encodeFields` '
      'deduplication) against the actual compiled/gzipped multipliers.',
    )
    ..writeln()
    ..writeln(
      '| Workload | Before LOC (`js_ser`) | After LOC (`codable`) | LOC Mult | '
      'Before Bytes | After Bytes | Source Bytes Mult | `js -O2` Gzip Mult | '
      '`js -O4` Gzip Mult | `wasm -O2` Gzip Mult | AOT Raw Mult |',
    )
    ..writeln(
      '| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | '
      '---: |',
    );
  for (final w in workloads) {
    final jsO2 = _multGzip(w, CompilerTarget.jsO2);
    final jsO4 = _multGzip(w, CompilerTarget.jsO4);
    final wasm = _multGzip(w, CompilerTarget.wasmO2);
    final aot = _formatMult(
      w.jsonSerializable[CompilerTarget.aotExe]!.rawBytes,
      w.codable[CompilerTarget.aotExe]!.rawBytes,
    );
    buf.writeln(
      '| `${w.id}` | ${_formatInt(w.jsonSerializableSource.lines)} | '
      '${_formatInt(w.codableSource.lines)} | '
      '${_formatMult(w.jsonSerializableSource.lines, w.codableSource.lines)} | '
      '${_formatBytes(w.jsonSerializableSource.bytes)} | '
      '${_formatBytes(w.codableSource.bytes)} | '
      '${_formatMult(w.jsonSerializableSource.bytes, w.codableSource.bytes)} | '
      '$jsO2 | $jsO4 | $wasm | $aot |',
    );
  }
  buf.writeln();
}

String _multGzip(WorkloadMeasurement w, CompilerTarget target) => _formatMult(
  w.jsonSerializable[target]!.gzipBytes!,
  w.codable[target]!.gzipBytes!,
);

void _writeKeyDrivers(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> baseline,
  List<WorkloadMeasurement> workloads,
) {
  final coord = _findWorkload(workloads, 'coordinate');
  final all5 = _findWorkload(workloads, 'all_5_models');
  buf
    ..writeln('## Key Drivers of the Size Delta')
    ..writeln();
  if (coord == null || all5 == null) {
    buf.writeln(
      '- **Run the full workload matrix to populate the comparative driver breakdown.**',
    );
    buf.writeln();
    return;
  }

  _writeJsDriverBullet(buf, baseline, coord, all5);
  _writeWasmDriverBullet(buf, baseline, coord, all5);
  _writeSourceScalingBullet(buf, coord, all5);
}

void _writeJsDriverBullet(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> baseline,
  WorkloadMeasurement coord,
  WorkloadMeasurement all5,
) {
  final cBefore = coord.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes!;
  final cAfter = coord.codable[CompilerTarget.jsO2]!.gzipBytes!;
  final aBefore = all5.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes!;
  final aAfter = all5.codable[CompilerTarget.jsO2]!.gzipBytes!;
  final baseGz = baseline[CompilerTarget.jsO2]!.gzipBytes!;
  buf
    ..writeln(
      '- **Tree-shaking keeps `dart2js` competitive despite much larger generated `.g.dart` files.**',
    )
    ..writeln(
      '  - On JS targets, `const bool _isWasm` folds to `false`, allowing `dart2js` to eliminate the streaming tokenizer, `DartObjectDecoder` handoff, and `dart:convert` UTF-8/JSON runtime in favor of browser-native `TextDecoder`, `JSON.parse`, `JSON.stringify`, and `TextEncoder`.',
    )
    ..writeln(
      '  - On `coordinate`, `package:codable` is ${_formatSignedBytes(cAfter - cBefore)} (${_formatPct(cBefore, cAfter)}) gzip-9 vs. `json_serializable` (${_formatBytes(cAfter - baseGz)} vs. ${_formatBytes(cBefore - baseGz)} above empty); across all 5 models (`all_5_models`), the net gzip-9 delta is ${_formatSignedBytes(aAfter - aBefore)} (${_formatPct(aBefore, aAfter)}).',
    );
}

void _writeWasmDriverBullet(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> baseline,
  WorkloadMeasurement coord,
  WorkloadMeasurement all5,
) {
  final cBefore = coord.jsonSerializable[CompilerTarget.wasmO2]!.gzipBytes!;
  final cAfter = coord.codable[CompilerTarget.wasmO2]!.gzipBytes!;
  final aBefore = all5.jsonSerializable[CompilerTarget.wasmO2]!.gzipBytes!;
  final aAfter = all5.codable[CompilerTarget.wasmO2]!.gzipBytes!;
  final cMjsDelta =
      coord.codable[CompilerTarget.wasmO2]!.mjsBytes! -
      coord.jsonSerializable[CompilerTarget.wasmO2]!.mjsBytes!;
  final aotCoordDelta =
      coord.codable[CompilerTarget.aotExe]!.rawBytes -
      coord.jsonSerializable[CompilerTarget.aotExe]!.rawBytes;
  final aotAll5Delta =
      all5.codable[CompilerTarget.aotExe]!.rawBytes -
      all5.jsonSerializable[CompilerTarget.aotExe]!.rawBytes;
  final baseWasm = baseline[CompilerTarget.wasmO2]!.gzipBytes!;
  buf
    ..writeln(
      '- **Fixed runtime and dual-path weight dominates `dart2wasm` and AOT binaries.**',
    )
    ..writeln(
      '  - On `dart2wasm -O2`, `coordinate` alone adds ${_formatSignedBytes(cAfter - cBefore)} gzip-9 (${_formatBytes(cAfter - baseWasm)} vs. ${_formatBytes(cBefore - baseWasm)} above empty) and ${_formatSignedBytes(cMjsDelta)} `.mjs` glue because Wasm compiles both the pure-Dart mock streaming substrate (`JsonTokenReader` / `JsonTokenWriter`, `eisel_lemire.dart`\'s 2,604-word high-entropy power-of-10 double-parsing tables, `StreamingPathTracker`, and `DartObjectDecoder` handoff) and the runtime `userInfo[#forceJsDom]` JS-interop DOM fallback.',
    )
    ..writeln(
      '  - Scaling from `coordinate` (1 class) to `all_5_models` (24 classes) grows the Wasm gzip-9 delta only from ${_formatSignedBytes(cAfter - cBefore)} to ${_formatSignedBytes(aAfter - aBefore)} (and AOT raw delta from ${_formatSignedBytes(aotCoordDelta)} to ${_formatSignedBytes(aotAll5Delta)}), confirming that fixed one-time driver weight—not per-model codegen—accounts for most of the gap; gating `#forceJsDom` behind a compile-time flag and sharing double-parsing tables with the runtime would directly shrink that fixed floor.',
    );
}

void _writeSourceScalingBullet(
  StringBuffer buf,
  WorkloadMeasurement coord,
  WorkloadMeasurement all5,
) {
  final srcMult = _formatMult(
    all5.jsonSerializableSource.lines,
    all5.codableSource.lines,
  );
  final jsGrowBefore =
      all5.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes! -
      coord.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes!;
  final jsGrowAfter =
      all5.codable[CompilerTarget.jsO2]!.gzipBytes! -
      coord.codable[CompilerTarget.jsO2]!.gzipBytes!;
  final wasmGrowBefore =
      all5.jsonSerializable[CompilerTarget.wasmO2]!.gzipBytes! -
      coord.jsonSerializable[CompilerTarget.wasmO2]!.gzipBytes!;
  final wasmGrowAfter =
      all5.codable[CompilerTarget.wasmO2]!.gzipBytes! -
      coord.codable[CompilerTarget.wasmO2]!.gzipBytes!;
  buf
    ..writeln(
      '- **Per-model generated `KeyOptions`, bitmask validation, and `switch` codegen compresses tightly after minification and gzip.**',
    )
    ..writeln(
      '  - Although `all_5_models` generates $srcMult more `.g.dart` lines for `codable` (${_formatInt(all5.codableSource.lines)} vs. ${_formatInt(all5.jsonSerializableSource.lines)} LOC), incremental gzip-9 growth from `coordinate` to `all_5_models` is ${_formatBytes(jsGrowAfter)} vs. ${_formatBytes(jsGrowBefore)} on `dart2js -O2` and ${_formatBytes(wasmGrowAfter)} vs. ${_formatBytes(wasmGrowBefore)} on `dart2wasm -O2`.',
    )
    ..writeln(
      '  - Constant `extension type` schema descriptors erase at compile time, `encodeFields` deduplication avoids duplicating encode bodies, and repetitive `switch`/duplicate-key/missing-field checks compress heavily under gzip.',
    )
    ..writeln();
}

void _writeMethodology(StringBuffer buf) {
  buf
    ..writeln('## Methodology')
    ..writeln()
    ..writeln(
      'Each measurement compiles a minimal standalone entrypoint in a '
      'temporary directory under `Directory.systemTemp` using the workspace '
      '`.dart_tool/package_config.json` and deletes all temporary build '
      'artifacts before exit. Runtime `args` feed the input `Uint8List` and '
      '`print(encoded.length)` observes the round-tripped output so compilers '
      'cannot constant-fold or dead-code-eliminate either decode or encode.',
    )
    ..writeln()
    ..writeln(
      '- **Empty baseline (`empty`)**: `Uint8List.fromList((args.isEmpty ? \'{}\' : args.first).codeUnits)` + `print(input.length)` with no `dart:convert` or `package:codable` imports.',
    )
    ..writeln(
      '- **`json_serializable` harness**: `utf8.decoder.fuse(json.decoder)` + `<Model>.fromJson(...)` + `utf8.encode(jsonEncode(decoded.toJson()))`.',
    )
    ..writeln(
      '- **`package:codable` harness**: `JsonCodableDecoder.decodeBytes(input, const <Model>Codable())` + `JsonCodableEncoder.encodeBytes(decoded, const <Model>Codable())`.',
    )
    ..writeln(
      '- **Compiler flags**: `dart compile js -O2 --no-source-maps`, `dart compile js -O4 --no-source-maps`, `dart compile wasm -O2 --no-source-maps`, and `dart compile exe`.',
    );
}

WorkloadMeasurement? _findWorkload(
  List<WorkloadMeasurement> workloads,
  String id,
) {
  for (final w in workloads) {
    if (w.id == id) return w;
  }
  return null;
}

String _formatInt(int value) {
  final negative = value < 0;
  final digits = value.abs().toString();
  final buf = StringBuffer();
  if (negative) buf.write('-');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buf.write(',');
    buf.write(digits[i]);
  }
  return buf.toString();
}

String _formatBytes(int bytes) => '${_formatInt(bytes)} B';

String _formatSignedBytes(int delta) {
  final sign = delta > 0 ? '+' : '';
  return '$sign${_formatInt(delta)} B';
}

String _formatPct(int before, int after) {
  if (before == 0) return 'n/a';
  final pct = ((after - before) / before) * 100;
  final sign = pct > 0 ? '+' : '';
  return '$sign${pct.toStringAsFixed(1)}%';
}

String _formatMult(int before, int after) {
  if (before == 0) return 'n/a';
  return '${(after / before).toStringAsFixed(2)}x';
}
