// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';
import 'package:path/path.dart' as p;

ArgParser _buildArgParser() => ArgParser()
  ..addOption(
    'pin-cpu',
    help:
        'Optional CPU core(s) to pin to using taskset (Linux only; opt-in '
        'because pinning to a single core starves V8 concurrent GC/TurboFan).',
  )
  ..addOption(
    'processes',
    defaultsTo: '3',
    help:
        'Number of independent OS processes per benchmark target for '
        'multi-process ABBA BAAB interleaving (default: 3).',
  )
  ..addOption(
    'trials',
    defaultsTo: '15',
    help: 'Number of measurement trials per benchmark process (default: 15).',
  )
  ..addOption(
    'stock-sdk',
    help:
        'Path to Stock Dart SDK or dart executable '
        '(e.g. ~/github/flutter/bin/dart) to run a Stock Dart pass in mock '
        'substrate mode.',
  )
  ..addFlag(
    'stock-only',
    negatable: false,
    help:
        'Run only the Stock Dart pass (Tier 0 & Tier 2 in mock substrate) '
        'without requiring CODABLE_NATIVE_SDK.',
  )
  ..addOption(
    'dataset',
    abbr: 'w',
    help:
        'Run benchmarks only for a specific dataset '
        '(e.g. canada, coordinates, citm_catalog, small, twitter).',
  )
  ..addFlag(
    'streaming-only',
    negatable: false,
    help: 'Run only streaming benchmarks (decode_stream and encode_stream).',
  )
  ..addOption(
    'output-json',
    help:
        'Optional path for bench_press output JSON '
        '(defaults to benchmark_results.json).',
  )
  ..addOption(
    'output-report',
    help: 'Optional path to pass to generate_report.dart --output-report.',
  )
  ..addOption(
    'output-unified',
    help: 'Optional path to pass to generate_report.dart --output-unified.',
  )
  ..addFlag(
    'require-clean',
    negatable: false,
    help: 'Fail in patch_environment.dart if git working tree is dirty.',
  )
  ..addFlag(
    'dry-run',
    abbr: 'd',
    help: 'Print the command that would be run, then exit.',
  )
  ..addFlag('help', abbr: 'h', negatable: false, help: 'Print usage.');

int _parsePositiveInt(String raw, String name) {
  final value = int.tryParse(raw);
  if (value == null || value <= 0) {
    stderr.writeln('Error: --$name must be a positive integer (got "$raw").');
    exit(1);
  }
  return value;
}

List<String> _buildPatchEnvironmentArgs({
  required ({String sdkRoot, String dartBin})? stockSdk,
  required String? nodePath,
  required String? outputJsonPath,
  required bool requireClean,
}) => [
  'run',
  'tool/patch_environment.dart',
  if (stockSdk != null) ...['--stock-sdk', stockSdk.dartBin],
  if (nodePath != null) ...['--node-path', nodePath],
  if (outputJsonPath != null) ...['--input', outputJsonPath],
  if (requireClean) '--require-clean',
];

