import 'dart:typed_data';

import 'codable.dart';
import 'static_key.dart';

/// High-level structural kind of an upcoming value in a [Decoder] stream.
enum ValueKind {
  /// A null value (`null`).
  nullValue,

  /// A boolean value (`true` or `false`).
  boolean,

  /// A numeric value (integer or floating-point).
  number,

  /// A string value.
  string,

  /// A raw binary byte sequence (`Uint8List`).
  bytes,

  /// A sequential array / list container.
  list,

  /// A keyed object / map container.
  map,
}

/// Top-level decoding context providing access to specialized decoding
/// containers.
///
/// **Ephemeral Cursor Lifetime**: A [Decoder] and any container opened from it
/// ([KeyedDecoder], [MapDecoder], [UnkeyedDecoder], [SingleValueDecoder])
/// represent an ephemeral, single-pass cursor over the underlying input stream.
/// Decoders and containers must be consumed synchronously within
/// [Decodable.decode] and must **never** be retained or accessed after
/// `decode()` returns. Streaming chunked decoders may recycle or pool the
/// backing byte buffer once `decode()` completes.
abstract interface class Decoder {
  /// Whether the underlying format is human-readable (such as JSON or YAML)
  /// rather than a compact binary wire format (such as CBOR).
  bool get isHumanReadable;

  /// Extensible context map for passing runtime dependency handles, options, or
  /// flags.
  Map<Object, Object?> get userInfo;

  /// Peeks at the [ValueKind] of the upcoming value without consuming it.
  ///
  /// Union codecs and custom [Decodable] implementations should branch on
  /// [peekKind] to probe value shapes rather than speculatively catching
  /// exceptions across container reads.
  ValueKind peekKind();

  /// Opens a streaming sequential keyed container for reading object fields.
  ///
  /// [options] is a pure optimization hint enabling drivers to pre-compile key
  /// tables; drivers must **not** filter out keys absent from [options] and
  /// must continue surfacing unrecognized keys (returning `-1` from
  /// [KeyedDecoder.selectKeyIndex]).
  KeyedDecoder keyed({KeyOptions? options});

  /// Opens a random-access mapped container for keyed lookups.
  ///
  /// Calling [mapped] must leave this [Decoder]'s cursor rewindable so
  /// polymorphic `SuperDecodable` and `SuperCodable` codecs can inspect a
  /// discriminator via [mapped] and subsequently decode the full object with
  /// [keyed].
  MappedDecoder mapped();

  /// Opens a sequential map container for reading arbitrary key-value entries.
  MapDecoder map();

  /// Opens a sequential unkeyed container for reading list/array elements.
  UnkeyedDecoder unkeyed();

  /// Opens a single-value container for reading standalone scalars.
  SingleValueDecoder singleValue();
}

/// Sequential streaming decoder for arbitrary key-value map containers.
///
/// Instances are ephemeral single-pass cursors scoped to the current map and
/// must not be retained after [Decodable.decode] returns.
abstract interface class MapDecoder {
  /// Exact number of entries in this map when known upfront by the format, or
  /// `null` for streaming delimiter-terminated formats.
  int? get length;

  /// Advances to the next key-value entry in the map.
  bool moveNextEntry();

  /// Returns a [Decoder] positioned at the current entry's key.
  Decoder keyDecoder();

  /// Returns a [Decoder] positioned at the current entry's value.
  Decoder valueDecoder();
}

/// Sequential streaming decoder matching keys in incoming stream order.
///
/// Instances are ephemeral single-pass cursors scoped to the current object and
/// must not be retained after [Decodable.decode] returns.
///
/// **State Machine**:
/// 1. Call [moveNextKey] to advance to the next entry. When it returns `true`,
///    the cursor is positioned at that entry's key.
/// 2. Read the current key with either [selectKeyIndex] or [nextKey] (neither
///    advances to a subsequent entry; invoke at most once per entry).
/// 3. Consume the current entry's value with exactly one value reader (or
///    [skipValue]) before calling [moveNextKey] again.
/// 4. **Early Exit**: If a consumer stops reading a nested [KeyedDecoder]
///    before [moveNextKey] returns `false`, it must drain all remaining fields
///    (for example `while (keyed.moveNextKey()) { keyed.skipValue(); }`) before
///    the parent container resumes reading.
abstract interface class KeyedDecoder {
  /// Advances once to the next key-value pair in the object, consuming any
  /// entry delimiter, and positions the cursor at the entry's key.
  ///
  /// Returns `false` when the end of the object is reached.
  bool moveNextKey();

  /// Reads the current field key as a [String] without advancing to the next
  /// entry.
  ///
  /// Must be called after [moveNextKey] returns `true` and before consuming
  /// the entry's value.
  String nextKey();

  /// Peeks at the [ValueKind] of the current field's value without consuming
  /// it.
  ///
  /// Use [peekKind] to branch on union or polymorphic field values rather than
  /// speculatively catching exceptions.
  ValueKind peekKind();

