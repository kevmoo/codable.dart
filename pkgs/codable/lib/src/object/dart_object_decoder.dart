// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import '../contracts/base_mixins.dart';
import '../contracts/codable.dart';
import '../contracts/decoder.dart';
import '../contracts/exceptions.dart';
import '../contracts/static_key.dart';

/// Mutable error-attribution state shared across an in-memory
/// [DartObjectDecoder] subtree (and optional streaming `mapped()` handoff).
final class DartObjectErrorState {
  List<Object> containerPath;
  bool hasLeaf = false;
  Object? leaf;
  CodableException? attributedError;

  DartObjectErrorState([this.containerPath = const []]);

  void setContainer(List<Object> path) {
    containerPath = path;
    hasLeaf = false;
    leaf = null;
  }

  void setLeaf(List<Object> container, Object segment) {
    containerPath = container;
    hasLeaf = true;
    leaf = segment;
  }

  List<Object> buildLeafPath() =>
      hasLeaf ? <Object>[...containerPath, leaf!] : containerPath;

  CodableException record(CodableException error) {
    attributedError = error;
    return error;
  }
}

Never _throwDartObjectError(
  String message, {
  CodableErrorKind kind = CodableErrorKind.other,
  List<Object> path = const [],
  Object? actualValue,
  Object? underlyingError,
  DartObjectErrorState? errorState,
}) {
  final error = CodableException(
    message,
    kind: kind,
    path: List<Object>.unmodifiable(path),
    actualValue: actualValue,
    underlyingError: underlyingError,
  );
  errorState?.record(error);
  throw error;
}

/// Decodes a Base64 [encoded] string into a [Uint8List], wrapping any
/// [FormatException] in a [CodableException].
Uint8List decodeJsonBase64Bytes(
  String encoded, {
  List<Object> path = const [],
  DartObjectErrorState? errorState,
}) {
  try {
    return base64Decode(encoded);
  } on FormatException catch (e) {
    _throwDartObjectError(
      'Invalid base64 string for bytes: ${e.message}',
      kind: CodableErrorKind.invalidValue,
      path: path,
      actualValue: encoded,
      underlyingError: e,
      errorState: errorState,
    );
  }
}

Object? _diagnosticScalar(Object? v) {
  if (v is Map) return null;
  if (v is List && v is! TypedData) return null;
  return v;
}

/// Maps an in-memory Dart object to a format-agnostic [ValueKind].
ValueKind _dartObjectToValueKind(
  Object? v, {
  List<Object> path = const [],
  DartObjectErrorState? errorState,
}) => switch (v) {
  null => ValueKind.nullValue,
  bool() => ValueKind.boolean,
  num() => ValueKind.number,
  String() => ValueKind.string,
  Uint8List() => ValueKind.bytes,
  List() => ValueKind.list,
  Map() => ValueKind.map,
  _ => _throwDartObjectError(
    'Unexpected value kind for $v',
    kind: CodableErrorKind.typeMismatch,
    path: path,
    actualValue: _diagnosticScalar(v),
    errorState: errorState,
  ),
};

Uint8List _decodeObjectBytes(
  Object? v, {
  List<Object> path = const [],
  DartObjectErrorState? errorState,
}) {
  if (v is Uint8List) return v;
  if (v is String) {
    return decodeJsonBase64Bytes(v, path: path, errorState: errorState);
  }
  if (v is List<Object?>) {
    return _decodeByteListFromObjects(v, path: path, errorState: errorState);
  }
  _throwDartObjectError(
    'Expected base64 string or byte list, found $v',
    kind: CodableErrorKind.typeMismatch,
    path: path,
    actualValue: _diagnosticScalar(v),
    errorState: errorState,
  );
}

Uint8List _decodeByteListFromObjects(
  List<Object?> v, {
  List<Object> path = const [],
  DartObjectErrorState? errorState,
}) {
  final out = Uint8List(v.length);
  for (var i = 0; i < v.length; i++) {
    final e = v[i];
    if (e is! int || e < 0 || e > 255) {
      _throwDartObjectError(
        'Expected byte 0..255 in list, found $e',
        kind: e is int
            ? CodableErrorKind.invalidValue
            : CodableErrorKind.typeMismatch,
        path: <Object>[...path, i],
        actualValue: _diagnosticScalar(e),
        errorState: errorState,
      );
    }
    out[i] = e;
  }
  return out;
}

