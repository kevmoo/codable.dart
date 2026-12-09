// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

// ignore_for_file: library_private_types_in_public_api, unused_field

import 'package:codable/codable.dart';

import 'prefixed_models.dart' show PrefixedPolymorphicHost;

@Codable()
class PrefixedNested {
  final String label;

  const PrefixedNested(this.label);
}

@Codable()
class PrefixedBox<T> {
  final T value;

  const PrefixedBox(this.value);
}

enum PrefixedEnum { alpha, beta }

enum _HiddenEnum { one, two }

typedef HiddenEnumAlias = _HiddenEnum;

typedef PrefixedNestedAlias = PrefixedNested;

typedef NullablePrefixedNestedAlias = PrefixedNested?;

const kDefaultNested = PrefixedNested('default');

const prefixedDurationCodable = PrefixedDurationCodable();

class PrefixedDurationCodable implements Codable<Duration> {
  const PrefixedDurationCodable();

  @override
  Duration decode(Decoder decoder) =>
      Duration(milliseconds: decoder.singleValue().readInt());

  @override
  void encode(Duration value, Encoder encoder) {
    encoder.singleValue().encodeInt(value.inMilliseconds);
  }
}

class PrefixedStaticCodable implements Codable<Duration> {
  static const instance = PrefixedStaticCodable();

  const PrefixedStaticCodable();

  @override
  Duration decode(Decoder decoder) =>
      Duration(milliseconds: decoder.singleValue().readInt());

  @override
  void encode(Duration value, Encoder encoder) {
    encoder.singleValue().encodeInt(value.inMilliseconds);
  }
}

class PrefixedBound {
  const PrefixedBound();
}

@Codable()
class PrefixedSub extends PrefixedPolymorphicHost {
  final int code;

  const PrefixedSub(this.code);
}

typedef UnimportedStringAlias = String;

@Codable()
class UnimportedNested {
  final String label;

  const UnimportedNested(this.label);
}

@Codable()
class _PrivateNested {
  final String label;

  const _PrivateNested(this.label);
}

class UnimportedAliasBase {
  final UnimportedStringAlias label;

  const UnimportedAliasBase(this.label);
}

class UnimportedNestedBase {
  final UnimportedNested? nested;

  const UnimportedNestedBase(this.nested);
}

class PrivateNestedBase {
  final _PrivateNested? nested;

  const PrivateNestedBase(this.nested);
}
