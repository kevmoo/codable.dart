// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:typed_data';

import 'package:meta/meta.dart';

/// Sign-bit constant (`0x8000000000000000` on 64-bit platforms) expressed via
/// shift so `dart2js` compiles without 64-bit integer literal errors.
const int _bit63 = 1 << 63;

/// Minimum and maximum decimal exponents supported by the Eisel-Lemire table.
const int _minDecimalExp = -342;
const int _maxDecimalExp = 308;
const int _power10Count = _maxDecimalExp - _minDecimalExp + 1; // 651

// Lazily synthesized 128-bit power-of-10 lookup table for Eisel-Lemire
// (q in [-342, 308], interleaved `[H_0, L_0, H_1, L_1, ...]`).
//
// Storing 651×2 64-bit entries as `const List<int>` literals forces `dart2wasm`
// to emit ~3,164 WasmGC `i64.const; struct.new $BoxedInt` global-init ops
// (~16 KiB gz9). Synthesizing them once lazily with 192-bit fixed-point
// arithmetic (6×32-bit unsigned limbs = 64 guard bits below the 128-bit
// mantissa) eliminates all static table data while matching every entry
// bit-for-bit in ~30 µs on first parse.
//
// Error bound: keeping `x in [2^191, 2^192)` multiplies prior truncation error
// by `T_k / T_j < 2`, bounding accumulated error over 342 steps to `< 684`
// (< 10 bits), leaving >54 exact guard bits (min observed margin: 55 bits).
final Int64List? _power10Table = _buildPower10Table();

/// Returns the synthesized `[H_0, L_0, ...]` table for unit tests.
@visibleForTesting
Int64List? debugPower10TableForTesting() => _power10Table;

/// Computes `floor(decimalExp * log2(10)) + 1` for `decimalExp in [-342, 308]`.
///
/// Exact across the full Eisel-Lemire range (`217706 / 65536 ~= log2(10)`).
@pragma('vm:prefer-inline')
@pragma('wasm:prefer-inline')
@visibleForTesting
int power10BinaryExponent(int decimalExp) {
  final shifted = (decimalExp * 217706) >> 16;
  return (identical(1, 1.0) ? shifted.toSigned(32) : shifted) + 1;
}

void _writePower10Entry(
  Int64List table,
  int index,
  Int64List limbs,
  bool roundUp,
) {
  var lo = (limbs[3] << 32) | limbs[2];
  var hi = (limbs[5] << 32) | limbs[4];
  if (roundUp) {
    lo += 1;
    if (lo == 0) {
      hi += 1;
    }
  }
  final offset = index << 1;
  table[offset] = hi;
  table[offset + 1] = lo;
}

void _mulBy5AndNormalize(Int64List limbs) {
  var carry = 0;
  for (var i = 0; i < 6; i++) {
    final v = limbs[i] * 5 + carry;
    limbs[i] = v & 0xFFFFFFFF;
    carry = v >>> 32;
  }
  final shift = carry >= 4 ? 3 : 2;
  final invShift = 32 - shift;
  for (var i = 0; i < 5; i++) {
    limbs[i] = (limbs[i] >>> shift) | ((limbs[i + 1] << invShift) & 0xFFFFFFFF);
  }
  limbs[5] = (limbs[5] >>> shift) | ((carry << invShift) & 0xFFFFFFFF);
}

void _divBy5AndNormalize(Int64List limbs) {
  final shift = limbs[5] < 0xA0000000 ? 3 : 2;
  final invShift = 32 - shift;
  var rem = limbs[5] >>> invShift;
  for (var i = 5; i >= 0; i--) {
    final loBits = i > 0 ? limbs[i - 1] >>> invShift : 0;
    final word = ((limbs[i] << shift) & 0xFFFFFFFF) | loBits;
    final dividend = (rem << 32) | word;
    final quotient = dividend ~/ 5;
    limbs[i] = quotient;
    rem = dividend - quotient * 5;
  }
}

Int64List? _buildPower10Table() {
  if (identical(1, 1.0)) return null;
  final table = Int64List(_power10Count * 2);
  final limbs = Int64List(6);

  // q = 0 .. 308 (indices 342 .. 650).
  // Exact for 5^q < 2^128 (q <= 55); round up for truncated odd 5^q (q >= 56).
  limbs[5] = 0x80000000;
  for (var q = 0; q <= _maxDecimalExp; q++) {
    _writePower10Entry(table, q - _minDecimalExp, limbs, q >= 56);
    if (q < _maxDecimalExp) {
      _mulBy5AndNormalize(limbs);
    }
  }

  // q = -1 .. -342 (indices 341 .. 0).
  final negLimbs = Int64List(6)..[5] = 0x80000000;
  for (var k = 1; k <= -_minDecimalExp; k++) {
    _divBy5AndNormalize(negLimbs);
    _writePower10Entry(table, -_minDecimalExp - k, negLimbs, true);
  }
  return table;
}

// Unsigned 64-bit comparisons.
//
// On the VM and Wasm `int` is a signed 64-bit integer, so a mantissa that has
// wrapped past 2^63 compares as negative; flipping the sign bit restores
// unsigned ordering. On the web `int` is a double and bitwise operators are
// evaluated with 32-bit semantics: `x ^ _bit63` truncates its operands to 32
// bits and yields `ToUint32(x)`, so the sign trick silently compares the low
// 32 bits of each side. Web values reaching these helpers are non-negative
// doubles, so a plain comparison is both correct and exact there.

@pragma('vm:prefer-inline')
@pragma('wasm:prefer-inline')
bool unsignedLe(int a, int b) =>
    identical(1, 1.0) ? a <= b : (a ^ _bit63) <= (b ^ _bit63);

