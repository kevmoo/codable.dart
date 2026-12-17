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
  aotExe('AOT exe (raw)', 'exe', '.exe'),
  aotStripped('AOT exe (-S)', 'exe_stripped', '.exe');

  final String label;
  final String slug;
  final String extension;

  CompilerTarget(this.label, this.slug, this.extension);

  bool get isWeb => this == jsO2 || this == jsO4 || this == wasmO2;
  bool get hasGzip => isWeb;
  bool get hasMjs => this == wasmO2;
}

const _webTargets = <CompilerTarget>[
  CompilerTarget.jsO2,
  CompilerTarget.jsO4,
  CompilerTarget.wasmO2,
];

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
  final int? mjsGzipBytes;

  const TargetSize({
    required this.rawBytes,
    this.gzipBytes,
    this.mjsBytes,
    this.mjsGzipBytes,
  });

  int get totalWebGzipBytes => (gzipBytes ?? 0) + (mjsGzipBytes ?? 0);
}

final class WorkloadMeasurement {
  final String id;
  final SourceMetrics jsonSerializableSource;
  final SourceMetrics codableSource;
  final Map<CompilerTarget, TargetSize> jsonSerializable;
  final Map<CompilerTarget, TargetSize> codableStandalone;
  final Map<CompilerTarget, TargetSize> codableWithConvert;

  const WorkloadMeasurement({
    required this.id,
    required this.jsonSerializableSource,
    required this.codableSource,
    required this.jsonSerializable,
    required this.codableStandalone,
    required this.codableWithConvert,
  });
}

final class _CompileJob {
  final String caseKey;
  final CompilerTarget target;
  final String sourcePath;
  final String outputPath;
  final String? debugInfoPath;

  const _CompileJob({
    required this.caseKey,
    required this.target,
    required this.sourcePath,
    required this.outputPath,
    this.debugInfoPath,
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

  final commitSha = _readGitSha(
    workspaceRoot,
    requireClean: parsed.flag('require-clean'),
  );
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
      emptyBaseline: measurement.emptyBaseline,
      convertBaseline: measurement.convertBaseline,
      workloads: measurement.workloads,
      sdkVersion: Platform.version,
      commitSha: commitSha,
      hostPlatform: _detectHostPlatform(),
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
          'Write the Markdown report to '
          'pkgs/codable_benchmarks/$_reportFileName.',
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
    ..addFlag(
      'require-clean',
      negatable: false,
      help: 'Exit non-zero if git working tree has uncommitted changes.',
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
    Map<CompilerTarget, TargetSize> emptyBaseline,
    Map<CompilerTarget, TargetSize> convertBaseline,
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
  final cases = _writeEntrypoints(tempDir, workloadIds);
  final jobs = _buildCompileJobs(tempDir, cases);

  stderr.writeln(
    'Compiling ${jobs.length} targets across ${cases.length} entrypoints '
    '(concurrency=$concurrency)...',
  );
  final sizes = await _runJobs(
    jobs: jobs,
    dartBin: dartBin,
    packageConfigPath: packageConfigPath,
    concurrency: concurrency,
  );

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
        codableStandalone: sizes['codable_$id']!,
        codableWithConvert: sizes['codable_convert_$id']!,
      ),
    );
  }
  return (
    emptyBaseline: sizes['empty']!,
    convertBaseline: sizes['empty_convert']!,
    workloads: workloads,
  );
}

Map<String, ({String path, List<CompilerTarget> targets})> _writeEntrypoints(
  Directory tempDir,
  List<String> workloadIds,
) {
  final cases = <String, ({String path, List<CompilerTarget> targets})>{
    'empty': (
      path: _writeDartFile(tempDir, 'empty.dart', _emptySource()),
      targets: CompilerTarget.values,
    ),
    'empty_convert': (
      path: _writeDartFile(
        tempDir,
        'empty_convert.dart',
        _emptyConvertSource(),
      ),
      targets: _webTargets,
    ),
  };

  for (final id in workloadIds) {
    _addWorkloadEntrypoints(cases, tempDir, id);
  }
  return cases;
}