/// Package-internal factory for [DartObjectDecoder] preserving diagnostic
/// [path] and shared [errorState] across streaming `mapped()` handoffs.
DartObjectDecoder createInternalDartObjectDecoder(
  Object? value, {
  Map<Object, Object?> userInfo = const {},
  List<Object> path = const [],
  DartObjectErrorState? errorState,
}) => DartObjectDecoder._internal(
  value,
  userInfo: userInfo,
  path: path,
  errorState: errorState,
);

/// In-memory Dart object-tree [Decoder] for decoding [Map], [List], scalar,
/// and [Uint8List] graphs directly without intermediate serialization.
///
/// Accepts both strongly typed (`Map<String, Object?>`, `List<Object?>`) and
/// untyped (`Map<dynamic, dynamic>`, `List<dynamic>`, such as platform-channel
/// payloads) containers without copying when keyed object keys are [String]s.
final class DartObjectDecoder with BaseDecoderMixin implements Decoder {
  final Object? _value;
  @override
  final Map<Object, Object?> userInfo;
  final List<Object> _path;
  final DartObjectErrorState? _errorState;

  /// Creates a [DartObjectDecoder] over an in-memory Dart [value].
  DartObjectDecoder(Object? value, {this.userInfo = const {}})
    : _value = value,
      _path = const [],
      _errorState = null;

  DartObjectDecoder._internal(
    this._value, {
    this.userInfo = const {},
    this._path = const [],
    this._errorState,
  });

  /// Decodes an in-memory Dart [value] into [T] using [decodable], enriching
  /// any thrown [CodableException] with structured path diagnostics.
  static T decode<T>(
    Object? value,
    Decodable<T> decodable, {
    Map<Object, Object?> userInfo = const {},
  }) {
    final state = DartObjectErrorState();
    final decoder = DartObjectDecoder._internal(
      value,
      userInfo: userInfo,
      errorState: state,
    );
    try {
      return decodable.decode(decoder);
    } on CodableException catch (e) {
      final enriched = enrichCodableException(
        e,
        alreadyAttributed: state.attributedError,
        containerPath: () => state.containerPath,
        leafPath: state.buildLeafPath,
      );
      if (identical(enriched, e)) rethrow;
      throw enriched;
    }
  }

  @override
  ValueKind peekKind() {
    _errorState?.setContainer(_path);
    return _dartObjectToValueKind(_value, path: _path, errorState: _errorState);
  }

  Map<Object?, Object?> _requireStringKeyedMap(String containerName) {
    final v = _value;
    if (v is Map<String, Object?>) return v;
    if (v is Map) {
      for (final key in v.keys) {
        if (key is! String) {
          _throwDartObjectError(
            'Expected String keys in object for $containerName(), '
            'found ${key.runtimeType}',
            kind: CodableErrorKind.typeMismatch,
            path: _path,
            actualValue: _diagnosticScalar(key),
            errorState: _errorState,
          );
        }
      }
      return v;
    }
    _throwDartObjectError(
      'Expected object for $containerName(), found $v',
      kind: CodableErrorKind.typeMismatch,
      path: _path,
      actualValue: _diagnosticScalar(v),
      errorState: _errorState,
    );
  }

  @override
  KeyedDecoder keyed({KeyOptions? options}) {
    _errorState?.setContainer(_path);
    return DartObjectKeyedDecoder(
      _requireStringKeyedMap('keyed'),
      userInfo,
      path: _path,
      errorState: _errorState,
    );
  }

  @override
  MappedDecoder mapped() {
    _errorState?.setContainer(_path);
    return DartObjectMappedDecoder(
      _requireStringKeyedMap('mapped'),
      userInfo,
      path: _path,
      errorState: _errorState,
    );
  }

  @override
  MapDecoder map() {
    _errorState?.setContainer(_path);
    final v = _value;
    if (v is Map) {
      return DartObjectMapDecoder(
        v,
        userInfo,
        path: _path,
        errorState: _errorState,
      );
    }
    _throwDartObjectError(
      'Expected object for map(), found $v',
      kind: CodableErrorKind.typeMismatch,
      path: _path,
      actualValue: _diagnosticScalar(v),
      errorState: _errorState,
    );
  }

  @override
  UnkeyedDecoder unkeyed() {
    _errorState?.setContainer(_path);
    final v = _value;
    if (v is List<Object?>) {
      return _DartObjectUnkeyedDecoder(
        v,
        userInfo,
        path: _path,
        errorState: _errorState,
      );
    }
    _throwDartObjectError(
      'Expected array for unkeyed(), found $v',
      kind: CodableErrorKind.typeMismatch,
      path: _path,
      actualValue: _diagnosticScalar(v),
      errorState: _errorState,
    );
  }