Future<void> main(List<String> args) async {
  final parser = _buildArgParser();
  final results = parser.parse(args);

  if (results.flag('help')) {
    print(
      'Usage: dart run tool/run_benchmarks.dart [options] '
      '[-- bench_press flags]',
    );
    print(parser.usage);
    exit(0);
  }

  final home =
      Platform.environment['HOME'] ?? Platform.environment['USERPROFILE'] ?? '';
  final nodePath =
      _findExecutable(['$home/.local/share/mise/installs/node/24/bin/node']) ??
      _which('node');
  // jsvu installs the V8 shell as `v8`, not `d8`, so probe both names before
  // falling back to PATH.
  final d8Path =
      _findExecutable([
        '$home/.jsvu/bin/d8',
        '$home/.jsvu/d8',
        '$home/.jsvu/bin/v8',
        '$home/.jsvu/v8',
      ]) ??
      _which('d8') ??
      _which('v8');

  final stockOnly = results.flag('stock-only');
  final nativeSdk = stockOnly ? null : _requireNativeSdk(home);
  final stockSdk = _resolveStockSdkOrExit(results, home, stockOnly: stockOnly);

  final scriptFile = File(Platform.script.toFilePath());
  final benchmarkPkgDir = scriptFile.parent.parent.path;
  final workspaceRoot = p.dirname(p.dirname(benchmarkPkgDir));

  final selection = _resolveBenchmarkSelection(results);
  final pinCpu = results.option('pin-cpu');
  final processes = _parsePositiveInt(
    results.option('processes')!,
    'processes',
  );
  final trials = _parsePositiveInt(results.option('trials')!, 'trials');
  final requireClean = results.flag('require-clean');
  final outputJsonArg = results.option('output-json');
  final benchJsonFile = _resolveOutputJsonFile(benchmarkPkgDir, outputJsonArg);
  final commonNonFileArgs = <String>[
    if (outputJsonArg != null) ...['-o', benchJsonFile.path],
    ...selection.nonFileArgs,
  ];
  final allBenchmarkArgs = <String>[
    ...commonNonFileArgs,
    ...selection.benchmarkFiles,
  ];
  final splitFiles = _splitFilesByJsSupport(selection.benchmarkFiles);

  if (results.flag('dry-run')) {
    _handleDryRun(
      stockOnly: stockOnly,
      benchmarkPkgDir: benchmarkPkgDir,
      nativeSdk: nativeSdk,
      stockSdk: stockSdk,
      pinCpu: pinCpu,
      nodePath: nodePath,
      d8Path: d8Path,
      processes: processes,
      trials: trials,
      allBenchmarkArgs: allBenchmarkArgs,
    );
    exit(0);
  }

  final benchJsonBackupFile = File(
    p.join(benchmarkPkgDir, '.dart_tool', 'benchmark_results.json.bak'),
  );
  final streamingJsonFile = File(
    p.join(benchmarkPkgDir, 'streaming_benchmark_results.json'),
  );

  _prepareResultFiles(
    benchmarkPkgDir: benchmarkPkgDir,
    benchJsonFile: benchJsonFile,
    benchJsonBackupFile: benchJsonBackupFile,
    streamingOnly: selection.streamingOnly,
    stockOnly: stockOnly,
    isDefaultJson: outputJsonArg == null,
    isFullSweep:
        selection.explicitFiles.isEmpty && selection.datasetFilter == null,
  );

  final runnerDartBin = nativeSdk?.dartBin ?? stockSdk!.dartBin;
  if (requireClean) {
    await _runCheckedProcess(
      runnerDartBin,
      const [
        'run',
        'tool/patch_environment.dart',
        '--require-clean',
        '--check-only',
      ],
      workingDirectory: benchmarkPkgDir,
      errorLabel: 'patch_environment.dart --require-clean',
    );
  }
  try {
    if (stockSdk != null) {
      await _runStockPass(
        stockSdk: stockSdk,
        runnerDartBin: runnerDartBin,
        workspaceRoot: workspaceRoot,
        benchmarkPkgDir: benchmarkPkgDir,
        pinCpu: pinCpu,
        nodePath: nodePath,
        d8Path: d8Path,
        processes: processes,
        trials: trials,
        commonNonFileArgs: commonNonFileArgs,
        splitFiles: splitFiles,
        restoreNative: !stockOnly,
      );
    }

    if (nativeSdk != null) {
      await _runNativePass(
        nativeSdk: nativeSdk,
        benchmarkPkgDir: benchmarkPkgDir,
        pinCpu: pinCpu,
        nodePath: nodePath,
        d8Path: d8Path,
        processes: processes,
        trials: trials,
        commonNonFileArgs: commonNonFileArgs,
        splitFiles: splitFiles,
      );
    }

    print('\n📝 Patching environment...');
    await _runCheckedProcess(
      runnerDartBin,
      _buildPatchEnvironmentArgs(
        stockSdk: stockSdk,
        nodePath: nodePath,
        outputJsonPath: outputJsonArg == null ? null : benchJsonFile.path,
        requireClean: requireClean,
      ),
      workingDirectory: benchmarkPkgDir,
      errorLabel: 'patch_environment.dart',
    );

    if (selection.streamingOnly && benchJsonFile.existsSync()) {
      benchJsonFile.copySync(streamingJsonFile.path);
    }
  } finally {
    if (selection.streamingOnly && benchJsonBackupFile.existsSync()) {
      benchJsonBackupFile.copySync(benchJsonFile.path);
      benchJsonBackupFile.deleteSync();
    }
  }

  await _generateReports(
    runnerDartBin: runnerDartBin,
    benchmarkPkgDir: benchmarkPkgDir,
    stockOnly: stockOnly,
    nativeSdk: nativeSdk,
    stockSdk: stockSdk,
    selection: selection,
    benchJsonPath: outputJsonArg == null ? null : benchJsonFile.path,
    outputReport: results.option('output-report'),
    outputUnified: results.option('output-unified'),
  );

  print('\n✅ Local benchmarks completed successfully.');
}

