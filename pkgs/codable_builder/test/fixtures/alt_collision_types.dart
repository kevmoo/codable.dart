// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:codable/codable.dart';

part 'alt_collision_types.g.dart';

/// Enum intentionally sharing the simple name `Status` with `test_models.dart`.
enum Status { pending, done }

/// User-defined `@Codable()` class intentionally named `Map` (not `dart:core`).
@Codable()
final class Map {
  final String title;

  const Map({required this.title});
}

/// User-defined `@Codable()` class intentionally named `Set` (not `dart:core`).
@Codable()
final class Set {
  final int count;

  const Set({required this.count});
}

/// User-defined `@Codable()` class intentionally named `List` (not `dart:core`).
@Codable()
final class List {
  final String label;

  const List({required this.label});
}

/// Parameterized custom codec exported as a top-level `const` for prefixed
/// constant revival tests.
final class AltClampedIntCodec implements Codable<int> {
  final int min;
  final int max;
  final int offset;

  const AltClampedIntCodec(this.min, this.max, {this.offset = 0});

  @override
  int decode(Decoder decoder) {
    final raw = decoder.singleValue().readInt() + offset;
    return raw.clamp(min, max);
  }

  @override
  void encode(int value, Encoder encoder) {
    encoder.singleValue().encodeInt(value.clamp(min, max) - offset);
  }
}

const kAltClampedIntCodec = AltClampedIntCodec(0, 50, offset: 2);

int _decodeOffsetInt(Decoder decoder) => decoder.singleValue().readInt() + 10;

void _encodeOffsetInt(int value, Encoder encoder) {
  encoder.singleValue().encodeInt(value - 10);
}

/// Top-level `const` wrapping `Codable.fromFunctions` (which redirects to a
/// private implementation class in `package:codable`).
const kFromFunctionsIntCodec = Codable<int>.fromFunctions(
  decode: _decodeOffsetInt,
  encode: _encodeOffsetInt,
);

/// Top-level function tear-off target for prefixed constant revival tests.
int doubleInt(int v) => v * 2;

/// Static method tear-off target for prefixed constant revival tests.
final class AltIntOps {
  static int triple(int v) => v * 3;
}

/// Constant value class with a `static const` matching a constructor value.
final class AltRange {
  final int min;

  const AltRange(this.min);

  static const zero = AltRange(0);
}
