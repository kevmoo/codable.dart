// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:checks/checks.dart';
import 'package:codable/codable.dart';
import 'package:codable/codable_json.dart';
import 'package:codable_benchmarks/src/data/embedded_datasets.dart';
import 'package:codable_benchmarks/src/models/codable/canada.dart' as c_can;
import 'package:codable_benchmarks/src/models/codable/citm_catalog.dart'
    as c_citm;
import 'package:codable_benchmarks/src/models/codable/coordinate.dart'
    as c_coord;
import 'package:codable_benchmarks/src/models/codable/small.dart' as c_small;
import 'package:codable_benchmarks/src/models/codable/twitter.dart' as c_twit;
import 'package:codable_benchmarks/src/models/json_serializable/canada.dart'
    as js_can;
import 'package:codable_benchmarks/src/models/json_serializable/citm_catalog.dart'
    as js_citm;
import 'package:codable_benchmarks/src/models/json_serializable/coordinate.dart'
    as js_coord;
import 'package:codable_benchmarks/src/models/json_serializable/small.dart'
    as js_small;
import 'package:codable_benchmarks/src/models/json_serializable/twitter.dart'
    as js_twit;
import 'package:test/test.dart';

final _utf8JsonDecoder = utf8.decoder.fuse(json.decoder);
final _utf8JsonEncoder = json.encoder.fuse(utf8.encoder);

final _coordinatesListEncodable =
    Encodable<List<c_coord.Coordinate>>.fromFunction((list, encoder) {
      final unkeyed = encoder.unkeyed();
      for (final model in list) {
        unkeyed.encodeElement(model, const c_coord.CoordinateCodable());
      }
    });

void _assertEncodedWireAndDeepParity(
  String dataset,
  List<int> codableBytes,
  List<int> jsBytes,
) {
  expect(
    codableBytes.length,
    equals(jsBytes.length),
    reason:
        '$dataset: encoded UTF-8 byte lengths diverged '
        '(codable=${codableBytes.length} B vs '
        'json_serializable=${jsBytes.length} B)',
  );
  final codableAst = _utf8JsonDecoder.convert(codableBytes);
  final jsAst = _utf8JsonDecoder.convert(jsBytes);
  expect(
    codableAst,
    equals(jsAst),
    reason: '$dataset: decoded JSON ASTs of encoded outputs diverged',
  );
}

