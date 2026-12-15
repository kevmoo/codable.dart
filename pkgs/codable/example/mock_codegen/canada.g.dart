// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'canada.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for CanadaProperties
// =============================================================================
extension type const _$CanadaPropertiesSchema(int _value) {
  // String Name Constants
  static const String _$name$Name = 'name';

  // Key Indices for selectKeyIndex()
  static const int _$key$Name = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CanadaPropertiesSchema._$name$Name,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Name = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Name;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    throw CodableException(
      'Missing required fields for CanadaProperties: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for CanadaProperties
// =============================================================================
final class CanadaPropertiesCodable implements KeyedCodable<CanadaProperties> {
  const CanadaPropertiesCodable();

  @override
  CanadaProperties decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CanadaPropertiesSchema._$keyOptions,
    );

    String? _$v$Name;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CanadaPropertiesSchema._$keyOptions)) {
        case _$CanadaPropertiesSchema._$key$Name:
          if ((_$seen0 & _$CanadaPropertiesSchema._$bit$Name) != 0) {
            throw const CodableException(
              'Duplicate field "name"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Name = _$keyed.readString();
          _$seen0 |= _$CanadaPropertiesSchema._$bit$Name;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CanadaPropertiesSchema._$validate(_$seen0);

    return CanadaProperties(name: _$v$Name!);
  }

  @override
  int encodedFieldCount(CanadaProperties _$instance) => 1;

  @override
  void encodeFields(CanadaProperties _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$CanadaPropertiesSchema._$name$Name, _$instance.name);
  }

  @override
  void encode(CanadaProperties _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CanadaGeometry
// =============================================================================
extension type const _$CanadaGeometrySchema(int _value) {
  // String Name Constants
  static const String _$name$Type = 'type';
  static const String _$name$Coordinates = 'coordinates';

  // Key Indices for selectKeyIndex()
  static const int _$key$Type = 0;
  static const int _$key$Coordinates = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CanadaGeometrySchema._$name$Type,
    _$CanadaGeometrySchema._$name$Coordinates,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Type = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Type;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Type) == 0) {
      _$missing.add(_$name$Type);
    }
    throw CodableException(
      'Missing required fields for CanadaGeometry: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for CanadaGeometry
// =============================================================================
final class CanadaGeometryCodable implements KeyedCodable<CanadaGeometry> {
  const CanadaGeometryCodable();

  @override
  CanadaGeometry decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CanadaGeometrySchema._$keyOptions,
    );

    String? _$v$Type;
    List<List<Float64List>> _$v$Coordinates = const [];
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CanadaGeometrySchema._$keyOptions)) {
        case _$CanadaGeometrySchema._$key$Type:
          if ((_$seen0 & _$CanadaGeometrySchema._$bit$Type) != 0) {
            throw const CodableException(
              'Duplicate field "type"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Type = _$keyed.readString();
          _$seen0 |= _$CanadaGeometrySchema._$bit$Type;
        case _$CanadaGeometrySchema._$key$Coordinates:
          _$v$Coordinates = _$keyed.decodeValue(
            const CanadaCoordinatesDecoder(),
          );
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CanadaGeometrySchema._$validate(_$seen0);

    return CanadaGeometry(type: _$v$Type!, coordinates: _$v$Coordinates);
  }

  @override
  int encodedFieldCount(CanadaGeometry _$instance) => 2;

  @override
  void encodeFields(CanadaGeometry _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$CanadaGeometrySchema._$name$Type, _$instance.type);
    _$keyed.encodeValue(
      _$CanadaGeometrySchema._$name$Coordinates,
      _$instance.coordinates,
      const CanadaCoordinatesDecoder(),
    );
  }

  @override
  void encode(CanadaGeometry _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CanadaFeature
// =============================================================================
extension type const _$CanadaFeatureSchema(int _value) {
  // String Name Constants
  static const String _$name$Type = 'type';
  static const String _$name$Properties = 'properties';
  static const String _$name$Geometry = 'geometry';

  // Key Indices for selectKeyIndex()
  static const int _$key$Type = 0;
  static const int _$key$Properties = 1;
  static const int _$key$Geometry = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CanadaFeatureSchema._$name$Type,
    _$CanadaFeatureSchema._$name$Properties,
    _$CanadaFeatureSchema._$name$Geometry,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Type = 1 << 0;
  static const int _$bit$Properties = 1 << 1;
  static const int _$bit$Geometry = 1 << 2;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Type | _$bit$Properties | _$bit$Geometry;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Type) == 0) {
      _$missing.add(_$name$Type);
    }
    if ((_$seen0 & _$bit$Properties) == 0) {
      _$missing.add(_$name$Properties);
    }
    if ((_$seen0 & _$bit$Geometry) == 0) {
      _$missing.add(_$name$Geometry);
    }
    throw CodableException(
      'Missing required fields for CanadaFeature: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for CanadaFeature
// =============================================================================
final class CanadaFeatureCodable implements KeyedCodable<CanadaFeature> {
  const CanadaFeatureCodable();

  @override
  CanadaFeature decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CanadaFeatureSchema._$keyOptions,
    );

    String? _$v$Type;
    CanadaProperties? _$v$Properties;
    CanadaGeometry? _$v$Geometry;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CanadaFeatureSchema._$keyOptions)) {
        case _$CanadaFeatureSchema._$key$Type:
          if ((_$seen0 & _$CanadaFeatureSchema._$bit$Type) != 0) {
            throw const CodableException(
              'Duplicate field "type"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Type = _$keyed.readString();
          _$seen0 |= _$CanadaFeatureSchema._$bit$Type;
        case _$CanadaFeatureSchema._$key$Properties:
          if ((_$seen0 & _$CanadaFeatureSchema._$bit$Properties) != 0) {
            throw const CodableException(
              'Duplicate field "properties"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Properties = const CanadaPropertiesCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$CanadaFeatureSchema._$bit$Properties;
        case _$CanadaFeatureSchema._$key$Geometry:
          if ((_$seen0 & _$CanadaFeatureSchema._$bit$Geometry) != 0) {
            throw const CodableException(
              'Duplicate field "geometry"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Geometry = const CanadaGeometryCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$CanadaFeatureSchema._$bit$Geometry;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CanadaFeatureSchema._$validate(_$seen0);

    return CanadaFeature(
      type: _$v$Type!,
      properties: _$v$Properties!,
      geometry: _$v$Geometry!,
    );
  }

  @override
  int encodedFieldCount(CanadaFeature _$instance) => 3;

  @override
  void encodeFields(CanadaFeature _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$CanadaFeatureSchema._$name$Type, _$instance.type);
    _$keyed.encodeValue(
      _$CanadaFeatureSchema._$name$Properties,
      _$instance.properties,
      const CanadaPropertiesCodable(),
    );
    _$keyed.encodeValue(
      _$CanadaFeatureSchema._$name$Geometry,
      _$instance.geometry,
      const CanadaGeometryCodable(),
    );
  }

  @override
  void encode(CanadaFeature _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CanadaFeatureCollection
// =============================================================================
extension type const _$CanadaFeatureCollectionSchema(int _value) {
  // String Name Constants
  static const String _$name$Type = 'type';
  static const String _$name$Features = 'features';

  // Key Indices for selectKeyIndex()
  static const int _$key$Type = 0;
  static const int _$key$Features = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CanadaFeatureCollectionSchema._$name$Type,
    _$CanadaFeatureCollectionSchema._$name$Features,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Type = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Type;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Type) == 0) {
      _$missing.add(_$name$Type);
    }
    throw CodableException(
      'Missing required fields for CanadaFeatureCollection: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for CanadaFeatureCollection
// =============================================================================
final class CanadaFeatureCollectionCodable
    implements KeyedCodable<CanadaFeatureCollection> {
  const CanadaFeatureCollectionCodable();

  @override
  CanadaFeatureCollection decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CanadaFeatureCollectionSchema._$keyOptions,
    );

    String? _$v$Type;
    List<CanadaFeature> _$v$Features = const [];
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$CanadaFeatureCollectionSchema._$keyOptions,
      )) {
        case _$CanadaFeatureCollectionSchema._$key$Type:
          if ((_$seen0 & _$CanadaFeatureCollectionSchema._$bit$Type) != 0) {
            throw const CodableException(
              'Duplicate field "type"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Type = _$keyed.readString();
          _$seen0 |= _$CanadaFeatureCollectionSchema._$bit$Type;
        case _$CanadaFeatureCollectionSchema._$key$Features:
          _$v$Features = const CanadaFeatureCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CanadaFeatureCollectionSchema._$validate(_$seen0);

    return CanadaFeatureCollection(type: _$v$Type!, features: _$v$Features);
  }

  @override
  int encodedFieldCount(CanadaFeatureCollection _$instance) => 2;

  @override
  void encodeFields(CanadaFeatureCollection _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$CanadaFeatureCollectionSchema._$name$Type,
      _$instance.type,
    );
    _$keyed.encodeList(
      _$CanadaFeatureCollectionSchema._$name$Features,
      _$instance.features,
      const CanadaFeatureCodable(),
    );
  }

  @override
  void encode(CanadaFeatureCollection _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}
