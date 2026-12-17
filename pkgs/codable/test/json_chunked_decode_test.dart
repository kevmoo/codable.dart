// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:checks/checks.dart';
import 'package:codable/codable.dart';
import 'package:codable/codable_json.dart';
import 'package:test/test.dart';

final class _CountingSink<T> implements Sink<T> {
  final List<T> values = <T>[];
  int closeCount = 0;

  @override
  void add(T data) {
    values.add(data);
  }

  @override
  void close() {
    closeCount++;
  }
}

Map<String, Object?> _decodeFlatObject(Decoder decoder) {
  final keyed = decoder.keyed();
  final result = <String, Object?>{};
  while (keyed.moveNextKey()) {
    final key = keyed.nextKey();
    switch (keyed.peekKind()) {
      case ValueKind.string:
        result[key] = keyed.readString();
      case ValueKind.number:
        result[key] = keyed.readInt();
      case ValueKind.boolean:
        result[key] = keyed.readBool();
      default:
        keyed.skipValue();
    }
  }
  return result;
}

const _flatObjectDecodable = Decodable<Map<String, Object?>>.fromFunction(
  _decodeFlatObject,
);

List<int> _decodeIntList(Decoder decoder) {
  final unkeyed = decoder.unkeyed();
  final out = <int>[];
  while (unkeyed.moveNext()) {
    out.add(unkeyed.readInt());
  }
  return out;
}

const _intListDecodable = Decodable<List<int>>.fromFunction(_decodeIntList);

Uint8List _paddedIntArray(int totalBytes, int elementValue) {
  final bytes = Uint8List(totalBytes);
  bytes.fillRange(0, bytes.length, 0x20); // ASCII space
  final prefix = utf8.encode('[$elementValue');
  bytes.setRange(0, prefix.length, prefix);
  bytes[bytes.length - 1] = 0x5D; // ']'
  return bytes;
}

void _testMultiByteUtf8SplitAcrossOneByteChunks() {
  final payload = utf8.encode('{"text":"café 🚀✨こんにちは","ok":true,"n":42}');
  final outSink = _CountingSink<Map<String, Object?>>();
  final sink = JsonCodableDecoder.startChunkedConversion(
    outSink,
    _flatObjectDecodable,
  );

  for (var i = 0; i < payload.length; i++) {
    sink.add(Uint8List.fromList([payload[i]]));
  }
  sink.close();

  check(outSink.closeCount).equals(1);
  check(outSink.values).length.equals(1);
  check(outSink.values.single)
      .deepEquals({'text': 'café 🚀✨こんにちは', 'ok': true, 'n': 42});
}

void _testAddSliceOffsetsEmptyAndIsLast() {
  final framed = Uint8List.fromList(utf8.encode('NOISE[10,20,30]NOISE'));
  final outSink = _CountingSink<List<int>>();
  final sink = JsonCodableDecoder.startChunkedConversion(
    outSink,
    _intListDecodable,
  );

  sink.addSlice(framed, 5, 5, false); // empty slice
  sink.addSlice(framed, 5, 9, false); // '[10,'
  sink.addSlice(framed, 9, 9, false); // empty slice mid-stream
  sink.addSlice(framed, 9, 15, true); // '20,30]' + isLast
  sink.close(); // idempotent after isLast

  check(outSink.closeCount).equals(1);
  check(outSink.values).length.equals(1);
  check(outSink.values.single).deepEquals([10, 20, 30]);
}

void _testAddSliceRangeValidation() {
  final data = Uint8List.fromList(utf8.encode('[1,2]'));
  final outSink = _CountingSink<List<int>>();
  final sink = JsonCodableDecoder.startChunkedConversion(
    outSink,
    _intListDecodable,
  );

  check(() => sink.addSlice(data, -1, 2, false)).throws<RangeError>();
  check(() => sink.addSlice(data, 0, 99, false)).throws<RangeError>();
  check(() => sink.addSlice(data, 3, 1, false)).throws<RangeError>();

  // Sink remains usable after rejected invalid slice arguments.
  sink.addSlice(data, 0, data.length, true);
  check(outSink.values.single).deepEquals([1, 2]);
}

