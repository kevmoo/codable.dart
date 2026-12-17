// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:bench_press/bench_press.dart';
import 'package:codable/codable.dart';
import 'package:codable/codable_json.dart';
// ignore: implementation_imports
import 'package:codable/src/json/substrate/substrate.dart' show isMockSubstrate;

import '../data/embedded_datasets.dart';
import '../models/codable/canada.dart' as codable_canada;
import '../models/codable/coordinate.dart' as codable_coord;
import '../models/json_serializable/canada.dart' as js_canada;
import '../models/json_serializable/coordinate.dart' as js_coord;

const int streamChunkSize = 32 * 1024;
final utf8JsonDecoder = utf8.decoder.fuse(json.decoder);

List<Uint8List> sliceBytesIntoChunks(
  Uint8List bytes, [
  int chunkSize = streamChunkSize,
]) {
  if (bytes.isEmpty) return const <Uint8List>[];
  final chunks = <Uint8List>[];
  for (var offset = 0; offset < bytes.length; offset += chunkSize) {
    final end = (offset + chunkSize < bytes.length)
        ? offset + chunkSize
        : bytes.length;
    chunks.add(bytes.sublist(offset, end));
  }
  return List<Uint8List>.unmodifiable(chunks);
}

List<String> sliceStringIntoChunks(
  String text, [
  int chunkSize = streamChunkSize,
]) {
  if (text.isEmpty) return const <String>[];
  final chunks = <String>[];
  for (var offset = 0; offset < text.length; offset += chunkSize) {
    final end = (offset + chunkSize < text.length)
        ? offset + chunkSize
        : text.length;
    chunks.add(text.substring(offset, end));
  }
  return List<String>.unmodifiable(chunks);
}

Object _hydrateJsonSerializable(String name, Object? jsonAst) {
  switch (name) {
    case 'coordinates':
      return (jsonAst as List<dynamic>)
          .map((e) => js_coord.Coordinate.fromJson(e as Map<String, dynamic>))
          .toList();
    case 'canada':
      return js_canada.CanadaFeatureCollection.fromJson(
        jsonAst as Map<String, dynamic>,
      );
    default:
      throw ArgumentError.value(name, 'name', 'Unknown dataset');
  }
}

Decodable<Object?> _decodableForDataset(String name) {
  switch (name) {
    case 'coordinates':
      return const codable_coord.CoordinateCodable().list;
    case 'canada':
      return const codable_canada.CanadaFeatureCollectionCodable();
    default:
      throw ArgumentError.value(name, 'name', 'Unknown dataset');
  }
}

class StreamDecodeData {
  final String name;
  final Uint8List bytes;
  final String string;
  final List<Uint8List> chunks;
  final List<String> stringChunks;
  final Decodable<Object?> decodable;

  StreamDecodeData(this.name)
    : bytes = getDatasetBytes(name),
      string = utf8.decode(getDatasetBytes(name)),
      chunks = sliceBytesIntoChunks(getDatasetBytes(name)),
      stringChunks = sliceStringIntoChunks(utf8.decode(getDatasetBytes(name))),
      decodable = _decodableForDataset(name);
}

int _decodedScalarSummary(String name, Object? model) => switch (name) {
  'coordinates' => (model as List<Object?>).length,
  'canada' =>
    model is codable_canada.CanadaFeatureCollection
        ? model.features.length
        : (model as js_canada.CanadaFeatureCollection).features.length,
  _ => throw ArgumentError.value(name, 'name', 'Unknown dataset'),
};

BenchmarkGroup createDecodeStreamBenchmarkGroup(String dataset) {
  final d = StreamDecodeData(dataset);
  final throughput = Throughput.bytes(d.bytes.length);
  final groupName = '${d.name}_decode_stream';

  int runJsonSerializable() {
    Object? jsonAst;
    final resultSink = ChunkedConversionSink<Object?>.withCallback((results) {
      jsonAst = results.first;
    });
    final sink = utf8JsonDecoder.startChunkedConversion(resultSink);
    for (final chunk in d.chunks) {
      sink.add(chunk);
    }
    sink.close();
    return _decodedScalarSummary(
      d.name,
      _hydrateJsonSerializable(d.name, jsonAst),
    );
  }

  int runJsonSerializableLiteral() {
    Object? jsonAst;
    final resultSink = ChunkedConversionSink<Object?>.withCallback((results) {
      jsonAst = results.first;
    });
    final sink = json.decoder.startChunkedConversion(resultSink);
    for (final chunk in d.stringChunks) {
      sink.add(chunk);
    }
    sink.close();
    return _decodedScalarSummary(
      d.name,
      _hydrateJsonSerializable(d.name, jsonAst),
    );
  }

  // Note: `JsonCodableDecoder.startChunkedConversion` currently buffers
  // incoming 32 KB chunks in `ScratchByteAccumulator` and runs monolithic
  // `decodeBytes` inside `close()`, unlike `dart:convert`'s genuine
  // incremental chunked UTF-8/JSON parser.
  int runCodable() {
    Object? hydrated;
    final resultSink = ChunkedConversionSink<Object?>.withCallback((results) {
      hydrated = results.first;
    });
    final sink = JsonCodableDecoder.startChunkedConversion<Object?>(
      resultSink,
      d.decodable,
    );
    for (final chunk in d.chunks) {
      sink.add(chunk);
    }
    sink.close();
    return _decodedScalarSummary(d.name, hydrated);
  }

  int runCodableJs() {
    Object? hydrated;
    final resultSink = ChunkedConversionSink<Object?>.withCallback((results) {
      hydrated = results.first;
    });
    final sink = JsonCodableDecoder.startChunkedConversion<Object?>(
      resultSink,
      d.decodable,
      userInfo: const {#forceJsDom: true},
    );
    for (final chunk in d.chunks) {
      sink.add(chunk);
    }
    sink.close();
    return _decodedScalarSummary(d.name, hydrated);
  }

  // `bench_press` runs variants in interleaved ABBA BAAB blocks; each action
  // returns a cheap scalar int so `Blackhole.consume` retains no object graphs.
  return BenchmarkGroup(groupName, [
    BenchmarkVariant(
      'codable',
      runCodable,
      group: groupName,
      isBaseline: false,
      throughput: throughput,
    ),
    BenchmarkVariant(
      'codable_js',
      runCodableJs,
      group: groupName,
      isBaseline: false,
      throughput: throughput,
    ),
    BenchmarkVariant(
      'json_serializable_literal',
      runJsonSerializableLiteral,
      group: groupName,
      isBaseline: false,
      throughput: throughput,
    ),
    BenchmarkVariant(
      'json_serializable',
      runJsonSerializable,
      group: groupName,
      isBaseline: true,
      throughput: throughput,
    ),
  ], config: const BenchmarkConfig(forceRun: true));
}

Future<void> mainDecodeStreamCase(String dataset, List<String> args) async {
  print('\n============================================================');
  print('🎯 SUBSTRATE METADATA (STREAM DECODE)');
  print(
    'Mode: ${isMockSubstrate ? "MOCK (pure-Dart)" : "NATIVE (dart:convert)"}',
  );
  print('Workload: $dataset');
  print('Chunk Size: $streamChunkSize bytes (32 KB)');
  print('============================================================\n');

  await mainBenchmarkGroup(createDecodeStreamBenchmarkGroup(dataset), args);
}