  @override
  SingleValueDecoder singleValue() {
    _errorState?.setContainer(_path);
    return DartObjectSingleValueDecoder(
      _value,
      userInfo,
      null,
      _path,
      _errorState,
    );
  }
}

/// Random-access [MappedDecoder] over a String-keyed [Map].
final class DartObjectMappedDecoder
    with BaseMappedDecoderMixin
    implements MappedDecoder {
  final Map<Object?, Object?> _map;
  final Map<Object, Object?> _userInfo;
  final List<Object> _path;
  final DartObjectErrorState? _errorState;

  DartObjectMappedDecoder(
    this._map,
    this._userInfo, {
    this._path = const [],
    this._errorState,
  });

  Object? _requirePresent(String key) {
    if (!_map.containsKey(key)) {
      _errorState?.setContainer(_path);
      final ex = CodableException.missingKey(key, path: _path);
      _errorState?.record(ex);
      throw ex;
    }
    _errorState?.setLeaf(_path, key);
    return _map[key];
  }

  Never _failExpected(String expected, String key, Object? v) {
    _throwDartObjectError(
      'Expected $expected for $key, found $v',
      kind: CodableErrorKind.typeMismatch,
      path: <Object>[..._path, key],
      actualValue: _diagnosticScalar(v),
      errorState: _errorState,
    );
  }

  @override
  bool containsKey(String key) {
    final present = _map.containsKey(key);
    if (present) {
      _errorState?.setLeaf(_path, key);
    } else {
      _errorState?.setContainer(_path);
    }
    return present;
  }

  @override
  bool isNull(String key) {
    if (!_map.containsKey(key)) {
      _errorState?.setContainer(_path);
      return true;
    }
    _errorState?.setLeaf(_path, key);
    return _map[key] == null;
  }

  @override
  ValueKind peekKind(String key) {
    if (!_map.containsKey(key)) {
      _errorState?.setContainer(_path);
      return ValueKind.nullValue;
    }
    _errorState?.setLeaf(_path, key);
    return _dartObjectToValueKind(
      _map[key],
      path: <Object>[..._path, key],
      errorState: _errorState,
    );
  }

  @override
  int readInt(String key) {
    final v = _requirePresent(key);
    if (v is int) return v;
    _failExpected('int', key, v);
  }

  @override
  double readDouble(String key) {
    final v = _requirePresent(key);
    if (v is num) return v.toDouble();
    _failExpected('double', key, v);
  }

  @override
  num readNum(String key) {
    final v = _requirePresent(key);
    if (v is num) return v;
    _failExpected('num', key, v);
  }

  @override
  String readString(String key) {
    final v = _requirePresent(key);
    if (v is String) return v;
    _failExpected('String', key, v);
  }

  @override
  bool readBool(String key) {
    final v = _requirePresent(key);
    if (v is bool) return v;
    _failExpected('bool', key, v);
  }

  @override
  Uint8List readBytes(String key) => _decodeObjectBytes(
    _requirePresent(key),
    path: <Object>[..._path, key],
    errorState: _errorState,
  );

  @override
  Decoder nestedDecoder(String key) {
    final v = _requirePresent(key);
    final nextPath = <Object>[..._path, key];
    _errorState?.setContainer(nextPath);
    return DartObjectDecoder._internal(
      v,
      userInfo: _userInfo,
      path: nextPath,
      errorState: _errorState,
    );
  }
}

