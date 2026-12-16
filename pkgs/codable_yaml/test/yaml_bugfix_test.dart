// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:checks/checks.dart';
import 'package:codable/codable_driver.dart';
import 'package:codable_yaml/codable_yaml.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

void main() {
  _registerJsIntFidelityTests();
  _registerAnchorTagAndCoercionParityTests();
  _registerFloatFormattingTests();
  _registerMapEncoderAndSurrogateTests();
  _registerSecurityAndDiagnosticTests();
  _registerStdlibAndNullableTests();
}

void _registerJsIntFidelityTests() {
  group('YAML JS 53-bit & VM/Wasm 64-bit integer fidelity', () {
    test(
      'enforces safe 53-bit int range on JS encode and 64-bit on VM/Wasm',
      () {
        const twoPow32 = 0x100000000;
        final maxSafeJs = 0x1fffff * twoPow32 + 0xffffffff;
        final minSafeJs = -maxSafeJs;

        final safeYaml = YamlCodableEncoder.encode<(int, int)>(
          (maxSafeJs, minSafeJs),
          Encodable.fromFunction((pair, e) {
            e.keyed(length: 2)
              ..encodeInt('max', pair.$1)
              ..encodeInt('min', pair.$2);
          }),
        );
        check(safeYaml).contains('max: 9007199254740991');
        check(safeYaml).contains('min: -9007199254740991');

        if (identical(1.0, 1)) {
          const twoPow53 = 0x200000 * twoPow32;
          for (final unsafe in <int>[twoPow53, -twoPow53]) {
            check(
                  () => YamlCodableEncoder.encode<int>(
                    unsafe,
                    Encodable.fromFunction(
                      (v, e) => e.singleValue().encodeInt(v),
                    ),
                  ),
                )
                .throws<CodableException>()
                .has('actualValue', (e) => e.actualValue)
                .equals(unsafe);

            check(
                  () => YamlCodableEncoder.encode<int>(
                    unsafe,
                    Encodable.fromFunction(
                      (v, e) => e.keyed(length: 1).encodeNullableInt('n', v),
                    ),
                  ),
                )
                .throws<CodableException>()
                .has('actualValue', (e) => e.actualValue)
                .equals(unsafe);

            check(
                  () => YamlCodableEncoder.encode<int>(
                    unsafe,
                    Encodable.fromFunction(
                      (v, e) => e.keyed(length: 1).encodeIntList('ns', [v]),
                    ),
                  ),
                )
                .throws<CodableException>()
                .has('actualValue', (e) => e.actualValue)
                .equals(unsafe);
          }
        } else {
          final overSafe = 0x200000 * twoPow32 + 1;
          final maxInt64 = 0x7fffffff * twoPow32 + 0xffffffff;
          final minInt64 = -maxInt64 - 1;
          final yaml64 = YamlCodableEncoder.encode<List<int>>(
            [overSafe, maxInt64, minInt64],
            Encodable.fromFunction(
              (list, e) => e.keyed(length: 1).encodeIntList('vals', list),
            ),
          );
          final decoded64 = YamlCodableDecoder.decode<List<int>>(
            yaml64,
            Decodable.fromFunction((d) => d.mapped().decodeIntList('vals')),
          );
          check(decoded64).deepEquals([overSafe, maxInt64, minInt64]);
        }
      },
    );

    test(
      'rejects >53-bit YAML integer literals on JS decode across formats',
      () {
        const twoPow32 = 0x100000000;
        final maxSafeJs = 0x1fffff * twoPow32 + 0xffffffff;

        for (final (literal, expected) in <(String, int)>[
          ('9007199254740991', maxSafeJs),
          ('-9007199254740991', -maxSafeJs),
          ('0x1fffffffffffff', maxSafeJs),
          ('0o377777777777777777', maxSafeJs),
        ]) {
          final parsed = YamlCodableDecoder.decode<int>(
            'v: $literal\n',
            Decodable.fromFunction((d) => d.mapped().readInt('v')),
          );
          check(parsed).equals(expected);
        }

        if (identical(1.0, 1)) {
          for (final unsafeLiteral in const <String>[
            '9007199254740992',
            '9007199254740993',
            '-9007199254740992',
            '-9007199254740993',
            '+9007199254740993',
            '9223372036854775807',
            '-9223372036854775808',
            '0x20000000000000',
            '-0x20000000000000',
            '0o400000000000000000',
            '-0o400000000000000000',
          ]) {
            check(
              () => YamlCodableDecoder.decode<int>(
                'v: $unsafeLiteral\n',
                Decodable.fromFunction((d) => d.mapped().readInt('v')),
              ),
            ).throws<YamlCodableException>();

            check(
              () => YamlCodableDecoder.decode<int>(
                '- $unsafeLiteral\n',
                Decodable.fromFunction((d) {
                  final u = d.unkeyed();
                  u.moveNext();
                  return u.readInt();
                }),
              ),
            ).throws<YamlCodableException>();

            check(
              () => YamlCodableDecoder.decode<int>(
                '"$unsafeLiteral": 1\n',
                Decodable.fromFunction((d) {
                  final m = d.map();
                  m.moveNextEntry();
                  return m.keyDecoder().singleValue().readInt();
                }),
              ),
            ).throws<YamlCodableException>();
          }
        }
      },
    );
  });
}

