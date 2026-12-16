// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:typed_data';

import '../contracts/base_mixins.dart';
import '../contracts/codable.dart';
import '../contracts/encoder.dart';
import '../contracts/exceptions.dart';

const int _maxNestingDepth = 64;

/// In-memory Dart object-tree [Encoder] that serializes [Encodable] models
/// directly into standard Dart collections (`Map<String, Object?>`,
/// `Map<Object?, Object?>`, `List<Object?>`), scalars, and [Uint8List]
/// buffers without formatting intermediate text or binary wire bytes.
final class DartObjectEncoder with BaseEncoderMixin implements Encoder {
  @override
  final Map<Object, Object?> userInfo;
  final DartObjectEncoder? _parentRoot;
  final void Function(Object?)? _onRoot;
  final int _depth;

  Object? _root;
  bool _hasRoot = false;
  List<_DartObjectMapEncoder>? _mapEncoders;
  List<DartObjectEncoder>? _nestedChildren;

  /// Creates a [DartObjectEncoder] for encoding a single root value.
  DartObjectEncoder({this.userInfo = const {}})
    : _parentRoot = null,
      _onRoot = null,
      _depth = 0;

  DartObjectEncoder._child(
    DartObjectEncoder owner,
    this._onRoot, {
    required this._depth,
  }) : _parentRoot = owner._topRoot,
       userInfo = owner.userInfo;

  DartObjectEncoder get _topRoot => _parentRoot ?? this;

  /// Encodes [value] into an in-memory Dart object graph using [encodable].
  static Object? encode<T>(
    T value,
    Encodable<T> encodable, {
    Map<Object, Object?> userInfo = const {},
  }) {
    final encoder = DartObjectEncoder(userInfo: userInfo);
    encodable.encode(value, encoder);
    return encoder.toObject();
  }

  /// Returns the encoded root Dart object.
  ///
  /// Throws [StateError] if no root value has been encoded yet, or
  /// [CodableException] if any nested [MapEncoder] left an unpaired key or
  /// unwritten value, or any nested [Encoder] completed without writing a
  /// value.
  Object? toObject() {
    if (!_hasRoot) {
      throw StateError('No root value has been encoded.');
    }
    _validateComplete();
    return _root;
  }

  void _registerMapEncoder(_DartObjectMapEncoder mapEncoder) {
    (_topRoot._mapEncoders ??= <_DartObjectMapEncoder>[]).add(mapEncoder);
  }

  void _registerNestedChild(DartObjectEncoder child) {
    (_topRoot._nestedChildren ??= <DartObjectEncoder>[]).add(child);
  }

  void _validateComplete() {
    final maps = _mapEncoders;
    if (maps != null) {
      for (var i = 0; i < maps.length; i++) {
        maps[i]._validateComplete();
      }
    }
    _validateNestedChildren();
  }

  void _validateNestedChildren() {
    final children = _nestedChildren;
    if (children != null) {
      for (var i = 0; i < children.length; i++) {
        if (!children[i]._hasRoot) {
          throw const CodableException(
            'Nested encoder completed without writing a value',
          );
        }
      }
    }
  }

  void _checkNestingDepth() {
    if (_depth > _maxNestingDepth) {
      throw const CodableException(
        'Maximum nesting depth ($_maxNestingDepth) exceeded while encoding '
        'Dart object',
        kind: CodableErrorKind.invalidValue,
      );
    }
  }

  void _setRoot(Object? value) {
    if (_hasRoot) {
      throw StateError(
        'A root value has already been encoded on this DartObjectEncoder.',
      );
    }
    _root = value;
    _hasRoot = true;
    _onRoot?.call(value);
  }

  @override
  KeyedEncoder keyed({int? length}) {
    if (length != null) RangeError.checkNotNegative(length, 'length');
    _checkNestingDepth();
    final map = <String, Object?>{};
    _setRoot(map);
    return _DartObjectKeyedEncoder(this, map);
  }

  @override
  UnkeyedEncoder unkeyed({int? length}) {
    if (length != null) RangeError.checkNotNegative(length, 'length');
    _checkNestingDepth();
    final list = <Object?>[];
    _setRoot(list);
    return _DartObjectUnkeyedEncoder(this, list);
  }

  @override
  MapEncoder map({int? length}) {
    if (length != null) RangeError.checkNotNegative(length, 'length');
    _checkNestingDepth();
    final map = <Object?, Object?>{};
    _setRoot(map);
    final enc = _DartObjectMapEncoder(this, map);
    _registerMapEncoder(enc);
    return enc;
  }

  @override
  SingleValueEncoder singleValue() {
    if (_hasRoot) {
      throw StateError(
        'A root value has already been encoded on this DartObjectEncoder.',
      );
    }
    return _DartObjectSingleValueEncoder(this);
  }
}

