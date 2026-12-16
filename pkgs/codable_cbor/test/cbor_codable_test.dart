// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:checks/checks.dart';
import 'package:codable/codable.dart';
import 'package:codable_cbor/codable_cbor.dart';
import 'package:codable_cbor/src/cbor_reader.dart';
import 'package:test/test.dart';

import '../example/codable_cbor_example.dart';
import 'fuzz/cbor_fuzz.dart';

part 'cbor_codable_test.g.dart';

enum FramePriority { low, normal, urgent }

@codable
final class CborEnvelope {
  final int id;
  final FramePriority priority;
  final Uint8List body;
  final Uint8List? digest;
  final Map<int, String> headers;
  final List<double> metrics;

  const CborEnvelope({
    required this.id,
    this.priority = FramePriority.normal,
    required this.body,
    this.digest,
    this.headers = const {},
    this.metrics = const [],
  });
}

void main() {
  _registerGeneratedModelTests();
  _registerIntegerWidthAndJsSafeTests();
  _registerFloatAndZeroCopyTests();
  _registerCursorDrainAndEncoderErrorTests();
  _registerDepthLimitAndSiblingTests();
  _registerMalformedAndFuzzSmokeTests();
  _registerStdlibAndNullableTests();
}

void _registerGeneratedModelTests() {
  group('@Codable CBOR roundtrip & example verification', () {
    test('roundtrips CborEnvelope and SensorBatch with definite headers', () {
      final envelope = CborEnvelope(
        id: 9001,
        priority: FramePriority.urgent,
        body: Uint8List.fromList([0x00, 0x7f, 0x80, 0xff]),
        headers: const {1: 'trace-id', 256: 'span-id'},
        metrics: const [1.25, -0.5, 0.0],
      );
      final encoded = CborCodableEncoder.encode(
        envelope,
        const CborEnvelopeCodable(),
      );
      final decoded = CborCodableDecoder.decode(
        encoded,
        const CborEnvelopeCodable(),
      );
      check(decoded.id).equals(9001);
      check(decoded.priority).equals(FramePriority.urgent);
      check(decoded.body).deepEquals([0x00, 0x7f, 0x80, 0xff]);
      check(decoded.digest).isNull;
      check(decoded.headers).deepEquals({1: 'trace-id', 256: 'span-id'});
      check(decoded.metrics).deepEquals([1.25, -0.5, 0.0]);

      final batch = SensorBatch(
        batchId: 42,
        rawSample: Uint8List.fromList([10, 20, 30]),
        readings: Float64List.fromList([98.6, 99.1]),
        calibrationOffsets: {const SensorCoordinate(2, 5): -0.75},
      );
      final batchBytes = CborCodableEncoder.encode(
        batch,
        const SensorBatchCodable(),
      );
      final decodedBatch = CborCodableDecoder.decode(
        batchBytes,
        const SensorBatchCodable(),
      );
      check(decodedBatch.batchId).equals(42);
      check(decodedBatch.rawSample).deepEquals([10, 20, 30]);
      check(decodedBatch.readings).deepEquals([98.6, 99.1]);
      check(decodedBatch.calibrationOffsets)
          .deepEquals({const SensorCoordinate(2, 5): -0.75});
    });
  });
}

void _registerIntegerWidthAndJsSafeTests() {
  group('RFC 8949 integer widths and JS 53-bit / VM 64-bit bounds', () {
    test('roundtrips unsigned and negative ints across all header widths', () {
      const twoPow32 = 0x100000000;
      final maxSafeJs = 0x1fffff * twoPow32 + 0xffffffff;
      final values = <int>[
        0,
        23,
        24,
        255,
        256,
        65535,
        65536,
        0xffffffff,
        twoPow32,
        1700000000123,
        maxSafeJs,
        -1,
        -24,
        -25,
        -256,
        -257,
        -65536,
        -65537,
        -twoPow32,
        -maxSafeJs,
      ];
      if (!identical(1.0, 1)) {
        final maxInt64 = 0x7fffffff * twoPow32 + 0xffffffff;
        final minInt64 = -maxInt64 - 1;
        values.addAll([maxInt64, minInt64]);
      }

      final intListCodec = Codable<List<int>>.fromFunctions(
        decode: (d) => [for (final u = d.unkeyed(); u.moveNext();) u.readInt()],
        encode: (list, e) {
          final u = e.unkeyed(length: list.length);
          for (final v in list) {
            u.encodeInt(v);
          }
        },
      );

      final bytes = CborCodableEncoder.encode(values, intListCodec);
      final decoded = CborCodableDecoder.decode(bytes, intListCodec);
      check(decoded).deepEquals(values);
    });

    test('rejects uint64 values exceeding signed 64-bit or JS 53-bit range', () {
      // 0x1b followed by 0xffffffffffffffff (2^64 - 1) overflows on all targets
      final maxUint64 = Uint8List.fromList([
        0x1b,
        0xff,
        0xff,
        0xff,
        0xff,
        0xff,
        0xff,
        0xff,
        0xff,
      ]);
      check(
        () => CborCodableDecoder.decode<int>(
          maxUint64,
          Decodable.fromFunction((d) => d.singleValue().readInt()),
        ),
      ).throws<CodableException>();

      if (identical(1.0, 1)) {
        // 2^53 (hi = 0x00200000, lo = 0) exceeds JS safe integer precision
        final aboveJsSafe = Uint8List.fromList([
          0x1b,
          0x00,
          0x20,
          0x00,
          0x00,
          0x00,
          0x00,
          0x00,
          0x00,
        ]);
        // -2^53 (-1 - 0x1fffffffffffff = -9007199254740992 < MIN_SAFE_INTEGER)
        final minusTwoPow53 = Uint8List.fromList([
          0x3b,
          0x00,
          0x1f,
          0xff,
          0xff,
          0xff,
          0xff,
          0xff,
          0xff,
        ]);
        for (final unsafe in [aboveJsSafe, minusTwoPow53]) {
          check(
            () => CborCodableDecoder.decode<int>(
              unsafe,
              Decodable.fromFunction((d) => d.singleValue().readInt()),
            ),
          ).throws<CodableException>();
          check(
            () => CborCodableDecoder.decode<num>(
              unsafe,
              Decodable.fromFunction((d) => d.singleValue().readNum()),
            ),
          ).throws<CodableException>();
        }
      } else {
        const twoPow32 = 0x100000000;
        final minusTwoPow53Bytes = Uint8List.fromList([
          0x3b,
          0x00,
          0x1f,
          0xff,
          0xff,
          0xff,
          0xff,
          0xff,
          0xff,
        ]);
        check(
          CborCodableDecoder.decode<int>(
            minusTwoPow53Bytes,
            Decodable.fromFunction((d) => d.singleValue().readInt()),
          ),
        ).equals(-(0x200000 * twoPow32));
      }
    });
  });
}