mixin _DartObjectSequentialMixin {
  Map<Object, Object?> get _userInfo;
  DartObjectErrorState? get _errorState;
  List<Object> _currentValuePath();
  bool _hasCurrentValue();
  Object? _peekCurrentValue();
  void _commitCurrentValue();

  Never _failValue(String expected, Object? v) {
    _throwDartObjectError(
      'Expected $expected, found $v',
      kind: CodableErrorKind.typeMismatch,
      path: _currentValuePath(),
      actualValue: _diagnosticScalar(v),
      errorState: _errorState,
    );
  }

  Object? _takeCurrentValue() {
    final v = _peekCurrentValue();
    _commitCurrentValue();
    return v;
  }

  ValueKind peekKind() => _dartObjectToValueKind(
    _peekCurrentValue(),
    path: _currentValuePath(),
    errorState: _errorState,
  );

  bool isNextNull() => _hasCurrentValue() && _peekCurrentValue() == null;

  void readNull() {
    final v = _peekCurrentValue();
    if (v != null) _failValue('null', v);
    _commitCurrentValue();
  }

  int readInt() {
    final v = _peekCurrentValue();
    if (v is int) {
      _commitCurrentValue();
      return v;
    }
    _failValue('int', v);
  }

  double readDouble() {
    final v = _peekCurrentValue();
    if (v is num) {
      _commitCurrentValue();
      return v.toDouble();
    }
    _failValue('double', v);
  }

  num readNum() {
    final v = _peekCurrentValue();
    if (v is num) {
      _commitCurrentValue();
      return v;
    }
    _failValue('num', v);
  }

  String readString() {
    final v = _peekCurrentValue();
    if (v is String) {
      _commitCurrentValue();
      return v;
    }
    _failValue('String', v);
  }

  bool readBool() {
    final v = _peekCurrentValue();
    if (v is bool) {
      _commitCurrentValue();
      return v;
    }
    _failValue('bool', v);
  }

  Uint8List readBytes() {
    final v = _peekCurrentValue();
    final bytes = _decodeObjectBytes(
      v,
      path: _currentValuePath(),
      errorState: _errorState,
    );
    _commitCurrentValue();
    return bytes;
  }

  Decoder nestedDecoder() {
    final v = _peekCurrentValue();
    final nextPath = _currentValuePath();
    _commitCurrentValue();
    _errorState?.setContainer(nextPath);
    return DartObjectDecoder._internal(
      v,
      userInfo: _userInfo,
      path: nextPath,
      errorState: _errorState,
    );
  }
}

/// Sequential [KeyedDecoder] over a String-keyed [Map].
final class DartObjectKeyedDecoder
    with BaseKeyedDecoderMixin, _DartObjectSequentialMixin
    implements KeyedDecoder {
  final Map<Object?, Object?> _map;
  @override
  final Map<Object, Object?> _userInfo;
  final List<Object> _path;
  @override
  final DartObjectErrorState? _errorState;
  late final List<Object?> _keys = _map.keys.toList(growable: false);
  int _index = 0;
  String? _activeKey;
  String? _lastKey;
  Object? _activeValue;
  bool _hasActive = false;

  DartObjectKeyedDecoder(
    this._map,
    this._userInfo, {
    this._path = const [],
    this._errorState,
  });

  @override
  List<Object> _currentValuePath() =>
      _lastKey != null ? <Object>[..._path, _lastKey!] : _path;

  @override
  bool moveNextKey() {
    if (_hasActive) return true;
    if (_index >= _keys.length) {
      _lastKey = null;
      _errorState?.setContainer(_path);
      return false;
    }
    final key = _keys[_index++] as String;
    _activeKey = key;
    _lastKey = key;
    _activeValue = _map[key];
    _hasActive = true;
    _errorState?.setLeaf(_path, key);
    return true;
  }

  @override
  bool _hasCurrentValue() => moveNextKey();

  @override
  Object? _peekCurrentValue() {
    if (!moveNextKey()) {
      _throwDartObjectError(
        'No more keys in object',
        path: _path,
        errorState: _errorState,
      );
    }
    _errorState?.setLeaf(_path, _lastKey!);
    return _activeValue;
  }

  @override
  void _commitCurrentValue() {
    _hasActive = false;
    _activeKey = null;
    _activeValue = null;
  }

  @override
  String nextKey() {
    if (!moveNextKey()) {
      _throwDartObjectError(
        'No more keys in object',
        path: _path,
        errorState: _errorState,
      );
    }
    return _activeKey!;
  }

  @override
  int selectKeyIndex(KeyOptions options) =>
      moveNextKey() ? options.indexOf(_activeKey!) : -1;

  @override
  void skipValue() {
    if (moveNextKey()) _commitCurrentValue();
  }
}

/// Sequential [MapDecoder] over a Dart [Map].
final class DartObjectMapDecoder implements MapDecoder {
  final Map<Object?, Object?> _map;
  final Map<Object, Object?> _userInfo;
  final List<Object> _path;
  final DartObjectErrorState? _errorState;
  late final List<Object?> _keys = _map.keys.toList(growable: false);
  late final StringMapKeyDecoder _keyDecoder = StringMapKeyDecoder(
    _userInfo,
    onError: _enrichKeyError,
  );
  int _index = 0;
  Object? _currentKey;
  Object? _currentValue;
  bool _hasCurrent = false;

  DartObjectMapDecoder(
    this._map,
    this._userInfo, {
    this._path = const [],
    this._errorState,
  });

