// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';

import 'package:codable/codable_driver.dart';

const int _maxYamlDepth = 64;

const int _yamlTwoPow32 = 0x100000000;
const int _yamlJsMaxSafeInt = 0x1fffff * _yamlTwoPow32 + 0xffffffff;
const int _yamlJsMinSafeInt = -_yamlJsMaxSafeInt;

final RegExp _bareYamlIdent = RegExp(r'^[a-zA-Z_][a-zA-Z0-9_-]*$');
const Set<String> _yamlReservedWords = {
  'true',
  'false',
  'null',
  'yes',
  'no',
  'y',
  'n',
  'on',
  'off',
  'nan',
  'inf',
};

void _validateWellFormedUtf16(String value) {
  final len = value.length;
  for (var i = 0; i < len; i++) {
    final cu = value.codeUnitAt(i);
    if (cu < 0xD800 || cu > 0xDFFF) continue;
    if (cu <= 0xDBFF && i + 1 < len) {
      final low = value.codeUnitAt(i + 1);
      if (low >= 0xDC00 && low <= 0xDFFF) {
        i++;
        continue;
      }
    }
    throw CodableException(
      'Invalid unpaired UTF-16 surrogate '
      '(U+${cu.toRadixString(16).toUpperCase()}) in YAML string',
      kind: CodableErrorKind.invalidValue,
      actualValue: value,
    );
  }
}

String _formatYamlString(String value) {
  _validateWellFormedUtf16(value);
  if (_bareYamlIdent.hasMatch(value) &&
      !_yamlReservedWords.contains(value.toLowerCase())) {
    return value;
  }
  return jsonEncode(value);
}

String _formatYamlInt(int value) {
  if (identical(1.0, 1) &&
      (value < _yamlJsMinSafeInt || value > _yamlJsMaxSafeInt)) {
    throw CodableException(
      'Integer $value exceeds JavaScript 53-bit safe integer range '
      '[$_yamlJsMinSafeInt, $_yamlJsMaxSafeInt]',
      kind: CodableErrorKind.invalidValue,
      actualValue: value,
    );
  }
  return value.toString();
}

String _formatYamlDouble(double value) {
  if (value.isNaN) return '.nan';
  if (value.isInfinite) return value.isNegative ? '-.inf' : '.inf';
  if (value == 0.0) return value.isNegative ? '-0.0' : '0.0';
  final text = value.toString();
  if (!text.contains('.') && !text.contains('e') && !text.contains('E')) {
    return '$text.0';
  }
  return text;
}

sealed class _YamlOut {
  const _YamlOut();
}

final class _YamlOutScalar extends _YamlOut {
  final String text;
  const _YamlOutScalar(this.text);
}

final class _YamlOutSeq extends _YamlOut {
  final List<YamlCodableEncoder> items = [];
}

final class _YamlOutMap extends _YamlOut {
  final List<(YamlCodableEncoder, YamlCodableEncoder)> entries = [];
  YamlCodableEncoder? pendingKey;
}

void _validateYamlMapComplete(_YamlOutMap mapNode) {
  if (mapNode.pendingKey != null) {
    throw const CodableException(
      'Dangling key without value in YAML MapEncoder',
    );
  }
  for (final (_, valEnc) in mapNode.entries) {
    if (valEnc._out == null) {
      throw const CodableException(
        'YAML map value encoder did not write a value',
      );
    }
  }
}

void _emitYamlBlock(_YamlOut node, StringBuffer out, int indent) {
  switch (node) {
    case _YamlOutScalar(:final text):
      out.write(text);
    case _YamlOutSeq(:final items):
      _emitYamlBlockSeq(items, out, indent);
    case final _YamlOutMap mapNode:
      _validateYamlMapComplete(mapNode);
      _emitYamlBlockMap(mapNode.entries, out, indent);
  }
}

void _emitYamlBlockSeq(
  List<YamlCodableEncoder> items,
  StringBuffer out,
  int indent,
) {
  if (items.isEmpty) {
    out.write('[]');
    return;
  }
  final prefix = '  ' * indent;
  for (var i = 0; i < items.length; i++) {
    if (i > 0) out.write('\n$prefix');
    final child = items[i]._resolvedOut();
    if (child is _YamlOutScalar || _isEmptyCollection(child)) {
      out.write('- ');
      _emitYamlBlock(child, out, indent + 1);
    } else {
      out.write('-\n${'  ' * (indent + 1)}');
      _emitYamlBlock(child, out, indent + 1);
    }
  }
}

void _emitYamlBlockMap(
  List<(YamlCodableEncoder, YamlCodableEncoder)> entries,
  StringBuffer out,
  int indent,
) {
  if (entries.isEmpty) {
    out.write('{}');
    return;
  }
  final prefix = '  ' * indent;
  for (var i = 0; i < entries.length; i++) {
    if (i > 0) out.write('\n$prefix');
    final (kEnc, vEnc) = entries[i];
    final kNode = kEnc._resolvedOut();
    final vNode = vEnc._resolvedOut();
    if (kNode is _YamlOutScalar) {
      out.write(kNode.text);
    } else {
      _emitYamlComplexKey(kNode, out, indent, prefix);
    }
    _emitYamlBlockMapValue(vNode, out, indent);
  }
}

