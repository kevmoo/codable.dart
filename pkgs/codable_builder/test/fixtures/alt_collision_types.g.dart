// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, omit_local_variable_types, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'alt_collision_types.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for Map
// =============================================================================
extension type const _$MapSchema(int _value) {
  // String Name Constants
  static const String _$name$Title = 'title';

  // Key Indices for selectKeyIndex()
  static const int _$key$Title = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$MapSchema._$name$Title,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$MapSchema _$none = _$MapSchema(0);
  static const int _$bit$Title = 1 << 0;
  static const _$MapSchema _$flag$Title = _$MapSchema(_$bit$Title);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$MapSchema _$golden = _$MapSchema(_$bit$Title);

  @pragma('vm:prefer-inline')
  _$MapSchema operator |(_$MapSchema other) =>
      _$MapSchema(_value | other._value);

  /// Validates required fields in 1 CPU test instruction on the fast path.
  @pragma('vm:prefer-inline')
  void _$validate() {
    if ((_value & _$golden._value) != _$golden._value) {
      _$throwMissingFields();
    }
  }

  /// Out-of-line cold diagnostic reporting
  Never _$throwMissingFields() {
    final _$missing = <String>[];
    if ((_value & _$bit$Title) == 0) {
      _$missing.add(_$name$Title);
    }
    throw CodableException(
      'Missing required fields for Map: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for Map
// =============================================================================
final class MapCodable implements KeyedCodable<Map> {
  const MapCodable();

  @override
  Map decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$MapSchema._$keyOptions);

    String? _$v$Title;
    var _$seen = _$MapSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$MapSchema._$keyOptions)) {
        case _$MapSchema._$key$Title:
          if ((_$seen._value & _$MapSchema._$bit$Title) != 0) {
            throw const CodableException('Duplicate field "title"');
          }
          _$v$Title = _$keyed.readString();
          _$seen |= _$MapSchema._$flag$Title;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return Map(title: _$v$Title!);
  }

  @override
  int encodedFieldCount(Map _$instance) => 1;

  @override
  void encodeFields(Map _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$MapSchema._$name$Title, _$instance.title);
  }

  @override
  void encode(Map _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Set
// =============================================================================
extension type const _$SetSchema(int _value) {
  // String Name Constants
  static const String _$name$Count = 'count';

  // Key Indices for selectKeyIndex()
  static const int _$key$Count = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$SetSchema._$name$Count,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$SetSchema _$none = _$SetSchema(0);
  static const int _$bit$Count = 1 << 0;
  static const _$SetSchema _$flag$Count = _$SetSchema(_$bit$Count);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$SetSchema _$golden = _$SetSchema(_$bit$Count);

  @pragma('vm:prefer-inline')
  _$SetSchema operator |(_$SetSchema other) =>
      _$SetSchema(_value | other._value);

  /// Validates required fields in 1 CPU test instruction on the fast path.
  @pragma('vm:prefer-inline')
  void _$validate() {
    if ((_value & _$golden._value) != _$golden._value) {
      _$throwMissingFields();
    }
  }

  /// Out-of-line cold diagnostic reporting
  Never _$throwMissingFields() {
    final _$missing = <String>[];
    if ((_value & _$bit$Count) == 0) {
      _$missing.add(_$name$Count);
    }
    throw CodableException(
      'Missing required fields for Set: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for Set
// =============================================================================
final class SetCodable implements KeyedCodable<Set> {
  const SetCodable();

  @override
  Set decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$SetSchema._$keyOptions);

    int? _$v$Count;
    var _$seen = _$SetSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SetSchema._$keyOptions)) {
        case _$SetSchema._$key$Count:
          if ((_$seen._value & _$SetSchema._$bit$Count) != 0) {
            throw const CodableException('Duplicate field "count"');
          }
          _$v$Count = _$keyed.readInt();
          _$seen |= _$SetSchema._$flag$Count;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return Set(count: _$v$Count!);
  }

  @override
  int encodedFieldCount(Set _$instance) => 1;

  @override
  void encodeFields(Set _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$SetSchema._$name$Count, _$instance.count);
  }

  @override
  void encode(Set _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for List
// =============================================================================
extension type const _$ListSchema(int _value) {
  // String Name Constants
  static const String _$name$Label = 'label';

  // Key Indices for selectKeyIndex()
  static const int _$key$Label = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ListSchema._$name$Label,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ListSchema _$none = _$ListSchema(0);
  static const int _$bit$Label = 1 << 0;
  static const _$ListSchema _$flag$Label = _$ListSchema(_$bit$Label);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ListSchema _$golden = _$ListSchema(_$bit$Label);

  @pragma('vm:prefer-inline')
  _$ListSchema operator |(_$ListSchema other) =>
      _$ListSchema(_value | other._value);

  /// Validates required fields in 1 CPU test instruction on the fast path.
  @pragma('vm:prefer-inline')
  void _$validate() {
    if ((_value & _$golden._value) != _$golden._value) {
      _$throwMissingFields();
    }
  }

  /// Out-of-line cold diagnostic reporting
  Never _$throwMissingFields() {
    final _$missing = <String>[];
    if ((_value & _$bit$Label) == 0) {
      _$missing.add(_$name$Label);
    }
    throw CodableException(
      'Missing required fields for List: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for List
// =============================================================================
final class ListCodable implements KeyedCodable<List> {
  const ListCodable();

  @override
  List decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$ListSchema._$keyOptions);

    String? _$v$Label;
    var _$seen = _$ListSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ListSchema._$keyOptions)) {
        case _$ListSchema._$key$Label:
          if ((_$seen._value & _$ListSchema._$bit$Label) != 0) {
            throw const CodableException('Duplicate field "label"');
          }
          _$v$Label = _$keyed.readString();
          _$seen |= _$ListSchema._$flag$Label;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return List(label: _$v$Label!);
  }

  @override
  int encodedFieldCount(List _$instance) => 1;

  @override
  void encodeFields(List _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$ListSchema._$name$Label, _$instance.label);
  }

  @override
  void encode(List _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}
