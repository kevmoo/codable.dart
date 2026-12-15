// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// Built-in `const` [Codable] codecs for Dart core primitives, collections,
/// standard library value types, and dynamic JSON-compatible values.
library;

import 'dart:typed_data';

import 'codable.dart';
import 'decoder.dart';
import 'encoder.dart';
import 'exceptions.dart';

const int _maxDynamicDepth = 64;

/// Built-in [Codable] for [int] values.
final class IntCodable implements Codable<int> {
  /// Creates an [IntCodable].
  const IntCodable();

  @override
  int decode(Decoder decoder) => decoder.singleValue().readInt();

  @override
  void encode(int value, Encoder encoder) =>
      encoder.singleValue().encodeInt(value);
}

/// Constant instance of [IntCodable].
const intCodable = IntCodable();

/// Built-in [Codable] for [double] values.
final class DoubleCodable implements Codable<double> {
  /// Creates a [DoubleCodable].
  const DoubleCodable();

  @override
  double decode(Decoder decoder) => decoder.singleValue().readDouble();

  @override
  void encode(double value, Encoder encoder) =>
      encoder.singleValue().encodeDouble(value);
}

/// Constant instance of [DoubleCodable].
const doubleCodable = DoubleCodable();

/// Built-in [Codable] for [num] values ([int] or [double]).
final class NumCodable implements Codable<num> {
  /// Creates a [NumCodable].
  const NumCodable();

  @override
  num decode(Decoder decoder) => decoder.singleValue().readNum();

  @override
  void encode(num value, Encoder encoder) {
    switch (value) {
      case final int v:
        encoder.singleValue().encodeInt(v);
      case final v:
        encoder.singleValue().encodeDouble(v.toDouble());
    }
  }
}

/// Constant instance of [NumCodable].
const numCodable = NumCodable();

/// Built-in [Codable] for [String] values.
final class StringCodable implements Codable<String> {
  /// Creates a [StringCodable].
  const StringCodable();

  @override
  String decode(Decoder decoder) => decoder.singleValue().readString();

  @override
  void encode(String value, Encoder encoder) =>
      encoder.singleValue().encodeString(value);
}

/// Constant instance of [StringCodable].
const stringCodable = StringCodable();

/// Built-in [Codable] for [bool] values.
final class BoolCodable implements Codable<bool> {
  /// Creates a [BoolCodable].
  const BoolCodable();

  @override
  bool decode(Decoder decoder) => decoder.singleValue().readBool();

  @override
  void encode(bool value, Encoder encoder) =>
      encoder.singleValue().encodeBool(value);
}

/// Constant instance of [BoolCodable].
const boolCodable = BoolCodable();

/// Built-in [Codable] for raw binary [Uint8List] byte sequences.
final class BytesCodable implements Codable<Uint8List> {
  /// Creates a [BytesCodable].
  const BytesCodable();

  @override
  Uint8List decode(Decoder decoder) => decoder.singleValue().readBytes();

  @override
  void encode(Uint8List value, Encoder encoder) =>
      encoder.singleValue().encodeBytes(value);
}

/// Constant instance of [BytesCodable].
const bytesCodable = BytesCodable();

/// Built-in [Codable] combinator for `List<T>` using an [element] codec.
final class ListCodable<T> implements Codable<List<T>> {
  /// The element [Codable] used for each list item.
  final Codable<T> element;

  /// Creates a [ListCodable] with the given [element] codec.
  const ListCodable(this.element);

  @override
  List<T> decode(Decoder decoder) => element.decodeList(decoder);

  @override
  void encode(List<T> value, Encoder encoder) =>
      element.encodeList(value, encoder);
}

/// Built-in [Codable] combinator for `Set<T>` using an [element] codec.
final class SetCodable<T> implements Codable<Set<T>> {
  /// The element [Codable] used for each set item.
  final Codable<T> element;

  /// Creates a [SetCodable] with the given [element] codec.
  const SetCodable(this.element);

  @override
  Set<T> decode(Decoder decoder) {
    final unkeyed = decoder.unkeyed();
    final result = <T>{};
    while (unkeyed.moveNext()) {
      result.add(element.decode(unkeyed.nestedDecoder()));
    }
    return result;
  }

  @override
  void encode(Set<T> value, Encoder encoder) =>
      element.encodeList(value, encoder);
}

/// Built-in [Codable] combinator for `Map<K, V>` using [key] and [value]
/// codecs.
///
/// When [key] is a [StringCodable], this uses keyed object containers
/// ([Decoder.keyed] / [Encoder.keyed]) directly while preserving explicit
/// `null` values via [KeyedEncoder.encodeValue]. For all other key codecs,
/// this uses arbitrary map containers ([Decoder.map] / [Encoder.map]).
final class MapCodable<K, V> implements Codable<Map<K, V>> {
  /// The [Codable] used for map keys.
  final Codable<K> key;

  /// The [Codable] used for map values.
  final Codable<V> value;

  /// Creates a [MapCodable] with the given [key] and [value] codecs.
  const MapCodable(this.key, this.value);