({String sdkRoot, String dartBin}) _requireNativeSdk(String home) {
  final sdkPath = _findNativeSdk(home);
  if (sdkPath == null) {
    stderr.writeln(
      'Error: Mandatory Dart SDK native_kernels not found.\n'
      'Set CODABLE_NATIVE_SDK, install to '
      '~/.local/share/dart-sdk-json-utf8-kernels/dart-sdk, or pass '
      '--stock-only to run Tier 0 & Tier 2 on Stock Dart.',
    );
    exit(1);
  }
  final nativeSdkRoot = p.dirname(p.dirname(p.normalize(p.absolute(sdkPath))));
  return (sdkRoot: nativeSdkRoot, dartBin: sdkPath);
}

({String sdkRoot, String dartBin})? _resolveStockSdkOrExit(
  ArgResults results,
  String home, {
  required bool stockOnly,
}) {
  final explicitStock =
      results.option('stock-sdk') ?? Platform.environment['CODABLE_STOCK_SDK'];
  if (explicitStock != null && explicitStock.isNotEmpty) {
    final resolved = _resolveStockSdk(explicitStock, home);
    if (resolved == null) {
      stderr.writeln('Error: Stock Dart SDK not found at "$explicitStock".');
      exit(1);
    }
    return resolved;
  }

  if (stockOnly) {
    final fromRunningDart = _resolveStockSdk(Platform.resolvedExecutable, home);
    if (fromRunningDart != null) return fromRunningDart;
    final fromFlutter = _resolveStockSdk('$home/github/flutter/bin/dart', home);
    if (fromFlutter != null) return fromFlutter;
    stderr.writeln(
      'Error: Could not resolve a Stock Dart SDK for --stock-only.\n'
      'Pass --stock-sdk <path> or set CODABLE_STOCK_SDK.',
    );
    exit(1);
  }

  final flutterDart = '$home/github/flutter/bin/dart';
  if (File(flutterDart).existsSync()) {
    return _resolveStockSdk(flutterDart, home);
  }
  return null;
}

({
  List<String> benchmarkFiles,
  List<String> explicitFiles,
  List<String> nonFileArgs,
  bool streamingOnly,
  String? datasetFilter,
})
_resolveBenchmarkSelection(ArgResults results) {
  final streamingOnly = results.flag('streaming-only');
  final explicitFiles = results.rest
      .where((arg) => arg.endsWith('_benchmark.dart'))
      .toList();
  final nonFileArgs = results.rest
      .where((arg) => !arg.endsWith('_benchmark.dart'))
      .toList();

  const canonicalWorkloadDatasets = [
    'coordinates',
    'canada',
    'citm_catalog',
    'small',
    'twitter',
  ];
  const canonicalStreamWorkloadDatasets = ['coordinates', 'canada'];

  final canonicalFiles = streamingOnly
      ? [
          for (final ds in canonicalStreamWorkloadDatasets) ...[
            'benchmark/decode_stream_${ds}_benchmark.dart',
            'benchmark/encode_stream_${ds}_benchmark.dart',
          ],
        ]
      : [
          for (final ds in canonicalWorkloadDatasets) ...[
            'benchmark/decode_${ds}_benchmark.dart',
            'benchmark/encode_${ds}_benchmark.dart',
          ],
          for (final ds in canonicalStreamWorkloadDatasets) ...[
            'benchmark/decode_stream_${ds}_benchmark.dart',
            'benchmark/encode_stream_${ds}_benchmark.dart',
          ],
        ];

  var benchmarkFiles = explicitFiles.isNotEmpty
      ? explicitFiles
      : canonicalFiles;
  final datasetFilter = results.option('dataset');
  if (datasetFilter != null && datasetFilter.isNotEmpty) {
    benchmarkFiles = benchmarkFiles
        .where((f) => f.contains('_${datasetFilter}_benchmark.dart'))
        .toList();
    if (benchmarkFiles.isEmpty) {
      stderr.writeln(
        'Error: No benchmark files match dataset "$datasetFilter".',
      );
      exit(1);
    }
  }
  return (
    benchmarkFiles: benchmarkFiles,
    explicitFiles: explicitFiles,
    nonFileArgs: nonFileArgs,
    streamingOnly: streamingOnly,
    datasetFilter: datasetFilter,
  );
}