void _registerFloatAndZeroCopyTests() {
  group('RFC 8949 float16/float32/float64 and zero-copy Uint8List views', () {
    test('decodes positive, negative, subnormal, inf, and NaN float16s', () {
      // [0.0, -0.0, smallest subnormal 0x0001, -1.0 (0xbc00), 65504.0 (0x7bff),
      //  +inf (0x7c00), -inf (0xfc00), NaN (0x7e00)]
      final payload = Uint8List.fromList([
        0x88,
        0xf9,
        0x00,
        0x00,
        0xf9,
        0x80,
        0x00,
        0xf9,
        0x00,
        0x01,
        0xf9,
        0xbc,
        0x00,
        0xf9,
        0x7b,
        0xff,
        0xf9,
        0x7c,
        0x00,
        0xf9,
        0xfc,
        0x00,
        0xf9,
        0x7e,
        0x00,
      ]);
      final decoded = CborCodableDecoder.decode<List<double>>(
        payload,
        Decodable.fromFunction(
          (d) => [for (final u = d.unkeyed(); u.moveNext();) u.readDouble()],
        ),
      );
      check(decoded[0]).equals(0.0);
      check(decoded[1].isNegative).isTrue;
      check(decoded[2]).isGreaterThan(0.0);
      check(decoded[3]).equals(-1.0);
      check(decoded[4]).equals(65504.0);
      check(decoded[5]).equals(double.infinity);
      check(decoded[6]).equals(double.negativeInfinity);
      check(decoded[7].isNaN).isTrue;
    });

    test(
      'returns zero-copy sublistView over input buffer for Major Type 2',
      () {
        final raw = Uint8List.fromList([11, 22, 33, 44, 55]);
        final cbor = CborCodableEncoder.encode<Uint8List>(
          raw,
          Encodable.fromFunction((v, e) => e.singleValue().encodeBytes(v)),
        );
        final view = CborCodableDecoder.decode<Uint8List>(
          cbor,
          Decodable.fromFunction((d) {
            check(d.isHumanReadable).isFalse;
            check(d.peekKind()).equals(ValueKind.bytes);
            return d.singleValue().readBytes();
          }),
        );
        check(view).deepEquals(raw);
        check(view.offsetInBytes).equals(1);
        cbor[1] = 99;
        check(view[0]).equals(99);
      },
    );
  });
}