  @override
  Map<K, V> decode(Decoder decoder) {
    if (key is StringCodable) {
      final keyed = decoder.keyed();
      final result = <K, V>{};
      while (keyed.moveNextKey()) {
        final k = keyed.nextKey() as K;
        result[k] = value.decode(keyed.nestedDecoder());
      }
      return result;
    }
    final mapDecoder = decoder.map();
    final result = <K, V>{};
    while (mapDecoder.moveNextEntry()) {
      final k = key.decode(mapDecoder.keyDecoder());
      final v = value.decode(mapDecoder.valueDecoder());
      result[k] = v;
    }
    return result;
  }

  @override
  void encode(Map<K, V> value, Encoder encoder) {
    if (key is StringCodable) {
      final keyed = encoder.keyed(length: value.length);
      for (final entry in value.entries) {
        keyed.encodeValue(entry.key as String, entry.value, this.value);
      }
      return;
    }
    final mapEncoder = encoder.map(length: value.length);
    for (final entry in value.entries) {
      key.encode(entry.key, mapEncoder.keyEncoder());
      this.value.encode(entry.value, mapEncoder.valueEncoder());
    }
  }
}

/// Built-in [Codable] combinator adapting a non-nullable [inner] codec to `T?`.
///
/// Peeks at [Decoder.peekKind] before opening a scalar container so non-null
/// composite values (objects, lists, maps) decode directly through [inner].
final class NullableCodable<T> implements Codable<T?> {
  /// The underlying non-nullable [Codable] codec.
  final Codable<T> inner;

  /// Creates a [NullableCodable] wrapping [inner].
  const NullableCodable(this.inner);

  @override
  T? decode(Decoder decoder) {
    if (decoder.peekKind() == ValueKind.nullValue) {
      decoder.singleValue().readNull();
      return null;
    }
    return inner.decode(decoder);
  }

  @override
  void encode(T? value, Encoder encoder) {
    if (value == null) {
      encoder.singleValue().encodeNull();
    } else {
      inner.encode(value, encoder);
    }
  }
}

/// Built-in [Codable] for [DateTime] serialized as an ISO-8601 string
/// ([DateTime.toIso8601String] / [DateTime.parse]).
final class DateTimeCodable implements Codable<DateTime> {
  /// Creates a [DateTimeCodable].
  const DateTimeCodable();

  @override
  DateTime decode(Decoder decoder) {
    final raw = decoder.singleValue().readString();
    try {
      return DateTime.parse(raw);
    } on FormatException catch (e) {
      throw CodableException(
        'Invalid ISO-8601 DateTime string: "$raw"',
        kind: CodableErrorKind.invalidValue,
        actualValue: raw,
        underlyingError: e,
      );
    }
  }

  @override
  void encode(DateTime value, Encoder encoder) =>
      encoder.singleValue().encodeString(value.toIso8601String());
}

/// Constant instance of [DateTimeCodable].
const dateTimeCodable = DateTimeCodable();

/// Built-in [Codable] for [Uri] serialized as a string
/// ([Uri.toString] / [Uri.parse]).
final class UriCodable implements Codable<Uri> {
  /// Creates a [UriCodable].
  const UriCodable();

  @override
  Uri decode(Decoder decoder) {
    final raw = decoder.singleValue().readString();
    try {
      return Uri.parse(raw);
    } on FormatException catch (e) {
      throw CodableException(
        'Invalid URI string: "$raw"',
        kind: CodableErrorKind.invalidValue,
        actualValue: raw,
        underlyingError: e,
      );
    }
  }

  @override
  void encode(Uri value, Encoder encoder) =>
      encoder.singleValue().encodeString(value.toString());
}

/// Constant instance of [UriCodable].
const uriCodable = UriCodable();

/// Built-in [Codable] for [Duration] serialized as an integer number of
/// microseconds ([Duration.inMicroseconds]).
///
/// On JavaScript (`dart2js`) targets, microsecond values are subject to the
/// 53-bit safe integer range (`-9007199254740991` to `9007199254740991`,
/// approximately +/-285 years).
final class DurationCodable implements Codable<Duration> {
  /// Creates a [DurationCodable].
  const DurationCodable();

  @override
  Duration decode(Decoder decoder) =>
      Duration(microseconds: decoder.singleValue().readInt());

  @override
  void encode(Duration value, Encoder encoder) =>
      encoder.singleValue().encodeInt(value.inMicroseconds);
}

/// Constant instance of [DurationCodable].
const durationCodable = DurationCodable();

/// Built-in [Codable] for [BigInt] serialized as a base-10 decimal string
/// ([BigInt.toString] / [BigInt.parse]).
///
/// Encoding as a string preserves arbitrary precision across JSON, JavaScript
/// (`dart2js`), and fixed-width binary formats without 53-bit or 64-bit
/// truncation.
final class BigIntCodable implements Codable<BigInt> {
  /// Creates a [BigIntCodable].
  const BigIntCodable();

  @override
  BigInt decode(Decoder decoder) {
    final raw = decoder.singleValue().readString();
    try {
      return BigInt.parse(raw);
    } on FormatException catch (e) {
      throw CodableException(
        'Invalid BigInt string: "$raw"',
        kind: CodableErrorKind.invalidValue,
        actualValue: raw,
        underlyingError: e,
      );
    }
  }

