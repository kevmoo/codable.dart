// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

// ignore_for_file: lines_longer_than_80_chars

import 'dart:convert';
import 'dart:typed_data';

import 'package:checks/checks.dart';
import 'package:codable/codable_driver.dart';
import 'package:codable/codable_json.dart';
import 'package:codable/codable_object.dart';
import 'package:test/test.dart';

import 'fixtures/test_models.dart';

void main() {
  group('Generated Code Roundtrip & Runtime Validation Suite', () {
    group('Point (Positional Primary Constructor)', () {
      test('deserializes valid payload', () {
        final bytes = Uint8List.fromList(
          utf8.encode('{"x": 10.5, "y": -20.25}'),
        );
        final decoder = JsonCodableDecoder.fromBytes(bytes);
        final point = const PointCodable().decode(decoder);

        check(point.x).equals(10.5);
        check(point.y).equals(-20.25);
      });

      test('serializes to JSON writer', () {
        const point = Point(1.25, 3.75);
        final bytes = JsonCodableEncoder.encodeBytes(
          point,
          const PointCodable(),
        );
        final jsonStr = utf8.decode(bytes);

        check(jsonStr).equals('{"x":1.25,"y":3.75}');
      });

      test('skips unknown fields cleanly', () {
        final bytes = Uint8List.fromList(
          utf8.encode(
            '{"z": 99.9, "x": 1.0, "meta": {"foo": "bar"}, "y": 2.0}',
          ),
        );
        final decoder = JsonCodableDecoder.fromBytes(bytes);
        final point = const PointCodable().decode(decoder);

        check(point.x).equals(1.0);
        check(point.y).equals(2.0);
      });

      test('throws CodableException when required field is missing', () {
        final bytes = Uint8List.fromList(utf8.encode('{"x": 1.0}'));
        final decoder = JsonCodableDecoder.fromBytes(bytes);

        check(() => const PointCodable().decode(decoder))
            .throws<CodableException>()
            .which(
              .it()
                ..has('kind', (e) => e.kind).equals(CodableErrorKind.missingKey)
                ..has(
                  'message',
                  (e) => e.message,
                ).contains('Missing required fields for Point: y'),
            );
      });

      test(
        'throws CodableException when multiple required fields are missing',
        () {
          final bytes = Uint8List.fromList(utf8.encode('{}'));
          final decoder = JsonCodableDecoder.fromBytes(bytes);

          check(
            () => const PointCodable().decode(decoder),
          ).throws<CodableException>().which(
            .it()
              ..has('kind', (e) => e.kind).equals(CodableErrorKind.missingKey)
              ..has(
                'message',
                (e) => e.message,
              ).contains('Missing required fields for Point: x, y'),
          );
        },
      );

      test('throws CodableException on duplicate key', () {
        final bytes = Uint8List.fromList(
          utf8.encode('{"x": 1.0, "x": 2.0, "y": 3.0}'),
        );
        final decoder = JsonCodableDecoder.fromBytes(bytes);

        check(
          () => const PointCodable().decode(decoder),
        ).throws<CodableException>().which(
          .it()
            ..has('kind', (e) => e.kind).equals(CodableErrorKind.duplicateKey)
            ..has('message', (e) => e.message).contains('Duplicate field "x"'),
        );
      });

      test('deserializes list of points via PointCodable().decodeList', () {
        final bytes = Uint8List.fromList(
          utf8.encode('[{"x": 1.0, "y": 2.0}, {"x": 3.5, "y": 4.5}]'),
        );
        final decoder = JsonCodableDecoder.fromBytes(bytes);
        final points = const PointCodable().decodeList(decoder);

        check(points.length).equals(2);
        check(points[0].x).equals(1.0);
        check(points[0].y).equals(2.0);
        check(points[1].x).equals(3.5);
        check(points[1].y).equals(4.5);
      });
    });

    group('UserAccount (Enums, Aliases, Float64List, Renaming, Ignored Fields)', () {
      test('deserializes primary wire format', () {
        final bytes = Uint8List.fromList(
          utf8.encode(
            '{"id": "usr_1", "email_address": "alice@example.com", "role": "admin"}',
          ),
        );
        final decoder = JsonCodableDecoder.fromBytes(bytes);
        final user = const UserAccountCodable().decode(decoder);

        check(user.id).equals('usr_1');
        check(user.emailAddress).equals('alice@example.com');
        check(user.role).equals(UserRole.admin);
        check(user.tags).length.equals(0);
        check(user.location).isNull;
        check(user.internalId).equals('');
      });

      test('resolves key aliases "email" and "contact_email"', () {
        final bytes1 = Uint8List.fromList(
          utf8.encode(
            '{"id": "usr_2", "email": "bob@example.com", "role": "member"}',
          ),
        );
        final user1 = const UserAccountCodable().decode(
          JsonCodableDecoder.fromBytes(bytes1),
        );
        check(user1.emailAddress).equals('bob@example.com');
        check(user1.role).equals(UserRole.member);

        final bytes2 = Uint8List.fromList(
          utf8.encode(
            '{"id": "usr_3", "contact_email": "carol@example.com", "role": "guest"}',
          ),
        );
        final user2 = const UserAccountCodable().decode(
          JsonCodableDecoder.fromBytes(bytes2),
        );
        check(user2.emailAddress).equals('carol@example.com');
        check(user2.role).equals(UserRole.guest);
      });

      test('decodes Float64List coordinate field', () {
        final bytes = Uint8List.fromList(
          utf8.encode(
            '{"id": "usr_4", "email_address": "d@e.com", "role": "admin", "location": [37.7749, -122.4194]}',
          ),
        );
        final user = const UserAccountCodable().decode(
          JsonCodableDecoder.fromBytes(bytes),
        );

        check(user.location).isNotNull();
        check(user.location![0]).equals(37.7749);
        check(user.location![1]).equals(-122.4194);
      });

      test('ignores field marked with @CodableKey(ignore: true)', () {
        final bytes = Uint8List.fromList(
          utf8.encode(
            '{"id": "usr_5", "email_address": "e@e.com", "role": "admin", "internalId": "hacked"}',
          ),
        );
        final user = const UserAccountCodable().decode(
          JsonCodableDecoder.fromBytes(bytes),
        );

        // internalId should retain default value ''
        check(user.internalId).equals('');
      });

      test('throws CodableException on unknown enum value', () {
        final bytes = Uint8List.fromList(
          utf8.encode(
            '{"id": "usr_6", "email_address": "f@e.com", "role": "superadmin"}',
          ),
        );
        check(
          () => const UserAccountCodable().decode(
            JsonCodableDecoder.fromBytes(bytes),
          ),
        ).throws<CodableException>().which(
          .it()
            ..has('kind', (e) => e.kind).equals(CodableErrorKind.invalidValue)
            ..has(
              'message',
              (e) => e.message,
            ).contains('Unknown UserRole value'),
        );
      });

      test('roundtrips complete UserAccount with tags and location', () {
        final loc = Float64List(2);
        loc[0] = 45.0;
        loc[1] = 90.0;
        final user = UserAccount(
          id: 'usr_7',
          emailAddress: 'g@e.com',
          role: UserRole.member,
          tags: ['developer', 'dart'],
          location: loc,
        );

        final bytes = JsonCodableEncoder.encodeBytes(
          user,
          const UserAccountCodable(),
        );
        final roundtripped = const UserAccountCodable().decode(
          JsonCodableDecoder.fromBytes(bytes),
        );

        check(roundtripped.id).equals('usr_7');
        check(roundtripped.emailAddress).equals('g@e.com');
        check(roundtripped.role).equals(UserRole.member);
        check(roundtripped.tags.length).equals(2);
        check(roundtripped.tags[0]).equals('developer');
        check(roundtripped.tags[1]).equals('dart');
        check(roundtripped.location).isNotNull();
        check(roundtripped.location![0]).equals(45.0);
        check(roundtripped.location![1]).equals(90.0);
      });
    });

    group('UserProfileCustom (Custom Decoders)', () {
      test('decodes numeric and string zip code representations', () {
        final bytes1 = Uint8List.fromList(
          utf8.encode('{"id": "u1", "zip": 90210}'),
        );
        final profile1 = const UserProfileCustomCodable().decode(
          JsonCodableDecoder.fromBytes(bytes1),
        );
        check(profile1.id).equals('u1');
        check(profile1.zip).equals('90210');

        final bytes2 = Uint8List.fromList(
          utf8.encode('{"id": "u2", "zip": "94107"}'),
        );
        final profile2 = const UserProfileCustomCodable().decode(
          JsonCodableDecoder.fromBytes(bytes2),
        );
        check(profile2.id).equals('u2');
        check(profile2.zip).equals('94107');
      });

      test('roundtrips UserProfileCustom through encoder and decoder', () {
        const profile = UserProfileCustom(id: 'u3', zip: '10001');
        final bytes = JsonCodableEncoder.encodeBytes(
          profile,
          const UserProfileCustomCodable(),
        );
        final roundtripped = const UserProfileCustomCodable().decode(
          JsonCodableDecoder.fromBytes(bytes),
        );

        check(roundtripped.id).equals('u3');
        check(roundtripped.zip).equals('10001');
      });
    });

    group('Team (Enum Collections & Nullable Element Collections)', () {
      test('roundtrips enum lists, nullable sets, and nullable maps', () {
        const team = Team(
          name: 'Core Infra',
          roles: [UserRole.admin, UserRole.guest],
          nullableTags: {'backend', null, 'distributed'},
          scores: {'latency': 10, 'errors': null, 'qps': 50000},
        );

        final bytes = JsonCodableEncoder.encodeBytes(team, const TeamCodable());
        final roundtripped = const TeamCodable().decode(
          JsonCodableDecoder.fromBytes(bytes),
        );

        check(roundtripped.name).equals('Core Infra');
        check(roundtripped.roles.length).equals(2);
        check(roundtripped.roles[0]).equals(UserRole.admin);
        check(roundtripped.roles[1]).equals(UserRole.guest);

        check(roundtripped.nullableTags.contains('backend')).isTrue;
        check(roundtripped.nullableTags.contains(null)).isTrue;
        check(roundtripped.nullableTags.contains('distributed')).isTrue;

        check(roundtripped.scores['latency']).equals(10);
        check(roundtripped.scores.containsKey('errors')).isTrue;
        check(roundtripped.scores['errors']).isNull;
        check(roundtripped.scores['qps']).equals(50000);
      });
    });

    group('Enterprise (Nested Models & Collections Roundtrip)', () {
      test('roundtrips complex nested structure', () {
        const enterprise = Enterprise(
          name: 'Google LLC',
          headquarter: Address(
            city: 'Mountain View',
            street: '1600 Amphitheatre Pkwy',
          ),
          branches: [
            Address(city: 'New York', street: '111 8th Ave'),
            Address(city: 'Seattle', street: '601 N 34th St'),
          ],
          categories: {'technology', 'search', 'cloud'},
          headcountByDept: {'engineering': 50000, 'sales': 20000},
        );

        final bytes = JsonCodableEncoder.encodeBytes(
          enterprise,
          const EnterpriseCodable(),
        );
        final roundtripped = const EnterpriseCodable().decode(
          JsonCodableDecoder.fromBytes(bytes),
        );

        check(roundtripped.name).equals('Google LLC');
        check(roundtripped.headquarter.city).equals('Mountain View');
        check(roundtripped.headquarter.street).equals('1600 Amphitheatre Pkwy');
        check(roundtripped.branches.length).equals(2);
        check(roundtripped.branches[0].city).equals('New York');
        check(roundtripped.branches[1].city).equals('Seattle');
        check(roundtripped.categories.contains('technology')).isTrue;
        check(roundtripped.categories.contains('search')).isTrue;
        check(roundtripped.categories.contains('cloud')).isTrue;
        check(roundtripped.headcountByDept['engineering']).equals(50000);
        check(roundtripped.headcountByDept['sales']).equals(20000);
      });
    });

    group('Universal Decoder Contract Execution', () {
      test('Point deserializes via Decoder.decode', () {
        final bytes = Uint8List.fromList(utf8.encode('{"x": 42.0, "y": 84.0}'));
        final decoder = JsonCodableDecoder.fromBytes(bytes);
        final point = const PointCodable().decode(decoder);

        check(point.x).equals(42.0);
        check(point.y).equals(84.0);
      });

      test('UserAccount deserializes via Decoder.decode', () {
        final bytes = Uint8List.fromList(
          utf8.encode(
            '{"id": "usr_99", "email": "user@example.com", "role": "admin"}',
          ),
        );
        final decoder = JsonCodableDecoder.fromBytes(bytes);
        final user = const UserAccountCodable().decode(decoder);

        check(user.id).equals('usr_99');
        check(user.emailAddress).equals('user@example.com');
        check(user.role).equals(UserRole.admin);
      });

      test('Enterprise nested structure deserializes via Decoder.decode', () {
        final bytes = Uint8List.fromList(
          utf8.encode(
            '{"name": "Corp", "headquarter": {"city": "Zurich", "street": "Brandschenkestrasse"}, "branches": [{"city": "London", "street": "Belgrave"}], "categories": ["tech"]}',
          ),
        );
        final decoder = JsonCodableDecoder.fromBytes(bytes);
        final enterprise = const EnterpriseCodable().decode(decoder);

        check(enterprise.name).equals('Corp');
        check(enterprise.headquarter.city).equals('Zurich');
        check(enterprise.branches.length).equals(1);
        check(enterprise.branches[0].city).equals('London');
        check(enterprise.categories.contains('tech')).isTrue;
      });

      test(
        'UserProfileCustom with CustomDecoder deserializes via Decoder.decode',
        () {
          final bytes = Uint8List.fromList(
            utf8.encode('{"id": "p1", "zip": "90210"}'),
          );
          final decoder = JsonCodableDecoder.fromBytes(bytes);
          final profile = const UserProfileCustomCodable().decode(decoder);

          check(profile.id).equals('p1');
          check(profile.zip).equals('90210');
        },
      );

      test('UserAccount with null location and alias email deserializes via Decoder.decode', () {
        final bytes = Uint8List.fromList(
          utf8.encode(
            '{"id": "usr_100", "contact_email": "alias@example.com", "role": "member", "location": null}',
          ),
        );
        final decoder = JsonCodableDecoder.fromBytes(bytes);
        final user = const UserAccountCodable().decode(decoder);

        check(user.id).equals('usr_100');
        check(user.emailAddress).equals('alias@example.com');
        check(user.role).equals(UserRole.member);
        check(user.location).isNull;
        check(user.tags).isEmpty;
      });

      test(
        'Team with nullable collections deserializes via Decoder.decode',
        () {
          final bytes = Uint8List.fromList(
            utf8.encode(
              '{"name": "Core", "roles": ["admin"], "nullableTags": ["v1", null], "scores": {"a": 10, "b": null}}',
            ),
          );
          final decoder = JsonCodableDecoder.fromBytes(bytes);
          final team = const TeamCodable().decode(decoder);

          check(team.name).equals('Core');
          check(team.roles.length).equals(1);
          check(team.roles.first).equals(UserRole.admin);
          check(team.nullableTags.contains(null)).isTrue;
          check(team.nullableTags.contains('v1')).isTrue;
          check(team.scores['a']).equals(10);
          check(team.scores['b']).isNull;
        },
      );

      test('PrimitiveCollectionsModel roundtrips specialized primitive and nested lists', () {
        final floats = Float64List.fromList([1.1, 2.2, 3.3]);
        final matrix = [
          [10.0, 20.0],
          [30.0, 40.0],
        ];
        final nestedFloats = [
          Float64List.fromList([100.0, 200.0]),
          Float64List.fromList([300.0, 400.0]),
        ];
        final model = PrimitiveCollectionsModel(
          ints: [1, 2, 3],
          doubles: [4.5, 6.7],
          strings: ['alpha', 'beta'],
          bools: [true, false, true],
          float64s: floats,
          matrix: matrix,
          nestedFloats: nestedFloats,
        );

        final bytes = JsonCodableEncoder.encodeBytes(
          model,
          const PrimitiveCollectionsModelCodable(),
        );
        final decoded = const PrimitiveCollectionsModelCodable().decode(
          JsonCodableDecoder.fromBytes(bytes),
        );

        check(decoded.ints).deepEquals([1, 2, 3]);
        check(decoded.doubles).deepEquals([4.5, 6.7]);
        check(decoded.strings).deepEquals(['alpha', 'beta']);
        check(decoded.bools).deepEquals([true, false, true]);
        check(decoded.float64s.length).equals(3);
        check(decoded.float64s[0]).equals(1.1);
        check(decoded.float64s[1]).equals(2.2);
        check(decoded.float64s[2]).equals(3.3);
        check(decoded.matrix.length).equals(2);
        check(decoded.matrix[0]).deepEquals([10.0, 20.0]);
        check(decoded.matrix[1]).deepEquals([30.0, 40.0]);
        check(decoded.nestedFloats.length).equals(2);
        check(decoded.nestedFloats[0][0]).equals(100.0);
        check(decoded.nestedFloats[1][1]).equals(400.0);
      });

      test('NumericMeasurement preserves int vs double across fields and collections', () {
        final model = NumericMeasurement(
          score: 42,
          optionalScore: 3.5,
          samples: const [1, 2.5, 3],
          nullableSamples: const [10, null, -4.25],
          distinctValues: {7, 8.5},
          metrics: const {'count': 99, 'rate': 0.125},
          nullableMetrics: const {'ok': 1, 'skip': null, 'latency': 12.75},
        );

        final bytes = JsonCodableEncoder.encodeBytes(
          model,
          const NumericMeasurementCodable(),
        );
        final jsonStr = utf8.decode(bytes);
        check(jsonStr).contains('"score":42');
        check(jsonStr).contains('"samples":[1,2.5,3]');

        final decoded = const NumericMeasurementCodable().decode(
          JsonCodableDecoder.fromBytes(bytes),
        );
        check(decoded.score).isA<int>().equals(42);
        check(decoded.optionalScore).isA<double>().equals(3.5);
        check(decoded.samples[0]).isA<int>().equals(1);
        check(decoded.samples[1]).isA<double>().equals(2.5);
        check(decoded.samples[2]).isA<int>().equals(3);
        check(decoded.nullableSamples[0]).isA<int>().equals(10);
        check(decoded.nullableSamples[1]).isNull;
        check(decoded.nullableSamples[2]).isA<double>().equals(-4.25);
        check(decoded.distinctValues.first).isA<int>().equals(7);
        check(decoded.metrics['count']).isA<int>().equals(99);
        check(decoded.metrics['rate']).isA<double>().equals(0.125);
        check(decoded.nullableMetrics['ok']).isA<int>().equals(1);
        check(decoded.nullableMetrics['skip']).isNull;
        check(decoded.nullableMetrics['latency']).isA<double>().equals(12.75);
      });

      test('CodableKeyVariantsModel executes codable, decode-only, encode-only, and paired codecs', () {
        final inputBytes = Uint8List.fromList(
          utf8.encode(
            '{"zip": 90210, "decodeOnlyZip": 10001, "upperCode": "abc", "createdAt": "2026-08-17T12:00:00.000Z"}',
          ),
        );
        final decoded = const CodableKeyVariantsModelCodable().decode(
          JsonCodableDecoder.fromBytes(inputBytes),
        );
        check(decoded.zip).equals('90210');
        check(decoded.decodeOnlyZip).equals('10001');
        check(decoded.upperCode).equals('abc');
        check(decoded.createdAt).equals(DateTime.utc(2026, 8, 17, 12));

        final outBytes = JsonCodableEncoder.encodeBytes(
          decoded,
          const CodableKeyVariantsModelCodable(),
        );
        final outStr = utf8.decode(outBytes);
        check(outStr).contains('"upperCode":"ABC"');
        check(outStr).contains(
          '"createdAt":${DateTime.utc(2026, 8, 17, 12).millisecondsSinceEpoch}',
        );

        final roundtripped = const CodableKeyVariantsModelCodable().decode(
          JsonCodableDecoder.fromBytes(outBytes),
        );
        check(roundtripped.zip).equals('90210');
        check(roundtripped.decodeOnlyZip).equals('10001');
        check(roundtripped.upperCode).equals('ABC');
        check(roundtripped.createdAt).equals(DateTime.utc(2026, 8, 17, 12));
      });

      test('BinaryPayloadModel roundtrips Uint8List via Base64 and decodes [int] fallback', () {
        final model = BinaryPayloadModel(
          payload: Uint8List.fromList([0, 1, 2, 254, 255]),
          signature: Uint8List.fromList([10, 20, 30]),
          chunks: [
            Uint8List.fromList([7, 8]),
            Uint8List.fromList([]),
          ],
          nullableChunks: [
            Uint8List.fromList([99]),
            null,
          ],
          namedBlobs: {
            'header': Uint8List.fromList([0xCA, 0xFE]),
          },
        );

        final encodedBytes = JsonCodableEncoder.encodeBytes(
          model,
          const BinaryPayloadModelCodable(),
        );
        final encodedJson = utf8.decode(encodedBytes);
        check(encodedJson)
            .contains('"payload":"${base64Encode([0, 1, 2, 254, 255])}"');

        final decoded = const BinaryPayloadModelCodable().decode(
          JsonCodableDecoder.fromBytes(encodedBytes),
        );
        check(decoded.payload).deepEquals([0, 1, 2, 254, 255]);
        check(decoded.signature).isNotNull().deepEquals([10, 20, 30]);
        check(decoded.chunks.length).equals(2);
        check(decoded.chunks[0]).deepEquals([7, 8]);
        check(decoded.chunks[1]).isEmpty;
        check(decoded.nullableChunks.length).equals(2);
        check(decoded.nullableChunks[0]).isNotNull().deepEquals([99]);
        check(decoded.nullableChunks[1]).isNull;
        check(decoded.namedBlobs['header'])
            .isNotNull()
            .deepEquals([0xCA, 0xFE]);

        final listFallbackBytes = Uint8List.fromList(
          utf8.encode('{"payload": [0, 128, 255]}'),
        );
        final fromList = const BinaryPayloadModelCodable().decode(
          JsonCodableDecoder.fromBytes(listFallbackBytes),
        );
        check(fromList.payload).deepEquals([0, 128, 255]);
        check(fromList.signature).isNull;
      });

      test('TypedKeyMapModel roundtrips Map<int, String> and Map<UserRole, int> and validates enum keys', () {
        const model = TypedKeyMapModel(
          statusMessages: {200: 'ok', 404: 'not found'},
          roleCounts: {UserRole.admin: 2, UserRole.guest: 15},
          flagWeights: {true: 1.5, false: 0.25},
          buckets: {
            'low': [1, 2],
            'high': [10, 20, 30],
          },
        );

        final encodedBytes = JsonCodableEncoder.encodeBytes(
          model,
          const TypedKeyMapModelCodable(),
        );
        final decoded = const TypedKeyMapModelCodable().decode(
          JsonCodableDecoder.fromBytes(encodedBytes),
        );

        check(decoded.statusMessages).deepEquals({200: 'ok', 404: 'not found'});
        check(decoded.roleCounts)
            .deepEquals({UserRole.admin: 2, UserRole.guest: 15});
        check(decoded.flagWeights).deepEquals({true: 1.5, false: 0.25});
        check(decoded.buckets['low']).isNotNull().deepEquals([1, 2]);
        check(decoded.buckets['high']).isNotNull().deepEquals([10, 20, 30]);

        final defaultsDecoded = const TypedKeyMapModelCodable().decode(
          JsonCodableDecoder.fromBytes(Uint8List.fromList(utf8.encode('{}'))),
        );
        check(defaultsDecoded.statusMessages).isEmpty;
        check(defaultsDecoded.roleCounts).isEmpty;

        final invalidEnumKey = Uint8List.fromList(
          utf8.encode('{"roleCounts": {"superadmin": 1}}'),
        );
        check(
              () => const TypedKeyMapModelCodable().decode(
                JsonCodableDecoder.fromBytes(invalidEnumKey),
              ),
            )
            .throws<CodableException>()
            .has('message', (e) => e.message)
            .contains('Unknown UserRole value');
      });

      test('passes exact compile-time and pre-counted length hints to Encoder.keyed', () {
        int? captureKeyedLength<T>(T value, Encodable<T> codec) {
          int? captured;
          JsonCodableEncoder.encodeBytes<T>(
            value,
            Encodable<T>.fromFunction((val, inner) {
              codec.encode(
                val,
                _KeyedLengthSpyEncoder(inner, (len) => captured = len),
              );
            }),
          );
          return captured;
        }

        check(captureKeyedLength(const Point(1, 2), const PointCodable()))
            .equals(2);
        check(
          captureKeyedLength(
            const TypedKeyMapModel(),
            const TypedKeyMapModelCodable(),
          ),
        ).equals(4);
        check(
          captureKeyedLength(const EmptyRecord(), const EmptyRecordCodable()),
        ).equals(0);
        check(
          captureKeyedLength(
            const UserAccount(
              id: 'u1',
              emailAddress: 'a@b.c',
              role: UserRole.admin,
            ),
            const UserAccountCodable(),
          ),
        ).equals(4);
        check(
          captureKeyedLength(
            UserAccount(
              id: 'u1',
              emailAddress: 'a@b.c',
              role: UserRole.admin,
              location: Float64List.fromList([37.7, -122.4]),
            ),
            const UserAccountCodable(),
          ),
        ).equals(5);
      });

      test('evaluates nullable getter fields exactly once per encode', () {
        for (final (model, expectedLengths) in [
          (const NullableGetterTelemetry(id: 't0'), <int>[1]),
          (
            const NullableGetterTelemetry(
              id: 't1',
              tag: 'canary',
              location: Address(city: 'Seattle', street: 'Pine St'),
            ),
            <int>[3, 2],
          ),
          (
            const NullableGetterTelemetry(
              id: 't2',
              tag: 'prod',
              score: 99,
              location: Address(city: 'MTV', street: 'Shoreline'),
            ),
            <int>[4, 2],
          ),
        ]) {
          final reads = <String>[];
          final traced = NullableGetterTelemetry(
            id: model.id,
            tag: model.tag,
            score: model.score,
            location: model.location,
            onRead: reads.add,
          );
          final spy = _StrictKnownLengthSpyEncoder();
          const NullableGetterTelemetryCodable().encode(traced, spy);

          check(reads).deepEquals(['tag', 'score', 'location']);
          spy.verifyAllCountsMatch();
          check(
            spy.containers
                .where((c) => c.kind == 'keyed')
                .map((c) => c.declaredLength)
                .toList(),
          ).deepEquals(expectedLengths);
        }
      });

      test('strict single-pass spy Encoder succeeds with 0 null lengths across all model shapes', () {
        void verifyStrictEncode<T>(T value, Encodable<T> codec) {
          final spy = _StrictKnownLengthSpyEncoder();
          codec.encode(value, spy);
          check(spy.containers).isNotEmpty;
          spy.verifyAllCountsMatch();
        }

        // Empty & all-non-nullable models
        verifyStrictEncode(const EmptyRecord(), const EmptyRecordCodable());
        verifyStrictEncode(const Point(3.5, -7.25), const PointCodable());

        // All-null, partial-null, and all-present nullable models (with List, Set, Map)
        verifyStrictEncode(
          const AllNullableModel(),
          const AllNullableModelCodable(),
        );
        verifyStrictEncode(
          const AllNullableModel(b: 'partial', roles: {UserRole.admin}),
          const AllNullableModelCodable(),
        );
        verifyStrictEncode(
          const AllNullableModel(
            a: 42,
            b: 'full',
            items: [1, 2, 3],
            roles: {UserRole.admin, UserRole.guest},
            labels: {'x': 1, 'y': 2},
            codes: {200: 'ok', 404: 'missing'},
          ),
          const AllNullableModelCodable(),
        );

        // Nested models, Lists, Sets, Maps, Bytes, and Numeric collections
        verifyStrictEncode(
          const Enterprise(
            name: 'Acme',
            headquarter: Address(city: 'Austin', street: 'Congress Ave'),
            branches: [Address(city: 'Boston', street: 'Beacon St')],
            categories: {'cloud', 'ai'},
            headcountByDept: {'eng': 120},
          ),
          const EnterpriseCodable(),
        );
        verifyStrictEncode(
          const Team(
            name: 'Platform',
            roles: [UserRole.admin, UserRole.member],
            nullableTags: {'a', null, 'b'},
            scores: {'p50': 12, 'p99': null},
          ),
          const TeamCodable(),
        );
        verifyStrictEncode(
          PrimitiveCollectionsModel(
            ints: [1, 2],
            doubles: [3.5],
            strings: ['s'],
            bools: [true, false],
            float64s: Float64List.fromList([1.0, 2.0]),
            matrix: [
              [1.0, 2.0],
              [3.0],
            ],
            nestedFloats: [
              Float64List.fromList([9.0]),
            ],
          ),
          const PrimitiveCollectionsModelCodable(),
        );
        verifyStrictEncode(
          NumericMeasurement(
            score: 10,
            optionalScore: 2.5,
            samples: const [1, 2.5],
            nullableSamples: const [null, 4],
            distinctValues: {1, 2.5},
            metrics: const {'a': 1},
            nullableMetrics: const {'b': null, 'c': 3.5},
          ),
          const NumericMeasurementCodable(),
        );
        verifyStrictEncode(
          BinaryPayloadModel(
            payload: Uint8List.fromList([1, 2]),
            signature: Uint8List.fromList([9]),
            chunks: [
              Uint8List.fromList([3]),
            ],
            nullableChunks: [
              null,
              Uint8List.fromList([4, 5]),
            ],
            namedBlobs: {
              'k': Uint8List.fromList([6]),
            },
          ),
          const BinaryPayloadModelCodable(),
        );
        verifyStrictEncode(
          const TypedKeyMapModel(
            statusMessages: {200: 'ok'},
            roleCounts: {UserRole.admin: 3},
            flagWeights: {true: 1.0},
            buckets: {
              'lat': [5, 10],
            },
          ),
          const TypedKeyMapModelCodable(),
        );
        verifyStrictEncode(
          const CompositeKeyMapModel(
            labelsByPoint: {Point(0, 0): 'origin', Point(1, 2): 'target'},
          ),
          const CompositeKeyMapModelCodable(),
        );
        verifyStrictEncode(
          const StringKeyedNestedMapModel(
            rolesByUser: {'u': UserRole.guest},
            officesByCode: {
              'hq': Address(city: 'NYC', street: '8th Ave'),
              'none': null,
            },
            nestedCounts: {
              'r': {'c': 1},
            },
          ),
          const StringKeyedNestedMapModelCodable(),
        );

        // Top-level EncodableListExtension on both List and Set
        final listSpy = _StrictKnownLengthSpyEncoder();
        const PointCodable().encodeList(const [
          Point(1, 2),
          Point(3, 4),
        ], listSpy);
        listSpy.verifyAllCountsMatch();

        final setSpy = _StrictKnownLengthSpyEncoder();
        const PointCodable().encodeList({const Point(5, 6)}, setSpy);
        setSpy.verifyAllCountsMatch();

        // Guardrail proof: spy actually rejects null container lengths
        check(() => _StrictKnownLengthSpyEncoder().keyed())
            .throws<StateError>();
        check(() => _StrictKnownLengthSpyEncoder().unkeyed())
            .throws<StateError>();
        check(() => _StrictKnownLengthSpyEncoder().map()).throws<StateError>();
      });

      test('StringKeyedNestedMapModel roundtrips enum, nullable @GenerateCodable, and nested String maps via keyed() only', () {
        const model = StringKeyedNestedMapModel(
          rolesByUser: {'alice': UserRole.admin, 'bob': UserRole.member},
          officesByCode: {
            'mtv': Address(city: 'Mountain View', street: '1600 Amphitheatre'),
            'tbd': null,
          },
          nestedCounts: {
            'us': {'ca': 10, 'ny': 5},
            'eu': {},
          },
        );

        final encodeEvents = <String>[];
        final encodedBytes =
            JsonCodableEncoder.encodeBytes<StringKeyedNestedMapModel>(
              model,
              Encodable.fromFunction((val, inner) {
                const StringKeyedNestedMapModelCodable().encode(
                  val,
                  _RoutingSpyEncoder(inner, encodeEvents),
                );
              }),
            );

        // Outer model keyed(3) + rolesByUser keyed(2) + officesByCode keyed(2)
        //   + Address keyed(2) + nestedCounts keyed(2) + us keyed(2) + eu keyed(0)
        check(encodeEvents).deepEquals([
          'keyed:3',
          'keyed:2',
          'keyed:2',
          'keyed:2',
          'keyed:2',
          'keyed:2',
          'keyed:0',
        ]);

        final decodeEvents = <String>[];
        final decoded = const StringKeyedNestedMapModelCodable().decode(
          _RoutingSpyDecoder(
            JsonCodableDecoder.fromBytes(encodedBytes),
            decodeEvents,
          ),
        );
        check(decodeEvents).not(.it()..contains('map'));
        check(decoded.rolesByUser)
            .deepEquals({'alice': UserRole.admin, 'bob': UserRole.member});
        check(decoded.officesByCode['mtv']?.city).equals('Mountain View');
        check(decoded.officesByCode.containsKey('tbd')).isTrue;
        check(decoded.officesByCode['tbd']).isNull;
        check(decoded.nestedCounts['us'])
            .isNotNull()
            .deepEquals({'ca': 10, 'ny': 5});
        check(decoded.nestedCounts['eu']).isNotNull().isEmpty;

        final badEnumBytes = Uint8List.fromList(
          utf8.encode('{"rolesByUser": {"alice": "root"}}'),
        );
        check(
              () => const StringKeyedNestedMapModelCodable().decode(
                JsonCodableDecoder.fromBytes(badEnumBytes),
              ),
            )
            .throws<CodableException>()
            .has('message', (e) => e.message)
            .contains('Unknown UserRole value');
      });

      test('routes Map<String, V> to keyed() and Map<int/Enum/bool/Composite, V> to map() at runtime', () {
        const model = TypedKeyMapModel(
          statusMessages: {200: 'ok', 404: 'missing'},
          roleCounts: {UserRole.admin: 1},
          flagWeights: {true: 1.0, false: 0.0},
          buckets: {
            'a': [1, 2],
            'b': [3],
            'c': [],
          },
        );

        final encodeEvents = <String>[];
        final encodedBytes = JsonCodableEncoder.encodeBytes<TypedKeyMapModel>(
          model,
          Encodable.fromFunction((val, inner) {
            const TypedKeyMapModelCodable().encode(
              val,
              _RoutingSpyEncoder(inner, encodeEvents),
            );
          }),
        );

        // Outer model keyed(4) + 3 non-String maps via map(length:) + buckets via keyed(3)
        check(encodeEvents)
            .deepEquals(['keyed:4', 'map:2', 'map:1', 'map:2', 'keyed:3']);

        final decodeEvents = <String>[];
        final decoded = const TypedKeyMapModelCodable().decode(
          _RoutingSpyDecoder(
            JsonCodableDecoder.fromBytes(encodedBytes),
            decodeEvents,
          ),
        );
        // Outer model keyed + 3 non-String maps via map + buckets via keyed
        check(decodeEvents).deepEquals(['keyed', 'map', 'map', 'map', 'keyed']);
        check(decoded.buckets['a']).isNotNull().deepEquals([1, 2]);

        // CompositeKeyMapModel routes Map<Point, String> to map(length: 1)
        final compositeEvents = <String>[];
        const composite = CompositeKeyMapModel(
          labelsByPoint: {Point(1.0, 2.0): 'origin'},
        );
        check(
          () => JsonCodableEncoder.encodeBytes<CompositeKeyMapModel>(
            composite,
            Encodable.fromFunction((val, inner) {
              const CompositeKeyMapModelCodable().encode(
                val,
                _RoutingSpyEncoder(inner, compositeEvents),
              );
            }),
          ),
        ).throws<CodableException>();
        check(compositeEvents).deepEquals(['keyed:1', 'map:1', 'keyed:2']);
      });

      test('roundtrips NestedModelGrid (2D/3D @GenerateCodable lists) and EmptyRecord in JSON', () {
        const grid = NestedModelGrid(
          rows: [
            [Point(1, 2), Point(3, 4)],
            [],
          ],
          nullableRows: [
            [Point(5, 6)],
            null,
          ],
          sparseRows: [
            [Point(7, 8), null],
          ],
          cube: [
            [
              [Point(9, 10)],
            ],
          ],
        );
        final gridJson = JsonCodableEncoder.encode(
          grid,
          const NestedModelGridCodable(),
        );
        final decodedGrid = const NestedModelGridCodable().decode(
          JsonCodableDecoder.fromString(gridJson),
        );
        check(decodedGrid.rows.length).equals(2);
        check(decodedGrid.rows[0].map((p) => (p.x, p.y)).toList())
            .deepEquals(const [(1.0, 2.0), (3.0, 4.0)]);
        check(decodedGrid.rows[1]).isEmpty;
        check(decodedGrid.nullableRows.length).equals(2);
        check(decodedGrid.nullableRows[0]!.single.x).equals(5.0);
        check(decodedGrid.nullableRows[0]!.single.y).equals(6.0);
        check(decodedGrid.nullableRows[1]).isNull;
        check(decodedGrid.sparseRows.single.length).equals(2);
        check(decodedGrid.sparseRows.single[0]!.x).equals(7.0);
        check(decodedGrid.sparseRows.single[0]!.y).equals(8.0);
        check(decodedGrid.sparseRows.single[1]).isNull;
        check(decodedGrid.cube.single.single.single.x).equals(9.0);
        check(decodedGrid.cube.single.single.single.y).equals(10.0);

        final emptyJson = JsonCodableEncoder.encode(
          const EmptyRecord(),
          const EmptyRecordCodable(),
        );
        check(emptyJson).equals('{}');
        check(
          const EmptyRecordCodable().decode(
            JsonCodableDecoder.fromString('{}'),
          ),
        ).isA<EmptyRecord>();
        check(
          const EmptyRecordCodable().decode(
            JsonCodableDecoder.fromString('{"ignored": [1, 2], "extra": "ok"}'),
          ),
        ).isA<EmptyRecord>();

        final matrix = NestedCollectionMatrix(
          tensor3d: [
            [
              Float64List.fromList([1.5, 2.5]),
            ],
          ],
          pointSets: const [
            {Point(1, 2)},
          ],
          intRowsSet: const {
            [10, 20],
          },
          mapGrid: const [
            [
              {'a': 1, 'b': 2},
            ],
          ],
          roleSets: const [
            {UserRole.admin, UserRole.guest},
          ],
        );
        final matrixJson = JsonCodableEncoder.encode(
          matrix,
          const NestedCollectionMatrixCodable(),
        );
        final decodedMatrix = const NestedCollectionMatrixCodable().decode(
          JsonCodableDecoder.fromString(matrixJson),
        );
        check(decodedMatrix.tensor3d.single.single)
            .deepEquals(const [1.5, 2.5]);
        check(decodedMatrix.pointSets.single.map((p) => (p.x, p.y)).toList())
            .deepEquals(const [(1.0, 2.0)]);
        check(decodedMatrix.intRowsSet.single).deepEquals(const [10, 20]);
        check(decodedMatrix.mapGrid.single.single)
            .deepEquals(const {'a': 1, 'b': 2});
        check(decodedMatrix.roleSets.single)
            .deepEquals(const {UserRole.admin, UserRole.guest});
      });

      test('DefaultValuesModel applies @CodableKey(defaultValue:) precedence and literals', () {
        final defaults = const DefaultValuesModelCodable().decode(
          JsonCodableDecoder.fromString('{}'),
        );
        check(defaults.label).equals('guest');
        check(defaults.escapedNote).equals("it's \$5\n");
        check(defaults.retryCount).equals(42);
        check(defaults.factor).equals(2.5);
        check(defaults.enabled).isTrue;
        check(defaults.role).equals(UserRole.guest);
        check(defaults.tags).deepEquals(const ['alpha', 'beta']);
        check(defaults.metadata).deepEquals(const {'env': 1});
        check(defaults.origin.x).equals(1.5);
        check(defaults.origin.y).equals(-2.5);
        check(defaults.nullableOverride).isNull;
        check(defaults.omittedDefaultKeepCtor).equals('kept_ctor_default');
        check(defaults.weights).deepEquals(const [1.0, 2.0]);
        check(defaults.hexDouble).equals(16.0);
        check(defaults.zeroDouble).equals(0.0);
        check(defaults.countNum).isA<int>().equals(1);
        check(defaults.emptySet).isEmpty;
        check(defaults.emptyMap).isEmpty;
        check(defaults.nestedIntRows.length).equals(2);
        check(defaults.nestedIntRows[0]).isA<List<int>>().isEmpty;
        check(defaults.nestedIntRows[1]).deepEquals(const [1]);
        check(defaults.nestedStringIntMaps.length).equals(1);
        check(defaults.nestedStringIntMaps[0]).isA<Map<String, int>>().isEmpty;

        final overridden = const DefaultValuesModelCodable().decode(
          JsonCodableDecoder.fromString(
            '{"label": "custom", "role": "admin", "nullableOverride": "set", '
            '"explicit_name": "named", "weights": [3.5, 4.5], '
            '"hexDouble": 32.5, "countNum": 2.5}',
          ),
        );
        check(overridden.label).equals('custom');
        check(overridden.role).equals(UserRole.admin);
        check(overridden.nullableOverride).equals('set');
        check(overridden.omittedDefaultKeepCtor).equals('named');
        check(overridden.weights).deepEquals(const [3.5, 4.5]);
        check(overridden.hexDouble).equals(32.5);
        check(overridden.countNum).isA<double>().equals(2.5);
      });

      test('PortableTypedDataModel roundtrips across KeyedDecoder and MappedDecoder', () {
        final model = PortableTypedDataModel(
          uint8: Uint8List.fromList([0, 127, 255]),
          uint8Clamped: Uint8ClampedList.fromList([0, 128, 255]),
          uint16: Uint16List.fromList([0, 1024, 65535]),
          uint32: Uint32List.fromList([0, 100000, 4000000000]),
          int8: Int8List.fromList([-128, 0, 127]),
          int16: Int16List.fromList([-32768, 0, 32767]),
          int32: Int32List.fromList([-2000000000, 0, 2000000000]),
          float32: Float32List.fromList([1.5, -2.25]),
          float64: Float64List.fromList([3.125, -6.5]),
          nullableInt16: Int16List.fromList([10, -20]),
          nullableFloat32: Float32List.fromList([0.5]),
          nestedInt16s: [
            Int16List.fromList([1, 2]),
            Int16List.fromList([-3]),
          ],
          sparseInt16s: [
            Int16List.fromList([7]),
            null,
          ],
          stringKeyedUint16s: {
            'ports': Uint16List.fromList([80, 443]),
          },
          intKeyedInt8s: {
            1: Int8List.fromList([-1, 1]),
          },
        );

        final encoded = JsonCodableEncoder.encode(
          model,
          const PortableTypedDataModelCodable(),
        );
        final viaKeyed = const PortableTypedDataModelCodable().decode(
          JsonCodableDecoder.fromString(encoded),
        );
        final mappedRoot = JsonCodableDecoder.fromString('{"m": $encoded}')
          ..mapped();
        final viaMapped = mappedRoot.mapped().decodeKey(
          'm',
          const PortableTypedDataModelCodable(),
        );

        for (final decoded in [viaKeyed, viaMapped]) {
          check(decoded.uint8).deepEquals([0, 127, 255]);
          check(decoded.uint8Clamped).deepEquals([0, 128, 255]);
          check(decoded.uint16).deepEquals([0, 1024, 65535]);
          check(decoded.uint32).deepEquals([0, 100000, 4000000000]);
          check(decoded.int8).deepEquals([-128, 0, 127]);
          check(decoded.int16).deepEquals([-32768, 0, 32767]);
          check(decoded.int32).deepEquals([-2000000000, 0, 2000000000]);
          check(decoded.float32).deepEquals([1.5, -2.25]);
          check(decoded.float64).deepEquals([3.125, -6.5]);
          check(decoded.nullableInt16).isNotNull().deepEquals([10, -20]);
          check(decoded.nullableFloat32).isNotNull().deepEquals([0.5]);
          check(decoded.nestedInt16s.length).equals(2);
          check(decoded.nestedInt16s[0]).deepEquals([1, 2]);
          check(decoded.sparseInt16s[0]).isNotNull().deepEquals([7]);
          check(decoded.sparseInt16s[1]).isNull;
          check(decoded.stringKeyedUint16s['ports'])
              .isNotNull()
              .deepEquals([80, 443]);
          check(decoded.intKeyedInt8s[1]).isNotNull().deepEquals([-1, 1]);
        }
      });

      test('EnumCollectionsAndAliasesModel throws CodableException with actualValue and resolves colliding aliases', () {
        const valid = EnumCollectionsAndAliasesModel(
          roles: [UserRole.admin, UserRole.member],
          nullableRoles: [UserRole.guest, null],
          roleSet: {UserRole.admin},
          rolesByKey: {'primary': UserRole.admin},
          rolesById: {1: UserRole.member},
          countsByRole: {UserRole.guest: 5},
          roleTransitions: {
            UserRole.guest: UserRole.member,
            UserRole.member: UserRole.admin,
          },
          nullableRoleTransitions: {
            UserRole.admin: UserRole.member,
            UserRole.guest: null,
          },
          slug: 'canon',
        );
        final encoded = JsonCodableEncoder.encode(
          valid,
          const EnumCollectionsAndAliasesModelCodable(),
        );
        final roundtripped = const EnumCollectionsAndAliasesModelCodable()
            .decode(JsonCodableDecoder.fromString(encoded));
        check(roundtripped.roles).deepEquals([UserRole.admin, UserRole.member]);
        check(roundtripped.nullableRoles).deepEquals([UserRole.guest, null]);
        check(roundtripped.roleSet).deepEquals({UserRole.admin});
        check(roundtripped.rolesByKey).deepEquals({'primary': UserRole.admin});
        check(roundtripped.rolesById).deepEquals({1: UserRole.member});
        check(roundtripped.countsByRole).deepEquals({UserRole.guest: 5});
        check(roundtripped.roleTransitions).deepEquals({
          UserRole.guest: UserRole.member,
          UserRole.member: UserRole.admin,
        });
        check(
          roundtripped.nullableRoleTransitions,
        ).deepEquals({UserRole.admin: UserRole.member, UserRole.guest: null});
        check(roundtripped.slug).equals('canon');

        // Both disambiguated aliases ('foo-bar' and 'foo_bar') resolve cleanly
        check(
          const EnumCollectionsAndAliasesModelCodable()
              .decode(JsonCodableDecoder.fromString('{"foo-bar": "kebab"}'))
              .slug,
        ).equals('kebab');
        check(
          const EnumCollectionsAndAliasesModelCodable()
              .decode(JsonCodableDecoder.fromString('{"foo_bar": "snake"}'))
              .slug,
        ).equals('snake');

        // Unknown enum wire strings throw CodableException with actualValue
        for (final (payload, badValue) in [
          ('{"roles": ["admin", "bogus_list"]}', 'bogus_list'),
          ('{"nullableRoles": [null, "bogus_nullable"]}', 'bogus_nullable'),
          ('{"roleSet": ["bogus_set"]}', 'bogus_set'),
          ('{"rolesByKey": {"k": "bogus_str_map"}}', 'bogus_str_map'),
          ('{"rolesById": {"1": "bogus_int_map"}}', 'bogus_int_map'),
          ('{"countsByRole": {"bogus_key": 1}}', 'bogus_key'),
          ('{"roleTransitions": {"bogus_from": "admin"}}', 'bogus_from'),
          ('{"roleTransitions": {"admin": "bogus_to"}}', 'bogus_to'),
          ('{"nullableRoleTransitions": {"bogus_nkey": null}}', 'bogus_nkey'),
          (
            '{"nullableRoleTransitions": {"admin": "bogus_nval"}}',
            'bogus_nval',
          ),
        ]) {
          check(
            () => const EnumCollectionsAndAliasesModelCodable().decode(
              JsonCodableDecoder.fromString(payload),
            ),
          ).throws<CodableException>().which(
            .it()
              ..has('kind', (e) => e.kind).equals(CodableErrorKind.invalidValue)
              ..has('actualValue', (e) => e.actualValue).equals(badValue),
          );
          check(
            () => JsonCodableDecoder.fromString('{"m": $payload}')
                .mapped()
                .decodeKey('m', const EnumCollectionsAndAliasesModelCodable()),
          ).throws<CodableException>().which(
            .it()
              ..has('kind', (e) => e.kind).equals(CodableErrorKind.invalidValue)
              ..has('actualValue', (e) => e.actualValue).equals(badValue),
          );
        }
      });
    });

    _registerGenericAndPolymorphicRoundtripTests();
    _registerPrBRoundtripTests();
  });
}