void _emitYamlComplexKey(
  _YamlOut kNode,
  StringBuffer out,
  int indent,
  String prefix,
) {
  if (_isEmptyCollection(kNode)) {
    out.write('? ');
    _emitYamlBlock(kNode, out, indent + 1);
  } else {
    out.write('?\n${'  ' * (indent + 1)}');
    _emitYamlBlock(kNode, out, indent + 1);
  }
  out.write('\n$prefix');
}

void _emitYamlBlockMapValue(_YamlOut vNode, StringBuffer out, int indent) {
  if (vNode is _YamlOutScalar || _isEmptyCollection(vNode)) {
    out.write(': ');
    _emitYamlBlock(vNode, out, indent + 1);
  } else {
    out.write(':\n${'  ' * (indent + 1)}');
    _emitYamlBlock(vNode, out, indent + 1);
  }
}

void _emitYamlFlow(_YamlOut node, StringBuffer out) {
  switch (node) {
    case _YamlOutScalar(:final text):
      out.write(text);
    case _YamlOutSeq(:final items):
      out.write('[');
      for (var i = 0; i < items.length; i++) {
        if (i > 0) out.write(', ');
        _emitYamlFlow(items[i]._resolvedOut(), out);
      }
      out.write(']');
    case final _YamlOutMap mapNode:
      _validateYamlMapComplete(mapNode);
      _emitYamlFlowMap(mapNode.entries, out);
  }
}

void _emitYamlFlowMap(
  List<(YamlCodableEncoder, YamlCodableEncoder)> entries,
  StringBuffer out,
) {
  out.write('{');
  for (var i = 0; i < entries.length; i++) {
    if (i > 0) out.write(', ');
    final (kEnc, vEnc) = entries[i];
    final kNode = kEnc._resolvedOut();
    if (kNode is _YamlOutScalar) {
      out.write('${kNode.text}: ');
    } else {
      out.write('? ');
      _emitYamlFlow(kNode, out);
      out.write(' : ');
    }
    _emitYamlFlow(vEnc._resolvedOut(), out);
  }
  out.write('}');
}

bool _isEmptyCollection(_YamlOut node) => switch (node) {
  _YamlOutSeq(:final items) => items.isEmpty,
  _YamlOutMap(:final entries, :final pendingKey) =>
    entries.isEmpty && pendingKey == null,
  _YamlOutScalar() => false,
};

/// Human-readable YAML [Encoder] supporting block and flow emission, scalars,
/// Base64 bytes, lists, string-keyed objects, and arbitrary-keyed maps.
final class YamlCodableEncoder with BaseEncoderMixin implements Encoder {
  @override
  final Map<Object, Object?> userInfo;

  /// Whether collections are emitted in compact single-line flow style
  /// (`{a: 1, b: [2, 3]}`) rather than indented block style.
  final bool flow;

  final int _depth;
  _YamlOut? _out;

  /// Creates a [YamlCodableEncoder] with optional [userInfo] and [flow] style.
  YamlCodableEncoder({this.userInfo = const {}, this.flow = false})
    : _depth = 0;

  YamlCodableEncoder._child(
    this._depth, {
    required this.userInfo,
    required this.flow,
  });

  YamlCodableEncoder._scalar(String text)
    : userInfo = const {},
      flow = false,
      _depth = 0,
      _out = _YamlOutScalar(text);

  /// Encodes [value] into a YAML document string using [encodable].
  static String encode<T>(
    T value,
    Encodable<T> encodable, {
    Map<Object, Object?> userInfo = const {},
    bool flow = false,
  }) {
    final encoder = YamlCodableEncoder(userInfo: userInfo, flow: flow);
    encodable.encode(value, encoder);
    return encoder.toYamlString();
  }

  /// Serializes the accumulated YAML root value into a YAML document string.
  String toYamlString() {
    final buffer = StringBuffer();
    final root = _resolvedOut();
    if (flow) {
      _emitYamlFlow(root, buffer);
    } else {
      _emitYamlBlock(root, buffer, 0);
    }
    buffer.writeln();
    return buffer.toString();
  }

  _YamlOut _resolvedOut() => _out ?? const _YamlOutScalar('null');

  void _checkDepth() {
    if (_depth >= _maxYamlDepth) {
      throw const CodableException(
        'YAML nesting depth exceeds limit of $_maxYamlDepth',
        kind: CodableErrorKind.formatError,
      );
    }
  }

  @override
  KeyedEncoder keyed({int? length}) {
    _checkDepth();
    final mapOut = _YamlOutMap();
    _out = mapOut;
    return _YamlKeyedEncoder(mapOut, userInfo, flow, _depth + 1);
  }

  @override
  UnkeyedEncoder unkeyed({int? length}) {
    _checkDepth();
    final seqOut = _YamlOutSeq();
    _out = seqOut;
    return _YamlUnkeyedEncoder(seqOut, userInfo, flow, _depth + 1);
  }