void _registerCursorDrainAndEncoderErrorTests() {
  group(
    'Streaming cursor auto-draining, MappedDecoder, and encoder guards',
    () {
      test('drains partially consumed nested arrays and maps cleanly', () {
        // Outer array: [ [10, 20, 30], {1: "a", 2: "b"}, 99 ]
        final encoded = CborCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) {
            final outer = e.unkeyed(length: 3);
            final innerArr = outer.nestedEncoder().unkeyed(length: 3);
            innerArr
              ..encodeInt(10)
              ..encodeInt(20)
              ..encodeInt(30);
            final innerMap = outer.nestedEncoder().map(length: 2);
            innerMap.keyEncoder().singleValue().encodeInt(1);
            innerMap.valueEncoder().singleValue().encodeString('a');
            innerMap.keyEncoder().singleValue().encodeInt(2);
            innerMap.valueEncoder().singleValue().encodeString('b');
            outer.encodeInt(99);
          }),
        );

        final result = CborCodableDecoder.decode<(int, int, int)>(
          encoded,
          Decodable.fromFunction((d) {
            final outer = d.unkeyed();
            check(outer.moveNext()).isTrue;
            final innerArr = outer.nestedDecoder().unkeyed();
            check(innerArr.moveNext()).isTrue;
            final firstElem = innerArr.readInt(); // leave 20, 30 unread!

            check(outer.moveNext()).isTrue;
            final innerMap = outer.nestedDecoder().map();
            check(innerMap.moveNextEntry()).isTrue;
            final firstMapKey = innerMap
                .keyDecoder()
                .singleValue()
                .readInt(); // leave value & entry 2 unread!

            check(outer.moveNext()).isTrue;
            final trailing = outer.readInt();
            return (firstElem, firstMapKey, trailing);
          }),
        );
        check(result).equals((10, 1, 99));
      });

      test('supports MappedDecoder random access and skips non-text keys', () {
        // Map of 3 entries: { 7: [1, 2], "target": 42, "flag": true }
        final cbor = Uint8List.fromList([
          0xa3,
          0x07,
          0x82,
          0x01,
          0x02,
          0x66,
          ...utf8.encode('target'),
          0x18,
          42,
          0x64,
          ...utf8.encode('flag'),
          0xf5,
        ]);
        final decoder = CborCodableDecoder.fromBytes(cbor);
        final mapped = decoder.mapped();
        check(mapped.containsKey('target')).isTrue;
        check(mapped.containsKey('absent')).isFalse;
        check(mapped.readInt('target')).equals(42);
        check(mapped.readBool('flag')).isTrue;

        // Rewind handoff to KeyedDecoder skips integer key 7 cleanly
        final opts = KeyOptions(const ['target']);
        final keyed = decoder.keyed(options: opts);
        final indices = <int>[];
        while (keyed.moveNextKey()) {
          final idx = keyed.selectKeyIndex(opts);
          indices.add(idx);
          if (idx == 0) {
            check(keyed.readInt()).equals(42);
          } else {
            keyed.skipValue();
          }
        }
        check(indices).deepEquals([-1, 0, -1]);
      });

      test(
        'validates fixed container lengths and dangling MapEncoder keys',
        () {
          check(
            () => CborCodableEncoder.encode<void>(
              null,
              Encodable.fromFunction((_, e) {
                e.keyed(length: 2).encodeInt('onlyOne', 1);
              }),
            ),
          ).throws<CodableException>();

          check(
            () => CborCodableEncoder.encode<void>(
              null,
              Encodable.fromFunction((_, e) {
                e.unkeyed(length: 2).encodeInt(1);
              }),
            ),
          ).throws<CodableException>();

          check(
            () => CborCodableEncoder.encode<void>(
              null,
              Encodable.fromFunction((_, e) {
                final m = e.map();
                m.keyEncoder().singleValue().encodeInt(1);
              }),
            ),
          ).throws<CodableException>();

          check(
                () => CborCodableEncoder.encode<void>(
                  null,
                  Encodable.fromFunction((_, e) {
                    e.unkeyed(length: -1);
                  }),
                ),
              )
              .throws<CodableException>()
              .has('actualValue', (e) => e.actualValue)
              .equals(-1);

          if (identical(1, 1.0)) {
            const overSafe = 0x200000 * 0x100000000;
            for (final badInt in <int>[overSafe, -overSafe]) {
              check(
                    () => CborCodableEncoder.encode<int>(
                      badInt,
                      Encodable.fromFunction(
                        (v, e) => e.singleValue().encodeInt(v),
                      ),
                    ),
                  )
                  .throws<CodableException>()
                  .has('actualValue', (e) => e.actualValue)
                  .equals(badInt);
            }
          }
        },
      );

      test('skips unconsumed nestedDecoder and drains singleValue.decode partial reads', () {
        // [[1, 2], [3, 4], 99]
        final arrBytes = Uint8List.fromList([
          0x83,
          0x82,
          0x01,
          0x02,
          0x82,
          0x03,
          0x04,
          0x18,
          0x63,
        ]);
        final arrOut = CborCodableDecoder.decode<(ValueKind, int, int)>(
          arrBytes,
          Decodable.fromFunction((d) {
            final u = d.unkeyed();
            check(u.moveNext()).isTrue;
            final peeked = u.nestedDecoder().peekKind();

            check(u.moveNext()).isTrue;
            final partial = u.nestedDecoder().singleValue().decode<int>(
              Decodable.fromFunction((d2) {
                final u2 = d2.unkeyed();
                check(u2.moveNext()).isTrue;
                return u2.readInt(); // leaves 4 unread!
              }),
            );

            check(u.moveNext()).isTrue;
            final last = u.readInt();
            check(u.moveNext()).isFalse;
            return (peeked, partial, last);
          }),
        );
        check(arrOut).equals((ValueKind.list, 3, 99));

        // {"skipPeek": [1, 2], "partial": {"a": 7, "b": 8}, "tail": 42}
        final mapBytes = CborCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) {
            final k = e.keyed(length: 3);
            k.encodeIntList('skipPeek', const [1, 2]);
            k.nestedEncoder('partial').keyed(length: 2)
              ..encodeInt('a', 7)
              ..encodeInt('b', 8);
            k.encodeInt('tail', 42);
          }),
        );
        final mapOut = CborCodableDecoder.decode<(ValueKind, int, int)>(
          mapBytes,
          Decodable.fromFunction((d) {
            final k = d.keyed();
            check(k.nextKey()).equals('skipPeek');
            final peeked = k.nestedDecoder().peekKind();

            check(k.nextKey()).equals('partial');
            final partial = k.nestedDecoder().singleValue().decode<int>(
              Decodable.fromFunction((d2) {
                final k2 = d2.keyed();
                check(k2.nextKey()).equals('a');
                return k2.readInt(); // leaves "b": 8 unread!
              }),
            );

            check(k.nextKey()).equals('tail');
            final tail = k.readInt();
            check(k.moveNextKey()).isFalse;
            return (peeked, partial, tail);
          }),
        );
        check(mapOut).equals((ValueKind.list, 7, 42));
      });

      test('rejects unwritten nested/key/value encoder slots and lone UTF-16 surrogates', () {
        for (final badEncode in <void Function(Encoder)>[
          (e) => e.keyed().nestedEncoder('unwritten'),
          (e) {
            final k = e.keyed();
            k.nestedEncoder('unwritten');
            k.encodeInt('next', 1);
          },
          (e) => e.unkeyed().nestedEncoder(),
          (e) {
            final u = e.unkeyed();
            u.nestedEncoder();
            u.encodeInt(1);
          },
          (e) {
            final m = e.map();
            m.keyEncoder();
            m.valueEncoder().singleValue().encodeInt(1);
          },
          (e) {
            final m = e.map();
            m.keyEncoder().singleValue().encodeInt(1);
            m.valueEncoder();
          },
          (e) {
            final m = e.map();
            m.keyEncoder().singleValue().encodeInt(1);
            m.valueEncoder();
            m.keyEncoder().singleValue().encodeInt(2);
          },
        ]) {
          check(
            () => CborCodableEncoder.encode<void>(
              null,
              Encodable.fromFunction((_, e) => badEncode(e)),
            ),
          ).throws<CodableException>();
        }

        final validEmoji = CborCodableEncoder.encode<String>(
          'hello 🚀 𝄞',
          Encodable.fromFunction((v, e) => e.singleValue().encodeString(v)),
        );
        check(
          CborCodableDecoder.decode<String>(
            validEmoji,
            Decodable.fromFunction((d) => d.singleValue().readString()),
          ),
        ).equals('hello 🚀 𝄞');

        for (final bad in const <String>[
          '\uD800',
          'prefix\uDBFFsuffix',
          '\uDC00',
          'end\uDFFF',
          '\uDC00\uD800',
        ]) {
          check(
                () => CborCodableEncoder.encode<String>(
                  bad,
                  Encodable.fromFunction(
                    (v, e) => e.singleValue().encodeString(v),
                  ),
                ),
              )
              .throws<CodableException>()
              .has('actualValue', (e) => e.actualValue)
              .equals(bad);

          check(
                () => CborCodableEncoder.encode<String>(
                  bad,
                  Encodable.fromFunction(
                    (v, e) => e.keyed(length: 1).encodeInt(v, 1),
                  ),
                ),
              )
              .throws<CodableException>()
              .has('actualValue', (e) => e.actualValue)
              .equals(bad);
        }
      });
    },
  );
}