void _registerAnchorTagAndCoercionParityTests() {
  group(
    'YAML anchors, aliases, tags, comments, and string-to-int coercion',
    () {
      test(
        'decodes anchored, aliased, tagged, and commented integers and floats',
        () {
          final anchoredInt = YamlCodableDecoder.decode<(int, int, int)>(
            'a: &shared 42\nb: *shared\nz: &zero 0\n',
            Decodable.fromFunction((d) {
              final m = d.mapped();
              return (m.readInt('a'), m.readInt('b'), m.readInt('z'));
            }),
          );
          check(anchoredInt).equals((42, 42, 0));

          final taggedHex = YamlCodableDecoder.decode<int>(
            'a: !!int 0x1e\n',
            Decodable.fromFunction((d) => d.mapped().readInt('a')),
          );
          check(taggedHex).equals(30);

          final commentedAnchorInt = YamlCodableDecoder.decode<int>(
            'a: &k # comment mentioning 1.0e5\n  42\n',
            Decodable.fromFunction((d) => d.mapped().readInt('a')),
          );
          check(commentedAnchorInt).equals(42);

          const anchoredFloatYaml = 'a: &flt 1.0\nb: *flt\n';
          final anchoredFloat = YamlCodableDecoder.decode<(double, double)>(
            anchoredFloatYaml,
            Decodable.fromFunction((d) {
              final m = d.mapped();
              return (m.readDouble('a'), m.readDouble('b'));
            }),
          );
          check(anchoredFloat).equals((1.0, 1.0));

          for (final key in const ['a', 'b']) {
            check(
              () => YamlCodableDecoder.decode<int>(
                anchoredFloatYaml,
                Decodable.fromFunction((d) => d.mapped().readInt(key)),
              ),
            ).throws<YamlCodableException>();
          }

          check(
            YamlCodableDecoder.decode<double>(
              'a: !!float 42\n',
              Decodable.fromFunction((d) => d.mapped().readDouble('a')),
            ),
          ).equals(42.0);
          check(
            () => YamlCodableDecoder.decode<int>(
              'a: !!float 42\n',
              Decodable.fromFunction((d) => d.mapped().readInt('a')),
            ),
          ).throws<YamlCodableException>();

          if (identical(1.0, 1)) {
            for (final key in const ['a', 'b']) {
              check(
                () => YamlCodableDecoder.decode<int>(
                  'a: &unsafe # comment\n  9007199254740993\nb: *unsafe\n',
                  Decodable.fromFunction((d) => d.mapped().readInt(key)),
                ),
              ).throws<YamlCodableException>();
            }
          }
        },
      );

      test(
        'coerces quoted string map keys identically across VM, Wasm, and JS',
        () {
          int decodeSingleIntMapKey(String yaml) =>
              YamlCodableDecoder.decode<int>(
                yaml,
                Decodable.fromFunction((d) {
                  final m = d.map();
                  check(m.moveNextEntry()).isTrue;
                  return m.keyDecoder().singleValue().readInt();
                }),
              );

          check(decodeSingleIntMapKey('"42": "ok"\n')).equals(42);
          check(decodeSingleIntMapKey('"-42": "ok"\n')).equals(-42);
          check(decodeSingleIntMapKey('"0x1e": "ok"\n')).equals(30);
          check(decodeSingleIntMapKey('"-0x1e": "ok"\n')).equals(-30);

          for (final rejectedKey in const <String>[
            '0o10',
            '0b10',
            '1_000',
            '&a 42',
            '1.0',
          ]) {
            check(() => decodeSingleIntMapKey('"$rejectedKey": "ok"\n'))
                .throws<YamlCodableException>()
                .has('actualValue', (e) => e.actualValue)
                .equals(rejectedKey);
          }
        },
      );
    },
  );
}