void _registerGenericAndPolymorphicRoundtripTests() {
  group('Generic @GenerateCodable & Polymorphic Sealed Hierarchies', () {
    test('roundtrips Envelope<T>, nullable T, recursive TreeNode<T>, and KeyedBucket<K, V>', () {
      const addrCodec = EnvelopeCodable<Address>(AddressCodable());
      const env = Envelope<Address>(
        status: 200,
        data: Address(city: 'Seattle', street: 'Pike St'),
        history: [Address(city: 'Portland', street: 'Burnside')],
        lookup: {
          'home': Address(city: 'Tacoma', street: 'Pacific'),
          'away': null,
        },
        fallback: Address(city: 'Olympia', street: 'Capitol'),
      );
      final spy = _StrictKnownLengthSpyEncoder();
      addrCodec.encode(env, spy);
      spy.verifyAllCountsMatch();

      final encoded = JsonCodableEncoder.encode(env, addrCodec);
      final decoded = addrCodec.decode(JsonCodableDecoder.fromString(encoded));
      check(decoded.status).equals(200);
      check(decoded.data.city).equals('Seattle');
      check(decoded.history.single.city).equals('Portland');
      check(decoded.lookup['home']?.city).equals('Tacoma');
      check(decoded.lookup['away']).isNull;
      check(decoded.fallback?.city).equals('Olympia');

      final nullableCodec = EnvelopeCodable<Address?>(
        const AddressCodable().nullable,
      );
      const nullEnv = Envelope<Address?>(
        status: 204,
        data: null,
        history: [
          Address(city: 'Boise', street: 'Main'),
          null,
        ],
      );
      final nullJson = JsonCodableEncoder.encode(nullEnv, nullableCodec);
      check(nullJson).not(.it()..contains('"data"'));
      final roundtrippedNull = nullableCodec.decode(
        JsonCodableDecoder.fromString(nullJson),
      );
      check(roundtrippedNull.status).equals(204);
      check(roundtrippedNull.data).isNull;
      check(roundtrippedNull.history.length).equals(2);
      check(roundtrippedNull.history[0]?.city).equals('Boise');
      check(roundtrippedNull.history[1]).isNull;

      final explicitNull = nullableCodec.decode(
        JsonCodableDecoder.fromString('{"status": 204, "data": null}'),
      );
      check(explicitNull.data).isNull;

      const treeCodec = TreeNodeCodable<Point>(PointCodable());
      const root = TreeNode<Point>(
        Point(0, 0),
        children: [
          TreeNode(Point(1, 2), children: [TreeNode(Point(3, 4))]),
          TreeNode(Point(5, 6)),
        ],
      );
      final treeSpy = _StrictKnownLengthSpyEncoder();
      treeCodec.encode(root, treeSpy);
      treeSpy.verifyAllCountsMatch();
      final decodedTree = treeCodec.decode(
        JsonCodableDecoder.fromString(
          JsonCodableEncoder.encode(root, treeCodec),
        ),
      );
      check(decodedTree.value.x).equals(0);
      check(decodedTree.children[0].children.single.value.y).equals(4);

      final intCodec = Codable<int>.fromFunctions(
        decode: (d) => d.singleValue().readInt(),
        encode: (v, e) => e.singleValue().encodeInt(v),
      );
      final bucketCodec = KeyedBucketCodable<int, Address>(
        intCodec,
        const AddressCodable(),
      );
      const bucket = KeyedBucket<int, Address>(
        entries: {10: Address(city: 'Austin', street: 'Congress')},
        activeKeys: {10, 20},
      );
      final decodedBucket = bucketCodec.decode(
        JsonCodableDecoder.fromString(
          JsonCodableEncoder.encode(bucket, bucketCodec),
        ),
      );
      check(decodedBucket.entries[10]?.city).equals('Austin');
      check(decodedBucket.activeKeys).deepEquals({10, 20});
    });

    test('roundtrips GenericDashboard, OuterGenericWrapper<U>, and asymmetric generic boxes', () {
      const dashboard = GenericDashboard(
        mainLocation: Envelope(
          status: 200,
          data: Address(city: 'SF', street: 'Market'),
        ),
        fallbackLocation: Envelope(status: 204, data: null),
        route: Envelope(status: 200, data: [Point(1.5, 2.5), Point(3.5, 4.5)]),
        totalCount: Envelope(status: 200, data: 42),
        roleMetric: Pair(UserRole.admin, 99.5),
        notifications: [Envelope(status: 201, data: 'deployed')],
      );
      final spy = _StrictKnownLengthSpyEncoder();
      const GenericDashboardCodable().encode(dashboard, spy);
      spy.verifyAllCountsMatch();

      final decodedDash = const GenericDashboardCodable().decode(
        JsonCodableDecoder.fromString(
          JsonCodableEncoder.encode(dashboard, const GenericDashboardCodable()),
        ),
      );
      check(decodedDash.mainLocation.data.city).equals('SF');
      check(decodedDash.fallbackLocation.data).isNull;
      check(decodedDash.route.data.length).equals(2);
      check(decodedDash.totalCount.data).equals(42);
      check(decodedDash.roleMetric.first).equals(UserRole.admin);
      check(decodedDash.roleMetric.second).equals(99.5);
      check(decodedDash.notifications.single.data).equals('deployed');

      const outerCodec = OuterGenericWrapperCodable<Address>(AddressCodable());
      const outer = OuterGenericWrapper<Address>(
        primary: Envelope(
          status: 200,
          data: Address(city: 'NY', street: '5th'),
        ),
        forest: [TreeNode(Address(city: 'Boston', street: 'Boylston'))],
        taggedCount: Pair(Address(city: 'LA', street: 'Sunset'), 7),
      );
      final decodedOuter = outerCodec.decode(
        JsonCodableDecoder.fromString(
          JsonCodableEncoder.encode(outer, outerCodec),
        ),
      );
      check(decodedOuter.primary.data.city).equals('NY');
      check(decodedOuter.forest.single.value.city).equals('Boston');
      check(decodedOuter.taggedCount.second).equals(7);

      const encOnly = EncodeOnlyBoxCodable<Address>(AddressCodable());
      const decOnly = DecodeOnlyBoxCodable<Address>(AddressCodable());
      final boxJson = JsonCodableEncoder.encode(
        const EncodeOnlyBox(
          item: Address(city: 'Denver', street: 'Colfax'),
          wrapped: Envelope(
            status: 200,
            data: Address(city: 'Boulder', street: 'Pearl'),
          ),
        ),
        encOnly,
      );
      final decodedBox = decOnly.decode(JsonCodableDecoder.fromString(boxJson));
      check(decodedBox.item.city).equals('Denver');
      check(decodedBox.wrapped.data.city).equals('Boulder');
    });

    test('roundtrips sealed ShapeEvent, multi-level PaymentMethod, generic ApiOutcome<T>, and PluginAction', () {
      for (final event in const <ShapeEvent>[
        CircleEvent(radius: 5.5),
        CircleEvent(radius: 9.0, label: 'ring'),
        RectEvent(width: 10, height: 20),
      ]) {
        final spy = _StrictKnownLengthSpyEncoder();
        const ShapeEventCodable().encode(event, spy);
        spy.verifyAllCountsMatch();
      }
      final rectJson = JsonCodableEncoder.encode<ShapeEvent>(
        const RectEvent(width: 10, height: 20),
        const ShapeEventCodable(),
      );
      check(rectJson).contains('"type":"rect_box"');
      final trailingDisc = const ShapeEventCodable().decode(
        JsonCodableDecoder.fromString(
          '{"radius": 4.25, "label": "late", "type": "circleEvent"}',
        ),
      );
      check(trailingDisc)
          .isA<CircleEvent>()
          .has('label', (c) => c.label)
          .equals('late');

      check(
            () => const ShapeEventCodable().decode(
              JsonCodableDecoder.fromString('{"radius": 1.0}'),
            ),
          )
          .throws<CodableException>()
          .has('kind', (e) => e.kind)
          .equals(CodableErrorKind.missingKey);
      check(
        () => const ShapeEventCodable().decode(
          JsonCodableDecoder.fromString('{"type": "triangle"}'),
        ),
      ).throws<CodableException>().which(
        .it()
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.unknownSubtype)
          ..has('actualValue', (e) => e.actualValue).equals('triangle'),
      );

      const session = CheckoutSession(
        primary: CreditCardPayment(last4: '4242', expMonth: 12),
        backup: DebitCardPayment(last4: '1111', pinVerified: true),
        savedMethods: [WireTransferPayment(routingCode: 'ABA-999')],
        methodsByAlias: {'corp': CreditCardPayment(last4: '8888', expMonth: 6)},
      );
      final sessionSpy = _StrictKnownLengthSpyEncoder();
      const CheckoutSessionCodable().encode(session, sessionSpy);
      sessionSpy.verifyAllCountsMatch();
      final decodedSession = const CheckoutSessionCodable().decode(
        JsonCodableDecoder.fromString(
          JsonCodableEncoder.encode(session, const CheckoutSessionCodable()),
        ),
      );
      check(decodedSession.primary)
          .isA<CreditCardPayment>()
          .has('last4', (c) => c.last4)
          .equals('4242');
      check(decodedSession.backup)
          .isA<DebitCardPayment>()
          .has('pinVerified', (d) => d.pinVerified)
          .isTrue;
      check(decodedSession.savedMethods.single)
          .isA<WireTransferPayment>()
          .has('routingCode', (w) => w.routingCode)
          .equals('ABA-999');
      check(decodedSession.methodsByAlias['corp']).isA<CreditCardPayment>();

      const bundle = OutcomeBundle(
        locationOutcome: ApiSuccess(
          Address(city: 'Chicago', street: 'Michigan Ave'),
          requestId: 'req-1',
        ),
        countOutcome: ApiFailure(code: 503, reason: 'unavailable'),
      );
      final bundleSpy = _StrictKnownLengthSpyEncoder();
      const OutcomeBundleCodable().encode(bundle, bundleSpy);
      bundleSpy.verifyAllCountsMatch();
      final decodedBundle = const OutcomeBundleCodable().decode(
        JsonCodableDecoder.fromString(
          JsonCodableEncoder.encode(bundle, const OutcomeBundleCodable()),
        ),
      );
      check(decodedBundle.locationOutcome)
          .isA<ApiSuccess<Address>>()
          .has('city', (s) => s.payload.city)
          .equals('Chicago');
      check(decodedBundle.countOutcome)
          .isA<ApiFailure>()
          .has('code', (f) => f.code)
          .equals(503);

      final echoJson = JsonCodableEncoder.encode<PluginAction>(
        const EchoAction('hello'),
        const PluginActionCodable(),
      );
      check(
        const PluginActionCodable().decode(
          JsonCodableDecoder.fromString(echoJson),
        ),
      ).isA<EchoAction>().has('text', (e) => e.text).equals('hello');

      check(
        () => JsonCodableEncoder.encode<PluginAction>(
          const UnregisteredSecretAction(),
          const PluginActionCodable(),
        ),
      ).throws<CodableException>().which(
        .it()
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.unknownSubtype)
          ..has(
            'actualValue',
            (e) => e.actualValue,
          ).isA<UnregisteredSecretAction>(),
      );

      // Concrete subclass (LuxurySedanVehicle extends SedanVehicle) must match
      // before its concrete superclass even when declared after it in source.
      final luxuryJson = JsonCodableEncoder.encode<TieredVehicle>(
        const LuxurySedanVehicle(seats: 4, massageSeats: true),
        const TieredVehicleCodable(),
      );
      check(luxuryJson).contains('"tier":"luxury_sedan"');
      final decodedLuxury = JsonCodableDecoder.decode(
        luxuryJson,
        const TieredVehicleCodable(),
      );
      check(decodedLuxury)
          .isA<LuxurySedanVehicle>()
          .has('luxury', (v) => (v.seats, v.massageSeats))
          .equals((4, true));

      final sedanJson = JsonCodableEncoder.encode<TieredVehicle>(
        const SedanVehicle(seats: 5),
        const TieredVehicleCodable(),
      );
      check(JsonCodableDecoder.decode(sedanJson, const TieredVehicleCodable()))
          .isA<SedanVehicle>()
          .has('seats', (v) => v.seats)
          .equals(5);

      // Sealed base implemented by an un-annotated enum emits a fallback branch.
      final classBranchJson = JsonCodableEncoder.encode<SealedWithEnumBranch>(
        const ClassSealedBranch('main'),
        const SealedWithEnumBranchCodable(),
      );
      check(
        JsonCodableDecoder.decode(
          classBranchJson,
          const SealedWithEnumBranchCodable(),
        ),
      ).isA<ClassSealedBranch>().has('label', (b) => b.label).equals('main');
      check(
        () => JsonCodableEncoder.encode<SealedWithEnumBranch>(
          EnumSealedBranch.alpha,
          const SealedWithEnumBranchCodable(),
        ),
      ).throws<CodableException>().which(
        .it()
          ..has('kind', (e) => e.kind).equals(CodableErrorKind.unknownSubtype)
          ..has(
            'actualValue',
            (e) => e.actualValue,
          ).equals(EnumSealedBranch.alpha),
      );
    });
  });
}

