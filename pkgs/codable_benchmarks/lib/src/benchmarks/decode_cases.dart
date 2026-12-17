// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:bench_press/bench_press.dart';
import 'package:codable/codable_json.dart';
// ignore: implementation_imports
import 'package:codable/src/json/substrate/substrate.dart' show isMockSubstrate;

import '../data/embedded_datasets.dart';
import '../models/codable/canada.dart' as codable_canada;
import '../models/codable/citm_catalog.dart' as codable_citm;
import '../models/codable/coordinate.dart' as codable_coord;
import '../models/codable/small.dart' as codable_small;
import '../models/codable/twitter.dart' as codable_twitter;
import '../models/json_serializable/canada.dart' as js_canada;
import '../models/json_serializable/citm_catalog.dart' as js_citm;
import '../models/json_serializable/coordinate.dart' as js_coord;
import '../models/json_serializable/small.dart' as js_small;
import '../models/json_serializable/twitter.dart' as js_twitter;

final utf8JsonDecoder = utf8.decoder.fuse(json.decoder);

class DecodeData {
  final String name;
  final Uint8List bytes;
  final String string;

  DecodeData(this.name)
    : bytes = getDatasetBytes(name),
      string = utf8.decode(getDatasetBytes(name));
}

int _hydrateJsonSerializableScalar(String name, dynamic jsonAst) =>
    switch (name) {
      'coordinates' =>
        (jsonAst as List<dynamic>)
            .map((e) => js_coord.Coordinate.fromJson(e as Map<String, dynamic>))
            .toList()
            .length,
      'canada' => js_canada.CanadaFeatureCollection.fromJson(
        jsonAst as Map<String, dynamic>,
      ).features.length,
      'citm_catalog' => js_citm.CitmCatalog.fromJson(
        jsonAst as Map<String, dynamic>,
      ).performances.length,
      'small' => js_small.SmallDocument.fromJson(
        jsonAst as Map<String, dynamic>,
      ).roles.length,
      'twitter' => js_twitter.TwitterResponse.fromJson(
        jsonAst as Map<String, dynamic>,
      ).statuses.length,
      _ => throw ArgumentError.value(name, 'name', 'Unknown dataset'),
    };

int _decodeCodableScalar(
  String name,
  Uint8List bytes, {
  Map<Object, Object?> userInfo = const {},
}) => switch (name) {
  'coordinates' => JsonCodableDecoder.decodeBytes(
    bytes,
    const codable_coord.CoordinateCodable().list,
    userInfo: userInfo,
  ).length,
  'canada' => JsonCodableDecoder.decodeBytes(
    bytes,
    const codable_canada.CanadaFeatureCollectionCodable(),
    userInfo: userInfo,
  ).features.length,
  'citm_catalog' => JsonCodableDecoder.decodeBytes(
    bytes,
    const codable_citm.CitmCatalogCodable(),
    userInfo: userInfo,
  ).performances.length,
  'small' => JsonCodableDecoder.decodeBytes(
    bytes,
    const codable_small.SmallDocumentCodable(),
    userInfo: userInfo,
  ).roles.length,
  'twitter' => JsonCodableDecoder.decodeBytes(
    bytes,
    const codable_twitter.TwitterResponseCodable(),
    userInfo: userInfo,
  ).statuses.length,
  _ => throw ArgumentError.value(name, 'name', 'Unknown dataset'),
};

BenchmarkGroup createDecodeBenchmarkGroup(String dataset) {
  final d = DecodeData(dataset);
  final throughput = Throughput.bytes(d.bytes.length);
  final groupName = '${d.name}_decode';

  int runJsonSerializable() =>
      _hydrateJsonSerializableScalar(d.name, utf8JsonDecoder.convert(d.bytes));

  int runJsonSerializableLiteral() =>
      _hydrateJsonSerializableScalar(d.name, jsonDecode(d.string));

  int runCodable() => _decodeCodableScalar(d.name, d.bytes);

  int runCodableJs() => _decodeCodableScalar(
    d.name,
    d.bytes,
    userInfo: const {#forceJsDom: true},
  );

  // `bench_press` runs variants in interleaved ABBA BAAB blocks; each action
  // returns a cheap scalar int so `Blackhole.consume` retains no decoded
  // object graphs (`no-retain` policy).
  //
  // Omit the diagnostic `codable_js` (`#forceJsDom: true`) variant on
  // `twitter`: `twitter.json` contains 64-bit Snowflake IDs (> 2^53 - 1) that
  // intentionally throw `CodableException` in JS DOM `readInt()`, whereas AOT
  // and Wasm streaming decode full 64-bit `int`s losslessly.
  return BenchmarkGroup(groupName, [
    BenchmarkVariant(
      'codable',
      runCodable,
      group: groupName,
      isBaseline: false,
      throughput: throughput,
    ),
    if (d.name != 'twitter')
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

Future<void> mainDecodeCase(String dataset, List<String> args) async {
  print('\n============================================================');
  print('🎯 SUBSTRATE METADATA');
  print(
    'Mode: ${isMockSubstrate ? "MOCK (pure-Dart)" : "NATIVE (dart:convert)"}',
  );
  print('Workload: $dataset');
  print('============================================================\n');

  await mainBenchmarkGroup(createDecodeBenchmarkGroup(dataset), args);
}