  Object get _currentKeySegment => _currentKey ?? 'null';

  CodableException _enrichKeyError(CodableException e) {
    final keyPath = _hasCurrent
        ? List<Object>.unmodifiable(<Object>[..._path, _currentKeySegment])
        : List<Object>.unmodifiable(_path);
    final enriched = e.copyWithPath(keyPath);
    _errorState?.record(enriched);
    return enriched;
  }

  @override
  int? get length => _map.length;

  @override
  bool moveNextEntry() {
    if (_index >= _keys.length) {
      _hasCurrent = false;
      _currentKey = null;
      _errorState?.setContainer(_path);
      return false;
    }
    final key = _keys[_index++];
    _currentKey = key;
    if (key is String) _keyDecoder.key = key;
    _currentValue = _map[key];
    _hasCurrent = true;
    _errorState?.setLeaf(_path, _currentKeySegment);
    return true;
  }

  @override
  Decoder keyDecoder() {
    if (!_hasCurrent) {
      _throwDartObjectError(
        'No active map entry',
        path: _path,
        errorState: _errorState,
      );
    }
    final segment = _currentKeySegment;
    _errorState?.setLeaf(_path, segment);
    if (_currentKey is String) return _keyDecoder;
    return DartObjectDecoder._internal(
      _currentKey,
      userInfo: _userInfo,
      path: <Object>[..._path, segment],
      errorState: _errorState,
    );
  }

  @override
  Decoder valueDecoder() {
    if (!_hasCurrent) {
      _throwDartObjectError(
        'No active map entry',
        path: _path,
        errorState: _errorState,
      );
    }
    final nextPath = <Object>[..._path, _currentKeySegment];
    _errorState?.setContainer(nextPath);
    return DartObjectDecoder._internal(
      _currentValue,
      userInfo: _userInfo,
      path: nextPath,
      errorState: _errorState,
    );
  }
}

/// Sequential [UnkeyedDecoder] over a parsed `List<Object?>`.
final class _DartObjectUnkeyedDecoder
    with BaseUnkeyedDecoderMixin, _DartObjectSequentialMixin
    implements UnkeyedDecoder {
  final List<Object?> _list;
  @override
  final Map<Object, Object?> _userInfo;
  final List<Object> _path;
  @override
  final DartObjectErrorState? _errorState;
  int _index = 0;
  int _lastIndex = -1;
  bool _hasActive = false;

  _DartObjectUnkeyedDecoder(
    this._list,
    this._userInfo, {
    this._path = const [],
    this._errorState,
  });

  @override
  List<Object> _currentValuePath() =>
      _lastIndex >= 0 ? <Object>[..._path, _lastIndex] : _path;

  @override
  int? get length => _list.length;

  @override
  bool moveNext() {
    if (_hasActive) return true;
    if (_index >= _list.length) {
      _lastIndex = -1;
      _errorState?.setContainer(_path);
      return false;
    }
    _lastIndex = _index;
    _hasActive = true;
    _errorState?.setLeaf(_path, _index);
    return true;
  }

  @override
  bool _hasCurrentValue() => moveNext();

  @override
  Object? _peekCurrentValue() {
    if (!moveNext()) {
      _throwDartObjectError(
        'No more elements in array',
        path: _path,
        errorState: _errorState,
      );
    }
    _errorState?.setLeaf(_path, _index);
    return _list[_index];
  }

  @override
  void _commitCurrentValue() {
    _hasActive = false;
    _index++;
  }

  @override
  void skipElement() {
    _takeCurrentValue();
  }
}

/// Single-value [SingleValueDecoder] over an in-memory `Object?`.
final class DartObjectSingleValueDecoder
    with BaseSingleValueDecoderMixin, _DartObjectSequentialMixin
    implements SingleValueDecoder {
  final Object? _value;
  @override
  final Map<Object, Object?> _userInfo;
  final void Function()? _onCommit;
  final List<Object> _path;
  @override
  final DartObjectErrorState? _errorState;

  DartObjectSingleValueDecoder(
    this._value,
    this._userInfo, [
    this._onCommit,
    this._path = const [],
    this._errorState,
  ]);

  @override
  List<Object> _currentValuePath() => _path;

  @override
  bool _hasCurrentValue() => true;

  @override
  Object? _peekCurrentValue() {
    _errorState?.setContainer(_path);
    return _value;
  }

  @override
  void _commitCurrentValue() {
    _onCommit?.call();
  }

  @override
  bool isNull() => _value == null;
}
