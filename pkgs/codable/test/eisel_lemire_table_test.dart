// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:codable/src/json/substrate/mock/eisel_lemire.dart';
import 'package:codable/src/json/substrate/mock/span_parsers.dart';
import 'package:test/test.dart';

const int _minExp = -342;
const int _maxExp = 308;
const int _tableCount = _maxExp - _minExp + 1;

/// Standard IEEE CRC-32 over little-endian 32-bit words (JS-safe: 0 multiplies).
int _crc32Words(Iterable<int> words) {
  var crc = 0xFFFFFFFF;
  for (final word in words) {
    for (var shift = 0; shift < 32; shift += 8) {
      crc ^= (word >>> shift) & 0xFF;
      for (var bit = 0; bit < 8; bit++) {
        crc = (crc & 1) != 0 ? (crc >>> 1) ^ 0xEDB88320 : crc >>> 1;
      }
    }
  }
  return (crc ^ 0xFFFFFFFF) & 0xFFFFFFFF;
}

/// FNV-1a 32-bit over little-endian 32-bit words (64-bit VM / Wasm exact).
int _fnv1a32Words(Iterable<int> words) {
  var hash = 0x811C9DC5;
  for (final word in words) {
    for (var shift = 0; shift < 32; shift += 8) {
      hash ^= (word >>> shift) & 0xFF;
      hash = (hash * 0x01000193) & 0xFFFFFFFF;
    }
  }
  return hash;
}

/// First-principles `BigInt` oracle for `floor(q * log2(10)) + 1`.
int _bigIntBinaryExponent(int q) {
  if (q >= 0) {
    return q + BigInt.from(5).pow(q).bitLength;
  }
  return q - BigInt.from(5).pow(-q).bitLength + 1;
}

/// First-principles `BigInt` oracle for `ceil(5^q * 2^(128 + q - e))`.
({int hi, int lo}) _bigIntPower10Entry(int q) {
  final e = _bigIntBinaryExponent(q);
  final shift = 128 + q - e;
  final BigInt exact;
  if (q >= 0) {
    final pow5 = BigInt.from(5).pow(q);
    exact = shift >= 0 ? pow5 << shift : (pow5 >> -shift) + BigInt.one;
  } else {
    final pow5 = BigInt.from(5).pow(-q);
    exact = ((BigInt.one << shift) ~/ pow5) + BigInt.one;
  }

  final mask32 = BigInt.from(0xFFFFFFFF);
  final lLo = (exact & mask32).toInt();
  final lHi = ((exact >> 32) & mask32).toInt();
  final hLo = ((exact >> 64) & mask32).toInt();
  final hHi = ((exact >> 96) & mask32).toInt();
  return (hi: (hHi << 32) | hLo, lo: (lHi << 32) | lLo);
}

int _u64From32(int hi32, int lo32) => (hi32 << 32) | lo32;

