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
}) {
  final ex = check(fn, because: because).throws<CodableException>();
  ex.has('path', (e) => e.path).deepEquals(path);
  ex.has('actualValue', (e) => e.actualValue).equals(actual);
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

final _uniformPointDec = Decodable<Float64List>.fromFunction((d) {
  final fast = d.decodeUniformDoubleList(const [
    ['x'],
    ['y'],
  ]);
  if (fast != null) return fast;
  final u = d.unkeyed();
  final out = <double>[];
  while (u.moveNext()) {
    final k = u.nestedDecoder().keyed();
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
    out
      ..add(x!)
      ..add(y!);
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

int _decodeAfterCaughtList(Decoder d, {required bool uniform}) {
  final k = d.keyed();
  var bVal = 0;
  while (k.moveNextKey()) {
    switch (k.nextKey()) {
      case 'a':
        _skipCaught(() {
          if (!uniform) {
            k.decodeIntList();
          } else if (k.nestedDecoder().decodeUniformDoubleList(const [
                ['x'],
              ]) ==
              null) {
            k.skipValue();
          }
        }, k);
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
    test('rejects truncated/malformed early-exit and empty input', _testBadEof);
    test('JsonTokenReader.skipValue handles leading array comma', _testSkip);
  });
  group('StreamingPathTracker pool and diagnostic safety', () {
    test('caught list errors do not poison later diagnostics', _testPrimErrors);
    test('mapped throws, deep nesting, and re-entrancy stay clean', _testPool);
  });
  group('JS/Wasm cross-platform parity', () {
    test('keyed(options:) visits unknown keys and empty options', _testKeyed);
    test('unkeyed(length:) avoids null padding and negatives', _testUnkeyed);
    test('decodeUniformDoubleList aliases, arrays, and paths', _testUniform);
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
    ('[{"x":1.0,"y":2.0}] trailing', _uniformPointDec),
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
  final primDec = Decodable<int>.fromFunction(
    (d) => _decodeAfterCaughtList(d, uniform: false),
  );
  final uniformDec = Decodable<int>.fromFunction(
    (d) => _decodeAfterCaughtList(d, uniform: true),
  );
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
      because: name,
      notContaining: 'Expected List',
    );
  }
  if (!_isJs) {
    _expectPathError(
      () => JsonCodableDecoder.decode('{"a":"not_list"}', sameKeyDec),
      const ['a'],
      'not_list',
      notContaining: 'Expected List',
    );
    _expectPathError(
      () => JsonCodableDecoder.decode(
        '{"a":"not_array","b":"bad_int"}',
        uniformDec,
      ),
      const ['b'],
      'bad_int',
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

List<(int, int)> _readIndices(KeyedDecoder k, KeyOptions opts) => [
  for (; k.moveNextKey();) (k.selectKeyIndex(opts), k.readInt()),
];

void _testKeyed() {
  final opts = KeyOptions.of(const ['a', 'b']);
  final empty = KeyOptions.of(const []);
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

void _testUniform() {
  const delimiterCases = <(String, List<List<String>>, List<double>)>[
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

  for (final (name, run) in _runners) {
    for (final (payload, aliases, expected) in delimiterCases) {
      check(
        run(
          payload,
          Decodable.fromFunction((d) => d.decodeUniformDoubleList(aliases)),
        ),
        because: '$name $payload',
      ).isNotNull().deepEquals(expected);
    }
    _expectPathError(
      () => run('[{"x":1.0,"y":"bad"}]', _uniformPointDec),
      const [0, 'y'],
      'bad',
      because: name,
    );
  }

  final arrDec = Decodable<Float64List?>.fromFunction(
    (d) => d.decodeUniformDoubleList(const [
      ['0'],
    ]),
  );
  if (_isJs || _isWasm) check(_runJsDom('[[1.5]]', arrDec)).isNull;
  if (!_isJs) {
    check(() => JsonCodableDecoder.decode('[[1.5]]', arrDec))
        .throws<CodableException>()
        .has('path', (e) => e.path)
        .deepEquals(const [0]);
  }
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

  final nullMap = DartObjectDecoder(<Object?, Object?>{
    null: 'bad_int',
  }, errorState: DartObjectErrorState()).map();
  check(nullMap.moveNextEntry()).isTrue;
  check(nullMap.keyDecoder().singleValue().isNull()).isTrue;
  _expectPathError(() => nullMap.valueDecoder().singleValue().readInt(), const [
    'null',
  ], 'bad_int');
}
