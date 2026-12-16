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

BenchmarkGroup createDecodeBenchmarkGroup(String dataset) {
  final d = DecodeData(dataset);
  final throughput = Throughput.bytes(d.bytes.length);
  final groupName = '${d.name}_decode';

  void runJsonSerializable() {
    final dynamic jsonAst = utf8JsonDecoder.convert(d.bytes);
    switch (d.name) {
      case 'coordinates':
        Blackhole.consume(
          (jsonAst as List<dynamic>)
              .map(
                (e) => js_coord.Coordinate.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        );
        break;
      case 'canada':
        Blackhole.consume(
          js_canada.CanadaFeatureCollection.fromJson(
            jsonAst as Map<String, dynamic>,
          ),
        );
        break;
      case 'citm_catalog':
        Blackhole.consume(
          js_citm.CitmCatalog.fromJson(jsonAst as Map<String, dynamic>),
        );
        break;
      case 'small':
        Blackhole.consume(
          js_small.SmallDocument.fromJson(jsonAst as Map<String, dynamic>),
        );
        break;
      case 'twitter':
        Blackhole.consume(
          js_twitter.TwitterResponse.fromJson(jsonAst as Map<String, dynamic>),
        );
        break;
    }
  }

  void runJsonSerializableLiteral() {
    final dynamic jsonAst = jsonDecode(d.string);
    switch (d.name) {
      case 'coordinates':
        Blackhole.consume(
          (jsonAst as List<dynamic>)
              .map(
                (e) => js_coord.Coordinate.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        );
        break;
      case 'canada':
        Blackhole.consume(
          js_canada.CanadaFeatureCollection.fromJson(
            jsonAst as Map<String, dynamic>,
          ),
        );
        break;
      case 'citm_catalog':
        Blackhole.consume(
          js_citm.CitmCatalog.fromJson(jsonAst as Map<String, dynamic>),
        );
        break;
      case 'small':
        Blackhole.consume(
          js_small.SmallDocument.fromJson(jsonAst as Map<String, dynamic>),
        );
        break;
      case 'twitter':
        Blackhole.consume(
          js_twitter.TwitterResponse.fromJson(jsonAst as Map<String, dynamic>),
        );
        break;
    }
  }

  void runCodable() {
    switch (d.name) {
      case 'coordinates':
        Blackhole.consume(
          JsonCodableDecoder.decodeBytes(
            d.bytes,
            const codable_coord.CoordinateCodable().list,
          ),
        );
        break;
      case 'canada':
        Blackhole.consume(
          JsonCodableDecoder.decodeBytes(
            d.bytes,
            const codable_canada.CanadaFeatureCollectionCodable(),
          ),
        );
        break;
      case 'citm_catalog':
        Blackhole.consume(
          JsonCodableDecoder.decodeBytes(
            d.bytes,
            const codable_citm.CitmCatalogCodable(),
          ),
        );
        break;
      case 'small':
        Blackhole.consume(
          JsonCodableDecoder.decodeBytes(
            d.bytes,
            const codable_small.SmallDocumentCodable(),
          ),
        );
        break;
      case 'twitter':
        Blackhole.consume(
          JsonCodableDecoder.decodeBytes(
            d.bytes,
            const codable_twitter.TwitterResponseCodable(),
          ),
        );
        break;
    }
  }

  void runCodableJs() {
    switch (d.name) {
      case 'coordinates':
        Blackhole.consume(
          JsonCodableDecoder.decodeBytes(
            d.bytes,
            const codable_coord.CoordinateCodable().list,
            userInfo: const {#forceJsDom: true},
          ),
        );
        break;
      case 'canada':
        Blackhole.consume(
          JsonCodableDecoder.decodeBytes(
            d.bytes,
            const codable_canada.CanadaFeatureCollectionCodable(),
            userInfo: const {#forceJsDom: true},
          ),
        );
        break;
      case 'citm_catalog':
        Blackhole.consume(
          JsonCodableDecoder.decodeBytes(
            d.bytes,
            const codable_citm.CitmCatalogCodable(),
            userInfo: const {#forceJsDom: true},
          ),
        );
        break;
      case 'small':
        Blackhole.consume(
          JsonCodableDecoder.decodeBytes(
            d.bytes,
            const codable_small.SmallDocumentCodable(),
            userInfo: const {#forceJsDom: true},
          ),
        );
        break;
      case 'twitter':
        Blackhole.consume(
          JsonCodableDecoder.decodeBytes(
            d.bytes,
            const codable_twitter.TwitterResponseCodable(),
            userInfo: const {#forceJsDom: true},
          ),
        );
        break;
    }
  }

  // Order candidates so zero-copy/streaming runs on a clean heap first,
  // followed by literal decode, and the heap-allocating DOM parser last.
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