  @override
  MapEncoder map({int? length}) {
    _checkDepth();
    final mapOut = _YamlOutMap();
    _out = mapOut;
    return _YamlMapEncoder(mapOut, userInfo, flow, _depth + 1);
  }

  @override
  SingleValueEncoder singleValue() => _YamlSingleValueEncoder(this);
}

final class _YamlKeyedEncoder
    with BaseKeyedEncoderMixin
    implements KeyedEncoder {
  final _YamlOutMap _mapOut;
  final Map<Object, Object?> _userInfo;
  final bool _flow;
  final int _childDepth;

  _YamlKeyedEncoder(this._mapOut, this._userInfo, this._flow, this._childDepth);

  void _putScalar(String key, String text) {
    _mapOut.entries.add((
      YamlCodableEncoder._scalar(_formatYamlString(key)),
      YamlCodableEncoder._scalar(text),
    ));
  }

  @override
  void encodeInt(String key, int value) =>
      _putScalar(key, _formatYamlInt(value));

  @override
  void encodeDouble(String key, double value) =>
      _putScalar(key, _formatYamlDouble(value));

  @override
  void encodeString(String key, String value) =>
      _putScalar(key, _formatYamlString(value));

  @override
  void encodeBool(String key, bool value) =>
      _putScalar(key, value ? 'true' : 'false');

  @override
  void encodeNull(String key) => _putScalar(key, 'null');

  @override
  Encoder nestedEncoder(String key) {
    final child = YamlCodableEncoder._child(
      _childDepth,
      userInfo: _userInfo,
      flow: _flow,
    );
    _mapOut.entries.add((
      YamlCodableEncoder._scalar(_formatYamlString(key)),
      child,
    ));
    return child;
  }
}

final class _YamlUnkeyedEncoder
    with BaseUnkeyedEncoderMixin
    implements UnkeyedEncoder {
  final _YamlOutSeq _seqOut;
  final Map<Object, Object?> _userInfo;
  final bool _flow;
  final int _childDepth;

  _YamlUnkeyedEncoder(
    this._seqOut,
    this._userInfo,
    this._flow,
    this._childDepth,
  );

  void _addScalar(String text) {
    _seqOut.items.add(YamlCodableEncoder._scalar(text));
  }

  @override
  void encodeInt(int value) => _addScalar(_formatYamlInt(value));

  @override
  void encodeDouble(double value) => _addScalar(_formatYamlDouble(value));

  @override
  void encodeString(String value) => _addScalar(_formatYamlString(value));

  @override
  void encodeBool(bool value) => _addScalar(value ? 'true' : 'false');

  @override
  void encodeNull() => _addScalar('null');

  @override
  Encoder nestedEncoder() {
    final child = YamlCodableEncoder._child(
      _childDepth,
      userInfo: _userInfo,
      flow: _flow,
    );
    _seqOut.items.add(child);
    return child;
  }
}

final class _YamlMapEncoder implements MapEncoder {
  final _YamlOutMap _mapOut;
  final Map<Object, Object?> _userInfo;
  final bool _flow;
  final int _childDepth;

  _YamlMapEncoder(this._mapOut, this._userInfo, this._flow, this._childDepth);

  @override
  Encoder keyEncoder() {
    if (_mapOut.pendingKey != null) {
      throw const CodableException(
        'MapEncoder.keyEncoder() called before valueEncoder()',
      );
    }
    if (_mapOut.entries.isNotEmpty && _mapOut.entries.last.$2._out == null) {
      throw const CodableException(
        'YAML map value encoder did not write a value',
      );
    }
    final keyEnc = YamlCodableEncoder._child(
      _childDepth,
      userInfo: _userInfo,
      flow: _flow,
    );
    _mapOut.pendingKey = keyEnc;
    return keyEnc;
  }

  @override
  Encoder valueEncoder() {
    final keyEnc = _mapOut.pendingKey;
    if (keyEnc == null) {
      throw const CodableException(
        'MapEncoder.valueEncoder() called before keyEncoder()',
      );
    }
    if (keyEnc._out == null) {
      throw const CodableException('YAML map key encoder did not write a key');
    }
    _mapOut.pendingKey = null;
    final valEnc = YamlCodableEncoder._child(
      _childDepth,
      userInfo: _userInfo,
      flow: _flow,
    );
    _mapOut.entries.add((keyEnc, valEnc));
    return valEnc;
  }
}

final class _YamlSingleValueEncoder
    with BaseSingleValueEncoderMixin
    implements SingleValueEncoder {
  final YamlCodableEncoder _parent;

  _YamlSingleValueEncoder(this._parent);

  void _set(String text) {
    _parent._out = _YamlOutScalar(text);
  }

  @override
  void encodeInt(int value) => _set(_formatYamlInt(value));

  @override
  void encodeDouble(double value) => _set(_formatYamlDouble(value));

  @override
  void encodeString(String value) => _set(_formatYamlString(value));

  @override
  void encodeBool(bool value) => _set(value ? 'true' : 'false');

  @override
  void encodeNull() => _set('null');

  @override
  void encode<T>(T value, Encodable<T> encodable) =>
      encodable.encode(value, _parent);
}