  @override
  void encode(BigInt value, Encoder encoder) =>
      encoder.singleValue().encodeString(value.toString());
}

/// Constant instance of [BigIntCodable].
const bigIntCodable = BigIntCodable();

/// Built-in [Codable] for dynamic JSON-compatible object trees (`Object?`).
///
/// Decodes any [ValueKind] into standard Dart values (`null`, `bool`, `num`,
/// `String`, `Uint8List`, `List<Object?>`, and `Map<String, Object?>`).
///
/// Encodes `null`, `bool`, `int`, `double`, `String`, `Uint8List`, `List`, and
/// `String`-keyed `Map` trees, preserving explicit `null` map entries and
/// rejecting unsupported types or non-`String` map keys with
/// [CodableErrorKind.typeMismatch]. Cyclic or deeply nested inputs exceeding
/// 64 container levels throw [CodableException] with
/// [CodableErrorKind.invalidValue].
final class JsonValueCodable implements Codable<Object?> {
  /// Creates a [JsonValueCodable].
  const JsonValueCodable();

  @override
  Object? decode(Decoder decoder) => _decodeDynamic(decoder);

  @override
  void encode(Object? value, Encoder encoder) =>
      _encodeDynamic(value, encoder, 0);
}

/// Constant instance of [JsonValueCodable].
const jsonValueCodable = JsonValueCodable();

Null _readDynamicNull(Decoder decoder) {
  decoder.singleValue().readNull();
  return null;
}

Object? _decodeDynamic(Decoder decoder) => switch (decoder.peekKind()) {
  ValueKind.nullValue => _readDynamicNull(decoder),
  ValueKind.boolean => decoder.singleValue().readBool(),
  ValueKind.number => decoder.singleValue().readNum(),
  ValueKind.string => decoder.singleValue().readString(),
  ValueKind.bytes => decoder.singleValue().readBytes(),
  ValueKind.list => _decodeDynamicList(decoder),
  ValueKind.map => _decodeDynamicMap(decoder),
};

List<Object?> _decodeDynamicList(Decoder decoder) {
  final unkeyed = decoder.unkeyed();
  final result = <Object?>[];
  while (unkeyed.moveNext()) {
    result.add(_decodeDynamic(unkeyed.nestedDecoder()));
  }
  return result;
}

Map<String, Object?> _decodeDynamicMap(Decoder decoder) {
  final keyed = decoder.keyed();
  final result = <String, Object?>{};
  while (keyed.moveNextKey()) {
    final key = keyed.nextKey();
    result[key] = _decodeDynamic(keyed.nestedDecoder());
  }
  return result;
}

void _encodeDynamic(Object? value, Encoder encoder, int depth) {
  if (depth > _maxDynamicDepth) {
    throw const CodableException(
      'Maximum nesting depth ($_maxDynamicDepth) exceeded while encoding '
      'dynamic value',
      kind: CodableErrorKind.invalidValue,
    );
  }
  switch (value) {
    case null:
      encoder.singleValue().encodeNull();
    case final bool v:
      encoder.singleValue().encodeBool(v);
    case final int v:
      encoder.singleValue().encodeInt(v);
    case final double v:
      encoder.singleValue().encodeDouble(v);
    case final String v:
      encoder.singleValue().encodeString(v);
    case final Uint8List v:
      encoder.singleValue().encodeBytes(v);
    case final List<Object?> v:
      _encodeDynamicList(v, encoder, depth);
    case final Map<Object?, Object?> v:
      _encodeDynamicMap(v, encoder, depth);
    default:
      throw CodableException(
        'Unsupported dynamic JSON value type: ${value.runtimeType}',
        kind: CodableErrorKind.typeMismatch,
        actualValue: value,
      );
  }
}

void _encodeDynamicList(List<Object?> list, Encoder encoder, int depth) {
  final unkeyed = encoder.unkeyed(length: list.length);
  for (var i = 0; i < list.length; i++) {
    final elem = list[i];
    if (elem == null) {
      unkeyed.encodeNull();
    } else {
      _encodeDynamic(elem, unkeyed.nestedEncoder(), depth + 1);
    }
  }
}

void _validateStringKeys(Map<Object?, Object?> map) {
  if (map is Map<String, Object?>) return;
  for (final key in map.keys) {
    if (key is! String) {
      throw CodableException(
        'Expected String map key for dynamic JSON value, '
        'got ${key.runtimeType}',
        kind: CodableErrorKind.typeMismatch,
        actualValue: key,
      );
    }
  }
}

void _encodeDynamicMap(Map<Object?, Object?> map, Encoder encoder, int depth) {
  _validateStringKeys(map);
  final keyed = encoder.keyed(length: map.length);
  for (final entry in map.entries) {
    final key = entry.key as String;
    final val = entry.value;
    if (val == null) {
      keyed.encodeNull(key);
    } else {
      _encodeDynamic(val, keyed.nestedEncoder(key), depth + 1);
    }
  }
}