  /// Selects the index of the current field key from pre-compiled [options]
  /// without advancing to the next entry, or `-1` if the key is not in
  /// [options].
  ///
  /// Must be called after [moveNextKey] returns `true` and before consuming
  /// the entry's value.
  int selectKeyIndex(KeyOptions options);

  /// Selects the index of the next string value from pre-compiled [options].
  int selectStringIndex(KeyOptions options);

  /// Skips the upcoming value without allocating memory.
  void skipValue();

  /// Whether the next value token is null.
  bool isNextNull();

  /// Consumes a null value token from the stream.
  void readNull();

  /// Reads a non-nullable integer value.
  int readInt();

  /// Reads a nullable integer value.
  int? readNullableInt();

  /// Reads a non-nullable double value.
  double readDouble();

  /// Reads a nullable double value.
  double? readNullableDouble();

  /// Reads a non-nullable numeric value ([int] or [double]).
  num readNum();

  /// Reads a nullable numeric value ([int] or [double]).
  num? readNullableNum();

  /// Reads a non-nullable String value.
  String readString();

  /// Reads a nullable String value.
  String? readNullableString();

  /// Reads a non-nullable boolean value.
  bool readBool();

  /// Reads a nullable boolean value.
  bool? readNullableBool();

  /// Reads a non-nullable raw binary byte sequence.
  Uint8List readBytes();

  /// Reads a nullable raw binary byte sequence.
  Uint8List? readNullableBytes();

  /// Creates a child [Decoder] positioned at the current field value for
  /// direct inlined decoding of nested models without closure allocation.
  Decoder nestedDecoder();

  /// Decodes a nested value using [decodable].
  T decodeValue<T>(Decodable<T> decodable);

  /// Decodes a nullable nested value using [decodable].
  T? decodeNullableValue<T>(Decodable<T> decodable);

  /// Decodes a generic list of items using the element [decodable].
  List<T> decodeList<T>(Decodable<T> decodable);

  /// Decodes a nullable generic list of items using the element [decodable].
  List<T>? decodeNullableList<T>(Decodable<T> decodable);

  /// Specialized zero-allocation fast primitive integer list decoder.
  List<int> decodeIntList();

  /// Specialized zero-allocation fast primitive double list decoder.
  List<double> decodeDoubleList();

  /// Specialized zero-allocation fast primitive String list decoder.
  List<String> decodeStringList();

  /// Specialized zero-allocation fast primitive bool list decoder.
  List<bool> decodeBoolList();

  /// Specialized zero-allocation fast unboxed Float64List decoder.
  Float64List decodeFloat64List();
}

/// In-memory or buffered random-access decoder supporting out-of-order lookups.
abstract interface class MappedDecoder {
  /// Whether [key] is present in the container.
  bool containsKey(String key);

  /// Whether the value associated with [key] is null.
  bool isNull(String key);

  /// Peeks at the [ValueKind] of the value associated with [key].
  ValueKind peekKind(String key);

  /// Reads a non-nullable integer value by [key].
  int readInt(String key);

  /// Reads a nullable integer value by [key].
  int? readNullableInt(String key);

  /// Reads a non-nullable double value by [key].
  double readDouble(String key);

  /// Reads a nullable double value by [key].
  double? readNullableDouble(String key);

  /// Reads a non-nullable numeric value ([int] or [double]) by [key].
  num readNum(String key);

  /// Reads a nullable numeric value ([int] or [double]) by [key].
  num? readNullableNum(String key);

  /// Reads a non-nullable String value by [key].
  String readString(String key);

  /// Reads a nullable String value by [key].
  String? readNullableString(String key);

  /// Reads a non-nullable boolean value by [key].
  bool readBool(String key);

  /// Reads a nullable boolean value by [key].
  bool? readNullableBool(String key);

  /// Reads a non-nullable raw binary byte sequence by [key].
  Uint8List readBytes(String key);

  /// Reads a nullable raw binary byte sequence by [key].
  Uint8List? readNullableBytes(String key);

  /// Creates a child [Decoder] positioned at [key] for direct inlined decoding
  /// of nested models without closure allocation.
  Decoder nestedDecoder(String key);

  /// Decodes a value associated with [key] using [decodable].
  T decodeKey<T>(String key, Decodable<T> decodable);

  /// Decodes a nullable value associated with [key] using [decodable].
  T? decodeNullableKey<T>(String key, Decodable<T> decodable);

  /// Decodes a list of values associated with [key] using [decodable].
  List<T> decodeListKey<T>(String key, Decodable<T> decodable);

  /// Decodes a nullable list of values associated with [key] using [decodable],
  /// returning `null` if [key] is absent or mapped to `null`.
  List<T>? decodeNullableListKey<T>(String key, Decodable<T> decodable);

  /// Decodes an integer list associated with [key].
  List<int> decodeIntList(String key);

  /// Decodes a double list associated with [key].
  List<double> decodeDoubleList(String key);

  /// Decodes a double list associated with [key] directly as an unboxed
  /// [Float64List].
  Float64List decodeFloat64List(String key);