void _testIdempotentCloseAndPostCloseErrors() {
  var decodeCalls = 0;
  final outSink = _CountingSink<int>();
  final sink = JsonCodableDecoder.startChunkedConversion<int>(
    outSink,
    Decodable.fromFunction((decoder) {
      decodeCalls++;
      return decoder.singleValue().readInt();
    }),
  );

  sink.add(utf8.encode('123'));
  sink.close();
  sink.close();

  check(decodeCalls).equals(1);
  check(outSink.closeCount).equals(1);
  check(outSink.values).deepEquals([123]);

  final extra = Uint8List.fromList([0x31]);
  check(() => sink.add(extra)).throws<StateError>();
  check(() => sink.addSlice(extra, 0, 1, false)).throws<StateError>();
}

void _testExceptionMidDecodeReleasesPoolSafely() {
  final outSink = _CountingSink<int>();
  final failingSink = JsonCodableDecoder.startChunkedConversion<int>(
    outSink,
    Decodable.fromFunction((decoder) {
      final unkeyed = decoder.unkeyed();
      unkeyed.moveNext();
      unkeyed.readInt();
      throw StateError('intentional failure mid-decode');
    }),
  );

  failingSink.add(_paddedIntArray(80 * 1024, 9));
  check(failingSink.close).throws<StateError>();
  check(outSink.values).isEmpty;
  check(outSink.closeCount).equals(0);
  check(() => failingSink.add([0x5B])).throws<StateError>();

  // Subsequent smaller decode must succeed with zero leftover bytes.
  final nextOut = _CountingSink<Map<String, Object?>>();
  final nextSink = JsonCodableDecoder.startChunkedConversion(
    nextOut,
    _flatObjectDecodable,
  );
  nextSink.add(utf8.encode('{"clean":true}'));
  nextSink.close();

  check(nextOut.values.single).deepEquals({'clean': true});
}

void _testMalformedAndTrailingGarbageNoPoisoning() {
  final badOut = _CountingSink<Map<String, Object?>>();
  final trailingSink = JsonCodableDecoder.startChunkedConversion(
    badOut,
    _flatObjectDecodable,
  );
  trailingSink.add(utf8.encode('{"a":1} trailing'));
  check(trailingSink.close).throws<FormatException>();
  check(badOut.values).isEmpty;

  final truncatedSink = JsonCodableDecoder.startChunkedConversion(
    badOut,
    _flatObjectDecodable,
  );
  truncatedSink.add(utf8.encode('{"a":'));
  check(truncatedSink.close).throws<FormatException>();
  check(badOut.values).isEmpty;

  final mismatchOut = _CountingSink<List<int>>();
  final mismatchSink = JsonCodableDecoder.startChunkedConversion(
    mismatchOut,
    _intListDecodable,
  );
  mismatchSink.add(utf8.encode('["not_an_int"]'));
  check(mismatchSink.close).throws<CodableException>();
  check(mismatchOut.values).isEmpty;

  final recoveryOut = _CountingSink<Map<String, Object?>>();
  final recoverySink = JsonCodableDecoder.startChunkedConversion(
    recoveryOut,
    _flatObjectDecodable,
  );
  recoverySink.add(utf8.encode('{"ok":7}'));
  recoverySink.close();
  check(recoveryOut.values.single).deepEquals({'ok': 7});
}

void _testPoolReuseLargeToSmallTruncationSafety() {
  final firstOut = _CountingSink<List<int>>();
  final firstSink = JsonCodableDecoder.startChunkedConversion(
    firstOut,
    _intListDecodable,
  );
  firstSink.add(_paddedIntArray(96 * 1024, 77));
  firstSink.close();
  check(firstOut.values.single).deepEquals([77]);

  final secondOut = _CountingSink<Map<String, Object?>>();
  final secondSink = JsonCodableDecoder.startChunkedConversion(
    secondOut,
    _flatObjectDecodable,
  );
  secondSink.add(utf8.encode('{"k":1}'));
  secondSink.close();
  check(secondOut.values.single).deepEquals({'k': 1});
}

List<int> _runInnerChunkedDecode() {
  final innerOut = _CountingSink<List<int>>();
  final innerSink = JsonCodableDecoder.startChunkedConversion(
    innerOut,
    _intListDecodable,
  );
  innerSink.add(_paddedIntArray(70 * 1024, 555));
  innerSink.close();
  return innerOut.values.single;
}

