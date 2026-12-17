// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

@TestOn('vm')
library;

import 'dart:io';

import 'package:checks/checks.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import '../tool/generate_report.dart';

void main() {
  group('extractUnifiedResults & generateMarkdownReport', () {
    test(
      'separates stock and native_kernels tiers and renders 4-tier report',
      () {
        final benchmarks = <Map<String, Object?>>[];
        for (final target in canonicalTargets) {
          for (final ds in canonicalDatasets) {
            for (final mode in ['decode', 'encode']) {
              final group = '${ds}_$mode';
              benchmarks.addAll([
                {
                  'name': 'json_serializable',
                  'target': target,
                  'coordinates': {
                    'group': group,
                    'sdk': 'stock',
                    'runtime': target,
                  },
                  'metrics': {'min_ns': 4000000.0, 'median_ns': 4200000.0},
                  'raw_trials_ns': List.filled(15, 4000000.0),
                },
                {
                  'name': 'codable',
                  'target': target,
                  'coordinates': {
                    'group': group,
                    'sdk': 'stock',
                    'runtime': target,
                  },
                  'metrics': {'min_ns': 2500000.0, 'median_ns': 2600000.0},
                  'raw_trials_ns': List.filled(15, 2500000.0),
                },
                {
                  'name': 'json_serializable',
                  'target': target,
                  'coordinates': {
                    'group': group,
                    'sdk': 'native_kernels',
                    'runtime': target,
                  },
                  'metrics': {'min_ns': 3200000.0, 'median_ns': 3300000.0},
                  'raw_trials_ns': List.filled(15, 3200000.0),
                },
                {
                  'name': 'codable',
                  'target': target,
                  'coordinates': {
                    'group': group,
                    'sdk': 'native_kernels',
                    'runtime': target,
                  },
                  'metrics': {'min_ns': 2000000.0, 'median_ns': 2100000.0},
                  'raw_trials_ns': List.filled(15, 2000000.0),
                },
              ]);
            }
          }
        }

        final unified = extractUnifiedResults(benchmarks, metric: 'min');
        final aotCoord = unified['aot']!['coordinates_decode']!;
        check(aotCoord['stock_json_serializable']).equals(4000.0);
        check(aotCoord['stock_codable']).equals(2500.0);
        check(aotCoord['json_serializable']).equals(3200.0);
        check(aotCoord['codable']).equals(2000.0);

        final jsonRoot = {
          'timestamp': '2026-09-18T20:30:00Z',
          'environment': {
            'dart_version': '3.14.0-edge (native_kernels)',
            'stock_dart_version': '3.14.0-241.0.dev (stock)',
            'commit': 'c1c5507',
            'os': 'linux',
            'host': 'linux-x64',
          },
          'benchmarks': benchmarks,
        };

        final report = generateMarkdownReport(unified, jsonRoot, 'min');
        check(report).contains('The 4 Dart Serialization Tiers');
        check(report).contains('Stock Dart SDK (Tier 0 & Tier 2)');
        check(report).contains('Speedup vs Tier 0 (Stock json_serial)');
        check(report).contains('Speedup vs Tier 1 (New json_serial)');
        // 4000 / 3200 = 1.25x (Tier 1 vs Tier 0)
        // 4000 / 2500 = 1.60x (Tier 2 vs Tier 0)
        // 4000 / 2000 = 2.00x (Tier 3 vs Tier 0)
        // 3200 / 2000 = 1.60x (Tier 3 vs Tier 1)
        check(report).contains('**1.25x**');
        check(report).contains('**1.60x**');
        check(report).contains('**2.00x**');
      },
    );

    test('renders streaming 4-tier report and streaming vs monolithic '
        'overhead table', () {
      final benchmarks = <Map<String, Object?>>[];
      for (final target in canonicalTargets) {
        for (final ds in ['coordinates', 'canada']) {
          for (final mode in [
            'decode',
            'encode',
            'decode_stream',
            'encode_stream',
          ]) {
            final group = '${ds}_$mode';
            final isStream = mode.endsWith('_stream');
            final scale = isStream ? 1.1 : 1.0;
            benchmarks.addAll([
              {
                'name': 'json_serializable',
                'target': target,
                'coordinates': {
                  'group': group,
                  'sdk': 'stock',
                  'runtime': target,
                },
                'metrics': {
                  'min_ns': 4000000.0 * scale,
                  'median_ns': 4200000.0 * scale,
                },
                'raw_trials_ns': List.filled(15, 4200000.0 * scale),
              },
              {
                'name': 'codable',
                'target': target,
                'coordinates': {
                  'group': group,
                  'sdk': 'stock',
                  'runtime': target,
                },
                'metrics': {
                  'min_ns': 2500000.0 * scale,
                  'median_ns': 2600000.0 * scale,
                },
                'raw_trials_ns': List.filled(15, 2600000.0 * scale),
              },
              {
                'name': 'json_serializable',
                'target': target,
                'coordinates': {
                  'group': group,
                  'sdk': 'native_kernels',
                  'runtime': target,
                },
                'metrics': {
                  'min_ns': 3200000.0 * scale,
                  'median_ns': 3300000.0 * scale,
                },
                'raw_trials_ns': List.filled(15, 3300000.0 * scale),
              },
              {
                'name': 'codable',
                'target': target,
                'coordinates': {
                  'group': group,
                  'sdk': 'native_kernels',
                  'runtime': target,
                },
                'metrics': {
                  'min_ns': 2000000.0 * scale,
                  'median_ns': 2100000.0 * scale,
                },
                'raw_trials_ns': List.filled(15, 2100000.0 * scale),
              },
            ]);
          }
        }
      }

      final unified = extractUnifiedResults(benchmarks, metric: 'median');
      final jsonRoot = {
        'timestamp': '2026-09-19T19:30:00Z',
        'environment': {
          'dart_version': '3.14.0-edge (native_kernels)',
          'stock_dart_version': '3.14.0-241.0.dev (stock)',
          'commit': 'c1c5507',
          'os': 'linux',
          'host': 'linux-x64',
        },
        'benchmarks': benchmarks,
      };

      final streamReport = generateMarkdownReport(
        unified,
        jsonRoot,
        'median',
        benchmarksList: benchmarks,
        streaming: true,
      );
      check(streamReport).contains('Streaming Benchmark Report');
      check(streamReport).contains('Decode Stream (32 KB Chunks)');
      check(streamReport)
          .contains('Encode Stream (BytesBuilder / ByteConversionSink)');
      check(streamReport)
          .contains('Streaming vs. Monolithic Single-Buffer Overhead');
      check(streamReport).contains('`1.10x`');
    });

    _registerStockOnlyReportTests();
  });

  group('collectSdkMismatchProblems', () {
    const versionA =
        '3.14.0-json-next.c52b7fec (main) (Mon Sep 21 10:53:03 2026 -0700) '
        'on "linux_x64"';
    const versionB =
        '3.14.0-json-next.8045fcd2 (main) (Sat Sep 12 19:08:49 2026 -0700) '
        'on "linux_x64"';
    const stockVersion =
        '3.14.0-248.0.dev (dev) (Sat Sep 19 01:09:06 2026 -0700) '
        'on "linux_x64"';

    test(
      'passes when declared SDKs match stamped versions without build cache',
      () {
        final problems = collectSdkMismatchProblems(
          {
            'environment': {
              'dart_version': versionA,
              'stock_dart_version': stockVersion,
            },
          },
          expectSdk: '/sdk/native',
          expectStockSdk: '/sdk/stock/bin/dart',
          buildDir: Directory(
            p.join(Directory.systemTemp.path, 'nonexistent_bench_press_build'),
          ),
          probeVersion: (exe) => switch (exe) {
            '/sdk/native/bin/dart' => versionA,
            '/sdk/stock/bin/dart' => stockVersion,
            _ => null,
          },
        );
        check(problems).isEmpty;
      },
    );

    test(
      'fails when declared native SDK disagrees even if build cache is absent',
      () {
        final problems = collectSdkMismatchProblems(
          {
            'environment': {'dart_version': versionA},
          },
          expectSdk: '/sdk/native-b',
          buildDir: Directory(
            p.join(Directory.systemTemp.path, 'nonexistent_bench_press_build'),
          ),
          probeVersion: (exe) =>
              exe == '/sdk/native-b/bin/dart' ? versionB : null,
        );
        check(problems).length.equals(1);
        check(problems.single)
          ..contains('native SDK:')
          ..contains('declared by caller: $versionB (/sdk/native-b)')
          ..contains('stamped in results: $versionA');
      },
    );

    test('rejects same-commit rebuild with different timestamp and prefix '
        'false-positives', () {
      const rebuiltSameCommit =
          '3.14.0-json-next.c52b7fec (main) '
          '(Mon Sep 21 14:20:11 2026 -0700) on "linux_x64"';
      final rebuildProblems = collectSdkMismatchProblems(
        {
          'environment': {'dart_version': versionA},
        },
        expectSdk: '/sdk/native',
        buildDir: Directory(
          p.join(Directory.systemTemp.path, 'nonexistent_bench_press_build'),
        ),
        probeVersion: (_) => rebuiltSameCommit,
      );
      check(rebuildProblems).length.equals(1);

      final prefixProblems = collectSdkMismatchProblems(
        {
          'environment': {
            'dart_version':
                '3.14.0-edge.8045fcd2 (main) '
                '(Sat Sep 12 19:08:49 2026 -0700)',
          },
        },
        expectSdk: '/sdk/native',
        buildDir: Directory(
          p.join(Directory.systemTemp.path, 'nonexistent_bench_press_build'),
        ),
        probeVersion: (_) => '3.14.0-edge',
      );
      check(prefixProblems).length.equals(1);
    });

    test('distinguishes unrunnable SDK and missing stamp', () {
      final problems = collectSdkMismatchProblems(
        {'environment': <String, Object?>{}},
        expectSdk: '/sdk/missing',
        expectStockSdk: '/sdk/stock',
        buildDir: Directory(
          p.join(Directory.systemTemp.path, 'nonexistent_bench_press_build'),
        ),
        probeVersion: (exe) =>
            exe == '/sdk/stock/bin/dart' ? stockVersion : null,
      );
      check(problems).length.equals(2);
      check(problems[0]).contains(
        'native SDK: could not run the declared SDK to determine its version: '
        '/sdk/missing',
      );
      check(problems[1]).contains(
        'stock SDK: results carry no version stamp to compare against '
        '$stockVersion',
      );
    });

    test('secondary cache_key scan detects stale compiled artifact', () {
      final tempDir = Directory.systemTemp.createTempSync(
        'codable_report_test_',
      );
      try {
        final fakeDart = File(p.join(tempDir.path, 'fake_dart'))
          ..writeAsStringSync('');
        File(p.join(tempDir.path, 'target.cache_key'))
            .writeAsStringSync('dartExe: ${fakeDart.path}\n');
        final problems = collectSdkMismatchProblems(
          {
            'environment': {'dart_version': versionA},
          },
          buildDir: tempDir,
          probeVersion: (exe) => exe == fakeDart.path ? versionB : null,
        );
        check(problems).length.equals(1);
        check(problems.single)
          ..contains('compiled artifact:')
          ..contains('built against:      $versionB (${fakeDart.path})')
          ..contains('stamped in results: $versionA');
      } finally {
        tempDir.deleteSync(recursive: true);
      }
    });

    test(
      'passes standalone when neither flags nor build cache are present',
      () {
        final problems = collectSdkMismatchProblems(
          {
            'environment': {'dart_version': versionA},
          },
          buildDir: Directory(
            p.join(Directory.systemTemp.path, 'nonexistent_bench_press_build'),
          ),
        );
        check(problems).isEmpty;
      },
    );
  });
}

