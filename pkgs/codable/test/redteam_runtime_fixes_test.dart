// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:checks/checks.dart';
import 'package:codable/codable.dart';
import 'package:codable/codable_json.dart';
import 'package:codable/src/json/driver/dart_object_decoder.dart';
import 'package:codable/src/json/driver/driver_streaming.dart' as streaming;
import 'package:test/test.dart';

typedef _DecodeRunner = T Function<T>(String json, Decodable<T> decodable);

T _runDecode<T>(String json, Decodable<T> decodable) =>
    JsonCodableDecoder.decode(json, decodable);

T _runDecodeBytes<T>(String json, Decodable<T> decodable) =>
    JsonCodableDecoder.decodeBytes(
      Uint8List.fromList(utf8.encode(json)),
      decodable,
    );

T _runJsDom<T>(String json, Decodable<T> decodable) =>
    JsonCodableDecoder.decodeBytes(
      Uint8List.fromList(utf8.encode(json)),
      decodable,
      userInfo: const {#forceJsDom: true},
    );

T _runStreaming<T>(String json, Decodable<T> decodable) =>
    streaming.JsonCodableDecoder.decode(json, decodable);

T _runChunked<T>(String json, Decodable<T> decodable) {
  final results = <T>[];
  final outSink = ChunkedConversionSink<T>.withCallback(results.addAll);
  final byteSink = JsonCodableDecoder.startChunkedConversion(
    outSink,
    decodable,
  );
  final bytes = utf8.encode(json);
  final mid = bytes.length ~/ 2;
  byteSink.addSlice(bytes, 0, mid, false);
  byteSink.addSlice(bytes, mid, bytes.length, true);
  return results.single;
}

final _decodeRunners = <(String, _DecodeRunner)>[
  ('decode', _runDecode),
  ('decodeBytes', _runDecodeBytes),
  ('forceJsDom', _runJsDom),
  ('streaming', _runStreaming),
  ('chunked', _runChunked),
];

final _stringListDec = Decodable<List<String>>.fromFunction((d) {
  final u = d.unkeyed();
  return [for (; u.moveNext();) u.readString()];
});

final _simpleObjDec = Decodable<Map<String, int>>.fromFunction((d) {
  final k = d.keyed();
  final out = <String, int>{};
  while (k.moveNextKey()) {
    out[k.nextKey()] = k.readInt();
  }
  return out;
});

(double, double) _decodePointObject(Decoder d) {
  final k = d.keyed();
  double? x;
  double? y;
  while (k.moveNextKey()) {
    switch (k.nextKey()) {
      case 'x':
        x = k.readDouble();
      case 'y':
        y = k.readDouble();
      default:
        k.skipValue();
    }
  }
  return (x!, y!);
}

final _uniformPointDec = Decodable<Float64List>.fromFunction((d) {
  final fast = d.decodeUniformDoubleList(const [
    ['x'],
    ['y'],
  ]);
  if (fast != null) return fast;
  final u = d.unkeyed();
  final out = <double>[];
  while (u.moveNext()) {
    final (x, y) = _decodePointObject(u.nestedDecoder());
    out
      ..add(x)
      ..add(y);
  }
  return Float64List.fromList(out);
});

int _decodeEarlyExitA(Decoder d) {
  final k = d.keyed();
  while (k.moveNextKey()) {
    if (k.nextKey() == 'a') return k.readInt();
    k.skipValue();
  }
  return -1;
}

int _decodeEarlyExitFirstElement(Decoder d) {
  final u = d.unkeyed();
  if (u.moveNext()) return u.readInt();
  return -1;
}

void _trySkipBadIntList(KeyedDecoder k) {
  try {
    k.decodeIntList();
  } on FormatException {
    k.skipValue();
  } on CodableException {
    // JS DOM throws CodableException and already consumed value.
  }
}

int _decodeCaughtPrimListThenBadInt(Decoder d) {
  final k = d.keyed();
  var bVal = 0;
  while (k.moveNextKey()) {
    switch (k.nextKey()) {
      case 'a':
        _trySkipBadIntList(k);
      case 'b':
        bVal = k.readInt();
      default:
        k.skipValue();
    }
  }
  return bVal;
}

void _trySkipBadUniformList(KeyedDecoder k) {
  try {
    final fast = k.nestedDecoder().decodeUniformDoubleList(const [
      ['x'],
    ]);
    if (fast == null) k.skipValue();
  } on FormatException {
    k.skipValue();
  } on CodableException {
    // JS DOM fallback.
  }
}

int _decodeCaughtUniformThenBadInt(Decoder d) {
  final k = d.keyed();
  var bVal = 0;
  while (k.moveNextKey()) {
    switch (k.nextKey()) {
      case 'pts':
        _trySkipBadUniformList(k);
      case 'b':
        bVal = k.readInt();
      default:
        k.skipValue();
    }
  }
  return bVal;
}

int _decodeDeep10(Decoder d) {
  var curr = d;
  for (var i = 0; i < 10; i++) {
    final k = curr.keyed();
    check(k.moveNextKey()).isTrue;
    check(k.nextKey()).equals('n$i');
    if (i == 9) {
      final v = k.readInt();
      check(k.moveNextKey()).isFalse;
      return v;
    }
    curr = k.nestedDecoder();
  }
  return -1;
}

void _swallowNestedDecode(String raw) {
  try {
    JsonCodableDecoder.decode(raw, _simpleObjDec);
  } on CodableException {
    // Swallow inner decode error and continue outer decode.
  }
}

int _decodeReentrantOuter(Decoder d) {
  final k = d.keyed();
  while (k.moveNextKey()) {
    switch (k.nextKey()) {
      case 'inner':
        _swallowNestedDecode(k.readString());
      case 'outerBad':
        return k.readInt();
      default:
        k.skipValue();
    }
  }
  return 0;
}

void main() {
  group('Mock string cache escape isolation', () {
    test(
      'escaped string never matches previously cached ASCII code units',
      _testEscapedStringCacheIsolation,
    );
    test(
      'invalid escape never bypasses validation via cached string match',
      _testInvalidEscapeCacheIsolation,
    );
    test(
      'property names with escapes never collide in string cache',
      _testPropertyNameCacheIsolation,
    );
    test(
      'raw control character cannot match cached escaped string',
      _testRawControlCharCacheIsolation,
    );
  });

  group('Trailing non-whitespace token rejection', () {
    test(
      'accepts trailing RFC 8259 whitespace after root values',
      _testTrailingWhitespaceAccepted,
    );
    test(
      'rejects trailing garbage after objects, arrays, and scalars',
      _testTrailingGarbageRejected,
    );
    test(
      'drains early-exited root containers and rejects trailing garbage',
      _testEarlyExitContainerDrained,
    );
    test(
      'rejects truncated early-exited containers and empty input on no-op',
      _testTruncatedEarlyExitAndEmptyInputRejected,
    );
  });

  group('StreamingPathTracker exception, pool, and diagnostic safety', () {
    test(
      'caught primitive list FormatException does not poison later errors',
      _testCaughtPrimListDoesNotPoisonLaterErrors,
    );
    test(
      'caught decodeIntList failure on same key does not misattribute scalar',
      _testCaughtPrimListSameKeyDoesNotMisattribute,
    );
    test(
      'caught decodeUniformDoubleList failure does not poison later errors',
      _testCaughtUniformDoesNotPoisonLaterErrors,
    );
    test(
      'mapped() throws and deep nesting release pooled tracker cleanly',
      _testMappedThrowsAndDeepNestingReleasePool,
    );
    test(
      're-entrant decode inside custom Decodable preserves outer paths',
      _testReentrantDecodePreservesOuterPaths,
    );
  });

  group('JS/Wasm cross-platform parity fixes', () {
    test(
      'keyed(options:) visits unknown keys and handles empty KeyOptions',
      _testKeyedOptionsVisitsUnknownKeys,
    );
    test(
      'unkeyed(length: N) does not null-pad and rejects negative lengths',
      _testUnkeyedLengthNoNullPadding,
    );
    test(
      'decodeUniformDoubleList cache key distinguishes comma/pipe aliases',
      _testUniformCacheKeyDelimiters,
    );
    test(
      'decodeUniformDoubleList rejects nested arrays as objects',
      _testUniformRejectsArraysAsObjects,
    );
    test(
      'decodeUniformDoubleList attributes field paths on VM, JS, and Wasm',
      _testUniformAttributesFieldPaths,
    );
  });

  group('DartObjectDecoder untyped Map support', () {
    test(
      'accepts Map<dynamic, dynamic> with String keys in keyed/mapped/map',
      _testDartObjectUntypedStringMap,
    );
    test(
      'rejects non-String keys in keyed()/mapped() but supports them in map()',
      _testDartObjectNonStringKeys,
    );
    test(
      'handles null keys in DartObjectDecoder.map() safely',
      _testDartObjectNullKeyInMap,
    );
  });
}

void _testEscapedStringCacheIsolation() {
  const payload = r'["`\u005cn","`\n"]';
  for (final (name, run) in _decodeRunners) {
    final values = run(payload, _stringListDec);
    check(values, because: 'runner=$name').deepEquals(const [r'`\n', '`\n']);
    check(
      values[0].codeUnits,
      because: 'runner=$name',
    ).deepEquals(const [96, 92, 110]);
    check(
      values[1].codeUnits,
      because: 'runner=$name',
    ).deepEquals(const [96, 10]);
  }
}

void _testInvalidEscapeCacheIsolation() {
  const payload = r'["AU\u005cz","AU\z"]';
  for (final (name, run) in _decodeRunners) {
    check(
      () => run(payload, _stringListDec),
      because: 'runner=$name',
    ).throws<FormatException>();
  }
}

void _testPropertyNameCacheIsolation() {
  const payload = r'{"`\u005cn":1,"`\n":2}';
  for (final (name, run) in _decodeRunners) {
    final result = run(payload, _simpleObjDec);
    check(
      result,
      because: 'runner=$name',
    ).deepEquals(const {r'`\n': 1, '`\n': 2});
  }
}

void _testRawControlCharCacheIsolation() {
  final rawBytes = Uint8List.fromList(<int>[
    ...utf8.encode(r'["A\n","A'),
    0x0A,
    ...utf8.encode('"]'),
  ]);
  check(() => JsonCodableDecoder.decodeBytes(rawBytes, _stringListDec))
      .throws<FormatException>();
  check(
    () => streaming.JsonCodableDecoder.decodeBytes(rawBytes, _stringListDec),
  ).throws<FormatException>();
}

void _testTrailingWhitespaceAccepted() {
  final intDec = Decodable.fromFunction((d) => d.singleValue().readInt());
  for (final (name, run) in _decodeRunners) {
    check(
      run('{"a":1}  \n\t\r ', _simpleObjDec),
      because: 'runner=$name',
    ).deepEquals(const {'a': 1});
    check(run('42  \n\t', intDec), because: 'runner=$name').equals(42);
  }
}

void _testTrailingGarbageRejected() {
  final cases = <(String, Decodable<Object?>)>[
    ('{"a":1} garbage', _simpleObjDec),
    ('{"a":1} {"b":2}', _simpleObjDec),
    ('{"a":1}}', _simpleObjDec),
    ('["ok"] extra', _stringListDec),
    ('42 99', Decodable.fromFunction((d) => d.singleValue().readInt())),
    ('true false', Decodable.fromFunction((d) => d.singleValue().readBool())),
    ('"hi" "bye"', Decodable.fromFunction((d) => d.singleValue().readString())),
    ('null ,', Decodable.fromFunction((d) => d.singleValue().readNull())),
    ('[{"x":1.0,"y":2.0}] trailing', _uniformPointDec),
    (
      '{"a":1} trailing',
      Decodable.fromFunction((d) => d.mapped().readInt('a')),
    ),
    ('{"a":1} trailing', Decodable<void>.fromFunction((_) {})),
  ];

  for (final (payload, decodable) in cases) {
    for (final (name, run) in _decodeRunners) {
      check(
        () => run(payload, decodable),
        because: 'runner=$name payload=$payload',
      ).throws<FormatException>();
    }
  }
}

void _testEarlyExitContainerDrained() {
  const earlyExitDec = Decodable<int>.fromFunction(_decodeEarlyExitA);
  for (final (name, run) in _decodeRunners) {
    check(
      run('{"a":7,"b":9}', earlyExitDec),
      because: 'runner=$name',
    ).equals(7);
    check(
      () => run('{"a":7,"b":9} trailing', earlyExitDec),
      because: 'runner=$name',
    ).throws<FormatException>();
    check(
      () => run('{"a":7,"b":bad}', earlyExitDec),
      because: 'runner=$name',
    ).throws<FormatException>();
  }
}

void _testTruncatedEarlyExitAndEmptyInputRejected() {
  const earlyObj = Decodable<int>.fromFunction(_decodeEarlyExitA);
  const earlyArr = Decodable<int>.fromFunction(_decodeEarlyExitFirstElement);
  final noopDec = Decodable<int>.fromFunction((_) => 42);

  final cases = <(String, Decodable<int>)>[
    ('{"a": 7', earlyObj),
    ('[1, 2', earlyArr),
    ('', noopDec),
    ('   \n\t', noopDec),
  ];

  for (final (payload, decodable) in cases) {
    for (final (name, run) in _decodeRunners) {
      check(
        () => run(payload, decodable),
        because: 'runner=$name payload=$payload',
      ).throws<FormatException>();
    }
  }
}

void _testCaughtPrimListDoesNotPoisonLaterErrors() {
  const dec = Decodable<int>.fromFunction(_decodeCaughtPrimListThenBadInt);
  for (final (name, run) in _decodeRunners) {
    check(
      () => run('{"a":"not_a_list","b":"not_an_int"}', dec),
      because: 'runner=$name',
    ).throws<CodableException>().which(
      .it()
        ..has('path', (e) => e.path).deepEquals(const ['b'])
        ..has('actualValue', (e) => e.actualValue).equals('not_an_int')
        ..has(
          'message does not blame list',
          (e) => e.message.contains('Expected List'),
        ).isFalse,
    );
  }
}

void _testCaughtPrimListSameKeyDoesNotMisattribute() {
  final dec = Decodable<int>.fromFunction((d) {
    final k = d.keyed();
    check(k.moveNextKey()).isTrue;
    check(k.nextKey()).equals('a');
    try {
      k.decodeIntList();
    } on FormatException {
      return k.readInt();
    }
    return 0;
  });

  check(() => streaming.JsonCodableDecoder.decode('{"a":"not_list"}', dec))
      .throws<CodableException>()
      .which(
        .it()
          ..has('path', (e) => e.path).deepEquals(const ['a'])
          ..has('actualValue', (e) => e.actualValue).equals('not_list')
          ..has(
            'message does not blame list',
            (e) => e.message.contains('Expected List'),
          ).isFalse,
      );
}

void _testCaughtUniformDoesNotPoisonLaterErrors() {
  const dec = Decodable<int>.fromFunction(_decodeCaughtUniformThenBadInt);
  check(
    () => streaming.JsonCodableDecoder.decode(
      '{"pts":"not_array","b":"bad_int"}',
      dec,
    ),
  ).throws<CodableException>().which(
    .it()
      ..has('path', (e) => e.path).deepEquals(const ['b'])
      ..has('actualValue', (e) => e.actualValue).equals('bad_int'),
  );
}

void _testMappedThrowsAndDeepNestingReleasePool() {
  final failingMappedDec = Decodable<int>.fromFunction(
    (d) => d.mapped().readInt('missing'),
  );
  const deepDec = Decodable<int>.fromFunction(_decodeDeep10);
  const deepJson =
      '{"n0":{"n1":{"n2":{"n3":{"n4":{"n5":{"n6":{"n7":{"n8":{"n9":99}}}}}}}}}}';

  for (final (name, run) in _decodeRunners) {
    for (var i = 0; i < 5; i++) {
      check(
        () => run('{"other":1}', failingMappedDec),
        because: 'runner=$name iter=$i',
      ).throws<CodableException>();
    }
    check(run(deepJson, deepDec), because: 'runner=$name').equals(99);
    check(
      () => run('{"a":"wrong"}', _simpleObjDec),
      because: 'runner=$name',
    ).throws<CodableException>().which(
      .it()
        ..has('path', (e) => e.path).deepEquals(const ['a'])
        ..has('actualValue', (e) => e.actualValue).equals('wrong'),
    );
  }
}

void _testReentrantDecodePreservesOuterPaths() {
  const nestedDec = Decodable<int>.fromFunction(_decodeReentrantOuter);
  for (final (name, run) in _decodeRunners) {
    check(
      () => run(r'{"inner":"{\"x\":\"bad\"}","outerBad":"nope"}', nestedDec),
      because: 'runner=$name',
    ).throws<CodableException>().which(
      .it()
        ..has('path', (e) => e.path).deepEquals(const ['outerBad'])
        ..has('actualValue', (e) => e.actualValue).equals('nope'),
    );
  }
}

List<(int, String, int)> _readKnownAndUnknown(Decoder d, KeyOptions opts) {
  final k = d.keyed(options: opts);
  final out = <(int, String, int)>[];
  while (k.moveNextKey()) {
    final idx = k.selectKeyIndex(opts);
    final label = idx >= 0 ? opts[idx] : 'unknown';
    out.add((idx, label, k.readInt()));
  }
  return out;
}

List<int> _readWithEmptyOptions(Decoder d, KeyOptions emptyOpts) {
  final k = d.keyed(options: emptyOpts);
  final out = <int>[];
  while (k.moveNextKey()) {
    check(k.selectKeyIndex(emptyOpts)).equals(-1);
    out.add(k.readInt());
  }
  return out;
}

List<(int, int)> _readMapValueWithOptions(Decoder d, KeyOptions opts) {
  final m = d.map();
  check(m.moveNextEntry()).isTrue;
  check(m.keyDecoder().singleValue().readString()).equals('entry');
  final k = m.valueDecoder().keyed(options: opts);
  final out = <(int, int)>[];
  while (k.moveNextKey()) {
    out.add((k.selectKeyIndex(opts), k.readInt()));
  }
  check(m.moveNextEntry()).isFalse;
  return out;
}

void _testKeyedOptionsVisitsUnknownKeys() {
  final opts = KeyOptions.of(const ['a', 'b']);
  final emptyOpts = KeyOptions.of(const []);

  for (final (name, run) in _decodeRunners) {
    check(
      run(
        '{"a":1,"unknown":99,"b":2}',
        Decodable.fromFunction((d) => _readKnownAndUnknown(d, opts)),
      ),
      because: 'runner=$name',
    ).deepEquals(const [(0, 'a', 1), (-1, 'unknown', 99), (1, 'b', 2)]);

    check(
      run(
        '{"a":1,"b":2}',
        Decodable.fromFunction((d) => _readWithEmptyOptions(d, emptyOpts)),
      ),
      because: 'runner=$name',
    ).deepEquals(const [1, 2]);

    check(
      run(
        '{"entry":{"a":1,"extra":7}}',
        Decodable.fromFunction((d) => _readMapValueWithOptions(d, opts)),
      ),
      because: 'runner=$name',
    ).deepEquals(const [(0, 1), (-1, 7)]);
  }
}

void _testUnkeyedLengthNoNullPadding() {
  for (final userInfo in const <Map<Object, Object?>>[
    {},
    {#forceJsDom: true},
  ]) {
    final rootUnderwritten = JsonCodableEncoder.encode<void>(
      null,
      Encodable.fromFunction((_, e) {
        final u = e.unkeyed(length: 4);
        u.encodeInt(1);
        u.encodeInt(2);
      }),
      userInfo: userInfo,
    );
    check(rootUnderwritten, because: 'userInfo=$userInfo').equals('[1,2]');

    final mapUnderwritten = JsonCodableEncoder.encode<void>(
      null,
      Encodable.fromFunction((_, e) {
        final m = e.map(length: 1);
        m.keyEncoder().singleValue().encodeString('items');
        m.valueEncoder().unkeyed(length: 4).encodeInt(10);
      }),
      userInfo: userInfo,
    );
    check(
      mapUnderwritten,
      because: 'userInfo=$userInfo',
    ).equals('{"items":[10]}');

    check(
      () => JsonCodableEncoder.encode<void>(
        null,
        Encodable.fromFunction((_, e) => e.unkeyed(length: -1)),
        userInfo: userInfo,
      ),
      because: 'userInfo=$userInfo',
    ).throws<RangeError>();

    check(
      () => JsonCodableEncoder.encode<void>(
        null,
        Encodable.fromFunction((_, e) {
          final m = e.map(length: 1);
          m.keyEncoder().singleValue().encodeString('k');
          m.valueEncoder().unkeyed(length: -2);
        }),
        userInfo: userInfo,
      ),
      because: 'userInfo=$userInfo',
    ).throws<RangeError>();
  }
}

void _testUniformCacheKeyDelimiters() {
  const cases = <(String, List<List<String>>, List<double>)>[
    (
      '[{"a,b":1.5,"c":2.5}]',
      [
        ['a,b'],
        ['c'],
      ],
      [1.5, 2.5],
    ),
    (
      '[{"a":3.5,"c":4.5}]',
      [
        ['a', 'b'],
        ['c'],
      ],
      [3.5, 4.5],
    ),
    (
      '[{"a|b":5.5,"c":6.5}]',
      [
        ['a|b'],
        ['c'],
      ],
      [5.5, 6.5],
    ),
    (
      '[{"a":7.5,"b":8.5,"c":9.5}]',
      [
        ['a'],
        ['b'],
        ['c'],
      ],
      [7.5, 8.5, 9.5],
    ),
  ];

  for (final (name, run) in _decodeRunners) {
    for (final (payload, aliases, expected) in cases) {
      final result = run(
        payload,
        Decodable.fromFunction((d) => d.decodeUniformDoubleList(aliases)),
      );
      check(
        result,
        because: 'runner=$name payload=$payload',
      ).isNotNull().deepEquals(expected);
    }
  }
}

void _testUniformRejectsArraysAsObjects() {
  const aliases = [
    ['0'],
  ];

  if (identical(1.0, 1) || const bool.fromEnvironment('dart.tool.dart2wasm')) {
    final jsDomRes = JsonCodableDecoder.decodeBytes(
      Uint8List.fromList(utf8.encode('[[1.5]]')),
      Decodable<Float64List?>.fromFunction(
        (d) => d.decodeUniformDoubleList(aliases),
      ),
      userInfo: const {#forceJsDom: true},
    );
    check(jsDomRes).isNull;
  }

  check(
    () => streaming.JsonCodableDecoder.decode(
      '[[1.5]]',
      Decodable.fromFunction((d) => d.decodeUniformDoubleList(aliases)),
    ),
  ).throws<CodableException>().has('path', (e) => e.path).deepEquals(const [0]);
}

void _testUniformAttributesFieldPaths() {
  for (final (name, run) in _decodeRunners) {
    check(
      () => run('[{"x":1.0,"y":"bad"}]', _uniformPointDec),
      because: 'runner=$name',
    ).throws<CodableException>().which(
      .it()
        ..has('path', (e) => e.path).deepEquals(const [0, 'y'])
        ..has('actualValue', (e) => e.actualValue).equals('bad'),
    );
  }
}

void _testDartObjectUntypedStringMap() {
  final raw = <dynamic, dynamic>{'id': 42, 'name': 'Ada'};
  final dec = DartObjectDecoder(raw);
  check(dec.peekKind()).equals(ValueKind.map);

  final keyed = dec.keyed();
  final fromKeyed = <String, Object?>{};
  while (keyed.moveNextKey()) {
    final key = keyed.nextKey();
    fromKeyed[key] = key == 'id' ? keyed.readInt() : keyed.readString();
  }
  check(fromKeyed).deepEquals(const {'id': 42, 'name': 'Ada'});

  final mapped = dec.mapped();
  check(mapped.readInt('id')).equals(42);
  check(mapped.readString('name')).equals('Ada');

  final mapDec = dec.map();
  final fromMap = <String, Object?>{};
  while (mapDec.moveNextEntry()) {
    final key = mapDec.keyDecoder().singleValue().readString();
    fromMap[key] = key == 'id'
        ? mapDec.valueDecoder().singleValue().readInt()
        : mapDec.valueDecoder().singleValue().readString();
  }
  check(fromMap).deepEquals(const {'id': 42, 'name': 'Ada'});
}

void _testDartObjectNonStringKeys() {
  final intKeyed = <dynamic, dynamic>{1: 'one', 2: 'two'};
  final dec = DartObjectDecoder(intKeyed);
  check(dec.peekKind()).equals(ValueKind.map);

  check(dec.keyed)
      .throws<CodableException>()
      .has('actualValue', (e) => e.actualValue)
      .equals(1);
  check(dec.mapped)
      .throws<CodableException>()
      .has('actualValue', (e) => e.actualValue)
      .equals(1);

  final mapDec = dec.map();
  final decoded = <int, String>{};
  while (mapDec.moveNextEntry()) {
    final k = mapDec.keyDecoder().singleValue().readInt();
    final v = mapDec.valueDecoder().singleValue().readString();
    decoded[k] = v;
  }
  check(decoded).deepEquals(const {1: 'one', 2: 'two'});
}

void _testDartObjectNullKeyInMap() {
  final nullKeyed = <Object?, Object?>{null: 'bad_int'};
  final state = DartObjectErrorState();
  final mapDec = DartObjectDecoder(nullKeyed, errorState: state).map();
  check(mapDec.moveNextEntry()).isTrue;
  check(mapDec.keyDecoder().singleValue().isNull()).isTrue;
  check(() => mapDec.valueDecoder().singleValue().readInt())
      .throws<CodableException>()
      .which(
        .it()
          ..has('path', (e) => e.path).deepEquals(const ['null'])
          ..has('actualValue', (e) => e.actualValue).equals('bad_int'),
      );
}