final class _DartObjectKeyedEncoder
    with BaseKeyedEncoderMixin
    implements KeyedEncoder {
  final DartObjectEncoder _owner;
  final Map<String, Object?> _map;

  _DartObjectKeyedEncoder(this._owner, this._map);

  @override
  void encodeInt(String key, int value) => _map[key] = value;

  @override
  void encodeDouble(String key, double value) => _map[key] = value;

  @override
  void encodeString(String key, String value) => _map[key] = value;

  @override
  void encodeBool(String key, bool value) => _map[key] = value;

  @override
  void encodeBytes(String key, Uint8List value) => _map[key] = value;

  @override
  void encodeNull(String key) => _map[key] = null;

  @override
  void encodeIntList(String key, List<int> values) =>
      _map[key] = List<Object?>.of(values);

  @override
  void encodeDoubleList(String key, List<double> values) =>
      _map[key] = List<Object?>.of(values);

  @override
  void encodeStringList(String key, List<String> values) =>
      _map[key] = List<Object?>.of(values);

  @override
  void encodeBoolList(String key, List<bool> values) =>
      _map[key] = List<Object?>.of(values);

  @override
  Encoder nestedEncoder(String key) {
    final child = DartObjectEncoder._child(
      _owner,
      (value) => _map[key] = value,
      depth: _owner._depth + 1,
    );
    _owner._registerNestedChild(child);
    return child;
  }
}

final class _DartObjectUnkeyedEncoder
    with BaseUnkeyedEncoderMixin
    implements UnkeyedEncoder {
  final DartObjectEncoder _owner;
  final List<Object?> _list;

  _DartObjectUnkeyedEncoder(this._owner, this._list);

  @override
  void encodeInt(int value) => _list.add(value);

  @override
  void encodeDouble(double value) => _list.add(value);

  @override
  void encodeString(String value) => _list.add(value);

  @override
  void encodeBool(bool value) => _list.add(value);

  @override
  void encodeBytes(Uint8List value) => _list.add(value);

  @override
  void encodeNull() => _list.add(null);

  @override
  Encoder nestedEncoder() {
    final slot = _list.length;
    _list.add(null);
    final child = DartObjectEncoder._child(
      _owner,
      (value) => _list[slot] = value,
      depth: _owner._depth + 1,
    );
    _owner._registerNestedChild(child);
    return child;
  }
}

final class _DartObjectMapEncoder implements MapEncoder {
  final DartObjectEncoder _owner;
  final Map<Object?, Object?> _map;

  // 0 = idle, 1 = keyEncoder opened, 2 = key written, 3 = valueEncoder opened
  int _phase = 0;
  Object? _pendingKey;

  _DartObjectMapEncoder(this._owner, this._map);

  static Never _throwUnpairedKey() => throw const CodableException(
    'Previous map key was not paired with a value',
  );

  static Never _throwMissingKey() => throw const CodableException(
    'Map key must be encoded before valueEncoder()',
  );

  static Never _throwMissingValue() => throw const CodableException(
    'Map value encoder completed without writing a value',
  );

  static Never _throwUnpairedKeyAtClose() => throw const CodableException(
    'Map key was encoded without a corresponding value',
  );

  void _validateComplete() {
    if (_phase == 1 || _phase == 2) _throwUnpairedKeyAtClose();
    if (_phase == 3) _throwMissingValue();
  }

  @override
  Encoder keyEncoder() {
    if (_phase == 1 || _phase == 2) _throwUnpairedKey();
    if (_phase == 3) _throwMissingValue();
    _phase = 1;
    return DartObjectEncoder._child(_owner, (key) {
      _pendingKey = key;
      _phase = 2;
    }, depth: _owner._depth + 1);
  }

  @override
  Encoder valueEncoder() {
    if (_phase != 2) _throwMissingKey();
    final key = _pendingKey;
    _pendingKey = null;
    _phase = 3;
    return DartObjectEncoder._child(_owner, (value) {
      _map[key] = value;
      _phase = 0;
    }, depth: _owner._depth + 1);
  }
}

final class _DartObjectSingleValueEncoder
    with BaseSingleValueEncoderMixin
    implements SingleValueEncoder {
  final DartObjectEncoder _owner;

  _DartObjectSingleValueEncoder(this._owner);

  @override
  void encodeInt(int value) => _owner._setRoot(value);

  @override
  void encodeDouble(double value) => _owner._setRoot(value);

  @override
  void encodeString(String value) => _owner._setRoot(value);

  @override
  void encodeBool(bool value) => _owner._setRoot(value);

  @override
  void encodeBytes(Uint8List value) => _owner._setRoot(value);

  @override
  void encodeNull() => _owner._setRoot(null);

  @override
  void encode<T>(T value, Encodable<T> encodable) =>
      encodable.encode(value, _owner);
}