void _registerDepthLimitAndSiblingTests() {
  group('CBOR maxCborDepth = 64 & sibling non-accumulation', () {
    Uint8List nestedArrays(int depth) =>
        Uint8List.fromList([...List<int>.filled(depth, 0x81), 0x17]);

    Uint8List nestedMaps(int depth) => Uint8List.fromList([
      for (var i = 0; i < depth; i++) ...const [0xa1, 0x61, 0x6b],
      0x17,
    ]);

    int readNestedArrays(Decoder d, int remaining) {
      if (remaining == 0) return d.singleValue().readInt();
      final u = d.unkeyed();
      check(u.moveNext()).isTrue;
      return readNestedArrays(u.nestedDecoder(), remaining - 1);
    }

    int readNestedKeyed(Decoder d, int remaining) {
      if (remaining == 0) return d.singleValue().readInt();
      final k = d.keyed();
      check(k.moveNextKey()).isTrue;
      check(k.nextKey()).equals('k');
      return readNestedKeyed(k.nestedDecoder(), remaining - 1);
    }

    int readNestedMapped(Decoder d, int remaining) {
      if (remaining == 0) return d.singleValue().readInt();
      return readNestedMapped(d.mapped().nestedDecoder('k'), remaining - 1);
    }

    int readNestedMap(Decoder d, int remaining) {
      if (remaining == 0) return d.singleValue().readInt();
      final m = d.map();
      check(m.moveNextEntry()).isTrue;
      check(m.keyDecoder().singleValue().readString()).equals('k');
      return readNestedMap(m.valueDecoder(), remaining - 1);
    }

    test('allows 64-deep containers and rejects 65-deep on decode, skip, and encode', () {
      check(maxCborDepth).equals(64);

      // Unkeyed, keyed, mapped, and map at depth 64 succeed; depth 65 throws
      check(
        CborCodableDecoder.decode<int>(
          nestedArrays(64),
          Decodable.fromFunction((d) => readNestedArrays(d, 64)),
        ),
      ).equals(23);
      check(
        () => CborCodableDecoder.decode<int>(
          nestedArrays(65),
          Decodable.fromFunction((d) => readNestedArrays(d, 65)),
        ),
      ).throws<CodableException>();

      for (final readerFn in <int Function(Decoder, int)>[
        readNestedKeyed,
        readNestedMapped,
        readNestedMap,
      ]) {
        check(
          CborCodableDecoder.decode<int>(
            nestedMaps(64),
            Decodable.fromFunction((d) => readerFn(d, 64)),
          ),
        ).equals(23);
        check(
          () => CborCodableDecoder.decode<int>(
            nestedMaps(65),
            Decodable.fromFunction((d) => readerFn(d, 65)),
          ),
        ).throws<CodableException>();
      }

      // Direct CborReader.skipItem and cursor skipElement at depth 64 vs 65
      final r64 = CborReader(nestedArrays(64));
      r64.skipItem();
      check(r64.offset).equals(65);
      check(() => CborReader(nestedArrays(65)).skipItem())
          .throws<CodableException>();
      check(() => CborReader(nestedMaps(65)).skipItem())
          .throws<CodableException>();

      final skipOk = Uint8List.fromList([0x82, ...nestedArrays(63), 0x07]);
      check(
        CborCodableDecoder.decode<int>(
          skipOk,
          Decodable.fromFunction((d) {
            final u = d.unkeyed();
            u.moveNext();
            u.skipElement();
            u.moveNext();
            return u.readInt();
          }),
        ),
      ).equals(7);

      final skipTooDeep = Uint8List.fromList([0x82, ...nestedArrays(64), 0x07]);
      check(
        () => CborCodableDecoder.decode<int>(
          skipTooDeep,
          Decodable.fromFunction((d) {
            final u = d.unkeyed();
            u.moveNext();
            u.skipElement();
            u.moveNext();
            return u.readInt();
          }),
        ),
      ).throws<CodableException>();

      // Encoder allows depth 64 and rejects depth 65 across unkeyed, keyed, map
      void encodeNestedArrays(Encoder e, int remaining) {
        if (remaining == 0) {
          e.singleValue().encodeInt(23);
          return;
        }
        encodeNestedArrays(e.unkeyed(length: 1).nestedEncoder(), remaining - 1);
      }

      void encodeNestedKeyed(Encoder e, int remaining) {
        if (remaining == 0) {
          e.singleValue().encodeInt(23);
          return;
        }
        encodeNestedKeyed(e.keyed(length: 1).nestedEncoder('k'), remaining - 1);
      }

      void encodeNestedMap(Encoder e, int remaining) {
        if (remaining == 0) {
          e.singleValue().encodeInt(23);
          return;
        }
        final m = e.map(length: 1);
        m.keyEncoder().singleValue().encodeString('k');
        encodeNestedMap(m.valueEncoder(), remaining - 1);
      }

      check(
        CborCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) => encodeNestedArrays(e, 64)),
        ),
      ).deepEquals(nestedArrays(64));
      check(
        () => CborCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) => encodeNestedArrays(e, 65)),
        ),
      ).throws<CodableException>();
      check(
        CborCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) => encodeNestedKeyed(e, 64)),
        ),
      ).deepEquals(nestedMaps(64));
      check(
        () => CborCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) => encodeNestedKeyed(e, 65)),
        ),
      ).throws<CodableException>();
      check(
        CborCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) => encodeNestedMap(e, 64)),
        ),
      ).deepEquals(nestedMaps(64));
      check(
        () => CborCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) => encodeNestedMap(e, 65)),
        ),
      ).throws<CodableException>();

      // Fuzz target roundtrips depth 64 and cleanly catches depth 65..256
      fuzzTarget(nestedArrays(64));
      fuzzTarget(nestedArrays(65));
      fuzzTarget(nestedArrays(256));
    });

    test(
      'does not accumulate depth across >100 sequential sibling containers',
      () {
        const siblingCount = 150;
        // Encode 150 sequential sibling maps inside an unknown-length array (patches 1-byte header)
        final bytes = CborCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) {
            final outer = e
                .unkeyed(); // tests patchHeader for count = 150 (24..255)
            for (var i = 0; i < siblingCount; i++) {
              outer.nestedEncoder().keyed()
                ..encodeInt('idx', i)
                ..encodeList<int>(
                  'pair',
                  [i, i + 1],
                  Encodable.fromFunction(
                    (v, ie) => ie.singleValue().encodeInt(v),
                  ),
                );
            }
          }),
        );

        final reader = CborReader(bytes);
        reader.skipItem();
        check(reader.offset).equals(bytes.length);

        final sum = CborCodableDecoder.decode<int>(
          bytes,
          Decodable.fromFunction((d) {
            final u = d.unkeyed();
            check(u.length).equals(siblingCount);
            var total = 0;
            for (var i = 0; u.moveNext(); i++) {
              if (i.isEven) {
                final m = u.nestedDecoder().mapped();
                total += m.readInt('idx');
              } else {
                final k = u.nestedDecoder().keyed();
                while (k.moveNextKey()) {
                  if (k.nextKey() == 'idx') {
                    total += k.readInt();
                  } else {
                    k.skipValue();
                  }
                }
              }
            }
            return total;
          }),
        );
        check(sum).equals((siblingCount - 1) * siblingCount ~/ 2);

        // Also test patchHeader for >255 entries (2-byte patched header)
        final map300 = CborCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) {
            final k = e.keyed();
            for (var i = 0; i < 300; i++) {
              k.encodeInt('k$i', i);
            }
          }),
        );
        final mapped300 = CborCodableDecoder.fromBytes(map300).mapped();
        check(mapped300.readInt('k0')).equals(0);
        check(mapped300.readInt('k299')).equals(299);
      },
    );
  });
}