void _registerPrBRoundtripTests() {
  group('PR B: Native Stdlib Types, Dynamic JSON, & includeIfNull', () {
    test(
      'roundtrips StdlibNativeModel across JSON and strict length spy',
      _verifyStdlibNativeRoundtrip,
    );
    test(
      'enforces includeIfNull class/field/non-null-default/generic/polymorphic semantics',
      _verifyIncludeIfNullRoundtrips,
    );
    test(
      'roundtrips MutableNullableModel with single-read hoisting & explicit null',
      _verifyMutableNullableRoundtrip,
    );
    test(
      'roundtrips NestedPrimitiveListsModel across 2D/3D/4D, nullable lists/elements, and empty arrays',
      _verifyNestedPrimitiveListsRoundtrip,
    );
    test(
      'reports exact nested path on malformed element inside 3D primitive list',
      _verifyNestedPrimitiveListsErrorPath,
    );
  });
}

void _verifyStdlibNativeRoundtrip() {
  final t1 = DateTime.utc(2026, 6, 15, 12, 30, 45, 123);
  final t2 = DateTime.utc(2026, 12, 31, 23, 59, 59);
  final model = StdlibNativeModel(
    createdAt: t1,
    updatedAt: t2,
    homepage: Uri.parse('https://dart.dev/docs?v=3#top'),
    callback: Uri.parse('https://example.com/hook'),
    requiredValue: const {
      'nested': [1, true, null, 'ok'],
    },
    optionalValue: const [1, 'two', false, null],
    rawDynamic: const {'k': 42, 'empty': null},
    milestones: [t1, t2],
    links: [Uri.parse('https://a.test'), null, Uri.parse('https://b.test')],
    uniqueDates: {t1},
    dynamicList: const [
      1,
      'a',
      null,
      {'x': true},
    ],
    nonNullObjectList: const [1, 'a', true],
    untypedList: const ['u', null, 3.5],
    jsonMeta: const {
      'a': 1,
      'b': null,
      'c': [true, 'z'],
    },
    rawMap: const {'r': null, 'n': 9},
    nonNullObjectMap: const {'k': 'v', 'n': 2},
    eventTimes: {'start': t1, 'end': null},
    indexedLinks: {1: Uri.parse('https://one.test')},
    wrappedTime: Envelope<DateTime>(status: 200, data: t1),
    wrappedAny: const Envelope<Object?>(status: 204, data: null),
    wrappedNonNull: const Envelope<Object>(status: 200, data: 'alive'),
    timeout: const Duration(seconds: 3, milliseconds: 250),
    retryDelay: const Duration(milliseconds: 500),
    totalSupply: BigInt.parse('123456789012345678901234567890'),
    maxSupply: BigInt.parse('-987654321098765432109876543210'),
  );

  final spy = _StrictKnownLengthSpyEncoder();
  const StdlibNativeModelCodable().encode(model, spy);
  spy.verifyAllCountsMatch();

  final jsonStr = const StdlibNativeModelCodable().encodeJson(model);
  final fromJson = const StdlibNativeModelCodable().decodeJson(jsonStr);
  final encodedObj = const StdlibNativeModelCodable().encodeObject(model);
  check(encodedObj).isA<Map<String, Object?>>();
  final fromObj = const StdlibNativeModelCodable().decodeObject(encodedObj);
  for (final decoded in [fromJson, fromObj]) {
    check(decoded.createdAt).equals(t1);
    check(decoded.updatedAt).equals(t2);
    check(decoded.homepage).equals(model.homepage);
    check(decoded.callback).equals(model.callback);
    check(decoded.requiredValue).isA<Map<String, Object?>>().deepEquals({
      'nested': [1, true, null, 'ok'],
    });
    check(decoded.optionalValue)
        .isA<List<Object?>>()
        .deepEquals([1, 'two', false, null]);
    check(decoded.rawDynamic)
        .isA<Map<String, Object?>>()
        .deepEquals({'k': 42, 'empty': null});
    check(decoded.milestones).deepEquals([t1, t2]);
    check(decoded.links).deepEquals(model.links);
    check(decoded.uniqueDates).deepEquals({t1});
    check(decoded.dynamicList).deepEquals([
      1,
      'a',
      null,
      {'x': true},
    ]);
    check(decoded.nonNullObjectList).deepEquals([1, 'a', true]);
    check(decoded.untypedList).deepEquals(['u', null, 3.5]);
    check(decoded.jsonMeta).deepEquals({
      'a': 1,
      'b': null,
      'c': [true, 'z'],
    });
    check(decoded.rawMap).deepEquals({'r': null, 'n': 9});
    check(decoded.nonNullObjectMap).deepEquals({'k': 'v', 'n': 2});
    check(decoded.eventTimes).deepEquals({'start': t1, 'end': null});
    check(decoded.indexedLinks).deepEquals({1: Uri.parse('https://one.test')});
    check(decoded.wrappedTime.data).equals(t1);
    check(decoded.wrappedAny.data).isNull;
    check(decoded.wrappedNonNull.data).equals('alive');
    check(decoded.timeout).equals(model.timeout);
    check(decoded.retryDelay).equals(model.retryDelay);
    check(decoded.totalSupply).equals(model.totalSupply);
    check(decoded.maxSupply).equals(model.maxSupply);
  }
}

