// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:checks/checks.dart';
import 'package:codable/codable_driver.dart';
import 'package:codable/codable_json.dart';
import 'package:test/test.dart';

import 'fixtures/alt_collision_types.dart' as alt;
import 'fixtures/test_models.dart';

const _isJs = identical(1, 1.0);

Uint8List _utf8(String json) => Uint8List.fromList(utf8.encode(json));

/// Minimal [Decoder] / [KeyedDecoder] backed by an ordered `(key, value)` list
/// so duplicate-key handling in generated decoders can be verified directly on
/// `dart2js` (where `JSON.parse` collapses duplicate keys before decoding).
final class _PairListDecoder implements Decoder {
  final List<(String, Object?)> _entries;

  _PairListDecoder(this._entries);

  @override
  KeyedDecoder keyed({KeyOptions? options}) => _PairListKeyedDecoder(_entries);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final class _PairListKeyedDecoder implements KeyedDecoder {
  final List<(String, Object?)> _entries;
  var _index = -1;

  _PairListKeyedDecoder(this._entries);

  @override
  bool moveNextKey() => ++_index < _entries.length;

  @override
  String nextKey() => _entries[_index].$1;

  @override
  int selectKeyIndex(KeyOptions options) =>
      options.indexOf(_entries[_index].$1);

  @override
  bool isNextNull() => _entries[_index].$2 == null;

  @override
  void readNull() {}

  @override
  int readInt() => _entries[_index].$2! as int;

  @override
  String readString() => _entries[_index].$2! as String;

  @override
  void skipValue() {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

List<(String, Object?)> _buildIndexedEntries(int count, {int? dupIndex}) => [
  for (var i = 0; i < count; i++) ...[
    ('f${i.toString().padLeft(2, '0')}', i),
    if (dupIndex == i) ('f${i.toString().padLeft(2, '0')}', i + 1000),
  ],
];

String _buildIndexedJson(int count, {Set<int> omit = const {}, int? dupIndex}) {
  final entries = <String>[];
  for (var i = 0; i < count; i++) {
    if (omit.contains(i)) continue;
    final key = 'f${i.toString().padLeft(2, '0')}';
    entries.add('"$key":$i');
    if (dupIndex == i) {
      entries.add('"$key":${i + 1000}');
    }
  }
  return '{${entries.join(',')}}';
}

void main() {
  group('Codegen Soundness & Edge Cases (VM + dart2js + dart2wasm)', () {
    _registerBitmaskAndNoGoldenMaskTests();

    group('Fix 2: Parameterized custom codec revival', () {
      test('preserves positional, named, and prefixed const codec arguments', () {
        // ClampedIntCodec(1, 100, offset: 5): 20 + 5 = 25; -10 + 5 -> clamped to 1
        // alt.kAltClampedIntCodec (0, 50, offset: 2): 100 + 2 -> clamped to 50
        final decoded = JsonCodableDecoder.decodeBytes(
          _utf8('{"score":20,"level":100}'),
          const ParameterizedCodecModelCodable(),
        );
        check(decoded.score).equals(25);
        check(decoded.level).equals(50);

        final clampedLow = JsonCodableDecoder.decodeBytes(
          _utf8('{"score":-10,"level":-5}'),
          const ParameterizedCodecModelCodable(),
        );
        check(clampedLow.score).equals(1);
        check(clampedLow.level).equals(0);

        final encoded = utf8.decode(
          JsonCodableEncoder.toBytes(
            const ParameterizedCodecModel(score: 25, level: 40),
            const ParameterizedCodecModelCodable(),
          ),
        );
        check(encoded).equals('{"score":20,"level":38}');
      });
    });

    group('Fix 3: Namespaced locals, schema members, and EnumElement registry', () {
      test('CollidingIdentifiersModel compiles and roundtrips cleanly', () {
        const model = CollidingIdentifiersModel(
          seen: 1,
          keyed: 'a',
          decoder: 'b',
          encoder: 'c',
          instance: 'd',
          options: 'e',
          keyOptions: 'f',
          none: 'g',
          golden: 'h',
          validate: 'i',
          m: {'x': 10},
          k: {'y': 'z'},
          key: 'k',
          l: [
            [1, 2],
          ],
          u: [3, 4],
          s: {'p', 'q'},
          enumIndex: UserRole.admin,
          count: 42,
        );
        final bytes = JsonCodableEncoder.toBytes(
          model,
          const CollidingIdentifiersModelCodable(),
        );
        final decoded = JsonCodableDecoder.decodeBytes(
          bytes,
          const CollidingIdentifiersModelCodable(),
        );
        check(decoded.seen).equals(1);
        check(decoded.options).equals('e');
        check(decoded.keyOptions).equals('f');
        check(decoded.m).deepEquals({'x': 10});
        check(decoded.k).deepEquals({'y': 'z'});
        check(decoded.l).deepEquals([
          [1, 2],
        ]);
        check(decoded.u).deepEquals([3, 4]);
        check(decoded.s).deepEquals({'p', 'q'});
        check(decoded.enumIndex).equals(UserRole.admin);
        check(decoded.count).equals(42);
      });

      test(
        'DualEnumCollisionModel separates same-named enums across libraries',
        () {
          const model = DualEnumCollisionModel(
            localStatus: Status.closed,
            altStatus: alt.Status.done,
            localList: [Status.open, Status.closed],
            altList: [alt.Status.pending, alt.Status.done],
            altMap: {'task': alt.Status.pending},
          );
          final bytes = JsonCodableEncoder.toBytes(
            model,
            const DualEnumCollisionModelCodable(),
          );
          final decoded = JsonCodableDecoder.decodeBytes(
            bytes,
            const DualEnumCollisionModelCodable(),
          );
          check(decoded.localStatus).equals(Status.closed);
          check(decoded.altStatus).equals(alt.Status.done);
          check(decoded.localList).deepEquals([Status.open, Status.closed]);
          check(decoded.altList)
              .deepEquals([alt.Status.pending, alt.Status.done]);
          check(decoded.altMap).deepEquals({'task': alt.Status.pending});

          // Passing `alt.Status.pending` into `localStatus` must be rejected!
          check(
            () => JsonCodableDecoder.decodeBytes(
              _utf8(
                '{"localStatus":"pending","altStatus":"done",'
                '"localList":[],"altList":[],"altMap":{}}',
              ),
              const DualEnumCollisionModelCodable(),
            ),
          ).throws<CodableException>();
        },
      );

      test(
        'GenericShadowingBox<K, V> does not shadow companion fields _\$k/_\$v',
        () {
          final intCodec = Codable<int>.fromFunctions(
            decode: (d) => d.singleValue().readInt(),
            encode: (v, e) => e.singleValue().encodeInt(v),
          );
          final stringCodec = Codable<String>.fromFunctions(
            decode: (d) => d.singleValue().readString(),
            encode: (v, e) => e.singleValue().encodeString(v),
          );
          final codec = GenericShadowingBoxCodable<int, String>(
            intCodec,
            stringCodec,
          );
          const box = GenericShadowingBox<int, String>(
            byName: {'a': 'alpha'},
            byKey: {1: 'one', 2: 'two'},
          );
          final bytes = JsonCodableEncoder.toBytes(box, codec);
          final decoded = JsonCodableDecoder.decodeBytes(bytes, codec);
          check(decoded.byName).deepEquals({'a': 'alpha'});
          check(decoded.byKey).deepEquals({1: 'one', 2: 'two'});
        },
      );
    });

    group('Fix 4: Named constructors & zero-arg empty/decode-only models', () {
      test('NamedCtorModel, NamedCtorPoint (incl. decodeList), and NamedCtorGeneric roundtrip', () {
        const named = NamedCtorModel.create(id: 9, label: 'alpha');
        final namedBytes = JsonCodableEncoder.toBytes(
          named,
          const NamedCtorModelCodable(),
        );
        final namedDecoded = JsonCodableDecoder.decodeBytes(
          namedBytes,
          const NamedCtorModelCodable(),
        );
        check(namedDecoded.id).equals(9);
        check(namedDecoded.label).equals('alpha');

        final points = const NamedCtorPointCodable().decodeList(
          JsonCodableDecoder.fromBytes(
            _utf8('[{"x":1.5,"y":2.5},{"x":-3.0,"y":4.0}]'),
          ),
        );
        check(points.length).equals(2);
        check(points[0].x).equals(1.5);
        check(points[1].y).equals(4.0);

        final genCodec = NamedCtorGenericCodable<int>(
          Codable<int>.fromFunctions(
            decode: (d) => d.singleValue().readInt(),
            encode: (v, e) => e.singleValue().encodeInt(v),
          ),
        );
        final genBytes = JsonCodableEncoder.toBytes(
          const NamedCtorGeneric<int>.wrap(77),
          genCodec,
        );
        final genDecoded = JsonCodableDecoder.decodeBytes(genBytes, genCodec);
        check(genDecoded.value).equals(77);

        final emptyComputed = JsonCodableDecoder.decodeBytes(
          _utf8('{}'),
          const EmptyWithComputedGetterCodable(),
        );
        check(emptyComputed.version).equals(1);

        final emptyIgnored = JsonCodableDecoder.decodeBytes(
          _utf8('{}'),
          const EmptyWithIgnoredFieldCodable(),
        );
        check(emptyIgnored.cache).equals('ok');

        final decodeOnly = JsonCodableDecoder.decodeBytes(
          _utf8('{"rawValue":21}'),
          const DecodeOnlyComputedModelCodable(),
        );
        check(decodeOnly.scaled).equals(42);
      });
    });

    group(
      'Fix 5: Enum options emitted for encode-only & custom-decoded envelopes',
      () {
        test('EncodeOnlyEnumEnvelopeModel encodes Envelope<UserRole>', () {
          const model = EncodeOnlyEnumEnvelopeModel(
            wrapped: Envelope<UserRole>(status: 200, data: UserRole.member),
          );
          final json = utf8.decode(
            JsonCodableEncoder.toBytes(
              model,
              const EncodeOnlyEnumEnvelopeModelCodable(),
            ),
          );
          check(json).contains('"data":"member"');
          check(json).contains('"status":200');
        });

        test(
          'CustomDecodedEnumEnvelopeModel roundtrips Envelope<UserRole>',
          () {
            const model = CustomDecodedEnumEnvelopeModel(
              wrapped: Envelope<UserRole>(status: 201, data: UserRole.guest),
            );
            final bytes = JsonCodableEncoder.toBytes(
              model,
              const CustomDecodedEnumEnvelopeModelCodable(),
            );
            final decoded = JsonCodableDecoder.decodeBytes(
              bytes,
              const CustomDecodedEnumEnvelopeModelCodable(),
            );
            check(decoded.wrapped.status).equals(201);
            check(decoded.wrapped.data).equals(UserRole.guest);
          },
        );
      },
    );

    group('Fix 6: User @Codable classes named Map, Set, and List', () {
      test('ShadowedCollectionNamesModel roundtrips cleanly', () {
        const model = ShadowedCollectionNamesModel(
          customMap: alt.Map(title: 'Atlas'),
          customSet: alt.Set(count: 3),
          customList: alt.List(label: 'Todo'),
          customMapList: [
            alt.Map(title: 'M1'),
            alt.Map(title: 'M2'),
          ],
          mapOfCustomSet: {'s1': alt.Set(count: 9)},
        );
        final bytes = JsonCodableEncoder.toBytes(
          model,
          const ShadowedCollectionNamesModelCodable(),
        );
        final decoded = JsonCodableDecoder.decodeBytes(
          bytes,
          const ShadowedCollectionNamesModelCodable(),
        );
        check(decoded.customMap.title).equals('Atlas');
        check(decoded.customSet.count).equals(3);
        check(decoded.customList.label).equals('Todo');
        check(decoded.customMapList.map((m) => m.title))
            .deepEquals(['M1', 'M2']);
        check(decoded.mapOfCustomSet['s1']!.count).equals(9);
      });
    });

    group('Fix 7: isUniformDoubleModel safety guards', () {
      test('models with defaulted or ignored double-adjacent params roundtrip via decodeList', () {
        final defaulted = const DoubleWithDefaultModelCodable().decodeList(
          JsonCodableDecoder.fromBytes(
            _utf8('[{"x":1.0,"y":2.0},{"x":3.0,"y":4.0,"z":5.0}]'),
          ),
        );
        check(defaulted.length).equals(2);
        check(defaulted[0].z).equals(0.0);
        check(defaulted[1].z).equals(5.0);

        final ignoredReq = const DoubleWithIgnoredRequiredNamedCodable()
            .decodeList(
              JsonCodableDecoder.fromBytes(_utf8('[{"x":1.0,"y":2.0}]')),
            );
        check(ignoredReq.single.x).equals(1.0);
        check(ignoredReq.single.hidden).equals(7);

        final ignoredPos = const DoubleWithIgnoredPositionalCodable()
            .decodeList(
              JsonCodableDecoder.fromBytes(_utf8('[{"x":6.0,"y":8.0}]')),
            );
        check(ignoredPos.single.x).equals(6.0);
        check(ignoredPos.single.y).equals(8.0);
        check(ignoredPos.single.tag).equals(9);

        final ignoredOptDefault =
            const DoubleWithIgnoredOptionalNamedDefaultCodable().decodeList(
              JsonCodableDecoder.fromBytes(_utf8('[{"x":2.0,"y":3.0}]')),
            );
        check(ignoredOptDefault.single.x).equals(2.0);
        check(ignoredOptDefault.single.y).equals(3.0);
        check(ignoredOptDefault.single.hidden).equals(7);
      });
    });

    _registerConstantRevivalAndZeroArgTests();
  });
}

void _registerBitmaskAndNoGoldenMaskTests() {
  group('30-bit Smi-safe chunked masks & useGoldenMask: false', () {
    test(
      'WideModel35 roundtrips and validates bits across chunk 0 & 1',
      _verifyWideModel35,
    );

    test(
      'HugeModel63 roundtrips and validates bits across 3 chunks',
      _verifyHugeModel63,
    );

    test(
      'useGoldenMask: false throws CodableException on missing/duplicate',
      _verifyNoGoldenMask,
    );
  });
}

void _verifyWideModel35() {
  final json = _buildIndexedJson(35);
  final decoded = JsonCodableDecoder.decodeBytes(
    _utf8(json),
    const WideModel35Codable(),
  );
  check(decoded.f00).equals(0);
  check(decoded.f29).equals(29);
  check(decoded.f30).equals(30);
  check(decoded.f31).equals(31);
  check(decoded.f34).equals(34);

  final reencoded = utf8.decode(
    JsonCodableEncoder.toBytes(decoded, const WideModel35Codable()),
  );
  check(reencoded).equals(json);

  // Missing field in chunk 0 (bit 29) and chunk 1 (bits 0, 1, 4 -> f30, f31, f34)
  for (final missing in [0, 29, 30, 31, 34]) {
    final key = 'f${missing.toString().padLeft(2, '0')}';
    check(
      () => JsonCodableDecoder.decodeBytes(
        _utf8(_buildIndexedJson(35, omit: {missing})),
        const WideModel35Codable(),
      ),
    ).throws<CodableException>().has('message', (e) => e.message).contains(key);
  }

  // Duplicate field in chunk 0 and chunk 1 (beyond JS 32-bit sign boundary)
  for (final dup in [0, 29, 30, 31, 34]) {
    final key = 'f${dup.toString().padLeft(2, '0')}';
    check(
          () => const WideModel35Codable().decode(
            _PairListDecoder(_buildIndexedEntries(35, dupIndex: dup)),
          ),
        )
        .throws<CodableException>()
        .has('message', (e) => e.message)
        .contains('Duplicate field "$key"');
    if (!_isJs) {
      check(
            () => JsonCodableDecoder.decodeBytes(
              _utf8(_buildIndexedJson(35, dupIndex: dup)),
              const WideModel35Codable(),
            ),
          )
          .throws<CodableException>()
          .has('message', (e) => e.message)
          .contains('Duplicate field "$key"');
    }
  }
}

void _verifyHugeModel63() {
  final json = _buildIndexedJson(63);
  final decoded = JsonCodableDecoder.decodeBytes(
    _utf8(json),
    const HugeModel63Codable(),
  );
  check(decoded.f00).equals(0);
  check(decoded.f29).equals(29);
  check(decoded.f30).equals(30);
  check(decoded.f59).equals(59);
  check(decoded.f60).equals(60);
  check(decoded.f62).equals(62);

  final reencoded = utf8.decode(
    JsonCodableEncoder.toBytes(decoded, const HugeModel63Codable()),
  );
  check(reencoded).equals(json);

  // Missing fields spanning chunks 0, 1, and 2 simultaneously
  check(
        () => JsonCodableDecoder.decodeBytes(
          _utf8(_buildIndexedJson(63, omit: {2, 31, 62})),
          const HugeModel63Codable(),
        ),
      )
      .throws<CodableException>()
      .has('message', (e) => e.message)
      .which(
        .it()
          ..contains('f02')
          ..contains('f31')
          ..contains('f62'),
      );

  // Duplicate field in chunk 2
  check(
        () => const HugeModel63Codable().decode(
          _PairListDecoder(_buildIndexedEntries(63, dupIndex: 62)),
        ),
      )
      .throws<CodableException>()
      .has('message', (e) => e.message)
      .contains('Duplicate field "f62"');
  if (!_isJs) {
    check(
          () => JsonCodableDecoder.decodeBytes(
            _utf8(_buildIndexedJson(63, dupIndex: 62)),
            const HugeModel63Codable(),
          ),
        )
        .throws<CodableException>()
        .has('message', (e) => e.message)
        .contains('Duplicate field "f62"');
  }
}

void _verifyNoGoldenMask() {
  const model = NoGoldenMaskModel(id: 'u1', name: 'Ada', tag: 'vip');
  final bytes = JsonCodableEncoder.toBytes(
    model,
    const NoGoldenMaskModelCodable(),
  );
  final decoded = JsonCodableDecoder.decodeBytes(
    bytes,
    const NoGoldenMaskModelCodable(),
  );
  check(decoded.id).equals('u1');
  check(decoded.name).equals('Ada');
  check(decoded.tag).equals('vip');

  check(
        () => JsonCodableDecoder.decodeBytes(
          _utf8('{"id":"u1"}'),
          const NoGoldenMaskModelCodable(),
        ),
      )
      .throws<CodableException>()
      .has('message', (e) => e.message)
      .contains('name');

  check(
        () => const NoGoldenMaskModelCodable().decode(
          _PairListDecoder([('id', 'u1'), ('id', 'u2'), ('name', 'Ada')]),
        ),
      )
      .throws<CodableException>()
      .has('message', (e) => e.message)
      .contains('Duplicate field "id"');
  if (!_isJs) {
    check(
          () => JsonCodableDecoder.decodeBytes(
            _utf8('{"id":"u1","id":"u2","name":"Ada"}'),
            const NoGoldenMaskModelCodable(),
          ),
        )
        .throws<CodableException>()
        .has('message', (e) => e.message)
        .contains('Duplicate field "id"');
  }

  // Unbounded generic T with useGoldenMask: false
  final nullableCodec = NoGoldenMaskGenericCodable<String?>(
    Codable<String?>.fromFunctions(
      decode: (d) => d.singleValue().readNullableString(),
      encode: (v, e) => e.singleValue().encodeNullableString(v),
    ),
  );
  final omittedNullable = JsonCodableDecoder.decodeBytes(
    _utf8('{"id":7}'),
    nullableCodec,
  );
  check(omittedNullable.id).equals(7);
  check(omittedNullable.data).isNull;

  final nonNullCodec = NoGoldenMaskGenericCodable<String>(
    Codable<String>.fromFunctions(
      decode: (d) => d.singleValue().readString(),
      encode: (v, e) => e.singleValue().encodeString(v),
    ),
  );
  check(() => JsonCodableDecoder.decodeBytes(_utf8('{"id":7}'), nonNullCodec))
      .throws<CodableException>()
      .has('message', (e) => e.message)
      .contains('data');
}

void _registerConstantRevivalAndZeroArgTests() {
  group('Constant revival, tear-offs, and zero-arg subclasses/generics', () {
    test('top-level const Codable.fromFunctions codecs roundtrip', () {
      final decoded = JsonCodableDecoder.decodeBytes(
        _utf8('{"localVal":5,"altVal":20}'),
        const FromFunctionsCodecModelCodable(),
      );
      check(decoded.localVal).equals(6);
      check(decoded.altVal).equals(30);

      final json = utf8.decode(
        JsonCodableEncoder.toBytes(
          decoded,
          const FromFunctionsCodecModelCodable(),
        ),
      );
      check(json).equals('{"localVal":5,"altVal":20}');
    });

    test('prefixed function tear-offs and value-matched static const args roundtrip', () {
      final decoded = JsonCodableDecoder.decodeBytes(
        _utf8('{"doubled":7,"tripled":4}'),
        const TearOffAndStaticConstCodecModelCodable(),
      );
      check(decoded.doubled).equals(14);
      check(decoded.tripled).equals(12);

      // Negative values clamped by alt.AltRange.zero (min: 0)
      final clamped = JsonCodableDecoder.decodeBytes(
        _utf8('{"doubled":-5,"tripled":-2}'),
        const TearOffAndStaticConstCodecModelCodable(),
      );
      check(clamped.doubled).equals(0);
      check(clamped.tripled).equals(0);
    });

    test('Type-literal codec, zero-arg mixin subclass, and EmptyGeneric<T> roundtrip', () {
      final typeLit = JsonCodableDecoder.decodeBytes(
        _utf8('{"zip":90210}'),
        const ValidTypeLiteralCodecModelCodable(),
      );
      check(typeLit.zip).equals('90210');

      final sub = JsonCodableDecoder.decodeBytes(
        _utf8('{}'),
        const ZeroArgSubclassWithMixinCodable(),
      );
      check(sub.tag).equals('base');
      check(sub.createdAtMs).equals(12345);
      check(sub.cacheLength).equals(0);

      final emptyGenCodec = EmptyGenericCodable<String>(
        Codable<String>.fromFunctions(
          decode: (d) => d.singleValue().readString(),
          encode: (v, e) => e.singleValue().encodeString(v),
        ),
      );
      final emptyGen = JsonCodableDecoder.decodeBytes(
        _utf8('{}'),
        emptyGenCodec,
      );
      check(emptyGen).isA<EmptyGeneric<String>>();
      check(utf8.decode(JsonCodableEncoder.toBytes(emptyGen, emptyGenCodec)))
          .equals('{}');
    });
  });
}
