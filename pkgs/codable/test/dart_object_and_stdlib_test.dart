// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:checks/checks.dart';
import 'package:codable/codable_driver.dart';
import 'package:codable/codable_json.dart';
import 'package:codable/codable_object.dart';
import 'package:test/test.dart';

final class _Point {
  final int x;
  final int y;
  final String? label;
  final bool explicitNullLabel;

  const _Point(this.x, this.y, {this.label, this.explicitNullLabel = false});

  @override
  bool operator ==(Object other) =>
      other is _Point && x == other.x && y == other.y && label == other.label;

  @override
  int get hashCode => Object.hash(x, y, label);
}

final class _PointCodable implements Codable<_Point> {
  const _PointCodable();

  static final KeyOptions _keys = KeyOptions(const ['x', 'y', 'label']);

  @override
  _Point decode(Decoder decoder) {
    final k = decoder.keyed(options: _keys);
    int? x;
    int? y;
    String? label;
    while (k.moveNextKey()) {
      switch (k.selectKeyIndex(_keys)) {
        case 0:
          x = k.readInt();
        case 1:
          y = k.readInt();
        case 2:
          label = k.readNullableString();
        default:
          k.skipValue();
      }
    }
    if (x == null) throw CodableException.missingKey('x');
    if (y == null) throw CodableException.missingKey('y');
    return _Point(x, y, label: label);
  }

  @override
  void encode(_Point value, Encoder encoder) {
    final k = encoder.keyed();
    k.encodeInt('x', value.x);
    k.encodeInt('y', value.y);
    if (value.explicitNullLabel && value.label == null) {
      k.encodeNull('label');
    } else {
      k.encodeNullableString('label', value.label);
    }
  }
}

/// Strict [Decoder] that throws [StateError] if `singleValue()` is opened for
/// a non-null composite value, proving `_decodeNullableWith` /
/// [NullableCodable] peeks first instead of calling `singleValue().isNull()`.
final class _StrictNoSingleValueOnCompositeDecoder
    with BaseDecoderMixin
    implements Decoder {
  final Object? _value;
  int singleValueCalls = 0;

  _StrictNoSingleValueOnCompositeDecoder(this._value);

  @override
  ValueKind peekKind() => DartObjectDecoder(_value).peekKind();

  @override
  KeyedDecoder keyed({KeyOptions? options}) =>
      DartObjectDecoder(_value).keyed(options: options);

  @override
  MappedDecoder mapped() => DartObjectDecoder(_value).mapped();

  @override
  MapDecoder map() => DartObjectDecoder(_value).map();

  @override
  UnkeyedDecoder unkeyed() => DartObjectDecoder(_value).unkeyed();

  @override
  SingleValueDecoder singleValue() {
    singleValueCalls++;
    if (_value is Map || _value is List) {
      throw StateError('singleValue() must not be called on composite values');
    }
    return DartObjectDecoder(_value).singleValue();
  }
}

void main() {
  group('DartObjectDecoder and DartObjectEncoder', () {
    test('roundtrips scalars, null, Uint8List, and nested models', _testRound);
    test('handles untyped Map<dynamic, dynamic> and List<dynamic>', _testDyn);
    test('distinguishes explicit null from omitted keyed fields', _testNulls);
    test('supports arbitrary typed map keys and validates pairing', _testMaps);
    test('enforces root StateError, negative length, and depth > 64', _testErr);
    test('reports structured path and CodableErrorKind diagnostics', _testPath);
  });

  group('Built-in const stdlib codecs', () {
    test('roundtrips primitive codecs across JSON and DartObject', _testPrims);
    test('roundtrips ListCodable, SetCodable, and MapCodable', _testColls);
    test('roundtrips DateTime, Uri, Duration, and BigInt codecs', _testStdlib);
    test('validates DateTime, Uri, and BigInt format errors', _testStdlibErr);
    test('roundtrips JsonValueCodable and enforces safety guards', _testJsonV);
  });

  group('Combinator fixes and Option A format extensions', () {
    test('NullableCodable and .nullable peek before singleValue', _testPeek);
    test('.list does not shadow and .iterable encodes Sets', _testListExt);
    test('Option A JSON and DartObject extensions propagate info', _testOptA);
  });
}

