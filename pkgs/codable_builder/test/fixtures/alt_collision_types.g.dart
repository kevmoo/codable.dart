// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'alt_collision_types.dart';

// =============================================================================
// 1. Unified Schema Descriptor for Map
// =============================================================================
extension type const _$MapSchema(int _value) {
  // String Name Constants
  static const String _$name$Title = 'title';

  // Key Indices for selectKeyIndex()
  static const int _$key$Title = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$MapSchema._$name$Title,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Title = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Title;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Title) == 0) {
      _$missing.add(_$name$Title);
    }
    throw CodableException(
      'Missing required fields for Map: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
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
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$MapSchema._$keyOptions)) {
        case _$MapSchema._$key$Title:
          if ((_$seen0 & _$MapSchema._$bit$Title) != 0) {
            throw const CodableException(
              'Duplicate field "title"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Title = _$keyed.readString();
          _$seen0 |= _$MapSchema._$bit$Title;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$MapSchema._$validate(_$seen0);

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
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$SetSchema._$name$Count,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Count = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Count;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Count) == 0) {
      _$missing.add(_$name$Count);
    }
    throw CodableException(
      'Missing required fields for Set: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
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
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SetSchema._$keyOptions)) {
        case _$SetSchema._$key$Count:
          if ((_$seen0 & _$SetSchema._$bit$Count) != 0) {
            throw const CodableException(
              'Duplicate field "count"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Count = _$keyed.readInt();
          _$seen0 |= _$SetSchema._$bit$Count;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$SetSchema._$validate(_$seen0);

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
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$ListSchema._$name$Label,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Label = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Label;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Label) == 0) {
      _$missing.add(_$name$Label);
    }
    throw CodableException(
      'Missing required fields for List: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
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
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ListSchema._$keyOptions)) {
        case _$ListSchema._$key$Label:
          if ((_$seen0 & _$ListSchema._$bit$Label) != 0) {
            throw const CodableException(
              'Duplicate field "label"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Label = _$keyed.readString();
          _$seen0 |= _$ListSchema._$bit$Label;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$ListSchema._$validate(_$seen0);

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
