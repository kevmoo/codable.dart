// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:checks/checks.dart';
import 'package:codable/codable.dart';
import 'package:codable/codable_json.dart';
import 'package:codable/codable_object.dart';
import 'package:codable/src/json/driver/driver_streaming.dart' as streaming;
import 'package:codable/src/json/substrate/substrate.dart';
import 'package:test/test.dart';

const bool _isJs = identical(1.0, 1);
const bool _isWasm = bool.fromEnvironment('dart.tool.dart2wasm');

typedef _DecodeRunner = T Function<T>(String json, Decodable<T> decodable);

T _runDecode<T>(String json, Decodable<T> dec) =>
    JsonCodableDecoder.decode(json, dec);

T _runDecodeBytes<T>(String json, Decodable<T> dec) =>
    JsonCodableDecoder.decodeBytes(utf8.encode(json), dec);

T _runJsDom<T>(String json, Decodable<T> dec) => JsonCodableDecoder.decodeBytes(
  utf8.encode(json),
  dec,
  userInfo: const {#forceJsDom: true},
);

T _runStreaming<T>(String json, Decodable<T> dec) =>
    streaming.JsonCodableDecoder.decode(json, dec);

T _runChunked<T>(String json, Decodable<T> dec) {
  final results = <T>[];
  final byteSink = JsonCodableDecoder.startChunkedConversion(
    ChunkedConversionSink<T>.withCallback(results.addAll),
    dec,
  );
  final bytes = utf8.encode(json);
  final mid = bytes.length ~/ 2;
  byteSink
    ..addSlice(bytes, 0, mid, false)
    ..addSlice(bytes, mid, bytes.length, true);
  return results.single;
}

final _runners = <(String, _DecodeRunner)>[
  ('decode', _runDecode),
  ('decodeBytes', _runDecodeBytes),
  ('chunked', _runChunked),
  if (_isWasm) ('forceJsDom', _runJsDom),
  if (_isJs) ('streaming', _runStreaming),
];

void _expectPathError(
  void Function() fn,
  List<Object> path,
  Object? actual, {
  String? because,
  String? notContaining,
  CodableErrorKind? kind,
}) {
  final ex = check(fn, because: because).throws<CodableException>();
  ex.has('path', (e) => e.path).deepEquals(path);
  ex.has('actualValue', (e) => e.actualValue).equals(actual);
  if (kind != null) {
    ex.has('kind', (e) => e.kind).equals(kind);
  }
  if (notContaining != null) {
    ex.has('message', (e) => e.message.contains(notContaining)).isFalse;
  }
}

final _stringListDec = Decodable<List<String>>.fromFunction((d) {
  final u = d.unkeyed();
  return [for (; u.moveNext();) u.readString()];
});

final _simpleObjDec = Decodable<Map<String, int>>.fromFunction((d) {
  final k = d.keyed();
  return {for (; k.moveNextKey();) k.nextKey(): k.readInt()};
});

int _decodeEarlyExitA(Decoder d) {
  final k = d.keyed();
  while (k.moveNextKey()) {
    if (k.nextKey() == 'a') return k.readInt();
    k.skipValue();
  }
  return -1;
}

String _decodeEarlyExitKeyOnly(Decoder d) {
  final k = d.keyed();
  check(k.moveNextKey()).isTrue;
  return k.nextKey();
}

int _decodeFirstInt(Decoder d) {
  final u = d.unkeyed();
  return u.moveNext() ? u.readInt() : -1;
}

int _decodeFirstObjId(Decoder d) {
  final u = d.unkeyed();
  return u.moveNext() ? _simpleObjDec.decode(u.nestedDecoder())['id']! : -1;
}

int _decodeNestedEarlyExit(Decoder d) {
  final u = d.unkeyed();
  return u.moveNext() ? _decodeEarlyExitA(u.nestedDecoder()) : -1;
}

void _skipCaught(void Function() fn, KeyedDecoder k) {
  try {
    fn();
  } on FormatException {
    k.skipValue();
  } on CodableException {
    // JS DOM throws CodableException and already consumed the value.
  }
}

int _decodeAfterCaughtList(Decoder d) {
  final k = d.keyed();
  var bVal = 0;
  while (k.moveNextKey()) {
    switch (k.nextKey()) {
      case 'a':
        _skipCaught(k.decodeIntList, k);
      case 'b':
        bVal = k.readInt();
      default:
        k.skipValue();
    }
  }
  return bVal;
}

void main() {
  group('Mock string cache escape isolation', () {
    test('escapes and invalid escapes never match cached ASCII', _testCache);
  });
  group('EOF, trailing tokens, and early-exit draining', () {
    test('accepts trailing whitespace and rejects trailing garbage', _testEof);
    test('drains valid early-exit objects and arrays', _testValidEarlyExit);
    test('recovers from nested container early-exit', _testNestedEarlyExit);
    test('rejects truncated/malformed early-exit and empty input', _testBadEof);
    test('JsonTokenReader.skipValue handles leading array comma', _testSkip);
  });
  group('StreamingPathTracker pool and diagnostic safety', () {
    test('caught list errors do not poison later diagnostics', _testPrimErrors);
    test('mapped throws, deep nesting, and re-entrancy stay clean', _testPool);
    test('propagates CodableErrorKind across JSON drivers', _testErrorKinds);
  });
  group('JS/Wasm cross-platform parity', () {
    test('keyed(options:) visits unknown keys and empty options', _testKeyed);
    test('unkeyed(length:) avoids null padding and negatives', _testUnkeyed);
    test('KeyOptions rejects duplicate keys', _testKeyOptionsDuplicates);
  });
  group('DartObjectDecoder untyped Map support', () {
    test('supports untyped String, typed, and null Map keys', _testDartObject);
  });
}

void _testCache() {
  for (final (name, run) in _runners) {
    final values = run(r'["`\u005cn","`\n"]', _stringListDec);
    check(values, because: name).deepEquals(const [r'`\n', '`\n']);
    check(values[0].codeUnits).deepEquals(const [96, 92, 110]);
    check(values[1].codeUnits).deepEquals(const [96, 10]);

    check(
      () => run(r'["AU\u005cz","AU\z"]', _stringListDec),
      because: name,
    ).throws<FormatException>();
    check(
      run(r'{"`\u005cn":1,"`\n":2}', _simpleObjDec),
      because: name,
    ).deepEquals(const {r'`\n': 1, '`\n': 2});
  }
}

void _testEof() {
  final intDec = Decodable.fromFunction((d) => d.singleValue().readInt());
  final badCases = <(String, Decodable<Object?>)>[
    ('{"a":1} garbage', _simpleObjDec),
    ('{"a":1} {"b":2}', _simpleObjDec),
    ('{"a":1}}', _simpleObjDec),
    ('["ok"] extra', _stringListDec),
    ('42 99', intDec),
    ('true false', Decodable.fromFunction((d) => d.singleValue().readBool())),
    ('"hi" "bye"', Decodable.fromFunction((d) => d.singleValue().readString())),
    ('null ,', Decodable.fromFunction((d) => d.singleValue().readNull())),
    (
      '{"a":1} trailing',
      Decodable.fromFunction((d) => d.mapped().readInt('a')),
    ),
    ('{"a":1} trailing', Decodable<void>.fromFunction((_) {})),
  ];

  for (final (name, run) in _runners) {
    check(
      run('{"a":1}  \n\t\r ', _simpleObjDec),
      because: name,
    ).deepEquals(const {'a': 1});
    check(run('42  \n\t', intDec), because: name).equals(42);
    for (final (payload, dec) in badCases) {
      check(
        () => run(payload, dec),
        because: '$name $payload',
      ).throws<FormatException>();
    }
  }
}

void _testValidEarlyExit() {
  const earlyObj = Decodable<int>.fromFunction(_decodeEarlyExitA);
  const earlyArr = Decodable<int>.fromFunction(_decodeFirstInt);
  const firstId = Decodable<int>.fromFunction(_decodeFirstObjId);
  const nested = Decodable<int>.fromFunction(_decodeNestedEarlyExit);
  final keyOnly = Decodable<String>.fromFunction((d) {
    final k = d.keyed();
    check(k.moveNextKey()).isTrue;
    return k.nextKey();
  });

  final cases = <(String, Decodable<Object?>, Object)>[
    ('{"a":7,"b":9}', earlyObj, 7),
    ('{"a":7}', earlyObj, 7),
    ('{"a":1,"b":2}', keyOnly, 'a'),
    ('[1, "hello"]', earlyArr, 1),
    ('[1, {"a": 2}]', earlyArr, 1),
    ('[1, [2, 3]]', earlyArr, 1),
    ('[1, 2, "x"]', earlyArr, 1),
    ('[{"id": 1}, {"id": 2}]', firstId, 1),
    ('[{"a": 1, "b": 2}, {"a": 3}]', nested, 1),
  ];

  for (final (name, run) in _runners) {
    for (final (payload, dec, expected) in cases) {
      check(run(payload, dec), because: '$name $payload').equals(expected);
    }
  }
}

(Object?, Object?) _decodePairAfterEarlyChild(
  Decoder d,
  Decodable<Object?> childDec,
) {
  final k = d.keyed();
  Object? first;
  Object? second;
  while (k.moveNextKey()) {
    switch (k.nextKey()) {
      case 'first':
        first = k.decodeValue(childDec);
      case 'second':
        second = k.readInt();
      default:
        k.skipValue();
    }
  }
  return (first, second);
}

List<int> _decodeEarlyItemsInUnkeyed(Decoder d) {
  final u = d.unkeyed();
  return [
    for (; u.moveNext();)
      u.decodeElement(const Decodable<int>.fromFunction(_decodeEarlyExitA)),
  ];
}

(List<int>, int) _decodeEarlyItemsInKeyedList(Decoder d) {
  final k = d.keyed();
  var items = const <int>[];
  var tail = -1;
  while (k.moveNextKey()) {
    switch (k.nextKey()) {
      case 'items':
        items = k.decodeList(
          const Decodable<int>.fromFunction(_decodeEarlyExitA),
        );
      case 'tail':
        tail = k.readInt();
      default:
        k.skipValue();
    }
  }
  return (items, tail);
}

(List<int>, int) _decodeEarlyItemsInUnkeyedList(Decoder d) {
  final u = d.unkeyed();
  check(u.moveNext()).isTrue;
  final items = u.decodeList(
    const Decodable<int>.fromFunction(_decodeEarlyExitA),
  );
  check(u.moveNext()).isTrue;
  final tail = u.readInt();
  check(u.moveNext()).isFalse;
  return (items, tail);
}

Map<String, int> _decodeEarlyItemsInMap(Decoder d) {
  final m = d.map();
  return {
    for (; m.moveNextEntry();)
      m.keyDecoder().singleValue().readString(): m
          .valueDecoder()
          .singleValue()
          .decode(const Decodable<int>.fromFunction(_decodeEarlyExitA)),
  };
}

int _decodeTwoLevelEarlyChild(Decoder d) {
  final k = d.keyed();
  while (k.moveNextKey()) {
    if (k.nextKey() == 'inner') {
      return _decodeEarlyExitA(k.nestedDecoder());
    }
    k.skipValue();
  }
  return -1;
}

void _testNestedEarlyExit() {
  const earlyObj = Decodable<int>.fromFunction(_decodeEarlyExitA);
  const earlyKey = Decodable<String>.fromFunction(_decodeEarlyExitKeyOnly);
  const earlyArr = Decodable<int>.fromFunction(_decodeFirstInt);
  const twoLevel = Decodable<int>.fromFunction(_decodeTwoLevelEarlyChild);

  final keyedAfterObj = Decodable.fromFunction(
    (d) => _decodePairAfterEarlyChild(d, earlyObj),
  );
  final keyedAfterKeyOnly = Decodable.fromFunction(
    (d) => _decodePairAfterEarlyChild(d, earlyKey),
  );
  final keyedAfterArr = Decodable.fromFunction(
    (d) => _decodePairAfterEarlyChild(d, earlyArr),
  );
  final keyedAfterTwoLevel = Decodable.fromFunction(
    (d) => _decodePairAfterEarlyChild(d, twoLevel),
  );

  for (final (name, run) in _runners) {
    check(
      run('{"first":{"a":1,"b":[2,3],"c":"x"},"second":42}', keyedAfterObj),
      because: '$name keyed->keyed',
    ).equals((1, 42));
    check(
      run('{"first":{"a":[1,2],"b":3},"second":42}', keyedAfterKeyOnly),
      because: '$name keyed->keyOnly',
    ).equals(('a', 42));
    check(
      run('{"first":[10,20,{"deep":true}],"second":42}', keyedAfterArr),
      because: '$name keyed->unkeyed',
    ).equals((10, 42));
    check(
      run('{"first":{"a":7,"b":8}}', keyedAfterObj),
      because: '$name keyed->lastField',
    ).equals((7, null));
    check(
      run(
        '{"first":{"inner":{"a":5,"y":6},"z":7},"second":99}',
        keyedAfterTwoLevel,
      ),
      because: '$name twoLevel',
    ).equals((5, 99));
    check(
      run(
        '[{"a":1,"b":2},{"a":3,"b":4}]',
        const Decodable.fromFunction(_decodeEarlyItemsInUnkeyed),
      ),
      because: '$name unkeyed->keyed',
    ).deepEquals(const [1, 3]);
    final (kList, kTail) = run(
      '{"items":[{"a":1,"extra":9},{"a":2,"extra":8}],"tail":7}',
      const Decodable.fromFunction(_decodeEarlyItemsInKeyedList),
    );
    check(kList, because: '$name keyed.decodeList').deepEquals(const [1, 2]);
    check(kTail, because: '$name keyed.decodeList tail').equals(7);
    final (uList, uTail) = run(
      '[[{"a":1,"b":2},{"a":3,"b":4}], 99]',
      const Decodable.fromFunction(_decodeEarlyItemsInUnkeyedList),
    );
    check(uList, because: '$name unkeyed.decodeList').deepEquals(const [1, 3]);
    check(uTail, because: '$name unkeyed.decodeList tail').equals(99);
    check(
      run(
        '{"m1":{"a":1,"b":2},"m2":{"a":3,"b":4}}',
        const Decodable.fromFunction(_decodeEarlyItemsInMap),
      ),
      because: '$name map->keyed',
    ).deepEquals(const {'m1': 1, 'm2': 3});

    // Sibling error path stays accurate after draining an early-exited child.
    _expectPathError(
      () => run('{"first":{"a":1,"b":2},"second":"bad_int"}', keyedAfterObj),
      const ['second'],
      'bad_int',
      kind: CodableErrorKind.typeMismatch,
      because: '$name sibling error after drain',
    );

    // Malformed JSON in the drained child remainder throws FormatException.
    check(
      () => run('{"first":{"a":1, BAD},"second":42}', keyedAfterObj),
      because: '$name malformed drained child',
    ).throws<FormatException>();
  }

  // Direct untracked fromBytes() (StreamingDepthState without tracker).
  final directBytes = utf8.encode('{"first":{"a":1,"b":[2,3]},"second":42}');
  check(keyedAfterObj.decode(JsonCodableDecoder.fromBytes(directBytes)))
      .equals((1, 42));
}

void _testBadEof() {
  const earlyObj = Decodable<int>.fromFunction(_decodeEarlyExitA);
  const earlyArr = Decodable<int>.fromFunction(_decodeFirstInt);
  const nested = Decodable<int>.fromFunction(_decodeNestedEarlyExit);
  final noop = Decodable<int>.fromFunction((_) => 42);
  final unstarted = Decodable<int>.fromFunction((d) {
    d.keyed();
    return 42;
  });
  final keyOnly = Decodable<String>.fromFunction((d) {
    final k = d.keyed();
    k.moveNextKey();
    return k.nextKey();
  });

  final cases = <(String, Decodable<Object?>)>[
    ('{"a":7,"b":9} trailing', earlyObj),
    ('{"a":7,"b":bad}', earlyObj),
    ('{"a": 7', earlyObj),
    ('[1, "hello"] trailing', earlyArr),
    ('[1, 2', earlyArr),
    ('[{"a": 1, "b": 2', nested),
    ('{"a": }', keyOnly),
    ('{"a": @}', keyOnly),
    ('', noop),
    ('   \n\t', noop),
    ('', unstarted),
  ];

  for (final (name, run) in _runners) {
    for (final (payload, dec) in cases) {
      check(
        () => run(payload, dec),
        because: '$name $payload',
      ).throws<FormatException>();
    }
  }
  if (!_isJs) {
    check(() => JsonCodableDecoder.decode('{"a": @}', keyOnly))
        .throws<FormatException>()
        .has('not trailing', (e) => e.message.contains('trailing'))
        .isFalse;
  }
}

void _testSkip() {
  for (final payload in const [
    '[1, "hello"]',
    '[1, {"a": 2}]',
    '[1, [2, 3]]',
  ]) {
    final reader = JsonTokenReader.fromBytes(utf8.encode(payload));
    reader.beginArray();
    check(reader.moveNext()).isTrue;
    check(reader.readInt()).equals(1);
    reader.skipValue();
    check(reader.moveNext()).isFalse;
    reader.endArray();
    check(reader.peek()).equals(JsonTokenType.endOfDocument);
  }
}

void _testPrimErrors() {
  const primDec = Decodable<int>.fromFunction(_decodeAfterCaughtList);
  final sameKeyDec = Decodable<int>.fromFunction((d) {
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

  for (final (name, run) in _runners) {
    _expectPathError(
      () => run('{"a":"not_list","b":"bad_int"}', primDec),
      const ['b'],
      'bad_int',
      kind: CodableErrorKind.typeMismatch,
      because: name,
      notContaining: 'Expected List',
    );
  }
  if (!_isJs) {
    _expectPathError(
      () => JsonCodableDecoder.decode('{"a":"not_list"}', sameKeyDec),
      const ['a'],
      'not_list',
      kind: CodableErrorKind.typeMismatch,
      notContaining: 'Expected List',
    );
  }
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

int _decodeReentrant(Decoder d) {
  final k = d.keyed();
  while (k.moveNextKey()) {
    switch (k.nextKey()) {
      case 'inner':
        final raw = k.readString();
        try {
          JsonCodableDecoder.decode(raw, _simpleObjDec);
        } on CodableException {
          // Swallow inner error and continue outer decode.
        }
      case 'outerBad':
        return k.readInt();
      default:
        k.skipValue();
    }
  }
  return 0;
}

void _testPool() {
  final failMapped = Decodable<int>.fromFunction(
    (d) => d.mapped().readInt('missing'),
  );
  const deepDec = Decodable<int>.fromFunction(_decodeDeep10);
  const reentrantDec = Decodable<int>.fromFunction(_decodeReentrant);
  const deepJson =
      '{"n0":{"n1":{"n2":{"n3":{"n4":{"n5":{"n6":{"n7":{"n8":{"n9":99}}}}}}}}}}';

  for (final (name, run) in _runners) {
    for (var i = 0; i < 3; i++) {
      check(() => run('{"other":1}', failMapped)).throws<CodableException>();
    }
    check(run(deepJson, deepDec), because: name).equals(99);
    _expectPathError(
      () => run(r'{"inner":"{\"x\":\"bad\"}","outerBad":"nope"}', reentrantDec),
      const ['outerBad'],
      'nope',
      because: name,
    );
  }
}

void _testErrorKinds() {
  final bytesDec = Decodable<Uint8List>.fromFunction(
    (d) => d.mapped().readBytes('b'),
  );
  final missingDec = Decodable<int>.fromFunction(
    (d) => d.mapped().readInt('missing'),
  );
  final typeDec = Decodable<int>.fromFunction((d) => d.singleValue().readInt());

  for (final (name, run) in _runners) {
    _expectPathError(
      () => run('{"b":[1, 256]}', bytesDec),
      const ['b', 1],
      256,
      kind: CodableErrorKind.invalidValue,
      because: '$name byte range',
    );
    _expectPathError(
      () => run('{"b":"%%%bad%%%"}', bytesDec),
      const ['b'],
      '%%%bad%%%',
      kind: CodableErrorKind.invalidValue,
      because: '$name base64',
    );
    _expectPathError(
      () => run('{}', missingDec),
      const ['missing'],
      null,
      kind: CodableErrorKind.missingKey,
      because: '$name missingKey',
    );
    _expectPathError(
      () => run('"nope"', typeDec),
      const [],
      'nope',
      kind: CodableErrorKind.typeMismatch,
      because: '$name typeMismatch',
    );
  }
}

List<(int, int)> _readIndices(KeyedDecoder k, KeyOptions opts) => [
  for (; k.moveNextKey();) (k.selectKeyIndex(opts), k.readInt()),
];

void _testKeyed() {
  final opts = KeyOptions(const ['a', 'b']);
  final empty = KeyOptions(const <String>[]);
  final cases = <(String, Decodable<List<(int, int)>>, List<(int, int)>)>[
    (
      '{"a":1,"unknown":99,"b":2}',
      Decodable.fromFunction((d) => _readIndices(d.keyed(options: opts), opts)),
      const [(0, 1), (-1, 99), (1, 2)],
    ),
    (
      '{"a":1,"b":2}',
      Decodable.fromFunction(
        (d) => _readIndices(d.keyed(options: empty), empty),
      ),
      const [(-1, 1), (-1, 2)],
    ),
    (
      '{"entry":{"a":1,"extra":7}}',
      Decodable.fromFunction((d) {
        final m = d.map();
        check(m.moveNextEntry()).isTrue;
        check(m.keyDecoder().singleValue().readString()).equals('entry');
        final res = _readIndices(m.valueDecoder().keyed(options: opts), opts);
        check(m.moveNextEntry()).isFalse;
        return res;
      }),
      const [(0, 1), (-1, 7)],
    ),
  ];

  for (final (name, run) in _runners) {
    for (final (payload, dec, expected) in cases) {
      check(run(payload, dec), because: '$name $payload').deepEquals(expected);
    }
  }
}

String _encodeWith(void Function(Encoder) fn, Map<Object, Object?> userInfo) =>
    JsonCodableEncoder.encode<void>(
      null,
      Encodable.fromFunction((_, e) => fn(e)),
      userInfo: userInfo,
    );

void _testUnkeyed() {
  void mapUnkeyed(Encoder e, int len, {int? item}) {
    final m = e.map(length: 1);
    m.keyEncoder().singleValue().encodeString('items');
    final u = m.valueEncoder().unkeyed(length: len);
    if (item != null) u.encodeInt(item);
  }

  for (final info in const <Map<Object, Object?>>[
    {},
    {#forceJsDom: true},
  ]) {
    check(
      _encodeWith(
        (e) => e.unkeyed(length: 4)
          ..encodeInt(1)
          ..encodeInt(2),
        info,
      ),
    ).equals('[1,2]');
    check(_encodeWith((e) => mapUnkeyed(e, 4, item: 10), info))
        .equals('{"items":[10]}');
    check(() => _encodeWith((e) => e.unkeyed(length: -1), info))
        .throws<RangeError>();
    check(() => _encodeWith((e) => mapUnkeyed(e, -2), info))
        .throws<RangeError>();
  }
}

void _testKeyOptionsDuplicates() {
  check(() => KeyOptions(const ['a', 'b', 'a'])).throws<ArgumentError>();
  check(() => KeyOptions(const ['dup', 'dup'])).throws<ArgumentError>();
  check(KeyOptions(const <String>[]).length).equals(0);
}

void _testDartObject() {
  final dec = DartObjectDecoder(<dynamic, dynamic>{'id': 42, 'name': 'Ada'});
  check(dec.peekKind()).equals(ValueKind.map);
  check(dec.mapped().readInt('id')).equals(42);
  check(dec.mapped().readString('name')).equals('Ada');

  final k = dec.keyed();
  final fromKeyed = <String, Object?>{};
  while (k.moveNextKey()) {
    final key = k.nextKey();
    fromKeyed[key] = key == 'id' ? k.readInt() : k.readString();
  }
  check(fromKeyed).deepEquals(const {'id': 42, 'name': 'Ada'});

  final intDec = DartObjectDecoder(<dynamic, dynamic>{1: 'one', 2: 'two'});
  check(intDec.peekKind()).equals(ValueKind.map);
  _expectPathError(intDec.keyed, const [], 1);
  _expectPathError(intDec.mapped, const [], 1);
  final m = intDec.map();
  final fromMap = <int, String>{};
  while (m.moveNextEntry()) {
    fromMap[m.keyDecoder().singleValue().readInt()] = m
        .valueDecoder()
        .singleValue()
        .readString();
  }
  check(fromMap).deepEquals(const {1: 'one', 2: 'two'});

  _expectPathError(
    () => DartObjectDecoder.decode<int>(
      <Object?, Object?>{null: 'bad_int'},
      Decodable.fromFunction((d) {
        final nullMap = d.map();
        check(nullMap.moveNextEntry()).isTrue;
        check(nullMap.keyDecoder().singleValue().isNull()).isTrue;
        return nullMap.valueDecoder().singleValue().readInt();
      }),
    ),
    const ['null'],
    'bad_int',
  );
}