void _testRound() {
  check(DartObjectDecoder(null).isHumanReadable).isTrue;
  check(DartObjectEncoder().isHumanReadable).isTrue;

  // Root null roundtrip
  check(DartObjectEncoder.encode<int?>(null, const NullableCodable(intCodable)))
      .isNull;
  check(DartObjectDecoder.decode<int?>(null, const NullableCodable(intCodable)))
      .isNull;

  // Nested model + Uint8List preservation (native bytes, no Base64 overhead)
  final rawBytes = Uint8List.fromList([0, 127, 255]);
  final payloadCodec = Codable<(_Point, Uint8List)>.fromFunctions(
    decode: (d) {
      final m = d.mapped();
      return (m.decodeKey('pt', const _PointCodable()), m.readBytes('bin'));
    },
    encode: (v, e) {
      final k = e.keyed(length: 2);
      k.encodeValue('pt', v.$1, const _PointCodable());
      k.encodeBytes('bin', v.$2);
    },
  );

  final encoded = DartObjectEncoder.encode((
    const _Point(3, 4, label: 'p'),
    rawBytes,
  ), payloadCodec);
  check(encoded).isA<Map<String, Object?>>();
  final map = encoded as Map<String, Object?>;
  check(map['bin']).isA<Uint8List>().deepEquals([0, 127, 255]);
  check(map['pt'])
      .isA<Map<String, Object?>>()
      .deepEquals({'x': 3, 'y': 4, 'label': 'p'});

  final decoded = DartObjectDecoder.decode(encoded, payloadCodec);
  check(decoded.$1).equals(const _Point(3, 4, label: 'p'));
  check(decoded.$2).deepEquals([0, 127, 255]);

  // Imperative DartObjectEncoder + toObject() + userInfo propagation
  final enc = DartObjectEncoder(userInfo: const {'env': 'prod'});
  Object? seenInfo;
  Encodable<int>.fromFunction((v, e) {
    seenInfo = e.userInfo['env'];
    e.unkeyed(length: 2)
      ..encodeInt(v)
      ..encodeNullableInt(null);
  }).encode(7, enc);
  check(seenInfo).equals('prod');
  check(enc.toObject()).isA<List<Object?>>().deepEquals([7, null]);
}

void _testDyn() {
  final untypedMap = <dynamic, dynamic>{
    'x': 10,
    'y': 20,
    'label': 'channel',
    'extra': <dynamic>[1, 2, 3],
  };
  final untypedList = <dynamic>[untypedMap];
  final points = DartObjectDecoder.decode(
    untypedList,
    const _PointCodable().list,
  );
  check(points).deepEquals(const [_Point(10, 20, label: 'channel')]);

  // Non-String key rejected for keyed() and mapped() with typeMismatch.
  final nonStringMap = <dynamic, dynamic>{1: 'bad'};
  check(() => DartObjectDecoder.decode(nonStringMap, const _PointCodable()))
      .throws<CodableException>()
      .which(
        .it()
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.typeMismatch)
          ..has('actualValue', (e) => e.actualValue).equals(1),
      );
  check(() => DartObjectDecoder(nonStringMap).mapped())
      .throws<CodableException>()
      .has('kind', (e) => e.kind)
      .equals(CodableErrorKind.typeMismatch);
}