void _verifyIncludeIfNullRoundtrips() {
  const clsNull = IncludeIfNullClassModel(id: 'u1');
  final clsSpy = _StrictKnownLengthSpyEncoder();
  const IncludeIfNullClassModelCodable().encode(clsNull, clsSpy);
  clsSpy.verifyAllCountsMatch();
  final clsJson = const IncludeIfNullClassModelCodable().encodeJson(clsNull);
  final clsMap = jsonDecode(clsJson) as Map<String, Object?>;
  check(clsMap.containsKey('nickname')).isTrue;
  check(clsMap['nickname']).isNull;
  check(clsMap.containsKey('deletedAt')).isTrue;
  check(clsMap.containsKey('metadata')).isTrue;
  check(clsMap.containsKey('omittedWhenNull')).isFalse;

  // Nullable fields with non-null defaults preserve explicit `null` on roundtrip
  const explicitNulls = IncludeIfNullDefaultsModel(
    label: null,
    optOutLabel: null,
    plainNullable: null,
    explicitInclude: null,
    annDefaultNullable: null,
    nullOverrideDefault: null,
  );
  final defSpy = _StrictKnownLengthSpyEncoder();
  const IncludeIfNullDefaultsModelCodable().encode(explicitNulls, defSpy);
  defSpy.verifyAllCountsMatch();
  final defJson = const IncludeIfNullDefaultsModelCodable().encodeJson(
    explicitNulls,
  );
  final defMap = jsonDecode(defJson) as Map<String, Object?>;
  check(defMap.keys.toSet())
      .deepEquals({'label', 'explicitInclude', 'annDefaultNullable'});
  check(defMap['label']).isNull;
  check(defMap['explicitInclude']).isNull;
  check(defMap['annDefaultNullable']).isNull;
  final roundtripped = const IncludeIfNullDefaultsModelCodable().decodeJson(
    defJson,
  );
  check(roundtripped.label).isNull;
  check(roundtripped.annDefaultNullable).isNull;
  // Opt-out field was omitted, so default resurrects on decode
  check(roundtripped.optOutLabel).equals('fallback');
  check(roundtripped.nullOverrideDefault).isNull;

  // Absent keys still populate defaults
  final fromEmpty = const IncludeIfNullDefaultsModelCodable().decodeJson('{}');
  check(fromEmpty.label).equals('fallback');
  check(fromEmpty.annDefaultNullable).equals('ann_default');

  // Unbounded generic T with includeIfNull: true emits `"data":null`
  final genCodec = IncludeIfNullGenericCodable<String?>(stringCodable.nullable);
  const genVal = IncludeIfNullGeneric<String?>(id: 5, data: null);
  final genSpy = _StrictKnownLengthSpyEncoder();
  genCodec.encode(genVal, genSpy);
  genSpy.verifyAllCountsMatch();
  check(genCodec.encodeJson(genVal)).equals('{"id":5,"data":null}');
  check(genCodec.decodeJson('{"id":5,"data":null}').data).isNull;

  // Polymorphic subtype with includeIfNull: true matches 1 + encodedFieldCount
  const polyLeaf = IncludeIfNullPolyLeaf(id: 'p1', note: null);
  final polySpy = _StrictKnownLengthSpyEncoder();
  const IncludeIfNullPolyBaseCodable().encode(polyLeaf, polySpy);
  polySpy.verifyAllCountsMatch();
  final polyJson = const IncludeIfNullPolyBaseCodable().encodeJson(polyLeaf);
  check(polyJson).equals('{"kind":"leaf","id":"p1","note":null}');
  final decodedPoly = const IncludeIfNullPolyBaseCodable().decodeJson(polyJson);
  check(decodedPoly)
      .isA<IncludeIfNullPolyLeaf>()
      .has('note', (l) => l.note)
      .isNull;

  _verifyIncludeIfNullObjectRoundtrips(
    clsNull: clsNull,
    explicitNulls: explicitNulls,
    genCodec: genCodec,
    genVal: genVal,
    polyLeaf: polyLeaf,
  );
}