List<Map<String, Object?>> _buildStockOnlyBenchmarks({
  required List<String> datasets,
  required double jsNs,
  required double codableNs,
  int trials = 15,
}) => [
  for (final target in canonicalTargets)
    for (final ds in datasets)
      for (final mode in ['decode', 'encode']) ...[
        {
          'name': 'json_serializable',
          'target': target,
          'coordinates': {
            'group': '${ds}_$mode',
            'sdk': 'stock',
            'runtime': target,
          },
          'metrics': {'min_ns': jsNs, 'median_ns': jsNs},
          'raw_trials_ns': List.filled(trials, jsNs),
        },
        {
          'name': 'codable',
          'target': target,
          'coordinates': {
            'group': '${ds}_$mode',
            'sdk': 'stock',
            'runtime': target,
          },
          'metrics': {'min_ns': codableNs, 'median_ns': codableNs},
          'raw_trials_ns': List.filled(trials, codableNs),
        },
      ],
];

Map<String, Object?> _stockOnlyJsonRoot(
  List<Map<String, Object?>> benchmarks,
) => {
  'timestamp': '2026-12-16T18:00:00Z',
  'environment': {
    'dart_version': '3.15.0-223.0.dev (dev)',
    'stock_dart_version': '3.15.0-223.0.dev (dev)',
    'commit': 'b8610e8',
    'os': 'linux',
    'host': 'test-host',
  },
  'benchmarks': benchmarks,
};