void _testNulls() {
  final omitted = DartObjectEncoder.encode(
    const _Point(1, 2),
    const _PointCodable(),
  ) as Map<String, Object?>;
  check(omitted.containsKey('label')).isFalse;
  check(omitted).deepEquals({'x': 1, 'y': 2});

  final explicit = DartObjectEncoder.encode(
    const _Point(1, 2, explicitNullLabel: true),
    const _PointCodable(),
  ) as Map<String, Object?>;
  check(explicit.containsKey('label')).isTrue;
  check(explicit['label']).isNull;
  check(explicit).deepEquals({'x': 1, 'y': 2, 'label': null});

  // UnkeyedEncoder writes explicit nulls for nullable elements.
  final listObj = DartObjectEncoder.encode<void>(
    null,
    Encodable.fromFunction((_, e) {
      e.unkeyed(length: 5)
        ..encodeNullableInt(null)
        ..encodeNullableDouble(null)
        ..encodeNullableString(null)
        ..encodeNullableBool(null)
        ..encodeNullableBytes(null);
    }),
  );
  check(listObj)
      .isA<List<Object?>>()
      .deepEquals([null, null, null, null, null]);
}

void _testMaps() {
  const intMapCodec = MapCodable<int, String?>(
    intCodable,
    NullableCodable(stringCodable),
  );
  final raw = DartObjectEncoder.encode({1: 'one', 2: null}, intMapCodec);
  check(raw).isA<Map<Object?, Object?>>().deepEquals({1: 'one', 2: null});
  check(DartObjectDecoder.decode(raw, intMapCodec))
      .deepEquals({1: 'one', 2: null});

  // Stringified int keys (from jsonDecode) also decode cleanly via map().
  check(DartObjectDecoder.decode({'42': 'answer'}, intMapCodec))
      .deepEquals({42: 'answer'});

  // Invalid MapEncoder pairing rejected.
  final invalid = <void Function(Encoder)>[
    (e) => e.map().valueEncoder(),
    (e) => e.map()
      ..keyEncoder()
      ..keyEncoder(),
    (e) => e.map().keyEncoder().singleValue().encodeInt(1),
    (e) {
      final m = e.map();
      m.keyEncoder().singleValue().encodeInt(1);
      m.valueEncoder();
    },
  ];
  for (final fn in invalid) {
    check(
      () => DartObjectEncoder.encode<void>(
        null,
        Encodable.fromFunction((_, e) => fn(e)),
      ),
    ).throws<CodableException>();
  }
}

void _testErr() {
  // Empty encoder throws StateError on toObject().
  check(() => DartObjectEncoder().toObject()).throws<StateError>();
  check(
    () =>
        DartObjectEncoder.encode<void>(null, Encodable.fromFunction((_, _) {})),
  ).throws<StateError>();

  // Second root container/value throws StateError.
  final e1 = DartObjectEncoder()..keyed();
  check(e1.unkeyed).throws<StateError>();
  check(e1.singleValue).throws<StateError>();

  final e2 = DartObjectEncoder();
  final sv = e2.singleValue()..encodeInt(1);
  check(() => sv.encodeInt(2)).throws<StateError>();
  check(e2.keyed).throws<StateError>();

  // Negative length hints rejected.
  check(() => DartObjectEncoder().keyed(length: -1)).throws<RangeError>();
  check(() => DartObjectEncoder().unkeyed(length: -1)).throws<RangeError>();
  check(() => DartObjectEncoder().map(length: -1)).throws<RangeError>();

  // Unwritten nestedEncoder() handles throw CodableException on toObject().
  check(() {
    final e = DartObjectEncoder();
    e.keyed().nestedEncoder('orphan');
    e.toObject();
  }).throws<CodableException>();
  check(() {
    final e = DartObjectEncoder();
    e.unkeyed().nestedEncoder();
    e.toObject();
  }).throws<CodableException>();

  // Unkeyed nestedEncoder() preserves slot reservation order even if written
  // out of order.
  final ordered = DartObjectEncoder();
  final u = ordered.unkeyed(length: 2);
  final first = u.nestedEncoder();
  final second = u.nestedEncoder();
  second.singleValue().encodeInt(2);
  first.singleValue().encodeInt(1);
  check(ordered.toObject()).isA<List<Object?>>().deepEquals([1, 2]);

  // Depth > 64 throws CodableException(invalidValue).
  Object? deep = 1;
  for (var i = 0; i < 65; i++) {
    deep = <Object?>[deep];
  }
  check(() => DartObjectEncoder.encode(deep, jsonValueCodable))
      .throws<CodableException>()
      .has('kind', (e) => e.kind)
      .equals(CodableErrorKind.invalidValue);

  // Direct encoder recursion depth > 64 throws CodableException(invalidValue).
  check(() {
        final root = DartObjectEncoder();
        Encoder curr = root;
        for (var i = 0; i <= 65; i++) {
          curr = curr.unkeyed().nestedEncoder();
        }
      })
      .throws<CodableException>()
      .has('kind', (e) => e.kind)
      .equals(CodableErrorKind.invalidValue);
}