File _resolveOutputJsonFile(String benchmarkPkgDir, String? outputJsonArg) {
  if (outputJsonArg == null) {
    return File(p.join(benchmarkPkgDir, 'benchmark_results.json'));
  }
  return File(
    p.isAbsolute(outputJsonArg)
        ? outputJsonArg
        : p.join(benchmarkPkgDir, outputJsonArg),
  );
}

void _handleDryRun({
  required bool stockOnly,
  required String benchmarkPkgDir,
  required ({String sdkRoot, String dartBin})? nativeSdk,
  required ({String sdkRoot, String dartBin})? stockSdk,
  required String? pinCpu,
  required String? nodePath,
  required String? d8Path,
  required int processes,
  required int trials,
  required List<String> allBenchmarkArgs,
}) {
  if (stockOnly) {
    final stockCmd = _buildBenchPressCommand(
      dartBin: stockSdk!.dartBin,
      pinCpu: pinCpu,
      nodePath: nodePath,
      d8Path: d8Path,
      extraArgs: allBenchmarkArgs,
      configPath: '.dart_tool/bench_press_stock.yaml',
    );
    print(
      'Dry-run (Stock-Only Mode — Tier 0 & Tier 2 in mock substrate, '
      'processes=$processes, trials=$trials, cwd: $benchmarkPkgDir):',
    );
    print('  1. ${stockSdk.dartBin} run tool/switch_substrate.dart mock');
    print('  2. ${stockCmd.executable} ${stockCmd.arguments.join(' ')}');
    print('  3. Leave mock substrate active (no native pass)');
    print('  4. patch_environment.dart --stock-sdk ${stockSdk.dartBin}');
    print(
      '  5. generate_report.dart --stock-only '
      '--expect-stock-sdk ${stockSdk.dartBin}',
    );
    return;
  }

  final nativeConfigFile = _writeNativeConfig(
    benchmarkPkgDir: benchmarkPkgDir,
    sdkRoot: nativeSdk!.sdkRoot,
    processes: processes,
    trials: trials,
  );
  final nativeCmd = _buildBenchPressCommand(
    dartBin: nativeSdk.dartBin,
    pinCpu: pinCpu,
    nodePath: nodePath,
    d8Path: d8Path,
    extraArgs: allBenchmarkArgs,
    configPath: nativeConfigFile.path,
  );
  _printDryRun(
    benchmarkPkgDir: benchmarkPkgDir,
    stockSdk: stockSdk,
    pinCpu: pinCpu,
    nodePath: nodePath,
    d8Path: d8Path,
    extraArgs: allBenchmarkArgs,
    nativeCmd: nativeCmd,
  );
}

void _prepareResultFiles({
  required String benchmarkPkgDir,
  required File benchJsonFile,
  required File benchJsonBackupFile,
  required bool streamingOnly,
  required bool stockOnly,
  required bool isDefaultJson,
  required bool isFullSweep,
}) {
  if (streamingOnly) {
    benchJsonBackupFile.parent.createSync(recursive: true);
    if (benchJsonFile.existsSync()) {
      benchJsonFile.copySync(benchJsonBackupFile.path);
      benchJsonFile.deleteSync();
    }
    return;
  }
  if (!benchJsonFile.existsSync()) return;
  if (!isFullSweep && !stockOnly && !_isCrossHostResultFile(benchJsonFile)) {
    return;
  }

  final reason = stockOnly
      ? 'stock-only pass'
      : (isFullSweep ? 'full sweep' : 'cross-host environment mismatch');
  print('🧹 Clearing existing ${p.basename(benchJsonFile.path)} ($reason)...');
  benchJsonFile.deleteSync();
  if (!isDefaultJson) return;

  final unifiedJsonFile = File(
    p.join(benchmarkPkgDir, 'benchmark_results_unified.json'),
  );
  if (unifiedJsonFile.existsSync()) unifiedJsonFile.deleteSync();
  final streamingUnifiedJsonFile = File(
    p.join(benchmarkPkgDir, 'streaming_benchmark_results_unified.json'),
  );
  if (streamingUnifiedJsonFile.existsSync()) {
    streamingUnifiedJsonFile.deleteSync();
  }
}

bool _isJsExcludedFile(String path) => path.contains('_twitter_benchmark.dart');

({List<String> allRuntimes, List<String> noJs}) _splitFilesByJsSupport(
  List<String> benchmarkFiles,
) => (
  allRuntimes: benchmarkFiles.where((f) => !_isJsExcludedFile(f)).toList(),
  noJs: benchmarkFiles.where(_isJsExcludedFile).toList(),
);

