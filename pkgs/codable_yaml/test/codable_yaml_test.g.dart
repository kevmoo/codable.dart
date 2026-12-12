// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'codable_yaml_test.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for GridCoord
// =============================================================================
extension type const _$GridCoordSchema(int _value) {
  // String Name Constants
  static const String _$name$Row = 'row';
  static const String _$name$Col = 'col';

  // Key Indices for selectKeyIndex()
  static const int _$key$Row = 0;
  static const int _$key$Col = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$GridCoordSchema._$name$Row,
    _$GridCoordSchema._$name$Col,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$GridCoordSchema _$none = _$GridCoordSchema(0);
  static const int _$bit$Row = 1 << 0;
  static const _$GridCoordSchema _$flag$Row = _$GridCoordSchema(_$bit$Row);
  static const int _$bit$Col = 1 << 1;
  static const _$GridCoordSchema _$flag$Col = _$GridCoordSchema(_$bit$Col);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$GridCoordSchema _$golden = _$GridCoordSchema(
    _$bit$Row | _$bit$Col,
  );

  @pragma('vm:prefer-inline')
  _$GridCoordSchema operator |(_$GridCoordSchema other) =>
      _$GridCoordSchema(_value | other._value);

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
    if ((_value & _$bit$Row) == 0) {
      _$missing.add(_$name$Row);
    }
    if ((_value & _$bit$Col) == 0) {
      _$missing.add(_$name$Col);
    }
    throw CodableException(
      'Missing required fields for GridCoord: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for GridCoord
// =============================================================================
final class GridCoordCodable implements KeyedCodable<GridCoord> {
  const GridCoordCodable();

  @override
  GridCoord decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$GridCoordSchema._$keyOptions);

    int? _$v$Row;
    int? _$v$Col;
    var _$seen = _$GridCoordSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$GridCoordSchema._$keyOptions)) {
        case _$GridCoordSchema._$key$Row:
          if ((_$seen._value & _$GridCoordSchema._$bit$Row) != 0) {
            throw const CodableException('Duplicate field "row"');
          }
          _$v$Row = _$keyed.readInt();
          _$seen |= _$GridCoordSchema._$flag$Row;
        case _$GridCoordSchema._$key$Col:
          if ((_$seen._value & _$GridCoordSchema._$bit$Col) != 0) {
            throw const CodableException('Duplicate field "col"');
          }
          _$v$Col = _$keyed.readInt();
          _$seen |= _$GridCoordSchema._$flag$Col;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return GridCoord(_$v$Row!, _$v$Col!);
  }

  @override
  int encodedFieldCount(GridCoord _$instance) => 2;

  @override
  void encodeFields(GridCoord _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$GridCoordSchema._$name$Row, _$instance.row);
    _$keyed.encodeInt(_$GridCoordSchema._$name$Col, _$instance.col);
  }

  @override
  void encode(GridCoord _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ServiceSpec
// =============================================================================
extension type const _$ServiceSpecSchema(int _value) {
  // String Name Constants
  static const String _$name$ServiceName = 'service_name';
  static const String _$alias$ServiceNameName = 'name';
  static const String _$name$LogLevel = 'log_level';
  static const String _$name$MaxRetries = 'max_retries';
  static const String _$name$SampleRate = 'sample_rate';
  static const String _$name$TlsCertDer = 'tls_cert_der';
  static const String _$name$Bounds = 'bounds';
  static const String _$name$Tags = 'tags';
  static const String _$name$FeatureQuotas = 'feature_quotas';
  static const String _$name$HttpCodes = 'http_codes';
  static const String _$name$AlertByLevel = 'alert_by_level';
  static const String _$name$ZoneLabels = 'zone_labels';

  // Key Indices for selectKeyIndex()
  static const int _$key$ServiceName = 0;
  static const int _$aliasKey$ServiceNameName = 1;
  static const int _$key$LogLevel = 2;
  static const int _$key$MaxRetries = 3;
  static const int _$key$SampleRate = 4;
  static const int _$key$TlsCertDer = 5;
  static const int _$key$Bounds = 6;
  static const int _$key$Tags = 7;
  static const int _$key$FeatureQuotas = 8;
  static const int _$key$HttpCodes = 9;
  static const int _$key$AlertByLevel = 10;
  static const int _$key$ZoneLabels = 11;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ServiceSpecSchema._$name$ServiceName,
    _$ServiceSpecSchema._$alias$ServiceNameName,
    _$ServiceSpecSchema._$name$LogLevel,
    _$ServiceSpecSchema._$name$MaxRetries,
    _$ServiceSpecSchema._$name$SampleRate,
    _$ServiceSpecSchema._$name$TlsCertDer,
    _$ServiceSpecSchema._$name$Bounds,
    _$ServiceSpecSchema._$name$Tags,
    _$ServiceSpecSchema._$name$FeatureQuotas,
    _$ServiceSpecSchema._$name$HttpCodes,
    _$ServiceSpecSchema._$name$AlertByLevel,
    _$ServiceSpecSchema._$name$ZoneLabels,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ServiceSpecSchema _$none = _$ServiceSpecSchema(0);
  static const int _$bit$ServiceName = 1 << 0;
  static const _$ServiceSpecSchema _$flag$ServiceName = _$ServiceSpecSchema(
    _$bit$ServiceName,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ServiceSpecSchema _$golden = _$ServiceSpecSchema(
    _$bit$ServiceName,
  );

  @pragma('vm:prefer-inline')
  _$ServiceSpecSchema operator |(_$ServiceSpecSchema other) =>
      _$ServiceSpecSchema(_value | other._value);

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
    if ((_value & _$bit$ServiceName) == 0) {
      _$missing.add(_$name$ServiceName);
    }
    throw CodableException(
      'Missing required fields for ServiceSpec: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for LogLevel
  static final KeyOptions _$enum$LogLevel = KeyOptions.of(const [
    'debug',
    'info',
    'warn',
    'error',
  ]);
}

// =============================================================================
// 2. Companion Codable for ServiceSpec
// =============================================================================
final class ServiceSpecCodable implements KeyedCodable<ServiceSpec> {
  const ServiceSpecCodable();

  @override
  ServiceSpec decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$ServiceSpecSchema._$keyOptions);

    String? _$v$ServiceName;
    LogLevel _$v$LogLevel = LogLevel.info;
    int _$v$MaxRetries = 3;
    double? _$v$SampleRate;
    Uint8List? _$v$TlsCertDer;
    Float64List? _$v$Bounds;
    List<String> _$v$Tags = const [];
    Map<String, int?> _$v$FeatureQuotas = const {};
    Map<int, String> _$v$HttpCodes = const {};
    Map<LogLevel, bool> _$v$AlertByLevel = const {};
    Map<GridCoord, String> _$v$ZoneLabels = const {};
    var _$seen = _$ServiceSpecSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ServiceSpecSchema._$keyOptions)) {
        case _$ServiceSpecSchema._$key$ServiceName:
        case _$ServiceSpecSchema._$aliasKey$ServiceNameName:
          if ((_$seen._value & _$ServiceSpecSchema._$bit$ServiceName) != 0) {
            throw const CodableException('Duplicate field "service_name"');
          }
          _$v$ServiceName = _$keyed.readString();
          _$seen |= _$ServiceSpecSchema._$flag$ServiceName;
        case _$ServiceSpecSchema._$key$LogLevel:
          final _$enumIndex = _$keyed.selectStringIndex(
            _$ServiceSpecSchema._$enum$LogLevel,
          );
          if (_$enumIndex >= 0 && _$enumIndex < LogLevel.values.length) {
            _$v$LogLevel = LogLevel.values[_$enumIndex];
          } else {
            throw const CodableException('Unknown LogLevel value');
          }
        case _$ServiceSpecSchema._$key$MaxRetries:
          _$v$MaxRetries = _$keyed.readInt();
        case _$ServiceSpecSchema._$key$SampleRate:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$SampleRate = null;
          } else {
            _$v$SampleRate = _$keyed.readDouble();
          }
        case _$ServiceSpecSchema._$key$TlsCertDer:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$TlsCertDer = null;
          } else {
            _$v$TlsCertDer = _$keyed.readBytes();
          }
        case _$ServiceSpecSchema._$key$Bounds:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Bounds = null;
          } else {
            _$v$Bounds = _$keyed.decodeFloat64List();
            if (_$v$Bounds.length != 2) {
              throw CodableException(
                'Expected tuple of length 2 for "bounds", got ${_$v$Bounds.length}',
                actualValue: _$v$Bounds.length,
              );
            }
          }
        case _$ServiceSpecSchema._$key$Tags:
          _$v$Tags = _$keyed.decodeStringList();
        case _$ServiceSpecSchema._$key$FeatureQuotas:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, int?>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readNullableInt();
            }
            _$v$FeatureQuotas = _$m;
          }
        case _$ServiceSpecSchema._$key$HttpCodes:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$HttpCodes = _$m;
          }
        case _$ServiceSpecSchema._$key$AlertByLevel:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <LogLevel, bool>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$rawEnum1Key = _$mDecoder
                  .keyDecoder()
                  .singleValue()
                  .readString();
              final _$enumIdx1Key = _$ServiceSpecSchema._$enum$LogLevel.indexOf(
                _$rawEnum1Key,
              );
              if (_$enumIdx1Key < 0) {
                throw CodableException(
                  'Unknown LogLevel value: "${_$rawEnum1Key}"',
                  actualValue: _$rawEnum1Key,
                );
              }
              final _$key = LogLevel.values[_$enumIdx1Key];
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readBool();
            }
            _$v$AlertByLevel = _$m;
          }
        case _$ServiceSpecSchema._$key$ZoneLabels:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <GridCoord, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = const GridCoordCodable().decode(
                _$mDecoder.keyDecoder(),
              );
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$ZoneLabels = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return ServiceSpec(
      serviceName: _$v$ServiceName!,
      logLevel: _$v$LogLevel,
      maxRetries: _$v$MaxRetries,
      sampleRate: _$v$SampleRate,
      tlsCertDer: _$v$TlsCertDer,
      bounds: _$v$Bounds,
      tags: _$v$Tags,
      featureQuotas: _$v$FeatureQuotas,
      httpCodes: _$v$HttpCodes,
      alertByLevel: _$v$AlertByLevel,
      zoneLabels: _$v$ZoneLabels,
    );
  }

  @override
  int encodedFieldCount(ServiceSpec _$instance) {
    var _$count = 8;
    if (_$instance.sampleRate != null) _$count++;
    if (_$instance.tlsCertDer != null) _$count++;
    if (_$instance.bounds != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(ServiceSpec _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$ServiceSpecSchema._$name$ServiceName,
      _$instance.serviceName,
    );
    _$keyed.encodeString(
      _$ServiceSpecSchema._$name$LogLevel,
      _$instance.logLevel.name,
    );
    _$keyed.encodeInt(
      _$ServiceSpecSchema._$name$MaxRetries,
      _$instance.maxRetries,
    );
    final _$v$SampleRate = _$instance.sampleRate;
    if (_$v$SampleRate != null) {
      _$keyed.encodeDouble(
        _$ServiceSpecSchema._$name$SampleRate,
        _$v$SampleRate,
      );
    }
    final _$v$TlsCertDer = _$instance.tlsCertDer;
    if (_$v$TlsCertDer != null) {
      _$keyed.encodeBytes(
        _$ServiceSpecSchema._$name$TlsCertDer,
        _$v$TlsCertDer,
      );
    }
    final _$v$Bounds = _$instance.bounds;
    if (_$v$Bounds != null) {
      _$keyed.encodeDoubleList(_$ServiceSpecSchema._$name$Bounds, _$v$Bounds);
    }
    _$keyed.encodeStringList(_$ServiceSpecSchema._$name$Tags, _$instance.tags);
    {
      final _$k = _$keyed
          .nestedEncoder(_$ServiceSpecSchema._$name$FeatureQuotas)
          .keyed(length: _$instance.featureQuotas.length);
      for (final _$entry in _$instance.featureQuotas.entries) {
        if (_$entry.value case final _$val1?) {
          _$k.encodeInt(_$entry.key, _$val1);
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$ServiceSpecSchema._$name$HttpCodes)
          .map(length: _$instance.httpCodes.length);
      for (final _$entry in _$instance.httpCodes.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$ServiceSpecSchema._$name$AlertByLevel)
          .map(length: _$instance.alertByLevel.length);
      for (final _$entry in _$instance.alertByLevel.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeBool(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$ServiceSpecSchema._$name$ZoneLabels)
          .map(length: _$instance.zoneLabels.length);
      for (final _$entry in _$instance.zoneLabels.entries) {
        const GridCoordCodable().encode(_$entry.key, _$m.keyEncoder());
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
  }

  @override
  void encode(ServiceSpec _$instance, Encoder _$encoder) {
    var _$count = 8;
    final _$v$SampleRate = _$instance.sampleRate;
    if (_$v$SampleRate != null) _$count++;
    final _$v$TlsCertDer = _$instance.tlsCertDer;
    if (_$v$TlsCertDer != null) _$count++;
    final _$v$Bounds = _$instance.bounds;
    if (_$v$Bounds != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(
      _$ServiceSpecSchema._$name$ServiceName,
      _$instance.serviceName,
    );
    _$keyed.encodeString(
      _$ServiceSpecSchema._$name$LogLevel,
      _$instance.logLevel.name,
    );
    _$keyed.encodeInt(
      _$ServiceSpecSchema._$name$MaxRetries,
      _$instance.maxRetries,
    );
    if (_$v$SampleRate != null) {
      _$keyed.encodeDouble(
        _$ServiceSpecSchema._$name$SampleRate,
        _$v$SampleRate,
      );
    }
    if (_$v$TlsCertDer != null) {
      _$keyed.encodeBytes(
        _$ServiceSpecSchema._$name$TlsCertDer,
        _$v$TlsCertDer,
      );
    }
    if (_$v$Bounds != null) {
      _$keyed.encodeDoubleList(_$ServiceSpecSchema._$name$Bounds, _$v$Bounds);
    }
    _$keyed.encodeStringList(_$ServiceSpecSchema._$name$Tags, _$instance.tags);
    {
      final _$k = _$keyed
          .nestedEncoder(_$ServiceSpecSchema._$name$FeatureQuotas)
          .keyed(length: _$instance.featureQuotas.length);
      for (final _$entry in _$instance.featureQuotas.entries) {
        if (_$entry.value case final _$val1?) {
          _$k.encodeInt(_$entry.key, _$val1);
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$ServiceSpecSchema._$name$HttpCodes)
          .map(length: _$instance.httpCodes.length);
      for (final _$entry in _$instance.httpCodes.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$ServiceSpecSchema._$name$AlertByLevel)
          .map(length: _$instance.alertByLevel.length);
      for (final _$entry in _$instance.alertByLevel.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeBool(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$ServiceSpecSchema._$name$ZoneLabels)
          .map(length: _$instance.zoneLabels.length);
      for (final _$entry in _$instance.zoneLabels.entries) {
        const GridCoordCodable().encode(_$entry.key, _$m.keyEncoder());
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
  }
}