void _verifyIncludeIfNullObjectRoundtrips({
  required IncludeIfNullClassModel clsNull,
  required IncludeIfNullDefaultsModel explicitNulls,
  required IncludeIfNullGenericCodable<String?> genCodec,
  required IncludeIfNullGeneric<String?> genVal,
  required IncludeIfNullPolyLeaf polyLeaf,
}) {
  final clsObj = const IncludeIfNullClassModelCodable().encodeObject(
    clsNull,
  ) as Map<String, Object?>;
  check(clsObj.keys.toSet())
      .deepEquals({'id', 'nickname', 'deletedAt', 'metadata'});
  check(clsObj['nickname']).isNull;
  check(const IncludeIfNullClassModelCodable().decodeObject(clsObj).nickname)
      .isNull;

  final defObj = const IncludeIfNullDefaultsModelCodable().encodeObject(
    explicitNulls,
  ) as Map<String, Object?>;
  check(defObj.keys.toSet())
      .deepEquals({'label', 'explicitInclude', 'annDefaultNullable'});
  final defDecoded = const IncludeIfNullDefaultsModelCodable().decodeObject(
    defObj,
  );
  check(defDecoded.label).isNull;
  check(defDecoded.annDefaultNullable).isNull;
  check(defDecoded.optOutLabel).equals('fallback');

  final genObj = genCodec.encodeObject(genVal) as Map<String, Object?>;
  check(genObj).deepEquals({'id': 5, 'data': null});
  check(genCodec.decodeObject(genObj).data).isNull;

  final polyObj = const IncludeIfNullPolyBaseCodable().encodeObject(
    polyLeaf,
  ) as Map<String, Object?>;
  check(polyObj).deepEquals({'kind': 'leaf', 'id': 'p1', 'note': null});
  check(const IncludeIfNullPolyBaseCodable().decodeObject(polyObj))
      .isA<IncludeIfNullPolyLeaf>()
      .has('note', (l) => l.note)
      .isNull;
}