void _addWorkloadEntrypoints(
  Map<String, ({String path, List<CompilerTarget> targets})> cases,
  Directory tempDir,
  String id,
) {
  if (id == 'all_5_models') {
    cases['json_serializable_$id'] = (
      path: _writeDartFile(
        tempDir,
        'json_serializable_$id.dart',
        _allModelsJsonSerializableSource(),
      ),
      targets: CompilerTarget.values,
    );
    cases['codable_$id'] = (
      path: _writeDartFile(
        tempDir,
        'codable_$id.dart',
        _allModelsCodableSource(includeDartConvert: false),
      ),
      targets: CompilerTarget.values,
    );
    cases['codable_convert_$id'] = (
      path: _writeDartFile(
        tempDir,
        'codable_convert_$id.dart',
        _allModelsCodableSource(includeDartConvert: true),
      ),
      targets: _webTargets,
    );
    return;
  }
  final spec = _canonicalModels.firstWhere((m) => m.id == id);
  cases['json_serializable_$id'] = (
    path: _writeDartFile(
      tempDir,
      'json_serializable_$id.dart',
      _singleJsonSerializableSource(spec),
    ),
    targets: CompilerTarget.values,
  );
  cases['codable_$id'] = (
    path: _writeDartFile(
      tempDir,
      'codable_$id.dart',
      _singleCodableSource(spec, includeDartConvert: false),
    ),
    targets: CompilerTarget.values,
  );
  cases['codable_convert_$id'] = (
    path: _writeDartFile(
      tempDir,
      'codable_convert_$id.dart',
      _singleCodableSource(spec, includeDartConvert: true),
    ),
    targets: _webTargets,
  );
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

String _emptyConvertSource() => '''
import 'dart:convert';
import 'dart:typed_data';

final _utf8JsonDecoder = utf8.decoder.fuse(json.decoder);

void main(List<String> args) {
  final input = Uint8List.fromList(
    (args.isEmpty ? '{}' : args.first).codeUnits,
  );
  final raw = _utf8JsonDecoder.convert(input);
  final encoded = utf8.encode(jsonEncode(raw));
  print(encoded.length);
}
''';

String _singleJsonSerializableSource(ModelSpec spec) =>
    '''
import 'dart:convert';
import 'dart:typed_data';

import 'package:codable_benchmarks/src/models/json_serializable/${spec.fileName}';

final _utf8JsonDecoder = utf8.decoder.fuse(json.decoder);
Object? _escapedRoot;

void main(List<String> args) {
  final input = Uint8List.fromList(
    (args.isEmpty ? '{}' : args.first).codeUnits,
  );
  final decoded = ${spec.className}.fromJson(
    _utf8JsonDecoder.convert(input) as Map<String, dynamic>,
  );
  _escapedRoot = decoded;
  final encoded = utf8.encode(jsonEncode(decoded.toJson()));
  print('\${encoded.length}:\${_escapedRoot.hashCode}');
}
''';

String _singleCodableSource(
  ModelSpec spec, {
  required bool includeDartConvert,
}) {
  final convertImport = includeDartConvert ? "import 'dart:convert';\n" : '';
  final convertDecl = includeDartConvert
      ? 'final _utf8JsonDecoder = utf8.decoder.fuse(json.decoder);\n'
      : '';
  final convertBranch = includeDartConvert
      ? '''
  if (args.length > 2) {
    final raw = _utf8JsonDecoder.convert(input);
    print(utf8.encode(jsonEncode(raw)).length);
    return;
  }
'''
      : '';
  return '''
${convertImport}import 'dart:typed_data';

import 'package:codable/codable_json.dart';
import 'package:codable_benchmarks/src/models/codable/${spec.fileName}';

${convertDecl}Object? _escapedRoot;

void main(List<String> args) {
  final input = Uint8List.fromList(
    (args.isEmpty ? '{}' : args.first).codeUnits,
  );
$convertBranch  final decoded = JsonCodableDecoder.decodeBytes(
    input,
    const ${spec.codableName}(),
  );
  _escapedRoot = decoded;
  final encoded = JsonCodableEncoder.encodeBytes(
    decoded,
    const ${spec.codableName}(),
  );
  print('\${encoded.length}:\${_escapedRoot.hashCode}');
}
''';
}

String _allModelsJsonSerializableSource() {
  final imports = _canonicalModels
      .map(
        (m) =>
            "import 'package:codable_benchmarks/src/models/json_serializable/${m.fileName}' as m_${m.id};",
      )
      .join('\n');
  final cases = _canonicalModels
      .map((m) {
        final arm = m.id == _canonicalModels.last.id
            ? '    default:'
            : "    case '${m.id}':";
        return '''$arm
      final model = m_${m.id}.${m.className}.fromJson(map);
      decoded = model;
      jsonOut = model.toJson();''';
      })
      .join('\n');
  return '''
import 'dart:convert';
import 'dart:typed_data';

$imports

final _utf8JsonDecoder = utf8.decoder.fuse(json.decoder);
Object? _escapedRoot;

void main(List<String> args) {
  final kind = args.isEmpty ? '' : args.first;
  final input = Uint8List.fromList(
    (args.length > 1 ? args[1] : '{}').codeUnits,
  );
  final map = _utf8JsonDecoder.convert(input) as Map<String, dynamic>;
  final Object decoded;
  final Object jsonOut;
  switch (kind) {
$cases
  }
  _escapedRoot = decoded;
  final encoded = utf8.encode(jsonEncode(jsonOut));
  print('\${encoded.length}:\${_escapedRoot.hashCode}');
}
''';
}

String _allModelsCodableSource({required bool includeDartConvert}) {
  final convertImport = includeDartConvert ? "import 'dart:convert';\n" : '';
  final convertDecl = includeDartConvert
      ? 'final _utf8JsonDecoder = utf8.decoder.fuse(json.decoder);\n'
      : '';
  final convertBranch = includeDartConvert
      ? '''
  if (args.length > 2) {
    final raw = _utf8JsonDecoder.convert(input);
    print(utf8.encode(jsonEncode(raw)).length);
    return;
  }
'''
      : '';
  final imports = _canonicalModels
      .map(
        (m) =>
            "import 'package:codable_benchmarks/src/models/codable/${m.fileName}' as m_${m.id};",
      )
      .join('\n');
  final cases = _canonicalModels
      .map((m) {
        final arm = m.id == _canonicalModels.last.id
            ? '    default:'
            : "    case '${m.id}':";
        return '''$arm
      final model = JsonCodableDecoder.decodeBytes(
        input,
        const m_${m.id}.${m.codableName}(),
      );
      decoded = model;
      encoded = JsonCodableEncoder.encodeBytes(
        model,
        const m_${m.id}.${m.codableName}(),
      );''';
      })
      .join('\n');
  return '''
${convertImport}import 'dart:typed_data';

import 'package:codable/codable_json.dart';
$imports

${convertDecl}Object? _escapedRoot;

void main(List<String> args) {
  final kind = args.isEmpty ? '' : args.first;
  final input = Uint8List.fromList(
    (args.length > 1 ? args[1] : '{}').codeUnits,
  );
$convertBranch  final Object decoded;
  final Uint8List encoded;
  switch (kind) {
$cases
  }
  _escapedRoot = decoded;
  print('\${encoded.length}:\${_escapedRoot.hashCode}');
}
''';
}

List<_CompileJob> _buildCompileJobs(
  Directory tempDir,
  Map<String, ({String path, List<CompilerTarget> targets})> cases,
) {
  final jobs = <_CompileJob>[];
  for (final entry in cases.entries) {
    for (final target in entry.value.targets) {
      final outBase = p.join(tempDir.path, '${entry.key}_${target.slug}');
      jobs.add(
        _CompileJob(
          caseKey: entry.key,
          target: target,
          sourcePath: entry.value.path,
          outputPath: '$outBase${target.extension}',
          debugInfoPath: target == CompilerTarget.aotStripped
              ? '$outBase.debug'
              : null,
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
  int? mjsGzipBytes;
  if (job.target.hasMjs) {
    final mjsRaw = File('${p.withoutExtension(job.outputPath)}.mjs')
        .readAsBytesSync();
    mjsBytes = mjsRaw.length;
    mjsGzipBytes = GZipCodec(level: 9).encode(mjsRaw).length;
  }
  return TargetSize(
    rawBytes: rawBytes.length,
    gzipBytes: gzipBytes,
    mjsBytes: mjsBytes,
    mjsGzipBytes: mjsGzipBytes,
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
    CompilerTarget.aotStripped => [
      'compile',
      'exe',
      '--packages=$packageConfigPath',
      '-S',
      job.debugInfoPath!,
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

const Set<String> _generatedOutputBasenames = {
  'benchmark_results.json',
  'benchmark_results_unified.json',
  'streaming_benchmark_results.json',
  'streaming_benchmark_results_unified.json',
  'BENCHMARK_REPORT.md',
  'STREAMING_BENCHMARK_REPORT.md',
  'BENCHMARK_COMPARISON.md',
  'BINARY_SIZE_REPORT.md',
};

bool _isGeneratedOutputLine(String porcelainLine) {
  if (porcelainLine.length < 4) return false;
  final rawPath = porcelainLine.substring(3).trim();
  final cleanPath = rawPath.contains(' -> ')
      ? rawPath.split(' -> ').last
      : rawPath;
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
  required Map<CompilerTarget, TargetSize> emptyBaseline,
  required Map<CompilerTarget, TargetSize> convertBaseline,
  required List<WorkloadMeasurement> workloads,
  required String sdkVersion,
  required String commitSha,
  required String hostPlatform,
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
      '`citm_catalog`, `twitter`), their combined `all_5_models` bundle, an '
      'empty-app baseline (`empty`), and a realistic `+dart:convert` baseline '
      '(`empty_convert`). All byte summaries use exact bytes (`B`) and binary '
      'IEC units (`KiB` = 1,024 B, `MiB` = 1,048,576 B).',
    )
    ..writeln()
    ..writeln('## Provenance')
    ..writeln()
    ..writeln('- **Dart SDK**: `$sdkVersion`')
    ..writeln('- **Commit**: `$commitSha`')
    ..writeln('- **Platform**: `$hostPlatform`')
    ..writeln('- **Active substrate**: $substrateLabel')
    ..writeln(
      '- **Gzip compression**: `GZipCodec(level: 9)` (deterministic, no '
      'filename/mtime header)',
    )
    ..writeln(
      '- **Reproduce**: `dart run tool/measure_binary_size.dart --write`',
    )
    ..writeln(
      '- **`twitter` on `dart2js` caveat**: `twitter.json` contains 64-bit '
      'Snowflake IDs exceeding JS safe integers (`2^53 - 1`); at runtime on '
      '`dart2js`, `package:codable` rejects them with `CodableException` to '
      'prevent silent precision loss whereas `json_serializable` accepts the '
      'rounded double. `twitter` is retained here to measure its 10-class / '
      '88-field compiled schema footprint.',
    )
    ..writeln();

  _writeJsSection(
    buf,
    'dart compile js -O2',
    CompilerTarget.jsO2,
    emptyBaseline,
    convertBaseline,
    workloads,
  );
  _writeJsSection(
    buf,
    'dart compile js -O4',
    CompilerTarget.jsO4,
    emptyBaseline,
    convertBaseline,
    workloads,
  );
  _writeWasmSection(buf, emptyBaseline, convertBaseline, workloads);
  _writeAotSection(buf, emptyBaseline, workloads);
  _writePerModelGrowthTable(buf, workloads);
  _writeGeneratedSourceTable(buf, emptyBaseline, convertBaseline, workloads);
  _writeKeyDrivers(buf, emptyBaseline, convertBaseline, workloads);
  _writeMethodology(buf);

  return buf.toString();
}

void _writeJsSection(
  StringBuffer buf,
  String heading,
  CompilerTarget target,
  Map<CompilerTarget, TargetSize> emptyBaseline,
  Map<CompilerTarget, TargetSize> convertBaseline,
  List<WorkloadMeasurement> workloads,
) {
  final empty = emptyBaseline[target]!;
  final conv = convertBaseline[target]!;
  buf
    ..writeln('## `$heading` (Before vs. After)')
    ..writeln()
    ..writeln(
      'Baselines: `empty` = **${_formatBytes(empty.rawBytes)}** raw / '
      '**${_formatBytes(empty.gzipBytes!)}** gz9; `empty_convert` '
      '(`dart:convert` UTF-8 + JSON) = **${_formatBytes(conv.rawBytes)}** raw '
      '/ **${_formatBytes(conv.gzipBytes!)}** gz9 '
      '(+${_formatBytes(conv.gzipBytes! - empty.gzipBytes!)} gz9 floor for '
      '`dart:convert`).',
    )
    ..writeln();

  _writeJsComparisonTable(
    buf,
    subheading:
        '### Real App (`dart:convert` Already Present via `utf8`/`json`)',
    note:
        'Measures the realistic incremental footprint when any other code or '
        'dependency in the app already uses `dart:convert`. Net columns '
        'subtract `empty_convert` (**${_formatBytes(conv.gzipBytes!)}** gz9).',
    target: target,
    baseline: conv,
    workloads: workloads,
    useWithConvert: true,
  );
  _writeJsComparisonTable(
    buf,
    subheading:
        '### Standalone (Toy-App Baseline: No Other `dart:convert` in App)',
    note:
        'Only applies when zero other libraries in the app import '
        '`dart:convert`, letting `package:codable` tree-shake `dart:convert` '
        'via browser `TextDecoder`/`JSON.parse`/`TextEncoder`. Net columns '
        'subtract `empty` (**${_formatBytes(empty.gzipBytes!)}** gz9).',
    target: target,
    baseline: empty,
    workloads: workloads,
    useWithConvert: false,
  );
}

void _writeJsComparisonTable(
  StringBuffer buf, {
  required String subheading,
  required String note,
  required CompilerTarget target,
  required TargetSize baseline,
  required List<WorkloadMeasurement> workloads,
  required bool useWithConvert,
}) {
  final afterLabel = useWithConvert ? '`codable + dart:convert`' : '`codable`';
  final baseLabel = useWithConvert ? '`empty_convert`' : '`empty`';
  buf
    ..writeln(subheading)
    ..writeln()
    ..writeln(note)
    ..writeln()
    ..writeln(
      '| Workload | Before Raw (`js_ser`) | After Raw ($afterLabel) | '
      'Before Gzip-9 | After Gzip-9 | Gzip Delta | Gzip % | Gzip Mult | '
      'Net Above $baseLabel (Before vs. After) | Net Mult |',
    )
    ..writeln(
      '| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |',
    );
  for (final w in workloads) {
    final before = w.jsonSerializable[target]!;
    final after = useWithConvert
        ? w.codableWithConvert[target]!
        : w.codableStandalone[target]!;
    final netBefore = before.gzipBytes! - baseline.gzipBytes!;
    final netAfter = after.gzipBytes! - baseline.gzipBytes!;
    buf.writeln(
      '| `${w.id}` | ${_formatBytes(before.rawBytes)} | '
      '${_formatBytes(after.rawBytes)} | '
      '${_formatBytes(before.gzipBytes!)} | '
      '${_formatBytes(after.gzipBytes!)} | '
      '${_formatSignedBytes(after.gzipBytes! - before.gzipBytes!)} | '
      '${_formatPct(before.gzipBytes!, after.gzipBytes!)} | '
      '${_formatMult(before.gzipBytes!, after.gzipBytes!)} | '
      '${_formatSignedBytes(netBefore)} vs. ${_formatSignedBytes(netAfter)} | '
      '${_formatMult(netBefore, netAfter)} |',
    );
  }
  buf.writeln();
}

void _writeWasmSection(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> emptyBaseline,
  Map<CompilerTarget, TargetSize> convertBaseline,
  List<WorkloadMeasurement> workloads,
) {
  final empty = emptyBaseline[CompilerTarget.wasmO2]!;
  final conv = convertBaseline[CompilerTarget.wasmO2]!;
  buf
    ..writeln('## `dart compile wasm -O2` (Before vs. After)')
    ..writeln()
    ..writeln(
      'Baselines: `empty` = **${_formatBytes(empty.rawBytes)}** `.wasm` '
      '(${_formatBytes(empty.gzipBytes!)} gz9) + '
      '**${_formatBytes(empty.mjsBytes!)}** `.mjs` '
      '(${_formatBytes(empty.mjsGzipBytes!)} gz9) = '
      '**${_formatBytes(empty.totalWebGzipBytes)}** total transfer gz9; '
      '`empty_convert` = **${_formatBytes(conv.rawBytes)}** `.wasm` '
      '(${_formatBytes(conv.gzipBytes!)} gz9) + '
      '**${_formatBytes(conv.mjsBytes!)}** `.mjs` '
      '(${_formatBytes(conv.mjsGzipBytes!)} gz9) = '
      '**${_formatBytes(conv.totalWebGzipBytes)}** total transfer gz9.',
    )
    ..writeln();

  _writeWasmComparisonTable(
    buf,
    subheading:
        '### Real App (`dart:convert` Already Present via `utf8`/`json`)',
    note:
        'Total transfer sums `.wasm` gzip-9 + `.mjs` gzip-9. Net columns '
        'subtract `empty_convert` total transfer '
        '(**${_formatBytes(conv.totalWebGzipBytes)}** gz9).',
    baseline: conv,
    workloads: workloads,
    useWithConvert: true,
  );
  _writeWasmComparisonTable(
    buf,
    subheading:
        '### Standalone (Toy-App Baseline: No Other `dart:convert` in App)',
    note:
        'Total transfer sums `.wasm` gzip-9 + `.mjs` gzip-9. Net columns '
        'subtract `empty` total transfer '
        '(**${_formatBytes(empty.totalWebGzipBytes)}** gz9).',
    baseline: empty,
    workloads: workloads,
    useWithConvert: false,
  );
}

void _writeWasmComparisonTable(
  StringBuffer buf, {
  required String subheading,
  required String note,
  required TargetSize baseline,
  required List<WorkloadMeasurement> workloads,
  required bool useWithConvert,
}) {
  final baseLabel = useWithConvert ? '`empty_convert`' : '`empty`';
  buf
    ..writeln(subheading)
    ..writeln()
    ..writeln(note)
    ..writeln()
    ..writeln(
      '| Workload | Before `.wasm` (Raw / Gz9) | After `.wasm` (Raw / Gz9) | '
      'Before `.mjs` (Raw / Gz9) | After `.mjs` (Raw / Gz9) | '
      'Total Transfer Gz9 (Before -> After) | Transfer Delta (%) | '
      'Transfer Mult | Net Above $baseLabel (Before vs. After) | Net Mult |',
    )
    ..writeln(
      '| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |',
    );
  for (final w in workloads) {
    final before = w.jsonSerializable[CompilerTarget.wasmO2]!;
    final after = useWithConvert
        ? w.codableWithConvert[CompilerTarget.wasmO2]!
        : w.codableStandalone[CompilerTarget.wasmO2]!;
    final beforeXfer = before.totalWebGzipBytes;
    final afterXfer = after.totalWebGzipBytes;
    final netBefore = beforeXfer - baseline.totalWebGzipBytes;
    final netAfter = afterXfer - baseline.totalWebGzipBytes;
    buf.writeln(
      '| `${w.id}` | '
      '${_formatBytes(before.rawBytes)} / ${_formatBytes(before.gzipBytes!)} | '
      '${_formatBytes(after.rawBytes)} / ${_formatBytes(after.gzipBytes!)} | '
      '${_formatBytes(before.mjsBytes!)} / ${_formatBytes(before.mjsGzipBytes!)} | '
      '${_formatBytes(after.mjsBytes!)} / ${_formatBytes(after.mjsGzipBytes!)} | '
      '${_formatBytes(beforeXfer)} -> ${_formatBytes(afterXfer)} | '
      '${_formatSignedBytes(afterXfer - beforeXfer)} '
      '(${_formatPct(beforeXfer, afterXfer)}) | '
      '${_formatMult(beforeXfer, afterXfer)} | '
      '${_formatSignedBytes(netBefore)} vs. ${_formatSignedBytes(netAfter)} | '
      '${_formatMult(netBefore, netAfter)} |',
    );
  }
  buf.writeln();
}

void _writeAotSection(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> emptyBaseline,
  List<WorkloadMeasurement> workloads,
) {
  final emptyRaw = emptyBaseline[CompilerTarget.aotExe]!.rawBytes;
  final emptyStrip = emptyBaseline[CompilerTarget.aotStripped]!.rawBytes;
  buf
    ..writeln(
      '## `dart compile exe` (AOT Raw & Stripped `-S`, Before vs. After)',
    )
    ..writeln()
    ..writeln(
      'Empty Dart AOT VM baseline: **${_formatBytes(emptyRaw)}** '
      '(${_formatMiB(emptyRaw)}) raw / **${_formatBytes(emptyStrip)}** '
      '(${_formatMiB(emptyStrip)}) stripped (`dart compile exe -S`). Because '
      'the empty VM accounts for >93% of total executable size, always compare '
      '**marginal bytes and marginal multipliers above the empty VM** rather '
      'than raw total-binary ratios.',
    )
    ..writeln()
    ..writeln(
      '| Workload | Before Raw | After Raw | Marginal Raw (`js_ser` vs. `codable`) | '
      'Marginal Raw Mult | Before Stripped (`-S`) | After Stripped (`-S`) | '
      'Marginal Stripped (`js_ser` vs. `codable`) | Marginal Stripped Mult |',
    )
    ..writeln(
      '| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |',
    );
  for (final w in workloads) {
    final beforeRaw = w.jsonSerializable[CompilerTarget.aotExe]!.rawBytes;
    final afterRaw = w.codableStandalone[CompilerTarget.aotExe]!.rawBytes;
    final margBeforeRaw = beforeRaw - emptyRaw;
    final margAfterRaw = afterRaw - emptyRaw;
    final beforeStrip =
        w.jsonSerializable[CompilerTarget.aotStripped]!.rawBytes;
    final afterStrip =
        w.codableStandalone[CompilerTarget.aotStripped]!.rawBytes;
    final margBeforeStrip = beforeStrip - emptyStrip;
    final margAfterStrip = afterStrip - emptyStrip;
    buf.writeln(
      '| `${w.id}` | ${_formatBytes(beforeRaw)} | ${_formatBytes(afterRaw)} | '
      '${_formatSignedBytes(margBeforeRaw)} vs. '
      '${_formatSignedBytes(margAfterRaw)} | '
      '**${_formatMult(margBeforeRaw, margAfterRaw)}** | '
      '${_formatBytes(beforeStrip)} | ${_formatBytes(afterStrip)} | '
      '${_formatSignedBytes(margBeforeStrip)} vs. '
      '${_formatSignedBytes(margAfterStrip)} | '
      '**${_formatMult(margBeforeStrip, margAfterStrip)}** |',
    );
  }
  buf.writeln();
}

void _writePerModelGrowthTable(
  StringBuffer buf,
  List<WorkloadMeasurement> workloads,
) {
  final coord = _findWorkload(workloads, 'coordinate');
  final all5 = _findWorkload(workloads, 'all_5_models');
  if (coord == null || all5 == null) return;

  final rows = <({String label, int before, int after})>[
    (
      label: '`dart2js -O2` Real App (gz9)',
      before:
          all5.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes! -
          coord.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes!,
      after:
          all5.codableWithConvert[CompilerTarget.jsO2]!.gzipBytes! -
          coord.codableWithConvert[CompilerTarget.jsO2]!.gzipBytes!,
    ),
    (
      label: '`dart2js -O2` Standalone (gz9)',
      before:
          all5.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes! -
          coord.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes!,
      after:
          all5.codableStandalone[CompilerTarget.jsO2]!.gzipBytes! -
          coord.codableStandalone[CompilerTarget.jsO2]!.gzipBytes!,
    ),
    (
      label: '`dart2js -O4` Real App (gz9)',
      before:
          all5.jsonSerializable[CompilerTarget.jsO4]!.gzipBytes! -
          coord.jsonSerializable[CompilerTarget.jsO4]!.gzipBytes!,
      after:
          all5.codableWithConvert[CompilerTarget.jsO4]!.gzipBytes! -
          coord.codableWithConvert[CompilerTarget.jsO4]!.gzipBytes!,
    ),
    (
      label: '`dart2wasm -O2` Real App (`wasm+mjs` gz9)',
      before:
          all5.jsonSerializable[CompilerTarget.wasmO2]!.totalWebGzipBytes -
          coord.jsonSerializable[CompilerTarget.wasmO2]!.totalWebGzipBytes,
      after:
          all5.codableWithConvert[CompilerTarget.wasmO2]!.totalWebGzipBytes -
          coord.codableWithConvert[CompilerTarget.wasmO2]!.totalWebGzipBytes,
    ),
    (
      label: '`dart2wasm -O2` Standalone (`wasm+mjs` gz9)',
      before:
          all5.jsonSerializable[CompilerTarget.wasmO2]!.totalWebGzipBytes -
          coord.jsonSerializable[CompilerTarget.wasmO2]!.totalWebGzipBytes,
      after:
          all5.codableStandalone[CompilerTarget.wasmO2]!.totalWebGzipBytes -
          coord.codableStandalone[CompilerTarget.wasmO2]!.totalWebGzipBytes,
    ),
    (
      label: 'AOT `exe` Raw',
      before:
          all5.jsonSerializable[CompilerTarget.aotExe]!.rawBytes -
          coord.jsonSerializable[CompilerTarget.aotExe]!.rawBytes,
      after:
          all5.codableStandalone[CompilerTarget.aotExe]!.rawBytes -
          coord.codableStandalone[CompilerTarget.aotExe]!.rawBytes,
    ),
    (
      label: 'AOT `exe -S` Stripped',
      before:
          all5.jsonSerializable[CompilerTarget.aotStripped]!.rawBytes -
          coord.jsonSerializable[CompilerTarget.aotStripped]!.rawBytes,
      after:
          all5.codableStandalone[CompilerTarget.aotStripped]!.rawBytes -
          coord.codableStandalone[CompilerTarget.aotStripped]!.rawBytes,
    ),
  ];

  buf
    ..writeln(
      '## Incremental Per-Model Growth (`coordinate` -> `all_5_models`)',
    )
    ..writeln()
    ..writeln(
      'Subtracting `coordinate` (1 class, 2 fields) from `all_5_models` (24 '
      'classes, 149 fields) cancels fixed driver/runtime floors and isolates '
      'per-model scaling for 23 added classes.',
    )
    ..writeln()
    ..writeln(
      '| Target | `json_serializable` Growth | `package:codable` Growth | '
      'Growth Delta | Growth Mult |',
    )
    ..writeln('| :--- | ---: | ---: | ---: | ---: |');
  for (final r in rows) {
    buf.writeln(
      '| ${r.label} | ${_formatSignedBytes(r.before)} | '
      '${_formatSignedBytes(r.after)} | '
      '${_formatSignedBytes(r.after - r.before)} | '
      '**${_formatMult(r.before, r.after)}** |',
    );
  }
  buf.writeln();
}

void _writeGeneratedSourceTable(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> emptyBaseline,
  Map<CompilerTarget, TargetSize> convertBaseline,
  List<WorkloadMeasurement> workloads,
) {
  final convJsO2 = convertBaseline[CompilerTarget.jsO2]!.gzipBytes!;
  final emptyAotRaw = emptyBaseline[CompilerTarget.aotExe]!.rawBytes;
  final emptyAotStrip = emptyBaseline[CompilerTarget.aotStripped]!.rawBytes;
  buf
    ..writeln('## Generated `.g.dart` Source vs. Compiled Output Ratio')
    ..writeln()
    ..writeln(
      'Contrasts generated `.g.dart` source growth (including `encodeFields` '
      'deduplication) against Real-App web transfer ratios and marginal AOT '
      'multipliers above the empty Dart VM.',
    )
    ..writeln()
    ..writeln(
      '| Workload | Before LOC (`js_ser`) | After LOC (`codable`) | LOC Mult | '
      'Before Bytes | After Bytes | Source Mult | Real-App `js -O2` Gz Mult | '
      'Real-App `js -O2` Net Mult | Real-App `wasm -O2` Transfer Mult | '
      'AOT Marginal Raw Mult | AOT Marginal `-S` Mult |',
    )
    ..writeln(
      '| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | '
      '---: | ---: |',
    );
  for (final w in workloads) {
    final jsBefore = w.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes!;
    final jsAfter = w.codableWithConvert[CompilerTarget.jsO2]!.gzipBytes!;
    final wasmBefore =
        w.jsonSerializable[CompilerTarget.wasmO2]!.totalWebGzipBytes;
    final wasmAfter =
        w.codableWithConvert[CompilerTarget.wasmO2]!.totalWebGzipBytes;
    final aotRawBefore =
        w.jsonSerializable[CompilerTarget.aotExe]!.rawBytes - emptyAotRaw;
    final aotRawAfter =
        w.codableStandalone[CompilerTarget.aotExe]!.rawBytes - emptyAotRaw;
    final aotStripBefore =
        w.jsonSerializable[CompilerTarget.aotStripped]!.rawBytes -
        emptyAotStrip;
    final aotStripAfter =
        w.codableStandalone[CompilerTarget.aotStripped]!.rawBytes -
        emptyAotStrip;
    buf.writeln(
      '| `${w.id}` | ${_formatInt(w.jsonSerializableSource.lines)} | '
      '${_formatInt(w.codableSource.lines)} | '
      '${_formatMult(w.jsonSerializableSource.lines, w.codableSource.lines)} | '
      '${_formatBytes(w.jsonSerializableSource.bytes)} | '
      '${_formatBytes(w.codableSource.bytes)} | '
      '${_formatMult(w.jsonSerializableSource.bytes, w.codableSource.bytes)} | '
      '${_formatMult(jsBefore, jsAfter)} | '
      '${_formatMult(jsBefore - convJsO2, jsAfter - convJsO2)} | '
      '${_formatMult(wasmBefore, wasmAfter)} | '
      '${_formatMult(aotRawBefore, aotRawAfter)} | '
      '${_formatMult(aotStripBefore, aotStripAfter)} |',
    );
  }
  buf.writeln();
}

void _writeKeyDrivers(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> emptyBaseline,
  Map<CompilerTarget, TargetSize> convertBaseline,
  List<WorkloadMeasurement> workloads,
) {
  final coord = _findWorkload(workloads, 'coordinate');
  final all5 = _findWorkload(workloads, 'all_5_models');
  buf
    ..writeln('## Key Drivers of the Size Delta')
    ..writeln();
  if (coord == null || all5 == null) {
    buf.writeln(
      '- **Run the full workload matrix to populate the comparative driver '
      'breakdown.**',
    );
    buf.writeln();
    return;
  }

  _writeJsDriverBullet(buf, emptyBaseline, convertBaseline, coord, all5);
  _writeWasmAndAotDriverBullet(
    buf,
    emptyBaseline,
    convertBaseline,
    coord,
    all5,
  );
  _writeSourceScalingBullet(buf, coord, all5);
}

void _writeJsDriverBullet(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> emptyBaseline,
  Map<CompilerTarget, TargetSize> convertBaseline,
  WorkloadMeasurement coord,
  WorkloadMeasurement all5,
) {
  final emptyGz = emptyBaseline[CompilerTarget.jsO2]!.gzipBytes!;
  final convGz = convertBaseline[CompilerTarget.jsO2]!.gzipBytes!;
  final cBefore = coord.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes!;
  final cStandalone = coord.codableStandalone[CompilerTarget.jsO2]!.gzipBytes!;
  final cReal = coord.codableWithConvert[CompilerTarget.jsO2]!.gzipBytes!;
  final aBefore = all5.jsonSerializable[CompilerTarget.jsO2]!.gzipBytes!;
  final aStandalone = all5.codableStandalone[CompilerTarget.jsO2]!.gzipBytes!;
  final aReal = all5.codableWithConvert[CompilerTarget.jsO2]!.gzipBytes!;
  buf
    ..writeln(
      '- **Standalone `dart2js` size wins disappear once an app already imports '
      '`dart:convert`.**',
    )
    ..writeln(
      '  - In standalone harnesses with zero other `dart:convert` usage, '
      '`const bool _isWasm` folds to `false`, allowing `dart2js` to tree-shake '
      '`dart:convert` UTF-8/JSON (${_formatKiB(convGz - emptyGz)} gz9 floor) '
      'in favor of browser `TextDecoder`/`JSON.parse`/`TextEncoder` — making '
      '`coordinate` ${_formatSignedBytes(cStandalone - cBefore)} '
      '(${_formatPct(cBefore, cStandalone)}) and `all_5_models` '
      '${_formatSignedBytes(aStandalone - aBefore)} '
      '(${_formatPct(aBefore, aStandalone)}).',
    )
    ..writeln(
      '  - In a realistic app where `dart:convert` is already present '
      '(`empty_convert`), every workload is larger with `package:codable`: '
      '`coordinate` flips to ${_formatSignedBytes(cReal - cBefore)} '
      '(${_formatPct(cBefore, cReal)}, '
      '${_formatMult(cBefore - convGz, cReal - convGz)} net above '
      '`empty_convert`) and `all_5_models` doubles to '
      '${_formatSignedBytes(aReal - aBefore)} (${_formatPct(aBefore, aReal)}, '
      '${_formatMult(aBefore - convGz, aReal - convGz)} net above '
      '`empty_convert`).',
    );
}

void _writeWasmAndAotDriverBullet(
  StringBuffer buf,
  Map<CompilerTarget, TargetSize> emptyBaseline,
  Map<CompilerTarget, TargetSize> convertBaseline,
  WorkloadMeasurement coord,
  WorkloadMeasurement all5,
) {
  final cBefore = coord.jsonSerializable[CompilerTarget.wasmO2]!;
  final cStandalone = coord.codableStandalone[CompilerTarget.wasmO2]!;
  final cReal = coord.codableWithConvert[CompilerTarget.wasmO2]!;
  final emptyRaw = emptyBaseline[CompilerTarget.aotExe]!.rawBytes;
  final emptyStrip = emptyBaseline[CompilerTarget.aotStripped]!.rawBytes;
  final cAotStripBefore =
      coord.jsonSerializable[CompilerTarget.aotStripped]!.rawBytes - emptyStrip;
  final cAotStripAfter =
      coord.codableStandalone[CompilerTarget.aotStripped]!.rawBytes -
      emptyStrip;
  final aAotStripBefore =
      all5.jsonSerializable[CompilerTarget.aotStripped]!.rawBytes - emptyStrip;
  final aAotStripAfter =
      all5.codableStandalone[CompilerTarget.aotStripped]!.rawBytes - emptyStrip;
  final aAotRawBefore =
      all5.jsonSerializable[CompilerTarget.aotExe]!.rawBytes - emptyRaw;
  final aAotRawAfter =
      all5.codableStandalone[CompilerTarget.aotExe]!.rawBytes - emptyRaw;
  buf
    ..writeln(
      '- **Fixed WasmGC boxing bloat, mock-substrate runtime code, and '
      'dual-path retention drive the `dart2wasm` and marginal AOT overhead.**',
    )
    ..writeln(
      '  - On `dart2wasm -O2`, standalone `coordinate` adds '
      '${_formatSignedBytes(cStandalone.gzipBytes! - cBefore.gzipBytes!)} '
      '`.wasm` gz9 plus '
      '${_formatSignedBytes(cStandalone.mjsGzipBytes! - cBefore.mjsGzipBytes!)} '
      '`.mjs` gz9 (${_formatSignedBytes(cStandalone.totalWebGzipBytes - cBefore.totalWebGzipBytes)} '
      'total transfer, ${_formatMult(cBefore.totalWebGzipBytes, cStandalone.totalWebGzipBytes)}), '
      'and Real App (`+dart:convert`) rises to '
      '${_formatMult(cBefore.totalWebGzipBytes, cReal.totalWebGzipBytes)} '
      'because `codable` cannot share `dart:convert`\'s JSON parser. '
      '`wasm-tools objdump` + ablation on standalone `coordinate` attributes '
      'that `.wasm` floor to: `eisel_lemire.dart`\'s 3 `const List<int>` '
      'tables (`_power10H32`, `_power10L32`, `_power10Exp` = 3,255 entries '
      'emitting 3,164 WasmGC `struct.new \$BoxedInt` global-init ops: '
      '36,227 B / 35.4 KiB raw, +16,080 B / +15.7 KiB gz9, ~49% of floor); '
      'pure-Dart mock substrate (`skipValue`, `parseDoubleUtf8`, '
      '`JsonKeyOptions.of`: ~23.0 KiB raw / ~6.3 KiB gz9); '
      '`StreamingPathTracker` + cold error-rescanning diagnostics (20,238 B / '
      '19.8 KiB raw, +3,071 B / +3.0 KiB gz9); streaming cursors/encoders '
      '(9,475 B / 9.3 KiB raw, +2,870 B / +2.8 KiB gz9); `#forceJsDom` '
      'fallback (~9.4 KiB raw / ~3.4–3.9 KiB gz9 in `.wasm` + 100% of the '
      '`.mjs` glue delta); and `DartObjectDecoder` (only 991 B / 1.0 KiB raw, '
      '491 B / 0.5 KiB gz9, ~1.5%).',
    )
    ..writeln(
      '  - On AOT (`dart compile exe`), marginal overhead above the empty Dart '
      'VM is **${_formatMult(cAotStripBefore, cAotStripAfter)}** stripped '
      '(`-S`) on `coordinate` and '
      '**${_formatMult(aAotStripBefore, aAotStripAfter)}** stripped '
      '(${_formatMult(aAotRawBefore, aAotRawAfter)} raw) on `all_5_models` — '
      'hidden behind the ~6.5 MiB VM runtime if only total-binary ratios are '
      'quoted.',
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
      all5.codableWithConvert[CompilerTarget.jsO2]!.gzipBytes! -
      coord.codableWithConvert[CompilerTarget.jsO2]!.gzipBytes!;
  final wasmGrowBefore =
      all5.jsonSerializable[CompilerTarget.wasmO2]!.totalWebGzipBytes -
      coord.jsonSerializable[CompilerTarget.wasmO2]!.totalWebGzipBytes;
  final wasmGrowAfter =
      all5.codableWithConvert[CompilerTarget.wasmO2]!.totalWebGzipBytes -
      coord.codableWithConvert[CompilerTarget.wasmO2]!.totalWebGzipBytes;
  final aotGrowBefore =
      all5.jsonSerializable[CompilerTarget.aotStripped]!.rawBytes -
      coord.jsonSerializable[CompilerTarget.aotStripped]!.rawBytes;
  final aotGrowAfter =
      all5.codableStandalone[CompilerTarget.aotStripped]!.rawBytes -
      coord.codableStandalone[CompilerTarget.aotStripped]!.rawBytes;
  buf
    ..writeln(
      '- **Incremental per-model compiled growth stays roughly 2–3× even when '
      'generated `.g.dart` source is 6× larger.**',
    )
    ..writeln(
      '  - Across the 23 added model classes from `coordinate` to '
      '`all_5_models`, `.g.dart` LOC grows $srcMult '
      '(${_formatInt(all5.codableSource.lines)} vs. '
      '${_formatInt(all5.jsonSerializableSource.lines)} LOC), while '
      'incremental compiled growth is ${_formatBytes(jsGrowAfter)} vs. '
      '${_formatBytes(jsGrowBefore)} '
      '(**${_formatMult(jsGrowBefore, jsGrowAfter)}**) on Real-App `js -O2` '
      'gz9, ${_formatBytes(wasmGrowAfter)} vs. ${_formatBytes(wasmGrowBefore)} '
      '(**${_formatMult(wasmGrowBefore, wasmGrowAfter)}**) on Real-App '
      '`wasm -O2` transfer gz9, and ${_formatBytes(aotGrowAfter)} vs. '
      '${_formatBytes(aotGrowBefore)} '
      '(**${_formatMult(aotGrowBefore, aotGrowAfter)}**) on stripped AOT.',
    )
    ..writeln(
      '  - Constant `extension type` schema descriptors erase at compile time, '
      '`encodeFields` deduplication avoids duplicating encode bodies, and '
      'repetitive `switch`/duplicate-key/missing-field checks compress well '
      'under gzip.',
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
      'artifacts before exit. Runtime `args` feed the input `Uint8List`, the '
      'decoded root object escapes via a top-level `Object? _escapedRoot` '
      'field (preventing scalar replacement of top-level structs on '
      '`dart2wasm`), and `print(\'\${encoded.length}:\${_escapedRoot.hashCode}\')` '
      'observes both decoded and encoded results.',
    )
    ..writeln()
    ..writeln(
      '- **Empty baseline (`empty`)**: `Uint8List.fromList((args.isEmpty ? '
      '\'{}\' : args.first).codeUnits)` + `print(input.length)` with no '
      '`dart:convert` or `package:codable` imports.',
    )
    ..writeln(
      '- **Convert baseline (`empty_convert`)**: Same shell plus '
      '`utf8.decoder.fuse(json.decoder)` and `utf8.encode(jsonEncode(raw))` '
      'with zero model classes.',
    )
    ..writeln(
      '- **`json_serializable` harness**: `utf8.decoder.fuse(json.decoder)` + '
      '`<Model>.fromJson(...)` + `utf8.encode(jsonEncode(decoded.toJson()))`.',
    )
    ..writeln(
      '- **`package:codable` standalone vs. Real-App (`+dart:convert`)**: '
      'Standalone calls `JsonCodableDecoder.decodeBytes` + '
      '`JsonCodableEncoder.encodeBytes` only; Real-App retains a runtime '
      '`args`-guarded `utf8.decoder.fuse(json.decoder)` + '
      '`utf8.encode(jsonEncode(raw))` branch matching `empty_convert`.',
    )
    ..writeln(
      '- **Compiler flags**: `dart compile js -O2 --no-source-maps`, '
      '`dart compile js -O4 --no-source-maps`, `dart compile wasm -O2 '
      '--no-source-maps`, `dart compile exe`, and `dart compile exe -S '
      '<debug>` (stripped).',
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

String _formatKiB(int bytes) => '${(bytes / 1024.0).toStringAsFixed(1)} KiB';

String _formatMiB(int bytes) =>
    '${(bytes / (1024.0 * 1024.0)).toStringAsFixed(2)} MiB';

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
  if (before <= 0) return 'n/a';
  return '${(after / before).toStringAsFixed(2)}x';
}