void _registerFloatFormattingTests() {
  group('YAML float formatting (-0.0 and integral doubles on JS/VM/Wasm)', () {
    test('emits -0.0 and .0 suffix so floats roundtrip as floats on JS', () {
      final values = <double>[-0.0, 0.0, 1.0, -42.0, 1e25];
      final doubleListCodec = Codable<List<double>>.fromFunctions(
        decode: (d) => [
          for (final u = d.unkeyed(); u.moveNext();) u.readDouble(),
        ],
        encode: (list, e) {
          final u = e.unkeyed(length: list.length);
          for (final v in list) {
            u.encodeDouble(v);
          }
        },
      );

      for (final flow in const [false, true]) {
        final yaml = YamlCodableEncoder.encode(
          values,
          doubleListCodec,
          flow: flow,
        );
        check(yaml).contains('-0.0');
        check(yaml).contains('0.0');
        check(yaml).contains('1.0');
        check(yaml).contains('-42.0');

        final decoded = YamlCodableDecoder.decode(yaml, doubleListCodec);
        check(decoded[0]).equals(0.0);
        check(decoded[0].isNegative).isTrue;
        check(decoded[1]).equals(0.0);
        check(decoded[1].isNegative).isFalse;
        check(decoded[2]).equals(1.0);
        check(decoded[3]).equals(-42.0);
        check(decoded[4]).equals(1e25);

        // Verify YAML parses 1.0 as float (so readInt rejects it even on JS!)
        check(
          () => YamlCodableDecoder.decode<int>(
            YamlCodableEncoder.encode<double>(
              1.0,
              Encodable.fromFunction((v, e) => e.singleValue().encodeDouble(v)),
              flow: flow,
            ),
            Decodable.fromFunction((d) => d.singleValue().readInt()),
          ),
        ).throws<YamlCodableException>();
      }
    });
  });
}

