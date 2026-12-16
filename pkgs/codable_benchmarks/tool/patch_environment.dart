import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';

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
      'host',
      help:
          'Optional host label to record (defaults to sanitized '
          'Platform.localHostname; FQDNs fall back to <os>-<arch>).',
    );
  final results = parser.parse(args);

  final file = File(results.option('input')!);
  if (!file.existsSync()) return;

  final data = jsonDecode(file.readAsStringSync());
  if (data is! Map<String, dynamic>) return;

  final res = Process.runSync('git', ['rev-parse', 'HEAD']);
  final existingEnv = data['environment'] as Map<String, dynamic>?;
  final stockVersion =
      _readSdkVersion(results.option('stock-sdk')) ??
      existingEnv?['stock_dart_version'] as String?;
  final arch = _detectArch(Platform.version);
  final host =
      results.option('host') ?? _sanitizeHostname(Platform.localHostname, arch);

  data['environment'] = <String, Object?>{
    'dart_version': Platform.version,
    'stock_dart_version': ?stockVersion,
    'os': Platform.operatingSystem,
    'arch': arch,
    'commit': res.stdout.toString().trim(),
    'host': host,
  };
  file.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(data));
}

String _sanitizeHostname(String hostname, String arch) {
  final trimmed = hostname.trim();
  if (trimmed.isEmpty || trimmed.contains('.')) {
    return '${Platform.operatingSystem}-$arch';
  }
  return trimmed;
}

String? _readSdkVersion(String? stockSdkBin) {
  if (stockSdkBin == null || stockSdkBin.isEmpty) return null;
  if (!File(stockSdkBin).existsSync()) return null;
  final verRes = Process.runSync(stockSdkBin, ['--version']);
  final rawOut = '${verRes.stdout}\n${verRes.stderr}'.trim();
  if (rawOut.isEmpty) return null;
  return rawOut.replaceFirst(RegExp(r'^Dart SDK version:\s*'), '');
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