void _verifyMutableNullableRoundtrip() {
  final m = MutableNullableModel(note: null, alwaysEmit: null);
  final spy = _StrictKnownLengthSpyEncoder();
  const MutableNullableModelCodable().encode(m, spy);
  spy.verifyAllCountsMatch();
  check(const MutableNullableModelCodable().encodeJson(m))
      .equals('{"alwaysEmit":null}');

  m.note = 'hello';
  final spy2 = _StrictKnownLengthSpyEncoder();
  const MutableNullableModelCodable().encode(m, spy2);
  spy2.verifyAllCountsMatch();
  check(const MutableNullableModelCodable().encodeJson(m))
      .equals('{"note":"hello","alwaysEmit":null}');
}

void _verifyNestedPrimitiveListsRoundtrip() {
  const codec = NestedPrimitiveListsModelCodable();
  const populated = NestedPrimitiveListsModel(
    doubles3d: [
      [
        [1.5, -2.5],
        [],
      ],
      [],
      [
        [0.0],
      ],
    ],
    ints2d: [
      [1, 2],
      [],
    ],
    ints3d: [
      [
        [3, -4],
      ],
      [],
    ],
    ints4d: [
      [
        [
          [7, 8],
          [],
        ],
      ],
    ],
    strings2d: [
      ['a', 'b'],
      [],
    ],
    strings3d: [
      [
        ['x', 'y'],
        [],
      ],
    ],
    bools2d: [
      [true, false],
      [],
    ],
    bools3d: [
      [
        [false, true],
      ],
    ],
    nullableInnerDoubles: [
      null,
      [1.25, 2.5],
      [],
      null,
    ],
    nullable3dInts: [
      null,
      [
        null,
        [10, 20],
        [],
      ],
    ],
    nullableElementDoubles: [
      [1.0, null, -3.5],
      [],
      [null],
    ],
    nullable3dStrings: [
      [
        ['ok', null, ''],
        [],
      ],
    ],
    nullableMixedBools: [
      [
        null,
        [true, null, false],
        [],
      ],
    ],
    optionalDoubles3d: [
      [
        [9.5],
      ],
    ],
    mapOfDoubles2d: {
      'ring': [
        [1.0, 2.0],
        [],
      ],
      'empty': [],
    },
  );

  final spy = _StrictKnownLengthSpyEncoder();
  codec.encode(populated, spy);
  spy.verifyAllCountsMatch();

  final bytes = codec.encodeJsonBytes(populated);
  final fromBytes = codec.decodeJsonBytes(bytes);
  check(codec.encodeJson(fromBytes)).equals(codec.encodeJson(populated));
  check(fromBytes.doubles3d).deepEquals(populated.doubles3d);
  check(fromBytes.ints2d).deepEquals(populated.ints2d);
  check(fromBytes.ints3d).deepEquals(populated.ints3d);
  check(fromBytes.ints4d).deepEquals(populated.ints4d);
  check(fromBytes.strings2d).deepEquals(populated.strings2d);
  check(fromBytes.strings3d).deepEquals(populated.strings3d);
  check(fromBytes.bools2d).deepEquals(populated.bools2d);
  check(fromBytes.bools3d).deepEquals(populated.bools3d);
  check(fromBytes.nullableInnerDoubles)
      .deepEquals(populated.nullableInnerDoubles);
  check(fromBytes.nullable3dInts).deepEquals(populated.nullable3dInts);
  check(fromBytes.nullableElementDoubles)
      .deepEquals(populated.nullableElementDoubles);
  check(fromBytes.nullable3dStrings).deepEquals(populated.nullable3dStrings);
  check(fromBytes.nullableMixedBools).deepEquals(populated.nullableMixedBools);
  check(fromBytes.optionalDoubles3d)
      .isNotNull()
      .deepEquals(populated.optionalDoubles3d!);
  check(fromBytes.mapOfDoubles2d).deepEquals(populated.mapOfDoubles2d);

  // DartObject roundtrip + all-empty / null optional case.
  final fromObj = codec.decodeObject(codec.encodeObject(populated));
  check(codec.encodeJson(fromObj)).equals(codec.encodeJson(populated));

  const empty = NestedPrimitiveListsModel();
  final decodedEmpty = codec.decodeJsonBytes(codec.encodeJsonBytes(empty));
  check(decodedEmpty.doubles3d).isEmpty;
  check(decodedEmpty.ints4d).isEmpty;
  check(decodedEmpty.optionalDoubles3d).isNull;
  check(decodedEmpty.mapOfDoubles2d).isEmpty;
  final decodedNullOptional = codec.decodeJson('{"optionalDoubles3d":null}');
  check(decodedNullOptional.optionalDoubles3d).isNull;
}

