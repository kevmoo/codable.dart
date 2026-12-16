/// Encoder and container contracts for serialization.
library;

import 'dart:typed_data';

import 'codable.dart';

/// Top-level encoding context providing access to specialized encoding
/// containers.
abstract interface class Encoder {
  /// Whether the underlying format is human-readable (such as JSON or YAML)
  /// rather than a compact binary wire format (such as CBOR).
  bool get isHumanReadable;

  /// Extensible context map for passing runtime dependency handles, options, or
  /// flags.
  Map<Object, Object?> get userInfo;

  /// Opens a keyed container for writing object key-value pairs.
  ///
  /// When [length] is provided, it must equal the exact number of entries
  /// written to the returned container.
  KeyedEncoder keyed({int? length});

  /// Opens an unkeyed container for writing sequential elements into an array.
  UnkeyedEncoder unkeyed({int? length});

  /// Opens a map container for writing arbitrary key-value entries.
  MapEncoder map({int? length});

  /// Opens a single-value container for writing a standalone scalar value.
  SingleValueEncoder singleValue();
}

/// Map encoder for writing arbitrary key-value entries.
abstract interface class MapEncoder {
  /// Returns an [Encoder] for writing the next map entry's key.
  Encoder keyEncoder();

  /// Returns an [Encoder] for writing the current map entry's value.
  Encoder valueEncoder();
}

/// Keyed encoder for writing object key-value pairs.
///
/// **Null Handling**: `encodeNullable*` methods **omit the key** when
/// `value == null` (sparse object encoding, matching
/// `GenerateCodable.includeIfNull: false`). To emit an explicit `null` entry
/// for a key (for example when `includeIfNull` is `true` or a nullable field
/// declares a non-null default value), call [encodeNull] directly. By contrast,
/// [UnkeyedEncoder] and [SingleValueEncoder] `encodeNullable*` methods always
/// write an explicit `null`.
abstract interface class KeyedEncoder {
  /// Encodes a non-nullable integer value for [key].
  void encodeInt(String key, int value);

  /// Encodes a nullable integer value for [key], omitting [key] if [value] is
  /// `null`.
  void encodeNullableInt(String key, int? value);

  /// Encodes a non-nullable double value for [key].
  void encodeDouble(String key, double value);

  /// Encodes a nullable double value for [key], omitting [key] if [value] is
  /// `null`.
  void encodeNullableDouble(String key, double? value);

  /// Encodes a non-nullable String value for [key].
  void encodeString(String key, String value);

  /// Encodes a nullable String value for [key], omitting [key] if [value] is
  /// `null`.
  void encodeNullableString(String key, String? value);

  /// Encodes a non-nullable boolean value for [key].
  void encodeBool(String key, bool value);

  /// Encodes a nullable boolean value for [key], omitting [key] if [value] is
  /// `null`.
  void encodeNullableBool(String key, bool? value);

  /// Encodes a non-nullable binary byte sequence for [key].
  void encodeBytes(String key, Uint8List value);

  /// Encodes a nullable binary byte sequence for [key], omitting [key] if
  /// [value] is `null`.
  void encodeNullableBytes(String key, Uint8List? value);

  /// Encodes an explicit null value for [key].
  void encodeNull(String key);

  /// Opens a child [Encoder] positioned at [key] for direct inlined encoding
  /// without closure allocation.
  Encoder nestedEncoder(String key);

  /// Encodes a nested value [value] for [key] using [encodable].
  ///
  /// Unlike [encodeNullableValue], this unconditionally delegates to
  /// [encodable] (so passing a nullable [encodable] such as `NullableCodable`
  /// writes an explicit `null` entry when [value] is `null`).
  void encodeValue<T>(String key, T value, Encodable<T> encodable);

  /// Encodes a nullable nested value [value] for [key] using [encodable],
  /// omitting [key] if [value] is `null`.
  void encodeNullableValue<T>(String key, T? value, Encodable<T> encodable);

  /// Encodes an iterable of [elements] for [key] using [encodable].
  void encodeList<T>(String key, Iterable<T> elements, Encodable<T> encodable);

  /// Encodes an integer list for [key].
  void encodeIntList(String key, List<int> values);

  /// Encodes a double list for [key].
  void encodeDoubleList(String key, List<double> values);

  /// Encodes a String list for [key].
  void encodeStringList(String key, List<String> values);