void _registerStockOnlyReportTests() {
  test('auto-detects stock-only results and renders clean Tier 0 vs Tier 2 '
      'tables without Tier 1/3 rows or 0.00x/NaN', () {
    final benchmarks = _buildStockOnlyBenchmarks(
      datasets: canonicalDatasets,
      jsNs: 4000000.0,
      codableNs: 2500000.0,
    );
    final unified = extractUnifiedResults(benchmarks, metric: 'median');
    final report = generateMarkdownReport(
      unified,
      _stockOnlyJsonRoot(benchmarks),
      'median',
      benchmarksList: benchmarks,
    );
    check(report).contains('Stock Dart Serialization Tiers (Tier 0 vs Tier 2)');
    check(report).contains('Tier 0: `Stock + json_serial`');
    check(report).contains('Tier 2: `Stock + Codable [Mock]`');
    check(report).contains('dart-sdk-json-utf8-kernels');
    check(report).contains('**1.60x**');
    check(report.contains('Tier 1: `New + json_serial`')).isFalse;
    check(report.contains('Tier 3: `New + Codable [Native]`')).isFalse;
    check(report.contains('0.00x')).isFalse;
    check(report.contains('NaN')).isFalse;
    check(report.contains('Decode Control Drift')).isFalse;
  });

  test('single-dataset stock-only run renders only active dataset with no N/A '
      'placeholder rows', () {
    final benchmarks = _buildStockOnlyBenchmarks(
      datasets: const ['small'],
      jsNs: 20000.0,
      codableNs: 10000.0,
      trials: 1,
    );
    final unified = extractUnifiedResults(benchmarks, metric: 'median');
    final report = generateMarkdownReport(
      unified,
      _stockOnlyJsonRoot(benchmarks),
      'median',
      benchmarksList: benchmarks,
      stockOnly: true,
    );
    check(report).contains('small.json (0.55 KB)');
    check(report).contains('**2.00x**');
    check(report.contains('canada.json')).isFalse;
    check(report.contains('| N/A |')).isFalse;
  });

  test('renders N/A and 4/5 footnote when JS twitter is excluded', () {
    final benchmarks =
        _buildStockOnlyBenchmarks(
          datasets: canonicalDatasets,
          jsNs: 4000000.0,
          codableNs: 2500000.0,
        ).where((b) {
          final target = b['target'];
          final group =
              (b['coordinates'] as Map<String, Object?>)['group']! as String;
          return !(target == 'js' && group.startsWith('twitter_'));
        }).toList();
    final unified = extractUnifiedResults(benchmarks, metric: 'median');
    final report = generateMarkdownReport(
      unified,
      _stockOnlyJsonRoot(benchmarks),
      'median',
      benchmarksList: benchmarks,
      stockOnly: true,
    );
    check(report).contains('JS (`dart2js`) Scope (`4/5` datasets)');
    check(report).contains('**Geometric Mean (4/5)**');
    check(report).contains('| **twitter.json (0.63 MB)** | N/A | N/A | N/A |');
    check(report.contains('0.00x')).isFalse;
    check(report.contains('NaN')).isFalse;
  });

  _registerRedteamRegressionTests();
}