void _registerMalformedAndFuzzSmokeTests() {
  group('Malformed CBOR bounds, invalid UTF-8, and fuzz target smoke run', () {
    test('throws CodableException without OOM on truncated huge headers', () {
      final malformedVectors = <List<int>>[
        const [], // empty
        const [0x9f, 0x01, 0xff], // indefinite array
        const [0xbf, 0x61, 0x61, 0x01, 0xff], // indefinite map
        const [0x5f, 0xff], // indefinite bstr
        const [0x9a, 0x7f, 0xff, 0xff, 0xff], // 2B-element array in 5 bytes
        const [0xba, 0x7f, 0xff, 0xff, 0xff], // 2B-entry map in 5 bytes
        const [0x5a, 0x7f, 0xff, 0xff, 0xff], // 2GB bstr in 5 bytes
        const [0x7a, 0x7f, 0xff, 0xff, 0xff], // 2GB tstr in 5 bytes
        const [0x62, 0xc3, 0x28], // invalid UTF-8 in text string
        const [0xc0, 0x00], // unsupported Major Type 6 tag
        const [0xf8, 0x20], // unsupported Major Type 7 simple value
        const [0x1a, 0x00, 0x01], // truncated uint32
        const [0xfb, 0x3f, 0xf0], // truncated float64
      ];

      for (final vec in malformedVectors) {
        final bytes = Uint8List.fromList(vec);
        // fuzzTarget verifies only CodableException is thrown (never RangeError/OOM)
        fuzzTarget(bytes);
        check(
          () => CborCodableDecoder.decode<Object?>(
            bytes,
            const Decodable.fromFunction(_decodeAnyMalformedProbe),
          ),
        ).throws<CodableException>();
      }
    });

    test('executes cbor_fuzz target cleanly on valid composite corpus', () {
      final validBytes = CborCodableEncoder.encode(
        CborEnvelope(
          id: 77,
          body: Uint8List.fromList([1, 2, 3]),
          headers: const {200: 'ok'},
          metrics: const [3.14],
        ),
        const CborEnvelopeCodable(),
      );
      fuzzTarget(Uint8List(0));
      fuzzTarget(validBytes);
      // -2^53 negative uint64 and integral/signed-zero float32/float64 seeds
      fuzzTarget(
        Uint8List.fromList(const [
          0x3b,
          0x00,
          0x1f,
          0xff,
          0xff,
          0xff,
          0xff,
          0xff,
          0xff,
        ]),
      );
      fuzzTarget(Uint8List.fromList(const [0xfa, 0x60, 0xad, 0x78, 0xec]));
      fuzzTarget(Uint8List.fromList(const [0xfa, 0x80, 0x00, 0x00, 0x00]));

      final instEnc = CborCodableEncoder(
        initialCapacity: 16,
        userInfo: const {'ctx': 1},
      );
      check(instEnc.userInfo['ctx']).equals(1);
      instEnc.keyed(length: 1).encodeInt('k', 7);
      final instBytes = instEnc.toBytes();
      check(
        CborCodableDecoder.decode<int>(
          instBytes,
          Decodable.fromFunction((d) => d.mapped().readInt('k')),
        ),
      ).equals(7);
    });

    test(
      'rejects trailing garbage bytes after root value in decode()',
      _testCborTrailingGarbageBytes,
    );
    test(
      'restores CborReader.offset when mid-token read fails',
      _testCborReaderOffsetRestore,
    );
    test(
      'rejects invalid UTF-8 on unknown/skipped CBOR text keys while allowing raw bstr',
      _testCborInvalidUtf8SkippedKeys,
    );
    test(
      'rejects calling root container/singleValue twice on CborCodableEncoder',
      _testCborDoubleRootEncodeRejected,
    );
  });
}