void main() {
  const isJs = identical(1, 1.0);

  test('power10BinaryExponent matches BigInt oracle & 0a324c2 CRC-32', () {
    final expWords = <int>[];
    for (var q = _minExp; q <= _maxExp; q++) {
      final got = power10BinaryExponent(q);
      final expected = _bigIntBinaryExponent(q);
      expect(got, expected, reason: 'Exponent mismatch at q=$q');
      expWords.add(got & 0xFFFFFFFF);
    }
    expect(expWords.length, _tableCount);
    // Pinned IEEE CRC-32 of the 651 original `_power10Exp` Int32 entries.
    expect(_crc32Words(expWords), 0x6F610EEC);
  });

  test('synthesized power10 table matches BigInt oracle & 0a324c2 hashes', () {
    final table = debugPower10TableForTesting();
    if (isJs) {
      expect(table, isNull);
      return;
    }

    expect(table, isNotNull);
    expect(table!.length, _tableCount * 2);

    final hlWords = <int>[];
    for (var i = 0; i < _tableCount; i++) {
      final q = i + _minExp;
      final expected = _bigIntPower10Entry(q);
      final gotH = table[i * 2];
      final gotL = table[i * 2 + 1];
      expect(gotH, expected.hi, reason: 'H mismatch at q=$q (index=$i)');
      expect(gotL, expected.lo, reason: 'L mismatch at q=$q (index=$i)');

      hlWords
        ..add(gotH & 0xFFFFFFFF)
        ..add(gotH >>> 32)
        ..add(gotL & 0xFFFFFFFF)
        ..add(gotL >>> 32);
    }

    // Pinned hashes of all 651×4 32-bit words from `0a324c2`'s static tables.
    expect(_crc32Words(hlWords), 0xA9B7356E);
    expect(_fnv1a32Words(hlWords), 0xED0B1F34);
  });

  test('pinned boundary entries from 0a324c2 match bit-for-bit', () {
    final table = debugPower10TableForTesting();
    if (isJs) {
      expect(table, isNull);
      return;
    }

    final anchors = <int, (int, int, int, int, int)>{
      -342: (0x923BD65A, 0xEEF453D6, 0x06A13B40, 0x113FAA29, -1136),
      -341: (0x1B6565F8, 0x9558B466, 0xA424C508, 0x4AC7CA59, -1132),
      -1: (0xCCCCCCCC, 0xCCCCCCCC, 0xCCCCCCCD, 0xCCCCCCCC, -3),
      0: (0x00000000, 0x80000000, 0x00000000, 0x00000000, 1),
      1: (0x00000000, 0xA0000000, 0x00000000, 0x00000000, 4),
      55: (0xCFE20765, 0xD0CF4B50, 0xF741CF6D, 0xFFF4B4E3, 183),
      56: (0x81ED449F, 0x82818F12, 0x7A8921A5, 0xBFF8F10E, 187),
      307: (0x63A198E5, 0xE3D8F9E5, 0xD97723A7, 0x58180FDD, 1020),
      308: (0x5E44FF8F, 0x8E679C2F, 0xA7EA7649, 0x570F09EA, 1024),
    };

    for (final MapEntry(key: q, value: (hLo, hHi, lLo, lHi, exp))
        in anchors.entries) {
      final idx = q - _minExp;
      expect(table![idx * 2], _u64From32(hHi, hLo), reason: 'H anchor q=$q');
      expect(table[idx * 2 + 1], _u64From32(lHi, lLo), reason: 'L anchor q=$q');
      expect(power10BinaryExponent(q), exp, reason: 'exp anchor q=$q');
    }
  });

  test('tryParseDoubleFastEiselLemire edge exponents and JS fallback', () {
    expect(tryParseDoubleFastEiselLemire(0, 0, false), 0.0);
    expect(tryParseDoubleFastEiselLemire(0, 0, true)!.isNegative, isTrue);
    expect(tryParseDoubleFastEiselLemire(123456, 0, false), 123456.0);
    expect(tryParseDoubleFastEiselLemire(1, -343, false), isNull);
    expect(tryParseDoubleFastEiselLemire(1, 309, false), isNull);

    if (isJs) {
      expect(tryParseDoubleFastEiselLemire(12345, -2, false), isNull);
      return;
    }

    expect(tryParseDoubleFastEiselLemire(12345, -2, false), 123.45);
    expect(tryParseDoubleFastEiselLemire(12345, -2, true), -123.45);
    expect(
      tryParseDoubleFastEiselLemire(int.parse('17976931348623157'), 292, false),
      1.7976931348623157e308,
    );
    expect(
      tryParseDoubleFastEiselLemire(
        int.parse('22250738585072014'),
        -324,
        false,
      ),
      2.2250738585072014e-308,
    );
    expect(tryParseDoubleFastEiselLemire(1, 308, false), 1e308);
    expect(tryParseDoubleFastEiselLemire(1, -307, false), 1e-307);
  });

  test('tryParseDoubleUtf8 matches double.parse across extreme edges', () {
    const samples = <String>[
      '0.0',
      '-0.0',
      '0.1',
      '-123.45678901234567',
      '1e-307',
      '2.2250738585072014e-308',
      '2.225073858507201e-308',
      '5e-324',
      '1e308',
      '1.7976931348623157e308',
      '9007199254740993.0',
      '1.0000000000000001e23',
      '3.141592653589793238462643383279',
    ];

    for (final text in samples) {
      final bytes = Uint8List.fromList(utf8.encode(text));
      final got = tryParseDoubleUtf8(bytes, 0, bytes.length);
      final expected = double.parse(text);
      expect(got, expected, reason: 'Mismatch for "$text"');
      expect(got?.isNegative, expected.isNegative, reason: 'Sign for "$text"');
    }
  });
}