void _testPath() {
  final doc = {
    'items': [
      {'x': 1, 'y': 2},
      {'x': 3, 'y': 'bad'},
    ],
  };
  final itemsCodec = Decodable<List<_Point>>.fromFunction((d) {
    final k = d.keyed();
    while (k.moveNextKey()) {
      if (k.nextKey() == 'items') return k.decodeList(const _PointCodable());
      k.skipValue();
    }
    return const [];
  });

  check(() => DartObjectDecoder.decode(doc, itemsCodec))
      .throws<CodableException>()
      .which(
        .it()
          ..has('formattedPath', (e) => e.formattedPath).equals('items[1].y')
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.typeMismatch)
          ..has('actualValue', (e) => e.actualValue).equals('bad'),
      );

  final missingDoc = {
    'items': [
      {'x': 1},
    ],
  };
  check(() => DartObjectDecoder.decode(missingDoc, itemsCodec))
      .throws<CodableException>()
      .which(
        .it()
          ..has('formattedPath', (e) => e.formattedPath).equals('items[0].y')
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.missingKey),
      );

  check(
    () => DartObjectDecoder.decode({
      'b': [1, 256],
    }, Decodable.fromFunction((d) => d.mapped().readBytes('b'))),
  ).throws<CodableException>().which(
    .it()
      ..has('formattedPath', (e) => e.formattedPath).equals('b[1]')
      ..has('kind', (e) => e.kind).equals(CodableErrorKind.invalidValue)
      ..has('actualValue', (e) => e.actualValue).equals(256),
  );
}

void _testPrims() {
  check(intCodable.decodeJson(intCodable.encodeJson(-42))).equals(-42);
  check(intCodable.decodeObject(intCodable.encodeObject(-42))).equals(-42);
  check(doubleCodable.decodeJson(doubleCodable.encodeJson(3.25))).equals(3.25);
  check(doubleCodable.decodeObject(doubleCodable.encodeObject(3.25)))
      .equals(3.25);

  // NumCodable preserves int vs double wire representation.
  check(numCodable.encodeJson(7)).equals('7');
  check(numCodable.decodeJson('7')).isA<int>().equals(7);
  check(numCodable.decodeJson(numCodable.encodeJson(7.5))).equals(7.5);
  check(numCodable.decodeObject(numCodable.encodeObject(7))).equals(7);
  check(numCodable.decodeObject(numCodable.encodeObject(7.5))).equals(7.5);

  check(stringCodable.decodeJson(stringCodable.encodeJson('hi'))).equals('hi');
  check(boolCodable.decodeJson(boolCodable.encodeJson(true))).isTrue;

  final bytes = Uint8List.fromList([1, 2, 3, 250]);
  check(bytesCodable.decodeJson(bytesCodable.encodeJson(bytes)))
      .deepEquals([1, 2, 3, 250]);
  final objBytes = bytesCodable.encodeObject(bytes);
  check(objBytes).isA<Uint8List>().deepEquals([1, 2, 3, 250]);
  check(bytesCodable.decodeObject(objBytes)).deepEquals([1, 2, 3, 250]);
  // Base64 fallback on DartObjectDecoder.
  check(bytesCodable.decodeObject(base64Encode(bytes)))
      .deepEquals([1, 2, 3, 250]);
}