Future<void> _runSplitBenchPressPass({
  required String sdkAxisName,
  required ({String sdkRoot, String dartBin}) sdk,
  required String configPrefix,
  required String benchmarkPkgDir,
  required String? pinCpu,
  required String? nodePath,
  required String? d8Path,
  required int processes,
  required int trials,
  required List<String> commonNonFileArgs,
  required ({List<String> allRuntimes, List<String> noJs}) splitFiles,
  required String errorLabel,
}) async {
  final configsToDelete = <File>[];
  try {
    if (splitFiles.allRuntimes.isNotEmpty) {
      final fullConfig = _writeBenchPressConfig(
        benchmarkPkgDir: benchmarkPkgDir,
        fileName: '$configPrefix.yaml',
        sdkAxisName: sdkAxisName,
        sdkRoot: sdk.sdkRoot,
        runtimes: const ['aot', 'wasm', 'js'],
        processes: processes,
        trials: trials,
      );
      configsToDelete.add(fullConfig);
      final cmd = _buildBenchPressCommand(
        dartBin: sdk.dartBin,
        pinCpu: pinCpu,
        nodePath: nodePath,
        d8Path: d8Path,
        extraArgs: [...commonNonFileArgs, ...splitFiles.allRuntimes],
        configPath: fullConfig.path,
      );
      await _runCheckedProcess(
        cmd.executable,
        cmd.arguments,
        workingDirectory: benchmarkPkgDir,
        errorLabel: errorLabel,
      );
    }

    if (splitFiles.noJs.isNotEmpty) {
      print(
        'ℹ️ Running ${splitFiles.noJs.join(', ')} on AOT + Wasm only '
        '(excluded on dart2js: twitter.json 64-bit Snowflake IDs > 2^53 - 1 '
        'intentionally throw CodableException in JS DOM readInt()).',
      );
      final noJsConfig = _writeBenchPressConfig(
        benchmarkPkgDir: benchmarkPkgDir,
        fileName: '${configPrefix}_no_js.yaml',
        sdkAxisName: sdkAxisName,
        sdkRoot: sdk.sdkRoot,
        runtimes: const ['aot', 'wasm'],
        processes: processes,
        trials: trials,
      );
      configsToDelete.add(noJsConfig);
      final cmd = _buildBenchPressCommand(
        dartBin: sdk.dartBin,
        pinCpu: pinCpu,
        nodePath: nodePath,
        d8Path: d8Path,
        extraArgs: [...commonNonFileArgs, ...splitFiles.noJs],
        configPath: noJsConfig.path,
      );
      await _runCheckedProcess(
        cmd.executable,
        cmd.arguments,
        workingDirectory: benchmarkPkgDir,
        errorLabel: '$errorLabel (AOT + Wasm)',
      );
    }
  } finally {
    for (final file in configsToDelete) {
      if (file.existsSync()) file.deleteSync();
    }
  }
}

Future<void> _runNativePass({
  required ({String sdkRoot, String dartBin}) nativeSdk,
  required String benchmarkPkgDir,
  required String? pinCpu,
  required String? nodePath,
  required String? d8Path,
  required int processes,
  required int trials,
  required List<String> commonNonFileArgs,
  required ({List<String> allRuntimes, List<String> noJs}) splitFiles,
}) async {
  // The checked-in bench_press.yaml pins the `native_kernels` sdk axis to a
  // hardcoded path. Generate a config pinned to the resolved SDK so
  // CODABLE_NATIVE_SDK always matches the measured binary.
  print('🚀 Running native_kernels benchmarks (Tier 1 & Tier 3)...');
  await _runSplitBenchPressPass(
    sdkAxisName: 'native_kernels',
    sdk: nativeSdk,
    configPrefix: 'bench_press_native',
    benchmarkPkgDir: benchmarkPkgDir,
    pinCpu: pinCpu,
    nodePath: nodePath,
    d8Path: d8Path,
    processes: processes,
    trials: trials,
    commonNonFileArgs: commonNonFileArgs,
    splitFiles: splitFiles,
    errorLabel: 'Benchmark run',
  );
}