void _registerMapEncoderAndSurrogateTests() {
  group('YAML MapEncoder invariants & lone UTF-16 surrogate rejection', () {
    test('rejects unwritten key, duplicate keyEncoder, missing key, and dangling key', () {
      // 1. valueEncoder() without keyEncoder()
      check(
        () => YamlCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) {
            e.map().valueEncoder();
          }),
        ),
      ).throws<CodableException>();

      // 2. keyEncoder() called without writing a key before valueEncoder()
      check(
        () => YamlCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) {
            final m = e.map();
            m.keyEncoder();
            m.valueEncoder();
          }),
        ),
      ).throws<CodableException>();

      // 3. keyEncoder() called twice without valueEncoder()
      check(
        () => YamlCodableEncoder.encode<void>(
          null,
          Encodable.fromFunction((_, e) {
            final m = e.map();
            m.keyEncoder().singleValue().encodeString('a');
            m.keyEncoder();
          }),
        ),
      ).throws<CodableException>();

      // 4. Finishes/emits YAML while a pending key has no encoded value (block & flow)
      for (final flow in const [false, true]) {
        check(
          () => YamlCodableEncoder.encode<void>(
            null,
            Encodable.fromFunction((_, e) {
              final m = e.map();
              m.keyEncoder().singleValue().encodeString('dangling');
            }),
            flow: flow,
          ),
        ).throws<CodableException>();

        check(
          () => YamlCodableEncoder.encode<void>(
            null,
            Encodable.fromFunction((_, e) {
              final m = e.map();
              m.keyEncoder().singleValue().encodeString('dangling');
              m.valueEncoder(); // opened but no value written
            }),
            flow: flow,
          ),
        ).throws<CodableException>();

        check(
          () => YamlCodableEncoder.encode<void>(
            null,
            Encodable.fromFunction((_, e) {
              final nested = e.keyed().nestedEncoder('inner').map();
              nested.keyEncoder().singleValue().encodeString('dangling');
            }),
            flow: flow,
          ),
        ).throws<CodableException>();
      }
    });

    test(
      'rejects unpaired UTF-16 surrogates while preserving valid emoji pairs',
      () {
        final validEmoji = YamlCodableEncoder.encode<String>(
          'hello 🚀 𝄞',
          Encodable.fromFunction((v, e) => e.singleValue().encodeString(v)),
        );
        check(
          YamlCodableDecoder.decode<String>(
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
                () => YamlCodableEncoder.encode<String>(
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
                () => YamlCodableEncoder.encode<String>(
                  bad,
                  Encodable.fromFunction(
                    (v, e) => e.keyed(length: 1).encodeString('k', v),
                  ),
                ),
              )
              .throws<CodableException>()
              .has('actualValue', (e) => e.actualValue)
              .equals(bad);

          check(
                () => YamlCodableEncoder.encode<String>(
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
      },
    );
  });
}

int _decodeNestedYamlList(Decoder decoder) {
  if (decoder.peekKind() == ValueKind.list) {
    final u = decoder.unkeyed();
    check(u.moveNext()).isTrue;
    return _decodeNestedYamlList(u.nestedDecoder());
  }
  return decoder.singleValue().readInt();
}

void _encodeNestedYamlList(int depth, Encoder encoder) {
  if (depth == 0) {
    encoder.singleValue().encodeInt(42);
    return;
  }
  _encodeNestedYamlList(depth - 1, encoder.unkeyed(length: 1).nestedEncoder());
}

void _registerSecurityAndDiagnosticTests() {
  group('YAML depth limits, alias-bomb budget, and diagnostics', () {
    test(
      'enforces depth limit of 64 on decode and fromNode',
      _testYamlDecodeDepthLimit,
    );
    test(
      'blocks exponential Billion Laughs alias bombs on decode and fromNode',
      _testYamlAliasBombBudget,
    );
    test(
      'allows large alias-free YAML decoded via singleValue().decode()',
      _testYamlLargeAliasFreeSingleValueDecode,
    );
    test(
      'enforces depth limit of 64 on encode in block and flow styles',
      _testYamlEncodeDepthLimit,
    );
    test(
      'never leaks container YamlNodes into CodableException.actualValue',
      _testYamlContainerActualValueNull,
    );
    test(
      'rejects >53-bit integer literals in readNum on JS',
      _testYamlReadNumJsSafeInt,
    );
    test(
      'quotes YAML 1.1 boolean-like y and n strings case-insensitively',
      _testYamlReservedYAndNQuoting,
    );
    test(
      'YamlCodableException.toString includes formattedPath when non-empty',
      _testYamlExceptionToStringPath,
    );
    test(
      'enrichCodableException preserves YamlCodableException span and kind',
      _testYamlEnrichPreservesSpanAndKind,
    );
  });
}

void _testYamlDecodeDepthLimit() {
  final depth64 = '${'[' * 64}42${']' * 64}\n';
  final decoded = YamlCodableDecoder.decode<int>(
    depth64,
    const Decodable.fromFunction(_decodeNestedYamlList),
  );
  check(decoded).equals(42);

  final depth65 = '${'[' * 65}42${']' * 65}\n';
  check(
        () => YamlCodableDecoder.decode<int>(
          depth65,
          const Decodable.fromFunction(_decodeNestedYamlList),
        ),
      )
      .throws<YamlCodableException>()
      .has('message', (e) => e.message)
      .contains('64');

  // Direct fromNode validates tree depth upfront.
  final deepNode = loadYamlNode(depth65);
  check(() => YamlCodableDecoder.fromNode(deepNode))
      .throws<YamlCodableException>()
      .has('message', (e) => e.message)
      .contains('64');
}

void _testYamlAliasBombBudget() {
  final sb = StringBuffer('a0: &a0 [1, 1]\n');
  for (var i = 1; i <= 20; i++) {
    sb.writeln('a$i: &a$i [*a${i - 1}, *a${i - 1}]');
  }
  final bombYaml = sb.toString();

  check(
        () => YamlCodableDecoder.decode<Object?>(
          bombYaml,
          Decodable.fromFunction((d) => d.mapped().readInt('a0')),
        ),
      )
      .throws<YamlCodableException>()
      .has('message', (e) => e.message)
      .contains('alias');

  final bombNode = loadYamlNode(bombYaml);
  check(() => YamlCodableDecoder.fromNode(bombNode))
      .throws<YamlCodableException>()
      .has('message', (e) => e.message)
      .contains('alias');

  // 3-level scalar-list alias bomb (20,000 expanded scalar visits from ~400 B)
  // must also be rejected immediately by both decode() and fromNode().
  final scalarBombYaml =
      'a0: &a0 [${List<String>.filled(100, '1').join(',')}]\n'
      'a1: &a1 [${List<String>.filled(10, '*a0').join(',')}]\n'
      'a2: [${List<String>.filled(20, '*a1').join(',')}]\n';
  check(
        () => YamlCodableDecoder.decode<Object?>(
          scalarBombYaml,
          Decodable.fromFunction((d) => d.mapped().nestedDecoder('a2')),
        ),
      )
      .throws<YamlCodableException>()
      .has('message', (e) => e.message)
      .contains('alias');

  final scalarBombNode = loadYamlNode(scalarBombYaml);
  check(() => YamlCodableDecoder.fromNode(scalarBombNode))
      .throws<YamlCodableException>()
      .has('message', (e) => e.message)
      .contains('alias');
}

void _testYamlLargeAliasFreeSingleValueDecode() {
  const count = 10050;
  final largeYaml = '[${List<String>.filled(count, '1').join(',')}]\n';
  final listDecodable = Decodable<List<int>>.fromFunction(
    (d) => [for (final u = d.unkeyed(); u.moveNext();) u.readInt()],
  );
  final result = YamlCodableDecoder.decode<List<int>>(
    largeYaml,
    Decodable.fromFunction((d) => d.singleValue().decode(listDecodable)),
  );
  check(result.length).equals(count);
  check(result.first).equals(1);
  check(result.last).equals(1);

  final fromNodeResult = YamlCodableDecoder.fromNode(loadYamlNode(largeYaml))
      .singleValue()
      .decode(listDecodable);
  check(fromNodeResult.length).equals(count);
}

void _testYamlEncodeDepthLimit() {
  for (final flow in const [false, true]) {
    final okYaml = YamlCodableEncoder.encode<int>(
      64,
      const Encodable.fromFunction(_encodeNestedYamlList),
      flow: flow,
    );
    check(
      YamlCodableDecoder.decode<int>(
        okYaml,
        const Decodable.fromFunction(_decodeNestedYamlList),
      ),
    ).equals(42);

    check(
          () => YamlCodableEncoder.encode<int>(
            65,
            const Encodable.fromFunction(_encodeNestedYamlList),
            flow: flow,
          ),
        )
        .throws<CodableException>()
        .has('message', (e) => e.message)
        .contains('64');
  }
}

void _testYamlContainerActualValueNull() {
  final cases = <(String, String, void Function(Decoder))>[
    ('a: 1\nb: 2\n', 'YamlMap', (d) => d.singleValue().readInt()),
    (
      'a: {nested: 1}\n',
      'YamlMap',
      (d) {
        final k = d.keyed();
        k.moveNextKey();
        k.nextKey();
        k.readNull();
      },
    ),
    ('[1, 2]\n', 'YamlList', (d) => d.singleValue().readNull()),
    ('[1, 2]\n', 'YamlList', (d) => d.keyed()),
    ('a: 1\n', 'YamlMap', (d) => d.unkeyed()),
    ('? [1, 2]\n: 3\n', 'YamlList', (d) => d.keyed().nextKey()),
  ];
  for (final (yaml, expectedActualType, decode) in cases) {
    check(
      () =>
          YamlCodableDecoder.decode<void>(yaml, Decodable.fromFunction(decode)),
    ).throws<YamlCodableException>().which(
      .it()
        ..has('actualValue', (e) => e.actualValue).isNull
        ..has('message', (e) => e.message).contains('got $expectedActualType')
        ..has('message', (e) => e.message).not(.it()..contains('got Null')),
    );
  }
}

void _testYamlReadNumJsSafeInt() {
  check(
    YamlCodableDecoder.decode<num>(
      'v: 1e25\n',
      Decodable.fromFunction((d) => d.mapped().readNum('v')),
    ),
  ).equals(1e25);

  if (!identical(1.0, 1)) return;
  for (final unsafe in const [
    '9007199254740992',
    '9007199254740993',
    '-9007199254740993',
    '0x20000000000000',
  ]) {
    check(
      () => YamlCodableDecoder.decode<num>(
        'v: $unsafe\n',
        Decodable.fromFunction((d) => d.mapped().readNum('v')),
      ),
    ).throws<YamlCodableException>();

    check(
      () => YamlCodableDecoder.decode<num>(
        '"$unsafe": 1\n',
        Decodable.fromFunction((d) {
          final m = d.map();
          m.moveNextEntry();
          return m.keyDecoder().singleValue().readNum();
        }),
      ),
    ).throws<YamlCodableException>();
  }
}

void _testYamlReservedYAndNQuoting() {
  const words = ['y', 'Y', 'n', 'N'];
  final listCodec = Codable<List<String>>.fromFunctions(
    decode: (d) => [for (final u = d.unkeyed(); u.moveNext();) u.readString()],
    encode: (list, e) {
      final u = e.unkeyed(length: list.length);
      for (final s in list) {
        u.encodeString(s);
      }
    },
  );
  for (final flow in const [false, true]) {
    final yaml = YamlCodableEncoder.encode(words, listCodec, flow: flow);
    for (final w in words) {
      check(yaml).contains('"$w"');
    }
    check(YamlCodableDecoder.decode(yaml, listCodec)).deepEquals(words);
  }
}

void _testYamlExceptionToStringPath() {
  final noSpan = YamlCodableException(
    'Bad value',
    null,
    path: const ['items', 2, 'name'],
  );
  check(noSpan.toString()).equals('Bad value at path items[2].name');

  final emptyPath = YamlCodableException('Bad root', null);
  check(emptyPath.toString()).equals('Bad root');

  YamlCodableException? withSpan;
  try {
    YamlCodableDecoder.decode<int>(
      'server:\n  port: nope\n',
      Decodable.fromFunction(
        (d) => d.mapped().nestedDecoder('server').mapped().readInt('port'),
      ),
    );
  } on YamlCodableException catch (e) {
    withSpan = e;
  }
  check(withSpan).isNotNull();
  check(withSpan!.toString()).contains('at path server.port');
  check(withSpan.kind).equals(CodableErrorKind.typeMismatch);
}

void _testYamlEnrichPreservesSpanAndKind() {
  const source = 'server:\n  port: nope\n';
  final root = loadYamlNode(source, sourceUrl: Uri.parse('app.yaml'));
  final span =
      ((root as YamlMap).nodes['server'] as YamlMap).nodes['port']!.span;
  const cause = FormatException('bad port');
  final original = YamlCodableException(
    'Invalid port',
    span,
    kind: CodableErrorKind.invalidValue,
    actualValue: 'nope',
    underlyingError: cause,
    source: source,
  );

  final enriched = enrichCodableException(
    original,
    alreadyAttributed: null,
    containerPath: () => const ['server'],
    leafPath: () => const ['server', 'port'],
  );

  check(enriched).isA<YamlCodableException>().which(
    .it()
      ..has('message', (e) => e.message).equals('Invalid port')
      ..has('span', (e) => e.span).equals(span)
      ..has('kind', (e) => e.kind).equals(CodableErrorKind.invalidValue)
      ..has('path', (e) => e.path).deepEquals(const <Object>['server', 'port'])
      ..has('actualValue', (e) => e.actualValue).equals('nope')
      ..has('underlyingError', (e) => e.underlyingError).equals(cause)
      ..has('source', (e) => e.source).equals(source),
  );

  final relative = YamlCodableException(
    'Nested invalid port',
    span,
    kind: CodableErrorKind.typeMismatch,
    path: const ['port'],
    source: source,
  );
  final prefixed = enrichCodableException(
    relative,
    alreadyAttributed: null,
    containerPath: () => const ['server'],
    leafPath: () => const ['server', 'other'],
  );
  check(prefixed).isA<YamlCodableException>().which(
    .it()
      ..has('span', (e) => e.span).equals(span)
      ..has('kind', (e) => e.kind).equals(CodableErrorKind.typeMismatch)
      ..has('path', (e) => e.path).deepEquals(const <Object>['server', 'port']),
  );
}

void _registerStdlibAndNullableTests() {
  group('YAML stdlib codecs, NullableCodable, and JsonValueCodable', () {
    test(
      'roundtrips NullableCodable across root/empty null, lists, and maps',
      _testYamlNullableAndMapKeyTrace,
    );
    test(
      'roundtrips stdlib codecs and JsonValueCodable in block and flow YAML',
      _testYamlStdlibAndDynamicRoundtrip,
    );
  });
}

void _testYamlNullableAndMapKeyTrace() {
  final nullableInt = intCodable.nullable;
  check(YamlCodableDecoder.decode('null\n', nullableInt)).isNull;
  check(YamlCodableDecoder.decode('', nullableInt)).isNull;
  check(YamlCodableDecoder.decode('42\n', nullableInt)).equals(42);

  final listOfNullable = nullableInt.list;
  final encodedList = YamlCodableEncoder.encode([1, null, 3], listOfNullable);
  check(YamlCodableDecoder.decode(encodedList, listOfNullable))
      .deepEquals([1, null, 3]);

  const nullableNestedMap = MapCodable<String, List<int>?>(
    stringCodable,
    NullableCodable(ListCodable(intCodable)),
  );
  final mapYaml = YamlCodableEncoder.encode({
    'nums': [7, 8],
    'empty': null,
  }, nullableNestedMap);
  check(YamlCodableDecoder.decode(mapYaml, nullableNestedMap)).deepEquals({
    'nums': [7, 8],
    'empty': null,
  });

  const nullableKeyMap = MapCodable<int?, String?>(
    NullableCodable(intCodable),
    NullableCodable(stringCodable),
  );
  final nullKeyYaml = YamlCodableEncoder.encode({
    null: 'missing',
    1: null,
  }, nullableKeyMap);
  check(YamlCodableDecoder.decode(nullKeyYaml, nullableKeyMap))
      .deepEquals({null: 'missing', 1: null});

  // Nullable map key calling peekKind() before failing must preserve container
  // path, SourceSpan, and CodableErrorKind.invalidValue.
  const badKeyCodec = MapCodable<DateTime?, int>(
    NullableCodable(dateTimeCodable),
    intCodable,
  );
  check(
    () => YamlCodableDecoder.decode(
      'events:\n  not-a-date: 1\n',
      const MapCodable(stringCodable, badKeyCodec),
    ),
  ).throws<YamlCodableException>().which(
    .it()
      ..has('kind', (e) => e.kind).equals(CodableErrorKind.invalidValue)
      ..has('formattedPath', (e) => e.formattedPath).equals('events.not-a-date')
      ..has('span', (e) => e.span).isNotNull(),
  );
}

void _testYamlStdlibAndDynamicRoundtrip() {
  final dt = DateTime.utc(2026, 11, 14, 2, 30, 45, 125);
  final uri = Uri.parse('https://example.com/v1?ok=true#frag');
  const dur = Duration(milliseconds: 1500);
  final big = BigInt.parse('-123456789012345678901234567890');
  const setCodec = SetCodable(stringCodable);
  const intMapCodec = MapCodable(intCodable, stringCodable);

  for (final flow in const [false, true]) {
    final dtYaml = YamlCodableEncoder.encode(dt, dateTimeCodable, flow: flow);
    check(YamlCodableDecoder.decode(dtYaml, dateTimeCodable)).equals(dt);

    final uriYaml = YamlCodableEncoder.encode(uri, uriCodable, flow: flow);
    check(YamlCodableDecoder.decode(uriYaml, uriCodable)).equals(uri);

    final durYaml = YamlCodableEncoder.encode(dur, durationCodable, flow: flow);
    check(YamlCodableDecoder.decode(durYaml, durationCodable)).equals(dur);

    final bigYaml = YamlCodableEncoder.encode(big, bigIntCodable, flow: flow);
    check(YamlCodableDecoder.decode(bigYaml, bigIntCodable)).equals(big);

    final setYaml = YamlCodableEncoder.encode(
      {'a', 'true'},
      setCodec,
      flow: flow,
    );
    check(YamlCodableDecoder.decode(setYaml, setCodec))
        .deepEquals({'a', 'true'});

    final mapYaml = YamlCodableEncoder.encode(
      {200: 'ok', -1: 'err'},
      intMapCodec,
      flow: flow,
    );
    check(YamlCodableDecoder.decode(mapYaml, intMapCodec))
        .deepEquals({200: 'ok', -1: 'err'});

    final tree = <String, Object?>{
      'nil': null,
      'flag': true,
      'count': 7,
      'ratio': 1.5,
      'text': 'hello',
      'list': <Object?>[1, null, 'x'],
      'sub': <String, Object?>{'k': 'v'},
    };
    final dynYaml = YamlCodableEncoder.encode(
      tree,
      jsonValueCodable,
      flow: flow,
    );
    check(YamlCodableDecoder.decode(dynYaml, jsonValueCodable))
        .isA<Map<String, Object?>>()
        .deepEquals(tree);
  }
}