void _testColls() {
  const listCodec = ListCodable<int>(intCodable);
  check(listCodec.decodeJson(listCodec.encodeJson([1, 2, 3])))
      .deepEquals([1, 2, 3]);
  check(listCodec.decodeObject(listCodec.encodeObject([]))).isEmpty;

  const setCodec = SetCodable<String>(stringCodable);
  check(setCodec.decodeJson(setCodec.encodeJson({'a', 'b'})))
      .deepEquals({'a', 'b'});
  check(setCodec.decodeJson('["a","a","b"]')).deepEquals({'a', 'b'});
  check(setCodec.decodeObject(setCodec.encodeObject({'x'}))).deepEquals({'x'});

  // String-keyed MapCodable preserves explicit null values.
  const strMapCodec = MapCodable<String, int?>(
    stringCodable,
    NullableCodable(intCodable),
  );
  final jsonStr = strMapCodec.encodeJson({'a': 1, 'b': null});
  check(jsonStr).equals('{"a":1,"b":null}');
  check(strMapCodec.decodeJson(jsonStr)).deepEquals({'a': 1, 'b': null});
  final objMap = strMapCodec.encodeObject({'a': 1, 'b': null});
  check(objMap).isA<Map<String, Object?>>().deepEquals({'a': 1, 'b': null});
  check(strMapCodec.decodeObject(objMap)).deepEquals({'a': 1, 'b': null});

  // Non-String-keyed MapCodable works across both JSON and DartObject.
  const intMapCodec = MapCodable<int, String>(intCodable, stringCodable);
  check(intMapCodec.decodeJson(intMapCodec.encodeJson({1: 'a', 2: 'b'})))
      .deepEquals({1: 'a', 2: 'b'});
  check(intMapCodec.decodeObject(intMapCodec.encodeObject({1: 'a', 2: 'b'})))
      .deepEquals({1: 'a', 2: 'b'});

  // Custom Codable<String> key codec is NOT bypassed by `key is StringCodable`.
  final upperKeyCodec = Codable<String>.fromFunctions(
    decode: (d) => d.singleValue().readString().toLowerCase(),
    encode: (v, e) => e.singleValue().encodeString(v.toUpperCase()),
  );
  final customKeyMap = MapCodable<String, int>(upperKeyCodec, intCodable);
  check(customKeyMap.encodeJson({'ab': 1})).equals('{"AB":1}');
  check(customKeyMap.decodeJson('{"AB":1}')).deepEquals({'ab': 1});
  check(customKeyMap.encodeObject({'ab': 1}))
      .isA<Map<Object?, Object?>>()
      .deepEquals({'AB': 1});
  check(customKeyMap.decodeObject({'AB': 1})).deepEquals({'ab': 1});
}

void _testStdlib() {
  final dtUtc = DateTime.utc(2026, 6, 15, 12, 30, 45, 123);
  check(dateTimeCodable.decodeJson(dateTimeCodable.encodeJson(dtUtc)))
      .equals(dtUtc);
  check(dateTimeCodable.decodeObject(dateTimeCodable.encodeObject(dtUtc)))
      .equals(dtUtc);

  final uri = Uri.parse('https://dart.dev/docs?q=codable#top');
  check(uriCodable.decodeJson(uriCodable.encodeJson(uri))).equals(uri);
  check(uriCodable.decodeObject(uriCodable.encodeObject(uri))).equals(uri);

  const dur = Duration(hours: 2, minutes: 3, seconds: 4, microseconds: 5);
  const negDur = Duration(milliseconds: -250);
  check(durationCodable.decodeJson(durationCodable.encodeJson(dur)))
      .equals(dur);
  check(durationCodable.decodeObject(durationCodable.encodeObject(negDur)))
      .equals(negDur);

  // Arbitrary precision BigInt survives JSON, dart2js, Wasm, and DartObject.
  final huge = BigInt.parse('1234567890123456789012345678901234567890');
  final hugeNeg = -huge;
  check(bigIntCodable.encodeJson(huge))
      .equals('"1234567890123456789012345678901234567890"');
  check(bigIntCodable.decodeJson(bigIntCodable.encodeJson(huge))).equals(huge);
  check(bigIntCodable.decodeObject(bigIntCodable.encodeObject(hugeNeg)))
      .equals(hugeNeg);
}