@pragma('vm:prefer-inline')
@pragma('wasm:prefer-inline')
bool _unsignedLt(int a, int b) =>
    identical(1, 1.0) ? a < b : (a ^ _bit63) < (b ^ _bit63);

@pragma('vm:prefer-inline')
@pragma('wasm:prefer-inline')
int _clz64(int w) {
  if (w < 0) {
    return 0;
  }
  if (w == 0) {
    return 64;
  }
  return 64 - w.bitLength;
}

@pragma('vm:prefer-inline')
@pragma('wasm:prefer-inline')
int _mul64x64High(int a, int b) {
  final aLo = a & 0xFFFFFFFF;
  final aHi = a >>> 32;
  final bLo = b & 0xFFFFFFFF;
  final bHi = b >>> 32;

  final p0 = aLo * bLo;
  final p1 = aLo * bHi;
  final p2 = aHi * bLo;
  final p3 = aHi * bHi;

  final cy0 = (p0 >>> 32) + (p1 & 0xFFFFFFFF) + (p2 & 0xFFFFFFFF);
  return p3 + (p1 >>> 32) + (p2 >>> 32) + (cy0 >>> 32);
}

final ByteData _sharedFloat64Buffer = ByteData(8);

@pragma('vm:prefer-inline')
@pragma('wasm:prefer-inline')
double _doubleFromBits(int bits) {
  _sharedFloat64Buffer.setInt64(0, bits, Endian.host);
  return _sharedFloat64Buffer.getFloat64(0, Endian.host);
}

@pragma('vm:prefer-inline')
@pragma('wasm:prefer-inline')
bool _isAmbiguousHalfway(int hi, int shiftedLo) {
  final low11 = hi & 0x7FF;
  if (low11 == 0x3FF) {
    final loPlusErr = shiftedLo + 1;
    return _unsignedLt(loPlusErr, shiftedLo);
  }
  return low11 == 0x400 && shiftedLo == 0;
}

@pragma('vm:prefer-inline')
@pragma('wasm:prefer-inline')
double? _roundAndPackEiselLemire(
  int hi,
  int lo,
  int decimalExp,
  int lz,
  bool isNegative,
) {
  final isBit63Set = (hi & _bit63) != 0;
  final finalShift = isBit63Set ? 0 : 1;
  final normHi = isBit63Set ? hi : ((hi << 1) | (lo >>> 63));
  final shiftedLo = isBit63Set ? lo : (lo << 1);

  final biasedExp =
      power10BinaryExponent(decimalExp) - lz - finalShift + 1023 + 63;
  if (biasedExp <= 0 ||
      biasedExp >= 2047 ||
      _isAmbiguousHalfway(normHi, shiftedLo)) {
    return null;
  }

  var mantissaBits = normHi + 0x400;
  var finalExp = biasedExp;
  if (_unsignedLt(mantissaBits, normHi)) {
    mantissaBits = (mantissaBits >>> 1) | _bit63;
    finalExp++;
    if (finalExp >= 2047) {
      return null;
    }
  }

  final fractionBits = (mantissaBits >>> 11) & 0x000FFFFFFFFFFFFF;
  final signBit = isNegative ? _bit63 : 0;
  final floatBits = signBit | (finalExp << 52) | fractionBits;

  return _doubleFromBits(floatBits);
}

/// Pure-Dart 64-bit IEEE-754 Eisel-Lemire floating-point converter.
///
/// Returns `null` when [decimalExp] is out of table bounds, on JS runtimes
/// (`identical(1, 1.0)`), on subnormal/overflow exponents, or when the 192-bit
/// product falls within the midpoint ambiguity window requiring fallback.
@pragma('vm:prefer-inline')
@pragma('wasm:prefer-inline')
double? tryParseDoubleFastEiselLemire(
  int mantissa,
  int decimalExp,
  bool isNegative,
) {
  if (mantissa == 0) {
    return isNegative ? -0.0 : 0.0;
  }

  if (decimalExp == 0 && unsignedLe(mantissa, 0x001FFFFFFFFFFFFF)) {
    return isNegative ? -mantissa.toDouble() : mantissa.toDouble();
  }

  if (decimalExp < _minDecimalExp ||
      decimalExp > _maxDecimalExp ||
      identical(1, 1.0)) {
    return null;
  }

  final power10Table = _power10Table;
  if (power10Table == null) {
    return null;
  }

  final tableOffset = (decimalExp - _minDecimalExp) << 1;
  final power10H = power10Table[tableOffset];
  final power10L = power10Table[tableOffset + 1];

  final lz = _clz64(mantissa);
  final normMantissa = mantissa << lz;

  // 192-bit full multiplication: normMantissa * (H_q * 2^64 + L_q)
  final p1Hi = _mul64x64High(normMantissa, power10L);

  final aLo = normMantissa & 0xFFFFFFFF;
  final aHi = normMantissa >>> 32;
  final bLo = power10H & 0xFFFFFFFF;
  final bHi = power10H >>> 32;

  final p0 = aLo * bLo;
  final p1 = aLo * bHi;
  final p2 = aHi * bLo;
  final p3 = aHi * bHi;

  final cy0 = (p0 >>> 32) + (p1 & 0xFFFFFFFF) + (p2 & 0xFFFFFFFF);
  final p2Lo = (p0 & 0xFFFFFFFF) | ((cy0 & 0xFFFFFFFF) << 32);
  var p2Hi = p3 + (p1 >>> 32) + (p2 >>> 32) + (cy0 >>> 32);

  final lo = p2Lo + p1Hi;
  if (_unsignedLt(lo, p1Hi)) {
    p2Hi++;
  }

  return _roundAndPackEiselLemire(p2Hi, lo, decimalExp, lz, isNegative);
}