void _verifyNestedPrimitiveListsErrorPath() {
  const codec = NestedPrimitiveListsModelCodable();
  check(() => codec.decodeJson('{"doubles3d":[[[1.0,2.0],[3.0,4.0,"bad"]]]}'))
      .throws<CodableException>()
      .which(
        .it()..has('path', (e) => e.path).deepEquals(['doubles3d', 0, 1, 2]),
      );
}

final class _KeyedLengthSpyEncoder implements Encoder {
  final Encoder _inner;
  final void Function(int? length) _onKeyed;

  _KeyedLengthSpyEncoder(this._inner, this._onKeyed);

  @override
  bool get isHumanReadable => _inner.isHumanReadable;

  @override
  Map<Object, Object?> get userInfo => _inner.userInfo;

  @override
  KeyedEncoder keyed({int? length}) {
    _onKeyed(length);
    return _inner.keyed(length: length);
  }

  @override
  UnkeyedEncoder unkeyed({int? length}) => _inner.unkeyed(length: length);

  @override
  MapEncoder map({int? length}) => _inner.map(length: length);

  @override
  SingleValueEncoder singleValue() => _inner.singleValue();
}

final class _RoutingSpyEncoder implements Encoder {
  final Encoder _inner;
  final List<String> _events;

  _RoutingSpyEncoder(this._inner, this._events);