void _testCborTrailingGarbageBytes() {
  // {"a": 1} + trailing garbage 0xff, 0xff
  final mapWithTrailing = Uint8List.fromList([
    0xa1,
    0x61,
    0x61,
    0x01,
    0xff,
    0xff,
  ]);
  final trailingCases = <(Uint8List, Object? Function(Decoder))>[
    (mapWithTrailing, (d) => d.mapped().readInt('a')),
    (
      mapWithTrailing,
      (d) {
        final k = d.keyed();
        check(k.nextKey()).equals('a');
        return k.readInt();
      },
    ),
    (Uint8List.fromList([0x01, 0x02]), (d) => d.singleValue().readInt()),
    (
      Uint8List.fromList([0x81, 0x01, 0x00]),
      (d) => [for (final u = d.unkeyed(); u.moveNext();) u.readInt()],
    ),
  ];
  for (final (payload, decode) in trailingCases) {
    check(
          () => CborCodableDecoder.decode<Object?>(
            payload,
            Decodable.fromFunction(decode),
          ),
        )
        .throws<CodableException>()
        .has('message', (e) => e.message)
        .contains('trailing');
  }

  // Empty payload must be rejected even when Decodable does not touch decoder.
  check(
    () => CborCodableDecoder.decode<int>(
      Uint8List(0),
      Decodable.fromFunction((_) => 42),
    ),
  ).throws<CodableException>();
}