  /// Decodes a String list associated with [key].
  List<String> decodeStringList(String key);

  /// Decodes a bool list associated with [key].
  List<bool> decodeBoolList(String key);
}

/// Sequential decoder for homogeneous or heterogeneous arrays / lists.
///
/// Instances are ephemeral single-pass cursors scoped to the current array and
/// must not be retained after [Decodable.decode] returns.
abstract interface class UnkeyedDecoder {
  /// Exact number of elements in this array when known upfront by the format,
  /// or `null` for streaming delimiter-terminated formats.
  int? get length;

  /// Advances to the next element in the array, consuming any comma delimiter.
  bool moveNext();

  /// Peeks at the [ValueKind] of the next element in the sequence without
  /// consuming it.
  ///
  /// Use [peekKind] to probe union element shapes rather than speculatively
  /// catching exceptions.
  ValueKind peekKind();

  /// Whether the next element in the sequence is null.
  bool isNextNull();

  /// Consumes a null element from the sequence.
  void readNull();

  /// Skips the upcoming element in the sequence.
  void skipElement();

  /// Reads a non-nullable integer element.
  int readInt();

  /// Reads a nullable integer element.
  int? readNullableInt();

  /// Reads a non-nullable double element.
  double readDouble();

  /// Reads a nullable double element.
  double? readNullableDouble();

  /// Reads a non-nullable numeric element ([int] or [double]).
  num readNum();

  /// Reads a nullable numeric element ([int] or [double]).
  num? readNullableNum();

  /// Reads a non-nullable String element.
  String readString();

  /// Reads a nullable String element.
  String? readNullableString();

  /// Reads a non-nullable boolean element.
  bool readBool();

  /// Reads a nullable boolean element.
  bool? readNullableBool();

  /// Reads a non-nullable raw binary byte sequence element.
  Uint8List readBytes();

  /// Reads a nullable raw binary byte sequence element.
  Uint8List? readNullableBytes();

  /// Creates a child [Decoder] positioned at the current array element for
  /// direct inlined decoding of nested models without closure allocation.
  Decoder nestedDecoder();

  /// Decodes an element using [decodable].
  T decodeElement<T>(Decodable<T> decodable);

  /// Decodes a nullable element using [decodable].
  T? decodeNullableElement<T>(Decodable<T> decodable);

  /// Decodes a nested child array element using the element [decodable]
  /// (pair with `UnkeyedEncoder.nestedEncoder().unkeyed()` when encoding 2D
  /// lists, as `UnkeyedEncoder.encodeList` writes flat elements into the
  /// current array).
  List<T> decodeList<T>(Decodable<T> decodable);

  /// Decodes a nullable nested child array element using the element
  /// [decodable].
  List<T>? decodeNullableList<T>(Decodable<T> decodable);

  /// Decodes a nested contiguous list of integers.
  List<int> decodeIntList();

  /// Decodes a nested contiguous list of doubles.
  List<double> decodeDoubleList();

  /// Decodes a nested contiguous list of doubles directly as an unboxed
  /// [Float64List].
  Float64List decodeFloat64List();

  /// Decodes a nested contiguous list of Strings.
  List<String> decodeStringList();

  /// Decodes a nested contiguous list of booleans.
  List<bool> decodeBoolList();
}

/// Decoder for standalone scalar values or primitive wrappers.
///
/// Instances are ephemeral single-pass cursors and must not be retained after
/// [Decodable.decode] returns.
abstract interface class SingleValueDecoder {
  /// Peeks at the [ValueKind] of the scalar value without consuming it.
  ///
  /// Use [peekKind] to probe union scalar shapes rather than speculatively
  /// catching exceptions.
  ValueKind peekKind();

  /// Whether the scalar value is null.
  bool isNull();

  /// Consumes a null scalar value.
  void readNull();

  /// Reads a non-nullable integer value.
  int readInt();

  /// Reads a nullable integer value.
  int? readNullableInt();

  /// Reads a non-nullable double value.
  double readDouble();

  /// Reads a nullable double value.
  double? readNullableDouble();

  /// Reads a non-nullable numeric value ([int] or [double]).
  num readNum();

  /// Reads a nullable numeric value ([int] or [double]).
  num? readNullableNum();

  /// Reads a non-nullable String value.
  String readString();

  /// Reads a nullable String value.
  String? readNullableString();

  /// Reads a non-nullable boolean value.
  bool readBool();

  /// Reads a nullable boolean value.
  bool? readNullableBool();

  /// Reads a non-nullable raw binary byte sequence.
  Uint8List readBytes();

  /// Reads a nullable raw binary byte sequence.
  Uint8List? readNullableBytes();

  /// Creates a child [Decoder] for direct inlined decoding of nested models
  /// without closure allocation.
  Decoder nestedDecoder();

  /// Decodes a single value using [decodable].
  T decode<T>(Decodable<T> decodable);

  /// Decodes a single nullable value using [decodable].
  T? decodeNullable<T>(Decodable<T> decodable);
}