  @override
  bool get isHumanReadable => _inner.isHumanReadable;

  @override
  Map<Object, Object?> get userInfo => _inner.userInfo;

  @override
  KeyedEncoder keyed({int? length}) {
    _events.add('keyed:$length');
    return _RoutingSpyKeyedEncoder(_inner.keyed(length: length), _events);
  }

  @override
  UnkeyedEncoder unkeyed({int? length}) => _inner.unkeyed(length: length);

  @override
  MapEncoder map({int? length}) {
    _events.add('map:$length');
    return _RoutingSpyMapEncoder(_inner.map(length: length), _events);
  }

  @override
  SingleValueEncoder singleValue() => _inner.singleValue();
}

final class _RoutingSpyMapEncoder implements MapEncoder {
  final MapEncoder _inner;
  final List<String> _events;

  _RoutingSpyMapEncoder(this._inner, this._events);

  @override
  Encoder keyEncoder() => _RoutingSpyEncoder(_inner.keyEncoder(), _events);

  @override
  Encoder valueEncoder() => _RoutingSpyEncoder(_inner.valueEncoder(), _events);
}

final class _RoutingSpyKeyedEncoder
    with BaseKeyedEncoderMixin
    implements KeyedEncoder {
  final KeyedEncoder _inner;
  final List<String> _events;

  _RoutingSpyKeyedEncoder(this._inner, this._events);

  @override
  void encodeInt(String key, int value) => _inner.encodeInt(key, value);

  @override
  void encodeDouble(String key, double value) =>
      _inner.encodeDouble(key, value);

  @override
  void encodeString(String key, String value) =>
      _inner.encodeString(key, value);

  @override
  void encodeBool(String key, bool value) => _inner.encodeBool(key, value);

  @override
  void encodeNull(String key) => _inner.encodeNull(key);

  @override
  Encoder nestedEncoder(String key) =>
      _RoutingSpyEncoder(_inner.nestedEncoder(key), _events);
}

final class _RoutingSpyDecoder implements Decoder {
  final Decoder _inner;
  final List<String> _events;

  _RoutingSpyDecoder(this._inner, this._events);

  @override
  bool get isHumanReadable => _inner.isHumanReadable;

  @override
  Map<Object, Object?> get userInfo => _inner.userInfo;

  @override
  ValueKind peekKind() => _inner.peekKind();

  @override
  KeyedDecoder keyed({KeyOptions? options}) {
    _events.add('keyed');
    return _RoutingSpyKeyedDecoder(_inner.keyed(options: options), _events);
  }

  @override
  MappedDecoder mapped() => _inner.mapped();

  @override
  MapDecoder map() {
    _events.add('map');
    return _RoutingSpyMapDecoder(_inner.map(), _events);
  }

  @override
  UnkeyedDecoder unkeyed() => _inner.unkeyed();

  @override
  SingleValueDecoder singleValue() => _inner.singleValue();
}

final class _RoutingSpyMapDecoder implements MapDecoder {
  final MapDecoder _inner;
  final List<String> _events;

  _RoutingSpyMapDecoder(this._inner, this._events);

  @override
  int? get length => _inner.length;

  @override
  bool moveNextEntry() => _inner.moveNextEntry();

  @override
  Decoder keyDecoder() => _RoutingSpyDecoder(_inner.keyDecoder(), _events);

  @override
  Decoder valueDecoder() => _RoutingSpyDecoder(_inner.valueDecoder(), _events);
}

final class _RoutingSpyKeyedDecoder
    with BaseKeyedDecoderMixin
    implements KeyedDecoder {
  final KeyedDecoder _inner;
  final List<String> _events;

  _RoutingSpyKeyedDecoder(this._inner, this._events);

  @override
  bool moveNextKey() => _inner.moveNextKey();

  @override
  String nextKey() => _inner.nextKey();

  @override
  ValueKind peekKind() => _inner.peekKind();

  @override
  void skipValue() => _inner.skipValue();

  @override
  void readNull() => _inner.readNull();

  @override
  int readInt() => _inner.readInt();

  @override
  double readDouble() => _inner.readDouble();

  @override
  num readNum() => _inner.readNum();

  @override
  String readString() => _inner.readString();

  @override
  bool readBool() => _inner.readBool();

  @override
  Decoder nestedDecoder() =>
      _RoutingSpyDecoder(_inner.nestedDecoder(), _events);
}

final class _ContainerAudit {
  final String kind;
  final int declaredLength;
  int actualCount = 0;

  _ContainerAudit(this.kind, this.declaredLength);
}

int _requireKnownLength(String kind, int? length) {
  if (length == null || length < 0) {
    throw StateError(
      'Expected non-negative known length for $kind, got $length',
    );
  }
  return length;
}

final class _StrictKnownLengthSpyEncoder implements Encoder {
  final List<_ContainerAudit> containers;
  @override
  final Map<Object, Object?> userInfo;

  _StrictKnownLengthSpyEncoder({
    List<_ContainerAudit>? containers,
    this.userInfo = const {},
  }) : containers = containers ?? <_ContainerAudit>[];

  @override
  bool get isHumanReadable => false;

  void verifyAllCountsMatch() {
    for (final c in containers) {
      check(c.actualCount).equals(c.declaredLength);
    }
  }

  @override
  KeyedEncoder keyed({int? length}) {
    final audit = _ContainerAudit(
      'keyed',
      _requireKnownLength('keyed', length),
    );
    containers.add(audit);
    return _StrictSpyKeyedEncoder(audit, containers, userInfo);
  }

  @override
  UnkeyedEncoder unkeyed({int? length}) {
    final audit = _ContainerAudit(
      'unkeyed',
      _requireKnownLength('unkeyed', length),
    );
    containers.add(audit);
    return _StrictSpyUnkeyedEncoder(audit, containers, userInfo);
  }

  @override
  MapEncoder map({int? length}) {
    final audit = _ContainerAudit('map', _requireKnownLength('map', length));
    containers.add(audit);
    return _StrictSpyMapEncoder(audit, containers, userInfo);
  }

  @override
  SingleValueEncoder singleValue() => _StrictSpySingleValueEncoder(this);
}

final class _StrictSpyKeyedEncoder
    with BaseKeyedEncoderMixin
    implements KeyedEncoder {
  final _ContainerAudit _audit;
  final List<_ContainerAudit> _containers;
  final Map<Object, Object?> _userInfo;

  _StrictSpyKeyedEncoder(this._audit, this._containers, this._userInfo);

  @override
  void encodeInt(String key, int value) => _audit.actualCount++;

  @override
  void encodeDouble(String key, double value) => _audit.actualCount++;

  @override
  void encodeString(String key, String value) => _audit.actualCount++;

  @override
  void encodeBool(String key, bool value) => _audit.actualCount++;

  @override
  void encodeNull(String key) => _audit.actualCount++;

  @override
  Encoder nestedEncoder(String key) {
    _audit.actualCount++;
    return _StrictKnownLengthSpyEncoder(
      containers: _containers,
      userInfo: _userInfo,
    );
  }
}

final class _StrictSpyUnkeyedEncoder
    with BaseUnkeyedEncoderMixin
    implements UnkeyedEncoder {
  final _ContainerAudit _audit;
  final List<_ContainerAudit> _containers;
  final Map<Object, Object?> _userInfo;

  _StrictSpyUnkeyedEncoder(this._audit, this._containers, this._userInfo);

  @override
  void encodeInt(int value) => _audit.actualCount++;

  @override
  void encodeDouble(double value) => _audit.actualCount++;

  @override
  void encodeString(String value) => _audit.actualCount++;

  @override
  void encodeBool(bool value) => _audit.actualCount++;

  @override
  void encodeNull() => _audit.actualCount++;

  @override
  Encoder nestedEncoder() {
    _audit.actualCount++;
    return _StrictKnownLengthSpyEncoder(
      containers: _containers,
      userInfo: _userInfo,
    );
  }
}

final class _StrictSpyMapEncoder implements MapEncoder {
  final _ContainerAudit _audit;
  final List<_ContainerAudit> _containers;
  final Map<Object, Object?> _userInfo;
  bool _expectingValue = false;

  _StrictSpyMapEncoder(this._audit, this._containers, this._userInfo);

  @override
  Encoder keyEncoder() {
    if (_expectingValue) {
      throw StateError('keyEncoder() called twice before valueEncoder()');
    }
    _expectingValue = true;
    _audit.actualCount++;
    return _StrictKnownLengthSpyEncoder(
      containers: _containers,
      userInfo: _userInfo,
    );
  }

  @override
  Encoder valueEncoder() {
    if (!_expectingValue) {
      throw StateError('valueEncoder() called before keyEncoder()');
    }
    _expectingValue = false;
    return _StrictKnownLengthSpyEncoder(
      containers: _containers,
      userInfo: _userInfo,
    );
  }
}

final class _StrictSpySingleValueEncoder
    with BaseSingleValueEncoderMixin
    implements SingleValueEncoder {
  final _StrictKnownLengthSpyEncoder _parent;

  _StrictSpySingleValueEncoder(this._parent);

  @override
  void encodeInt(int value) {}

  @override
  void encodeDouble(double value) {}

  @override
  void encodeString(String value) {}

  @override
  void encodeBool(bool value) {}

  @override
  void encodeNull() {}

  @override
  void encode<T>(T value, Encodable<T> encodable) =>
      encodable.encode(value, _parent);
}