void _testReEntrantNestedStartChunkedConversion() {
  List<int>? innerDecoded;
  final outerOut = _CountingSink<Map<String, Object?>>();
  final outerSink = JsonCodableDecoder.startChunkedConversion(
    outerOut,
    Decodable.fromFunction((outerDecoder) {
      final keyed = outerDecoder.keyed();
      final result = <String, Object?>{};
      while (keyed.moveNextKey()) {
        final key = keyed.nextKey();
        if (key == 'first') {
          result[key] = keyed.readInt();
          innerDecoded = _runInnerChunkedDecode();
        } else {
          result[key] = keyed.readString();
        }
      }
      return result;
    }),
  );

  outerSink.add(utf8.encode('{"first":1,"second":"untouched"}'));
  outerSink.close();

  check(innerDecoded).isNotNull().deepEquals([555]);
  check(outerOut.values.single).deepEquals({'first': 1, 'second': 'untouched'});
}

void _testOverFourMegabytePoolCapRelease() {
  final hugeOut = _CountingSink<List<int>>();
  final hugeSink = JsonCodableDecoder.startChunkedConversion(
    hugeOut,
    _intListDecodable,
  );
  hugeSink.add(_paddedIntArray(4 * 1024 * 1024 + 512, 99));
  hugeSink.close();
  check(hugeOut.values.single).deepEquals([99]);

  final smallOut = _CountingSink<List<int>>();
  final smallSink = JsonCodableDecoder.startChunkedConversion(
    smallOut,
    _intListDecodable,
  );
  smallSink.add(utf8.encode('[4,5,6]'));
  smallSink.close();
  check(smallOut.values.single).deepEquals([4, 5, 6]);
}

void _testUserInfoAndForceJsDomPropagation() {
  final tokenKey = Object();
  for (final forceJsDom in [false, true]) {
    final outSink = _CountingSink<String>();
    final sink = JsonCodableDecoder.startChunkedConversion<String>(
      outSink,
      Decodable.fromFunction((decoder) {
        final tag = decoder.userInfo[tokenKey] as String?;
        final map = _decodeFlatObject(decoder);
        return '$tag:${map['v']}';
      }),
      userInfo: {tokenKey: 'ctx', if (forceJsDom) #forceJsDom: true},
    );

    final payload = utf8.encode('{"v":42}');
    sink.addSlice(payload, 0, 4, false);
    sink.addSlice(payload, 4, payload.length, true);

    check(outSink.values.single).equals('ctx:42');
  }
}

void _testCallerBufferMutationDoesNotCorruptDecode() {
  final raw = utf8.encode('{"msg":"immutable_copy","n":8}');
  final reusable = Uint8List(8);
  final outSink = _CountingSink<Map<String, Object?>>();
  final sink = JsonCodableDecoder.startChunkedConversion(
    outSink,
    _flatObjectDecodable,
  );

  for (var i = 0; i < raw.length; i += 6) {
    final end = (i + 6 < raw.length) ? i + 6 : raw.length;
    final len = end - i;
    reusable.setRange(1, 1 + len, raw, i);
    sink.addSlice(reusable, 1, 1 + len, false);
    reusable.fillRange(0, reusable.length, 0x78); // overwrite with 'x'
  }
  sink.close();

  check(outSink.values.single).deepEquals({'msg': 'immutable_copy', 'n': 8});
}

void main() {
  group('JsonCodableDecoder.startChunkedConversion', () {
    test(
      'decodes multi-byte UTF-8 split across 1-byte chunks',
      _testMultiByteUtf8SplitAcrossOneByteChunks,
    );
    test(
      'handles addSlice offsets, empty slices, and isLast auto-close',
      _testAddSliceOffsetsEmptyAndIsLast,
    );
    test(
      'validates addSlice ranges with RangeError',
      _testAddSliceRangeValidation,
    );
    test(
      'close is idempotent and rejects subsequent add/addSlice',
      _testIdempotentCloseAndPostCloseErrors,
    );
    test(
      'releases pool safely when Decodable throws mid-decode',
      _testExceptionMidDecodeReleasesPoolSafely,
    );
    test(
      'rejects trailing garbage and malformed JSON without poisoning',
      _testMalformedAndTrailingGarbageNoPoisoning,
    );
    test(
      'reuses pooled buffer safely from >64 KB to small payload',
      _testPoolReuseLargeToSmallTruncationSafety,
    );
    test(
      'supports re-entrant nested startChunkedConversion without aliasing',
      _testReEntrantNestedStartChunkedConversion,
    );
    test(
      'handles >4 MB payload beyond pool cap cleanly',
      _testOverFourMegabytePoolCapRelease,
    );
    test(
      'propagates userInfo including #forceJsDom parity flag',
      _testUserInfoAndForceJsDomPropagation,
    );
    test(
      'copies caller buffer so immediate mutation cannot corrupt decode',
      _testCallerBufferMutationDoesNotCorruptDecode,
    );
  });
}