  /// Encodes a bool list for [key].
  void encodeBoolList(String key, List<bool> values);
}

/// Unkeyed encoder for writing sequential elements into an array.
///
/// **Null Handling**: `encodeNullable*` methods write an explicit `null`
/// element (via [encodeNull]) when `value == null` to preserve positional
/// indices. Contrast with [KeyedEncoder], whose `encodeNullable*` methods omit
/// the key on `null`.
abstract interface class UnkeyedEncoder {
  /// Encodes a non-nullable integer element.
  void encodeInt(int value);

  /// Encodes a nullable integer element, writing an explicit `null` when
  /// [value] is `null`.
  void encodeNullableInt(int? value);

  /// Encodes a non-nullable double element.
  void encodeDouble(double value);

  /// Encodes a nullable double element, writing an explicit `null` when
  /// [value] is `null`.
  void encodeNullableDouble(double? value);

  /// Encodes a non-nullable String element.
  void encodeString(String value);

  /// Encodes a nullable String element, writing an explicit `null` when
  /// [value] is `null`.
  void encodeNullableString(String? value);

  /// Encodes a non-nullable boolean element.
  void encodeBool(bool value);

  /// Encodes a nullable boolean element, writing an explicit `null` when
  /// [value] is `null`.
  void encodeNullableBool(bool? value);

  /// Encodes a non-nullable binary byte sequence element.
  void encodeBytes(Uint8List value);

  /// Encodes a nullable binary byte sequence element, writing an explicit
  /// `null` when [value] is `null`.
  void encodeNullableBytes(Uint8List? value);

  /// Encodes an explicit null element.
  void encodeNull();

  /// Opens a child [Encoder] positioned at the next array element for direct
  /// inlined encoding without closure allocation.
  Encoder nestedEncoder();

  /// Encodes a custom element [value] using [encodable].
  void encodeElement<T>(T value, Encodable<T> encodable);

  /// Encodes a nullable custom element [value] using [encodable], writing an
  /// explicit `null` when [value] is `null`.
  void encodeNullableElement<T>(T? value, Encodable<T> encodable);

  /// Encodes [elements] sequentially into this array using [encodable].
  ///
  /// Note: this appends flat elements to the current array rather than opening
  /// a nested child array; to encode a nested 2D array element matching
  /// `UnkeyedDecoder.decodeList`, open `nestedEncoder().unkeyed()`.
  void encodeList<T>(Iterable<T> elements, Encodable<T> encodable);
}

/// Single-value encoder for writing a standalone scalar value.
///
/// **Null Handling**: `encodeNullable*` methods write an explicit `null` scalar
/// (via [encodeNull]) when `value == null`. Contrast with [KeyedEncoder], whose
/// `encodeNullable*` methods omit the key on `null`.
abstract interface class SingleValueEncoder {
  /// Encodes a non-nullable integer scalar value.
  void encodeInt(int value);

  /// Encodes a nullable integer scalar value, writing an explicit `null` when
  /// [value] is `null`.
  void encodeNullableInt(int? value);

  /// Encodes a non-nullable double scalar value.
  void encodeDouble(double value);

  /// Encodes a nullable double scalar value, writing an explicit `null` when
  /// [value] is `null`.
  void encodeNullableDouble(double? value);

  /// Encodes a non-nullable String scalar value.
  void encodeString(String value);

  /// Encodes a nullable String scalar value, writing an explicit `null` when
  /// [value] is `null`.
  void encodeNullableString(String? value);

  /// Encodes a non-nullable boolean scalar value.
  void encodeBool(bool value);

  /// Encodes a nullable boolean scalar value, writing an explicit `null` when
  /// [value] is `null`.
  void encodeNullableBool(bool? value);

  /// Encodes a non-nullable binary byte sequence scalar value.
  void encodeBytes(Uint8List value);

  /// Encodes a nullable binary byte sequence scalar value, writing an explicit
  /// `null` when [value] is `null`.
  void encodeNullableBytes(Uint8List? value);

  /// Encodes an explicit null scalar value.
  void encodeNull();

  /// Encodes a custom scalar value [value] using [encodable].
  void encode<T>(T value, Encodable<T> encodable);

  /// Encodes a nullable custom scalar value [value] using [encodable], writing
  /// an explicit `null` when [value] is `null`.
  void encodeNullable<T>(T? value, Encodable<T> encodable);
}