void _testCborReaderOffsetRestore() {
  final truncInt = CborReader(Uint8List.fromList([0x01, 0x1a, 0x00, 0x01]));
  check(truncInt.readInt()).equals(1);
  check(truncInt.readInt).throws<CodableException>();
  check(truncInt.offset).equals(1);

  final badUtf8 = Uint8List.fromList([0x62, 0xff, 0xfe]);
  final zeroOffsetCases = <(Uint8List, void Function(CborReader))>[
    (Uint8List.fromList([0xfb, 0x3f, 0xf0]), (r) => r.readDouble()),
    (Uint8List.fromList([0x9a, 0x00]), (r) => r.readContainerLength(4)),
    (
      Uint8List.fromList([
        0x1b,
        0xff,
        0xff,
        0xff,
        0xff,
        0xff,
        0xff,
        0xff,
        0xff,
      ]),
      (r) => r.readInt(),
    ),
    // Byte-array fallback [1, 256] fails on out-of-range element 1.
    (Uint8List.fromList([0x82, 0x01, 0x19, 0x01, 0x00]), (r) => r.readBytes()),
    (badUtf8, (r) => r.readString()),
    (badUtf8, (r) => r.selectString(KeyOptions(const ['a']))),
    (badUtf8, (r) => r.readTextStringSpan()),
    (badUtf8, (r) => r.skipItem()),
  ];
  for (final (payload, read) in zeroOffsetCases) {
    final reader = CborReader(payload);
    check(() => read(reader)).throws<CodableException>();
    check(reader.offset).equals(0);
  }
}

int _decodeKeyedFieldA(Decoder d, KeyOptions opts) {
  final k = d.keyed(options: opts);
  var a = 0;
  while (k.moveNextKey()) {
    if (k.selectKeyIndex(opts) == 0) {
      a = k.readInt();
    } else {
      k.skipValue();
    }
  }
  return a;
}

void _testCborInvalidUtf8SkippedKeys() {
  final opts = KeyOptions(const ['a']);
  final decodeA = Decodable<int>.fromFunction(
    (d) => _decodeKeyedFieldA(d, opts),
  );
  final invalidPayloads = <Uint8List>[
    // { <bad UTF-8>: 1 }
    Uint8List.fromList([0xa1, 0x62, 0xff, 0xfe, 0x01]),
    // { "skip": <bad UTF-8>, "a": 2 }
    Uint8List.fromList([
      0xa2,
      0x64,
      ...utf8.encode('skip'),
      0x62,
      0xff,
      0xfe,
      0x61,
      0x61,
      0x02,
    ]),
    // { "skip": [<bad UTF-8>], "a": 2 }
    Uint8List.fromList([
      0xa2,
      0x64,
      ...utf8.encode('skip'),
      0x81,
      0x62,
      0xff,
      0xfe,
      0x61,
      0x61,
      0x02,
    ]),
    // { "skip": {<bad UTF-8>: 1}, "a": 2 }
    Uint8List.fromList([
      0xa2,
      0x64,
      ...utf8.encode('skip'),
      0xa1,
      0x62,
      0xff,
      0xfe,
      0x01,
      0x61,
      0x61,
      0x02,
    ]),
  ];
  for (final payload in invalidPayloads) {
    check(() => CborCodableDecoder.decode<int>(payload, decodeA))
        .throws<CodableException>();
  }

  final badKeyThenGood = Uint8List.fromList([
    0xa2,
    0x62,
    0xff,
    0xfe,
    0x01,
    0x61,
    0x61,
    0x02,
  ]);
  check(
    () => CborCodableDecoder.decode<int>(
      badKeyThenGood,
      Decodable.fromFunction((d) => d.mapped().readInt('a')),
    ),
  ).throws<CodableException>();

  final validBinarySkip = Uint8List.fromList([
    0xa2,
    0x64,
    ...utf8.encode('blob'),
    0x42,
    0xff,
    0xfe,
    0x61,
    0x61,
    0x07,
  ]);
  check(CborCodableDecoder.decode<int>(validBinarySkip, decodeA)).equals(7);
}

void _testCborDoubleRootEncodeRejected() {
  final firstOpens = <void Function(CborCodableEncoder)>[
    (e) => e.keyed(length: 1).encodeInt('a', 1),
    (e) => e.unkeyed(length: 1).encodeInt(1),
    (e) => e.map(length: 0),
    (e) => e.singleValue().encodeInt(1),
  ];
  final secondOpens = <void Function(CborCodableEncoder)>[
    (e) => e.keyed(length: 0),
    (e) => e.unkeyed(length: 0),
    (e) => e.map(length: 0),
    (e) => e.singleValue(),
  ];
  for (final first in firstOpens) {
    for (final second in secondOpens) {
      final encoder = CborCodableEncoder();
      first(encoder);
      check(() => second(encoder)).throws<CodableException>();
    }
  }

  final sv = CborCodableEncoder().singleValue()..encodeInt(1);
  check(() => sv.encodeInt(2)).throws<CodableException>();

  final delegated = CborCodableEncoder.encode<int>(
    99,
    Encodable.fromFunction(
      (v, e) => e.singleValue().encode<int>(
        v,
        Encodable<int>.fromFunction(
          (inner, ie) => ie.keyed(length: 1).encodeInt('v', inner),
        ),
      ),
    ),
  );
  check(
    CborCodableDecoder.decode<int>(
      delegated,
      Decodable.fromFunction((d) => d.mapped().readInt('v')),
    ),
  ).equals(99);
}