Map<String, Object?> _benchEntry({
  required String name,
  required String target,
  required String group,
  required double ns,
  String sdk = 'stock',
  bool isRobustStable = true,
  int trials = 15,
  int processes = 1,
}) => {
  'name': name,
  'target': target,
  'coordinates': {'group': group, 'sdk': sdk, 'runtime': target},
  'metrics': {
    'min_ns': ns,
    'median_ns': ns,
    'is_robust_stable': isRobustStable,
  },
  'raw_trials_ns': List.filled(trials, ns),
  if (processes > 1) 'processes': processes,
};

void _registerRedteamRegressionTests() {
  test('extractUnifiedResults filters streaming vs monolithic cleanly', () {
    final benchmarks = <Map<String, Object?>>[
      _benchEntry(
        name: 'json_serializable',
        target: 'aot',
        group: 'small_decode',
        ns: 20000.0,
      ),
      _benchEntry(
        name: 'codable',
        target: 'aot',
        group: 'small_decode',
        ns: 10000.0,
      ),
      _benchEntry(
        name: 'json_serializable',
        target: 'aot',
        group: 'coordinates_decode_stream',
        ns: 4000000.0,
      ),
      _benchEntry(
        name: 'codable',
        target: 'aot',
        group: 'coordinates_decode_stream',
        ns: 2000000.0,
      ),
    ];

    final monoOnly = extractUnifiedResults(
      benchmarks,
      metric: 'median',
      streaming: false,
    );
    final streamOnly = extractUnifiedResults(
      benchmarks,
      metric: 'median',
      streaming: true,
    );
    final combined = extractUnifiedResults(benchmarks, metric: 'median');

    check(monoOnly['aot']!.keys).deepEquals(['small_decode']);
    check(streamOnly['aot']!.keys).deepEquals(['coordinates_decode_stream']);
    check(combined['aot']!.keys)
        .deepEquals(['small_decode', 'coordinates_decode_stream']);
  });

  test('preserves warning badges and computes Stable-Only GeoMean including '
      '0/2 stable and stream-vs-mono instability', () {
    final benchmarks = <Map<String, Object?>>[
      // Monolithic coordinates (stable) + canada (unstable) on wasm decode:
      _benchEntry(
        name: 'json_serializable',
        target: 'wasm',
        group: 'coordinates_decode',
        ns: 3000000.0,
      ),
      _benchEntry(
        name: 'codable',
        target: 'wasm',
        group: 'coordinates_decode',
        ns: 4000000.0, // 0.75x stable
      ),
      _benchEntry(
        name: 'json_serializable',
        target: 'wasm',
        group: 'canada_decode',
        ns: 9000000.0,
        isRobustStable: false, // 3.00x unstable
      ),
      _benchEntry(
        name: 'codable',
        target: 'wasm',
        group: 'canada_decode',
        ns: 3000000.0,
      ),
      // Streaming coordinates + canada on js decode_stream (0/2 stable):
      _benchEntry(
        name: 'json_serializable',
        target: 'js',
        group: 'coordinates_decode',
        ns: 2000000.0,
      ),
      _benchEntry(
        name: 'codable',
        target: 'js',
        group: 'coordinates_decode',
        ns: 2000000.0,
      ),
      _benchEntry(
        name: 'json_serializable',
        target: 'js',
        group: 'coordinates_decode_stream',
        ns: 4000000.0,
        isRobustStable: false,
      ),
      _benchEntry(
        name: 'codable',
        target: 'js',
        group: 'coordinates_decode_stream',
        ns: 2000000.0,
      ),
      _benchEntry(
        name: 'json_serializable',
        target: 'js',
        group: 'canada_decode_stream',
        ns: 6000000.0,
      ),
      _benchEntry(
        name: 'codable',
        target: 'js',
        group: 'canada_decode_stream',
        ns: 2000000.0,
        isRobustStable: false,
      ),
    ];

    final monoUnified = extractUnifiedResults(
      benchmarks,
      metric: 'median',
      streaming: false,
    );
    final monoReport = generateMarkdownReport(
      monoUnified,
      _stockOnlyJsonRoot(benchmarks),
      'median',
      benchmarksList: benchmarks,
      stockOnly: true,
    );
    // All-cells GeoMean = sqrt(0.75 * 3.00) = 1.50x ⚠️; stable-only = 0.75x (1/2)
    check(monoReport)
      ..contains('**1.50x** ⚠️ _(stable: **0.75x**, 1/2)_')
      ..contains('**Geometric Mean (Stable Only)**')
      ..contains('**0.75x** (1/2 stable)')
      ..contains('10k Coordinates (0.42 MB)');

    final streamCombined = extractUnifiedResults(benchmarks, metric: 'median');
    final streamReport = generateMarkdownReport(
      streamCombined,
      _stockOnlyJsonRoot(benchmarks),
      'median',
      benchmarksList: benchmarks,
      streaming: true,
      stockOnly: true,
    );
    // 0/2 stable on js decode_stream:
    check(streamReport)
      ..contains('_(0/2 stable)_')
      ..contains('N/A (0/2 stable)')
      ..contains('⚠️');
  });

  test('stock-only stability banner counts only rendered candidate cells', () {
    final benchmarks = <Map<String, Object?>>[
      _benchEntry(
        name: 'json_serializable',
        target: 'aot',
        group: 'small_decode',
        ns: 20000.0,
      ),
      _benchEntry(
        name: 'codable',
        target: 'aot',
        group: 'small_decode',
        ns: 10000.0,
      ),
      // Hidden diagnostic & control candidates flagged unstable:
      _benchEntry(
        name: 'codable_js',
        target: 'aot',
        group: 'small_decode',
        ns: 10000.0,
        isRobustStable: false,
      ),
      _benchEntry(
        name: 'json_serializable_literal',
        target: 'aot',
        group: 'small_decode',
        ns: 15000.0,
        isRobustStable: false,
      ),
      _benchEntry(
        name: 'utf8_encode_control',
        target: 'aot',
        group: 'small_encode',
        ns: 15000.0,
        isRobustStable: false,
      ),
    ];

    final unified = extractUnifiedResults(
      benchmarks,
      metric: 'median',
      streaming: false,
    );
    final projection = buildReportMdLiveProjection(
      unified,
      _stockOnlyJsonRoot(benchmarks),
      'median',
      benchmarksList: benchmarks,
      stockOnly: true,
    );
    check(projection.inlineValues['total_cells']).equals(2);
    check(projection.inlineValues['unstable_cells']).equals(0);
    check(projection.inlineValues['unstable_pct']).equals('0%');
  });

  test('streaming report footer cites startChunkedConversion and ScratchByte'
      'Accumulator caveat', () {
    final benchmarks = <Map<String, Object?>>[
      _benchEntry(
        name: 'json_serializable',
        target: 'aot',
        group: 'coordinates_decode_stream',
        ns: 4000000.0,
      ),
      _benchEntry(
        name: 'codable',
        target: 'aot',
        group: 'coordinates_decode_stream',
        ns: 2000000.0,
      ),
    ];
    final unified = extractUnifiedResults(benchmarks, metric: 'median');
    final report = generateMarkdownReport(
      unified,
      _stockOnlyJsonRoot(benchmarks),
      'median',
      benchmarksList: benchmarks,
      streaming: true,
      stockOnly: true,
    );
    check(report)
      ..contains('JsonCodableDecoder.startChunkedConversion')
      ..contains('JsonCodableEncoder.startChunkedConversion')
      ..contains('ScratchByteAccumulator')
      ..contains('kevmoo/bench_press#95')
      ..contains('kevmoo/bench_press#93')
      ..contains('kevmoo/bench_press#92');
    check(report.contains('scratch_byte_accumulator.dart:72')).isFalse;
    check(report.contains('TFA monomorphization')).isFalse;
    check(
      report.contains(
        'Codable decode benchmarks measure `JsonCodableDecoder.decodeBytes`',
      ),
    ).isFalse;
  });

  test('reads node_version, compiler_flags, mixed trials, processes, and '
      'emits gold medal badge at 100 efficiency', () {
    final benchmarks = <Map<String, Object?>>[
      _benchEntry(
        name: 'json_serializable',
        target: 'js',
        group: 'small_decode',
        ns: 40000.0,
        trials: 10,
        processes: 3,
      ),
      _benchEntry(
        name: 'codable',
        target: 'js',
        group: 'small_decode',
        ns: 20000.0,
        trials: 15,
        processes: 3,
      ),
    ];
    final jsonRoot = {
      'timestamp': '2026-12-17T00:00:00Z',
      'environment': {
        'dart_version': '3.15.0-223.0.dev (dev)',
        'stock_dart_version': '3.15.0-223.0.dev (dev)',
        'commit': 'be1fde6',
        'os': 'linux',
        'host': 'linux-x64',
        'node_version': 'v24.23.0',
        'compiler_flags': {
          'aot': 'default',
          'wasm': '-O2',
          'js': '-O4 (bench_press#93)',
        },
      },
      'benchmarks': benchmarks,
    };
    final unified = extractUnifiedResults(
      benchmarks,
      metric: 'median',
      streaming: false,
    );
    final report = generateMarkdownReport(
      unified,
      jsonRoot,
      'median',
      benchmarksList: benchmarks,
      stockOnly: true,
    );
    check(report)
      ..contains('JS (`dart2js` / Node v24.23.0)')
      ..contains('WASM (`dart2wasm` / Node v24.23.0)')
      ..contains('aot: default, wasm: -O2, js: -O4 (bench_press#93)')
      ..contains('at 10–15 trials (3 processes)')
      ..contains('processes: <span data-live="process_count">3</span>')
      ..contains('Multi-process launches')
      ..contains('🥇 `[ 100 / 100 / 100 ]`');
    check(report.contains('Node 24 / V8')).isFalse;
  });

  test('resolution-floor boilerplate reflects 45-trial multi-process runs', () {
    final benchmarks = <Map<String, Object?>>[
      _benchEntry(
        name: 'json_serializable',
        target: 'aot',
        group: 'small_decode',
        ns: 40000.0,
        trials: 45,
        processes: 3,
      ),
      _benchEntry(
        name: 'codable',
        target: 'aot',
        group: 'small_decode',
        ns: 20000.0,
        trials: 45,
        processes: 3,
      ),
    ];
    final unified = extractUnifiedResults(benchmarks, metric: 'median');
    final report = generateMarkdownReport(
      unified,
      _stockOnlyJsonRoot(benchmarks),
      'median',
      benchmarksList: benchmarks,
      stockOnly: true,
    );
    check(report)
      ..contains('at 45 trials (3 processes) as within measurement noise')
      ..contains(
        'at 45 trials (3 processes) this harness cannot reliably resolve',
      );
    check(report.contains('at 10–15 trials')).isFalse;
  });
}