void main() {
  group('Model Parity Suite (Codable vs json_serializable)', () {
    test('Coordinate parity on synthetic point with lat/lon aliases', () {
      final aliasMap = {'lat': 34.05, 'lon': -118.25};
      final canonicalMap = {'latitude': 34.05, 'longitude': -118.25};
      final aliasBytes = Uint8List.fromList(utf8.encode(jsonEncode(aliasMap)));
      final canonicalBytes = Uint8List.fromList(
        utf8.encode(jsonEncode(canonicalMap)),
      );

      final jsAlias = js_coord.Coordinate.fromJson(aliasMap);
      final jsCanonical = js_coord.Coordinate.fromJson(canonicalMap);
      final cAlias = JsonCodableDecoder.decodeBytes(
        aliasBytes,
        const c_coord.CoordinateCodable(),
      );
      final cCanonical = JsonCodableDecoder.decodeBytes(
        canonicalBytes,
        const c_coord.CoordinateCodable(),
      );

      check(cAlias.latitude).equals(jsAlias.latitude);
      check(cAlias.longitude).equals(jsAlias.longitude);
      check(cCanonical.latitude).equals(jsCanonical.latitude);
      check(cCanonical.longitude).equals(jsCanonical.longitude);
    });

    test('coordinates deep decode and 0 B encode parity', () {
      final bytes = getDatasetBytes('coordinates');
      final jsAst = _utf8JsonDecoder.convert(bytes) as List<dynamic>;
      final jsList = jsAst
          .map((e) => js_coord.Coordinate.fromJson(e as Map<String, dynamic>))
          .toList();
      final cList = JsonCodableDecoder.decodeBytes(
        bytes,
        const c_coord.CoordinateCodable().list,
      );

      check(cList.length).equals(jsList.length);
      for (var i = 0; i < cList.length; i++) {
        check(cList[i].latitude).equals(jsList[i].latitude);
        check(cList[i].longitude).equals(jsList[i].longitude);
      }

      final cEncoded = JsonCodableEncoder.encodeBytes(
        cList,
        _coordinatesListEncodable,
      );
      final jsEncoded = _utf8JsonEncoder.convert(
        jsList.map((e) => e.toJson()).toList(),
      );
      _assertEncodedWireAndDeepParity('coordinates', cEncoded, jsEncoded);
    });

    test('canada.json deep decode and 0 B encode parity', () {
      final bytes = getDatasetBytes('canada');
      final jsMap = _utf8JsonDecoder.convert(bytes) as Map<String, dynamic>;
      final jsObj = js_can.CanadaFeatureCollection.fromJson(jsMap);
      final cObj = JsonCodableDecoder.decodeBytes(
        bytes,
        const c_can.CanadaFeatureCollectionCodable(),
      );

      check(cObj.type).equals(jsObj.type);
      check(cObj.features.length).equals(jsObj.features.length);
      for (var i = 0; i < cObj.features.length; i++) {
        check(cObj.features[i].type).equals(jsObj.features[i].type);
        check(cObj.features[i].properties.name)
            .equals(jsObj.features[i].properties.name);
        check(cObj.features[i].geometry.type)
            .equals(jsObj.features[i].geometry.type);
        expect(
          cObj.features[i].geometry.coordinates,
          equals(jsObj.features[i].geometry.coordinates),
        );
      }

      final cEncoded = JsonCodableEncoder.encodeBytes(
        cObj,
        const c_can.CanadaFeatureCollectionCodable(),
      );
      final jsEncoded = _utf8JsonEncoder.convert(jsObj.toJson());
      _assertEncodedWireAndDeepParity('canada', cEncoded, jsEncoded);
    });

    test('citm_catalog.json deep decode and 0 B encode parity', () {
      final bytes = getDatasetBytes('citm_catalog');
      final jsMap = _utf8JsonDecoder.convert(bytes) as Map<String, dynamic>;
      final jsObj = js_citm.CitmCatalog.fromJson(jsMap);
      final cObj = JsonCodableDecoder.decodeBytes(
        bytes,
        const c_citm.CitmCatalogCodable(),
      );

      check(cObj.areaNames.length).equals(jsObj.areaNames.length);
      check(cObj.events.length).equals(jsObj.events.length);
      check(cObj.performances.length).equals(jsObj.performances.length);
      check(cObj.venueNames.length).equals(jsObj.venueNames.length);

      final cEncoded = JsonCodableEncoder.encodeBytes(
        cObj,
        const c_citm.CitmCatalogCodable(),
      );
      final jsEncoded = _utf8JsonEncoder.convert(jsObj.toJson());
      _assertEncodedWireAndDeepParity('citm_catalog', cEncoded, jsEncoded);
    });

    test('small.json deep decode and 0 B encode parity', () {
      final bytes = getDatasetBytes('small');
      final jsMap = _utf8JsonDecoder.convert(bytes) as Map<String, dynamic>;
      final jsObj = js_small.SmallDocument.fromJson(jsMap);
      final cObj = JsonCodableDecoder.decodeBytes(
        bytes,
        const c_small.SmallDocumentCodable(),
      );

      check(cObj.name).equals(jsObj.name);
      check(cObj.email).equals(jsObj.email);
      check(cObj.roles.length).equals(jsObj.roles.length);
      check(cObj.metadata.location.city).equals(jsObj.metadata.location.city);

      final cEncoded = JsonCodableEncoder.encodeBytes(
        cObj,
        const c_small.SmallDocumentCodable(),
      );
      final jsEncoded = _utf8JsonEncoder.convert(jsObj.toJson());
      _assertEncodedWireAndDeepParity('small', cEncoded, jsEncoded);
    });

    test('twitter.json deep decode and 0 B encode parity', () {
      final bytes = getDatasetBytes('twitter');
      final jsMap = _utf8JsonDecoder.convert(bytes) as Map<String, dynamic>;
      final jsObj = js_twit.TwitterResponse.fromJson(jsMap);
      final cObj = JsonCodableDecoder.decodeBytes(
        bytes,
        const c_twit.TwitterResponseCodable(),
      );

      check(cObj.statuses.length).equals(jsObj.statuses.length);
      check(cObj.searchMetadata.count).equals(jsObj.searchMetadata.count);
      check(cObj.statuses.first.id).equals(jsObj.statuses.first.id);
      check(cObj.statuses.first.user?.screenName)
          .equals(jsObj.statuses.first.user?.screenName);

      final cEncoded = JsonCodableEncoder.encodeBytes(
        cObj,
        const c_twit.TwitterResponseCodable(),
      );
      final jsEncoded = _utf8JsonEncoder.convert(jsObj.toJson());
      _assertEncodedWireAndDeepParity('twitter', cEncoded, jsEncoded);
    });
  });
}