void _testStdlibErr() {
  check(() => dateTimeCodable.decodeJson('"not-a-date"'))
      .throws<CodableException>()
      .which(
        .it()
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.invalidValue)
          ..has('actualValue', (e) => e.actualValue).equals('not-a-date')
          ..has('cause', (e) => e.underlyingError).isA<FormatException>(),
      );

  check(() => uriCodable.decodeJson('"http://[::1"'))
      .throws<CodableException>()
      .which(
        .it()
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.invalidValue)
          ..has('actualValue', (e) => e.actualValue).equals('http://[::1')
          ..has('cause', (e) => e.underlyingError).isA<FormatException>(),
      );

  check(() => bigIntCodable.decodeJson('"12.34"'))
      .throws<CodableException>()
      .which(
        .it()
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.invalidValue)
          ..has('actualValue', (e) => e.actualValue).equals('12.34')
          ..has('cause', (e) => e.underlyingError).isA<FormatException>(),
      );
}

void _testJsonV() {
  final tree = <String, Object?>{
    'nullVal': null,
    'boolVal': true,
    'intVal': 42,
    'doubleVal': 3.5,
    'strVal': 'hello',
    'listVal': [
      1,
      'two',
      null,
      {'nested': false},
    ],
  };

  final jsonText = jsonValueCodable.encodeJson(tree);
  check(jsonText).contains('"nullVal":null');
  check(jsonValueCodable.decodeJson(jsonText))
      .isA<Map<String, Object?>>()
      .deepEquals(tree);

  final withBytes = <String, Object?>{
    ...tree,
    'bytesVal': Uint8List.fromList([9, 8, 7]),
  };
  final objTree = jsonValueCodable.encodeObject(withBytes);
  final decObj = jsonValueCodable.decodeObject(objTree) as Map<String, Object?>;
  check(decObj['bytesVal']).isA<Uint8List>().deepEquals([9, 8, 7]);
  check(decObj['nullVal']).isNull;
  check(decObj.containsKey('nullVal')).isTrue;

  // Non-String map key rejected.
  check(() => jsonValueCodable.encodeJson(<Object?, Object?>{1: 'a'}))
      .throws<CodableException>()
      .which(
        .it()
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.typeMismatch)
          ..has('actualValue', (e) => e.actualValue).equals(1),
      );

  // Unsupported runtime type rejected.
  final unsupported = Object();
  check(() => jsonValueCodable.encodeJson(unsupported))
      .throws<CodableException>()
      .which(
        .it()
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.typeMismatch)
          ..has('actualValue', (e) => e.actualValue).equals(unsupported),
      );

  // Cyclic List and cyclic Map rejected with invalidValue (no StackOverflow).
  final cyclicList = <Object?>[];
  cyclicList.add(cyclicList);
  check(() => jsonValueCodable.encodeJson(cyclicList))
      .throws<CodableException>()
      .has('kind', (e) => e.kind)
      .equals(CodableErrorKind.invalidValue);

  final cyclicMap = <String, Object?>{};
  cyclicMap['self'] = cyclicMap;
  check(() => jsonValueCodable.encodeObject(cyclicMap))
      .throws<CodableException>()
      .has('kind', (e) => e.kind)
      .equals(CodableErrorKind.invalidValue);
}