Object? _decodeAnyMalformedProbe(Decoder d) => switch (d.peekKind()) {
  ValueKind.list => d.unkeyed().decodeFloat64List(),
  ValueKind.map => [
    for (final m = d.map(); m.moveNextEntry();)
      (
        m.keyDecoder().singleValue().readInt(),
        m.valueDecoder().singleValue().readInt(),
      ),
  ],
  ValueKind.string => d.singleValue().readString(),
  ValueKind.bytes => d.singleValue().readBytes(),
  ValueKind.number => d.singleValue().readDouble(),
  ValueKind.boolean => d.singleValue().readBool(),
  ValueKind.nullValue => () {
    d.singleValue().readNull();
    return null;
  }(),
};

void _registerStdlibAndNullableTests() {
  group('CBOR stdlib codecs, NullableCodable, and JsonValueCodable', () {
    test(
      'roundtrips NullableCodable, collections, and stdlib value codecs',
      _testCborStdlibAndNullable,
    );
    test(
      'roundtrips JsonValueCodable preserving native CBOR bytes and nulls',
      _testCborJsonValueCodable,
    );
  });
}

void _testCborStdlibAndNullable() {
  final nullableEnv = const CborEnvelopeCodable().nullable;
  final nullBytes = CborCodableEncoder.encode(null, nullableEnv);
  check(CborCodableDecoder.decode(nullBytes, nullableEnv)).isNull;

  final env = CborEnvelope(
    id: 7,
    body: Uint8List.fromList([1, 2, 3]),
    headers: const {1: 'ok'},
  );
  final envBytes = CborCodableEncoder.encode(env, nullableEnv);
  final decodedEnv = CborCodableDecoder.decode(envBytes, nullableEnv);
  check(decodedEnv).isNotNull().has('id', (e) => e.id).equals(7);

  final dt = DateTime.utc(2026, 11, 14, 2, 30, 45, 125);
  final uri = Uri.parse('https://example.com/cbor?a=1');
  const dur = Duration(milliseconds: 2500);
  final big = BigInt.parse('987654321098765432109876543210');

  check(
    CborCodableDecoder.decode(
      CborCodableEncoder.encode(dt, dateTimeCodable),
      dateTimeCodable,
    ),
  ).equals(dt);
  check(
    CborCodableDecoder.decode(
      CborCodableEncoder.encode(uri, uriCodable),
      uriCodable,
    ),
  ).equals(uri);
  check(
    CborCodableDecoder.decode(
      CborCodableEncoder.encode(dur, durationCodable),
      durationCodable,
    ),
  ).equals(dur);
  check(
    CborCodableDecoder.decode(
      CborCodableEncoder.encode(big, bigIntCodable),
      bigIntCodable,
    ),
  ).equals(big);

  const setCodec = SetCodable(intCodable);
  check(
    CborCodableDecoder.decode(
      CborCodableEncoder.encode({1, 2, 3}, setCodec),
      setCodec,
    ),
  ).deepEquals({1, 2, 3});

  const strMapCodec = MapCodable<String, int?>(
    stringCodable,
    NullableCodable(intCodable),
  );
  check(
    CborCodableDecoder.decode(
      CborCodableEncoder.encode({'a': 1, 'b': null}, strMapCodec),
      strMapCodec,
    ),
  ).deepEquals({'a': 1, 'b': null});

  const intMapCodec = MapCodable<int, List<int>?>(
    intCodable,
    NullableCodable(ListCodable(intCodable)),
  );
  check(
    CborCodableDecoder.decode(
      CborCodableEncoder.encode({
        1: [10, 20],
        2: null,
      }, intMapCodec),
      intMapCodec,
    ),
  ).deepEquals({
    1: [10, 20],
    2: null,
  });

  final badDateBytes = CborCodableEncoder.encode({
    'ts': 'not-a-date',
  }, const MapCodable(stringCodable, stringCodable));
  check(
    () => CborCodableDecoder.decode(
      badDateBytes,
      const MapCodable(stringCodable, dateTimeCodable),
    ),
  ).throws<CodableException>().which(
    .it()
      ..has('kind', (e) => e.kind).equals(CodableErrorKind.invalidValue)
      ..has('formattedPath', (e) => e.formattedPath).equals('ts'),
  );
}

void _testCborJsonValueCodable() {
  final raw = Uint8List.fromList([0xde, 0xad, 0xbe, 0xef]);
  final tree = <String, Object?>{
    'nil': null,
    'flag': false,
    'num': -42,
    'dbl': 1.5,
    'str': 'cbor',
    'bin': raw,
    'arr': <Object?>[
      1,
      null,
      'two',
      <String, Object?>{'nested': true},
    ],
  };
  final bytes = CborCodableEncoder.encode(tree, jsonValueCodable);
  final decoded = CborCodableDecoder.decode(bytes, jsonValueCodable);
  check(decoded).isA<Map<String, Object?>>();
  final map = decoded! as Map<String, Object?>;
  check(map['nil']).isNull;
  check(map['flag']).equals(false);
  check(map['num']).equals(-42);
  check(map['dbl']).equals(1.5);
  check(map['str']).equals('cbor');
  check(map['bin']).isA<Uint8List>().deepEquals(raw);
  check(map['arr']).isA<List<Object?>>().deepEquals(<Object?>[
    1,
    null,
    'two',
    <String, Object?>{'nested': true},
  ]);

  check(
    CborCodableDecoder.decode(
      CborCodableEncoder.encode(null, jsonValueCodable),
      jsonValueCodable,
    ),
  ).isNull;
}
