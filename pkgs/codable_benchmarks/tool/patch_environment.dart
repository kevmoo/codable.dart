// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';

const Map<String, String> _effectiveCompilerFlags = {
  'aot': 'default',
  'wasm': '-O2',
  'js': '-O4 (bench_press#93)',
};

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

void main(List<String> args) {
  final parser = ArgParser()
    ..addOption(
      'input',
      abbr: 'i',
      defaultsTo: 'benchmark_results.json',
      help: 'Path to bench_press output JSON file.',
    )
    ..addOption(
      'stock-sdk',
      help: 'Optional path to Stock Dart binary to record stock_dart_version.',
    )
    ..addOption(
      'node-path',
      help: 'Optional path to Node.js binary to record node_version.',
    )
    ..addOption(
      'host',
      help:
          'Optional host label override (defaults unconditionally to '
          '<os>-<arch> such as linux-x64).',
    )
    ..addFlag(
      'require-clean',
      negatable: false,
      help:
          'Exit non-zero if git status --porcelain reports uncommitted '
          'non-report code changes.',
    )
    ..addFlag(
      'check-only',
      negatable: false,
      help: 'Only validate git cleanliness (do not patch any JSON file).',
    );
  final results = parser.parse(args);

  final commit = _resolveGitCommit(requireClean: results.flag('require-clean'));
  if (results.flag('check-only')) return;

  final file = File(results.option('input')!);
  if (!file.existsSync()) return;

  final data = jsonDecode(file.readAsStringSync());
  if (data is! Map<String, dynamic>) return;

  final existingEnv = data['environment'] as Map<String, dynamic>?;
  final stockVersion =
      _readSdkVersion(results.option('stock-sdk')) ??
      existingEnv?['stock_dart_version'] as String?;
  final nodeVersion =
      _readNodeVersion(results.option('node-path')) ??
      existingEnv?['node_version'] as String?;
  final arch = _detectArch(Platform.version);
  final host = _resolveSanitizedHost(results.option('host'), arch);

  data['environment'] = <String, Object?>{
    'dart_version': Platform.version,
    'stock_dart_version': ?stockVersion,
    'node_version': ?nodeVersion,
    'compiler_flags': _effectiveCompilerFlags,
    'os': Platform.operatingSystem,
    'arch': arch,
    'commit': commit,
    'host': host,
  };
  file.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(data));
}

bool _isGeneratedOutputLine(String porcelainLine) {
  if (porcelainLine.length < 4) return false;
  final rawPath = porcelainLine.substring(3).trim();
  final cleanPath = rawPath.contains(' -> ')
      ? rawPath.split(' -> ').last
      : rawPath;
  if (cleanPath == _benchmarkSummaryReadmePath) return true;
  final base = cleanPath.split('/').last;
  return _generatedOutputBasenames.contains(base);
}

String _resolveGitCommit({required bool requireClean}) {
  final headRes = Process.runSync('git', ['rev-parse', 'HEAD']);
  final sha = headRes.stdout.toString().trim();
  final statusRes = Process.runSync('git', ['status', '--porcelain']);
  final dirtyLines = statusRes.stdout
      .toString()
      .split('\n')
      .where((line) => line.trim().isNotEmpty && !_isGeneratedOutputLine(line))
      .toList();
  final isDirty = dirtyLines.isNotEmpty;
  if (isDirty && requireClean) {
    stderr.writeln(
      'Error: Working tree has uncommitted code changes and --require-clean '
      'was passed:\n  ${dirtyLines.join('\n  ')}\n'
      'Commit changes first so benchmark provenance is reproducible.',
    );
    exit(1);
  }
  return isDirty ? '$sha-dirty' : sha;
}

String _resolveSanitizedHost(String? explicitHost, String arch) {
  final trimmed = explicitHost?.trim();
  if (trimmed != null && trimmed.isNotEmpty) return trimmed;
  return '${Platform.operatingSystem}-$arch';
}

String? _readSdkVersion(String? stockSdkBin) {
  if (stockSdkBin == null || stockSdkBin.isEmpty) return null;
  if (!File(stockSdkBin).existsSync()) return null;
  final verRes = Process.runSync(stockSdkBin, ['--version']);
  final rawOut = '${verRes.stdout}\n${verRes.stderr}'.trim();
  if (rawOut.isEmpty) return null;
  return rawOut.replaceFirst(RegExp(r'^Dart SDK version:\s*'), '');
}

String? _readNodeVersion(String? explicitNodePath) {
  final home =
      Platform.environment['HOME'] ?? Platform.environment['USERPROFILE'] ?? '';
  final candidates = <String>[
    if (explicitNodePath != null && explicitNodePath.isNotEmpty)
      explicitNodePath,
    if (home.isNotEmpty) '$home/.local/share/mise/installs/node/24/bin/node',
    'node',
  ];
  for (final candidate in candidates) {
    if (candidate != 'node' && !File(candidate).existsSync()) continue;
    try {
      final res = Process.runSync(candidate, ['--version']);
      if (res.exitCode == 0) {
        final version = res.stdout.toString().trim();
        if (version.isNotEmpty) return version;
      }
    } on ProcessException {
      continue;
    }
  }
  return null;
}

String _detectArch(String version) {
  if (version.contains('arm64') || version.contains('aarch64')) {
    return 'arm64';
  }
  if (version.contains('x64') || version.contains('x86_64')) {
    return 'x64';
  }
  return 'unknown';
}