void _testPeek() {
  const nullablePoint = NullableCodable(_PointCodable());
  final nonNullDec = _StrictNoSingleValueOnCompositeDecoder({'x': 5, 'y': 6});
  check(nullablePoint.decode(nonNullDec)).equals(const _Point(5, 6));
  check(nonNullDec.singleValueCalls).equals(0);

  // Extension `.nullable` on Decodable<T> also uses _decodeNullableWith.
  final decOnly = (const _PointCodable() as Decodable<_Point>).nullable;
  final nonNullDec2 = _StrictNoSingleValueOnCompositeDecoder({'x': 7, 'y': 8});
  check(decOnly.decode(nonNullDec2)).equals(const _Point(7, 8));
  check(nonNullDec2.singleValueCalls).equals(0);

  // Null input consumes via singleValue().readNull().
  final nullDec = _StrictNoSingleValueOnCompositeDecoder(null);
  check(nullablePoint.decode(nullDec)).isNull;
  check(nullDec.singleValueCalls).equals(1);

  // Streaming JSON null vs object roundtrip.
  check(nullablePoint.decodeJson('null')).isNull;
  check(nullablePoint.decodeJson('{"x":1,"y":2}')).equals(const _Point(1, 2));
  check(nullablePoint.encodeJson(null)).equals('null');
  check(nullablePoint.encodeJson(const _Point(1, 2))).equals('{"x":1,"y":2}');
}

void _testListExt() {
  // Codable.list returns Codable<List<T>> (unshadowed by EncodableListExtension).
  final listCodec = const _PointCodable().list;
  check(listCodec).isA<Codable<List<_Point>>>();
  final listJson = listCodec.encodeJson(const [_Point(1, 2), _Point(3, 4)]);
  check(listCodec.decodeJson(listJson))
      .deepEquals(const [_Point(1, 2), _Point(3, 4)]);

  // Encodable.iterable encodes non-List Iterables such as Set<T>.
  final iterCodec = const _PointCodable().iterable;
  check(iterCodec).isA<Encodable<Iterable<_Point>>>();
  final setJson = iterCodec.encodeJson({const _Point(9, 10)});
  check(setJson).equals('[{"x":9,"y":10}]');
}

void _testOptA() {
  final infoCodec = Codable<String>.fromFunctions(
    decode: (d) => '${d.userInfo['tag']}:${d.singleValue().readString()}',
    encode: (v, e) => e.singleValue().encodeString('${e.userInfo['tag']}:$v'),
  );

  final jsonStr = infoCodec.encodeJson('ok', userInfo: const {'tag': 'j'});
  check(jsonStr).equals('"j:ok"');
  check(infoCodec.decodeJson(jsonStr, userInfo: const {'tag': 'd'}))
      .equals('d:j:ok');

  final jsonBytes = infoCodec.encodeJsonBytes(
    'bytes',
    capacityHint: 32,
    userInfo: const {'tag': 'b'},
  );
  check(utf8.decode(jsonBytes)).equals('"b:bytes"');
  check(infoCodec.decodeJsonBytes(jsonBytes, userInfo: const {'tag': 'r'}))
      .equals('r:b:bytes');

  final obj = infoCodec.encodeObject('mem', userInfo: const {'tag': 'o'});
  check(obj).equals('o:mem');
  check(infoCodec.decodeObject(obj, userInfo: const {'tag': 'x'}))
      .equals('x:o:mem');

  // Cross-format roundtrip: DartObject -> mutate -> DartObject -> JSON bytes.
  final map = const _PointCodable().encodeObject(
    const _Point(1, 2),
  ) as Map<String, Object?>;
  map['label'] = 'patched';
  final patched = const _PointCodable().decodeObject(map);
  final bytes = const _PointCodable().encodeJsonBytes(patched);
  check(const _PointCodable().decodeJsonBytes(bytes))
      .equals(const _Point(1, 2, label: 'patched'));
}