Future<void> _generateReports({
  required String runnerDartBin,
  required String benchmarkPkgDir,
  required bool stockOnly,
  required ({String sdkRoot, String dartBin})? nativeSdk,
  required ({String sdkRoot, String dartBin})? stockSdk,
  required ({
    List<String> benchmarkFiles,
    List<String> explicitFiles,
    List<String> nonFileArgs,
    bool streamingOnly,
    String? datasetFilter,
  })
  selection,
  required String? benchJsonPath,
  required String? outputReport,
  required String? outputUnified,
}) async {
  print('\n📊 Generating reports...');
  final hasNonStream = selection.benchmarkFiles.any(
    (f) => !f.contains('_stream_'),
  );
  final hasStream = selection.benchmarkFiles.any((f) => f.contains('_stream_'));

  if (!selection.streamingOnly && hasNonStream) {
    await _runCheckedProcess(
      runnerDartBin,
      _buildMainReportArgs(
        stockOnly: stockOnly,
        nativeSdk: nativeSdk,
        stockSdk: stockSdk,
        benchJsonPath: benchJsonPath,
        outputReport: outputReport,
        outputUnified: outputUnified,
      ),
      workingDirectory: benchmarkPkgDir,
      errorLabel: 'generate_report.dart',
    );
  }

  if (selection.streamingOnly || (hasStream && outputReport == null)) {
    await _runCheckedProcess(
      runnerDartBin,
      _buildStreamingReportArgs(
        stockOnly: stockOnly,
        streamingOnly: selection.streamingOnly,
        nativeSdk: nativeSdk,
        stockSdk: stockSdk,
        benchJsonPath: benchJsonPath,
        outputReport: outputReport,
        outputUnified: outputUnified,
      ),
      workingDirectory: benchmarkPkgDir,
      errorLabel: 'generate_report.dart --streaming',
    );
  }
}

List<String> _buildMainReportArgs({
  required bool stockOnly,
  required ({String sdkRoot, String dartBin})? nativeSdk,
  required ({String sdkRoot, String dartBin})? stockSdk,
  required String? benchJsonPath,
  required String? outputReport,
  required String? outputUnified,
}) => [
  'run',
  'tool/generate_report.dart',
  if (stockOnly) '--stock-only',
  if (nativeSdk != null) ...['--expect-sdk', nativeSdk.dartBin],
  if (stockSdk != null) ...['--expect-stock-sdk', stockSdk.dartBin],
  if (benchJsonPath != null) ...['-i', benchJsonPath],
  if (outputReport != null) ...['--output-report', outputReport],
  if (outputUnified != null) ...['-u', outputUnified],
];

List<String> _buildStreamingReportArgs({
  required bool stockOnly,
  required bool streamingOnly,
  required ({String sdkRoot, String dartBin})? nativeSdk,
  required ({String sdkRoot, String dartBin})? stockSdk,
  required String? benchJsonPath,
  required String? outputReport,
  required String? outputUnified,
}) {
  final streamInput =
      benchJsonPath ??
      (streamingOnly
          ? 'streaming_benchmark_results.json'
          : 'benchmark_results.json');
  final reportOut = (streamingOnly && outputReport != null)
      ? outputReport
      : 'STREAMING_BENCHMARK_REPORT.md';
  final unifiedOut = (streamingOnly && outputUnified != null)
      ? outputUnified
      : 'streaming_benchmark_results_unified.json';
  return [
    'run',
    'tool/generate_report.dart',
    '--streaming',
    if (stockOnly) '--stock-only',
    if (nativeSdk != null) ...['--expect-sdk', nativeSdk.dartBin],
    if (stockSdk != null) ...['--expect-stock-sdk', stockSdk.dartBin],
    '-i',
    streamInput,
    '-u',
    unifiedOut,
    '--output-report',
    reportOut,
  ];
}

/// Writes a bench_press config whose [sdkAxisName] axis points at [sdkRoot]
/// for the specified [runtimes].
File _writeBenchPressConfig({
  required String benchmarkPkgDir,
  required String fileName,
  required String sdkAxisName,
  required String? sdkRoot,
  required List<String> runtimes,
  required int processes,
  required int trials,
}) {
  final file = File(p.join(benchmarkPkgDir, '.dart_tool', fileName));
  file.parent.createSync(recursive: true);
  final runtimeYaml = runtimes.map((r) => '      - $r').join('\n');
  file.writeAsStringSync('''
version: 1
defaults:
  targets: [${runtimes.join(', ')}]
  trials: $trials
  processes: $processes
matrix:
  baseline:
    sdk: $sdkAxisName
    runtime: aot
  axes:
    sdk:
      $sdkAxisName: "$sdkRoot"
    runtime:
$runtimeYaml
''');
  return file;
}

/// Writes a bench_press config whose `native_kernels` sdk axis points at
/// [sdkRoot], so the measured SDK always matches the resolved one.
File _writeNativeConfig({
  required String benchmarkPkgDir,
  required String? sdkRoot,
  int processes = 3,
  int trials = 15,
}) => _writeBenchPressConfig(
  benchmarkPkgDir: benchmarkPkgDir,
  fileName: 'bench_press_native.yaml',
  sdkAxisName: 'native_kernels',
  sdkRoot: sdkRoot,
  runtimes: const ['aot', 'wasm', 'js'],
  processes: processes,
  trials: trials,
);

String? _findExecutable(List<String> paths) {
  for (final path in paths) {
    if (File(path).existsSync()) {
      return path;
    }
  }
  return null;
}

String? _which(String command) {
  final res = Process.runSync('which', [command]);
  if (res.exitCode == 0) {
    return res.stdout.toString().trim();
  }
  return null;
}

String? _findNativeSdk(String home) {
  final explicit = Platform.environment['CODABLE_NATIVE_SDK'];
  if (explicit != null && explicit.isNotEmpty) {
    final expanded = explicit.startsWith('~')
        ? explicit.replaceFirst('~', home)
        : explicit;
    final dart = expanded.endsWith('/bin/dart')
        ? expanded
        : '$expanded/bin/dart';
    if (File(dart).existsSync()) return dart;
    // An explicitly requested SDK is authoritative. Falling through to the
    // default below would benchmark a different SDK than was asked for and
    // still stamp the run as successful, which is exactly the class of silent
    // mismeasurement CODABLE_NATIVE_SDK exists to avoid.
    stderr.writeln(
      'Error: CODABLE_NATIVE_SDK is set to "$explicit" but no Dart '
      'executable exists at "$dart".\n'
      'Refusing to fall back to the default SDK, which would silently '
      'benchmark a different SDK than requested.',
    );
    exit(1);
  }
  final candidate =
      '$home/.local/share/dart-sdk-json-utf8-kernels/dart-sdk/bin/dart';
  if (File(candidate).existsSync()) return candidate;
  return null;
}

({String sdkRoot, String dartBin})? _resolveStockSdk(
  String rawPath,
  String home,
) {
  final expanded = rawPath.startsWith('~')
      ? rawPath.replaceFirst('~', home)
      : rawPath;
  final normalized = p.normalize(p.absolute(expanded));

  // Case 1: Path to flutter/bin/dart -> flutter/bin/cache/dart-sdk
  final parentDir = p.dirname(normalized);
  final flutterCacheFromBin = p.join(parentDir, 'cache', 'dart-sdk');
  if (_isValidSdkRoot(flutterCacheFromBin)) {
    return (
      sdkRoot: flutterCacheFromBin,
      dartBin: p.join(flutterCacheFromBin, 'bin', 'dart'),
    );
  }

  // Case 2: Path to standard dart-sdk/bin/dart
  final grandParentDir = p.dirname(parentDir);
  if (_isValidSdkRoot(grandParentDir)) {
    return (
      sdkRoot: grandParentDir,
      dartBin: p.join(grandParentDir, 'bin', 'dart'),
    );
  }

  // Case 3: Path to flutter root directory -> flutter/bin/cache/dart-sdk
  final flutterCacheFromRoot = p.join(normalized, 'bin', 'cache', 'dart-sdk');
  if (_isValidSdkRoot(flutterCacheFromRoot)) {
    return (
      sdkRoot: flutterCacheFromRoot,
      dartBin: p.join(flutterCacheFromRoot, 'bin', 'dart'),
    );
  }

  // Case 4: Path directly to a dart-sdk root directory
  if (_isValidSdkRoot(normalized)) {
    return (sdkRoot: normalized, dartBin: p.join(normalized, 'bin', 'dart'));
  }

  return null;
}

bool _isValidSdkRoot(String dirPath) =>
    Directory(dirPath).existsSync() &&
    File(p.join(dirPath, 'bin', 'dart')).existsSync() &&
    (File(p.join(dirPath, 'version')).existsSync() ||
        File(p.join(dirPath, 'lib', 'libraries.json')).existsSync());

({String executable, List<String> arguments}) _buildBenchPressCommand({
  required String dartBin,
  required String? pinCpu,
  required String? nodePath,
  required String? d8Path,
  required List<String> extraArgs,
  String? configPath,
}) {
  final arguments = <String>[
    'run',
    'bench_press',
    'run',
    if (configPath != null) ...['-c', configPath],
    if (nodePath != null) ...['--node-path', nodePath],
    if (d8Path != null) ...['--d8-path', d8Path],
    if (pinCpu != null) ...['--pin-cpu', pinCpu],
    ...extraArgs,
  ];
  return (executable: dartBin, arguments: arguments);
}

void _printDryRun({
  required String benchmarkPkgDir,
  required ({String sdkRoot, String dartBin})? stockSdk,
  required String? pinCpu,
  required String? nodePath,
  required String? d8Path,
  required List<String> extraArgs,
  required ({String executable, List<String> arguments}) nativeCmd,
}) {
  if (stockSdk != null) {
    final stockCmd = _buildBenchPressCommand(
      dartBin: stockSdk.dartBin,
      pinCpu: pinCpu,
      nodePath: nodePath,
      d8Path: d8Path,
      extraArgs: extraArgs,
      configPath: '.dart_tool/bench_press_stock.yaml',
    );
    print('Dry-run (Stock Pass - Tier 0 & Tier 2 in mock substrate):');
    print('  1. dart run tool/switch_substrate.dart mock');
    print('  2. ${stockCmd.executable} ${stockCmd.arguments.join(' ')}');
    print('  3. dart run tool/switch_substrate.dart native');
  }
  final cmd = [nativeCmd.executable, ...nativeCmd.arguments].join(' ');
  print('Dry-run (Native Kernels Pass - cwd: $benchmarkPkgDir): $cmd');
  print('         => followed by patch_environment.dart');
  print('         => followed by generate_report.dart');
}

Future<void> _runStockPass({
  required ({String sdkRoot, String dartBin}) stockSdk,
  required String runnerDartBin,
  required String workspaceRoot,
  required String benchmarkPkgDir,
  required String? pinCpu,
  required String? nodePath,
  required String? d8Path,
  required int processes,
  required int trials,
  required List<String> commonNonFileArgs,
  required ({List<String> allRuntimes, List<String> noJs}) splitFiles,
  bool restoreNative = true,
}) async {
  final buildCacheDir = Directory(
    p.join(benchmarkPkgDir, '.dart_tool', 'bench_press', 'build'),
  );

  print(
    '\n🔄 Switching substrate to MOCK for Stock Dart pass '
    '(${stockSdk.sdkRoot})...',
  );
  await _runCheckedProcess(
    runnerDartBin,
    ['run', 'tool/switch_substrate.dart', 'mock'],
    workingDirectory: workspaceRoot,
    errorLabel: 'switch_substrate.dart mock',
  );

  try {
    if (buildCacheDir.existsSync()) {
      buildCacheDir.deleteSync(recursive: true);
    }

    print('🚀 Running Stock Dart benchmarks (Tier 0 & Tier 2)...');
    await _runSplitBenchPressPass(
      sdkAxisName: 'stock',
      sdk: stockSdk,
      configPrefix: 'bench_press_stock',
      benchmarkPkgDir: benchmarkPkgDir,
      pinCpu: pinCpu,
      nodePath: nodePath,
      d8Path: d8Path,
      processes: processes,
      trials: trials,
      commonNonFileArgs: commonNonFileArgs,
      splitFiles: splitFiles,
      errorLabel: 'Stock Dart benchmark run',
    );
  } finally {
    if (buildCacheDir.existsSync()) {
      buildCacheDir.deleteSync(recursive: true);
    }
    if (restoreNative) {
      print('\n🔄 Restoring substrate to NATIVE...');
      await _runCheckedProcess(
        runnerDartBin,
        ['run', 'tool/switch_substrate.dart', 'native'],
        workingDirectory: workspaceRoot,
        errorLabel: 'switch_substrate.dart native',
      );
    }
  }
}

Future<void> _runCheckedProcess(
  String executable,
  List<String> arguments, {
  required String workingDirectory,
  required String errorLabel,
}) async {
  final process = await Process.start(
    executable,
    arguments,
    workingDirectory: workingDirectory,
    mode: ProcessStartMode.inheritStdio,
  );
  final exitCode = await process.exitCode;
  if (exitCode != 0) {
    stderr.writeln('❌ $errorLabel failed with code $exitCode');
    exit(exitCode);
  }
}

bool _isCrossHostResultFile(File benchJsonFile) {
  try {
    final decoded = jsonDecode(benchJsonFile.readAsStringSync());
    if (decoded is! Map<String, dynamic>) return true;
    final env = decoded['environment'];
    if (env is! Map<String, dynamic>) return false;
    final existingOs = env['os'] as String?;
    return existingOs != null && existingOs != Platform.operatingSystem;
  } on Object {
    return true;
  }
}
