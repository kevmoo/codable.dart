// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'codable_yaml_example.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for EndpointConfig
// =============================================================================
extension type const _$EndpointConfigSchema(int _value) {
  // String Name Constants
  static const String _$name$Host = 'host';
  static const String _$name$Port = 'port';
  static const String _$name$Tls = 'tls';

  // Key Indices for selectKeyIndex()
  static const int _$key$Host = 0;
  static const int _$key$Port = 1;
  static const int _$key$Tls = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$EndpointConfigSchema._$name$Host,
    _$EndpointConfigSchema._$name$Port,
    _$EndpointConfigSchema._$name$Tls,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$EndpointConfigSchema _$none = _$EndpointConfigSchema(0);
  static const int _$bit$Host = 1 << 0;
  static const _$EndpointConfigSchema _$flag$Host = _$EndpointConfigSchema(
    _$bit$Host,
  );
  static const int _$bit$Port = 1 << 1;
  static const _$EndpointConfigSchema _$flag$Port = _$EndpointConfigSchema(
    _$bit$Port,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$EndpointConfigSchema _$golden = _$EndpointConfigSchema(
    _$bit$Host | _$bit$Port,
  );

  @pragma('vm:prefer-inline')
  _$EndpointConfigSchema operator |(_$EndpointConfigSchema other) =>
      _$EndpointConfigSchema(_value | other._value);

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
    if ((_value & _$bit$Host) == 0) {
      _$missing.add(_$name$Host);
    }
    if ((_value & _$bit$Port) == 0) {
      _$missing.add(_$name$Port);
    }
    throw CodableException(
      'Missing required fields for EndpointConfig: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for EndpointConfig
// =============================================================================
final class EndpointConfigCodable implements KeyedCodable<EndpointConfig> {
  const EndpointConfigCodable();

  @override
  EndpointConfig decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$EndpointConfigSchema._$keyOptions,
    );

    String? _$v$Host;
    int? _$v$Port;
    bool _$v$Tls = true;
    var _$seen = _$EndpointConfigSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EndpointConfigSchema._$keyOptions)) {
        case _$EndpointConfigSchema._$key$Host:
          if ((_$seen._value & _$EndpointConfigSchema._$bit$Host) != 0) {
            throw const CodableException('Duplicate field "host"');
          }
          _$v$Host = _$keyed.readString();
          _$seen |= _$EndpointConfigSchema._$flag$Host;
        case _$EndpointConfigSchema._$key$Port:
          if ((_$seen._value & _$EndpointConfigSchema._$bit$Port) != 0) {
            throw const CodableException('Duplicate field "port"');
          }
          _$v$Port = _$keyed.readInt();
          _$seen |= _$EndpointConfigSchema._$flag$Port;
        case _$EndpointConfigSchema._$key$Tls:
          _$v$Tls = _$keyed.readBool();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return EndpointConfig(host: _$v$Host!, port: _$v$Port!, tls: _$v$Tls);
  }

  @override
  int encodedFieldCount(EndpointConfig _$instance) => 3;

  @override
  void encodeFields(EndpointConfig _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$EndpointConfigSchema._$name$Host, _$instance.host);
    _$keyed.encodeInt(_$EndpointConfigSchema._$name$Port, _$instance.port);
    _$keyed.encodeBool(_$EndpointConfigSchema._$name$Tls, _$instance.tls);
  }

  @override
  void encode(EndpointConfig _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for GatewayManifest
// =============================================================================
extension type const _$GatewayManifestSchema(int _value) {
  // String Name Constants
  static const String _$name$Service = 'service';
  static const String _$name$Primary = 'primary';
  static const String _$name$Fallback = 'fallback';
  static const String _$name$StatusRoutes = 'statusRoutes';
  static const String _$name$AllowedOrigins = 'allowedOrigins';

  // Key Indices for selectKeyIndex()
  static const int _$key$Service = 0;
  static const int _$key$Primary = 1;
  static const int _$key$Fallback = 2;
  static const int _$key$StatusRoutes = 3;
  static const int _$key$AllowedOrigins = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$GatewayManifestSchema._$name$Service,
    _$GatewayManifestSchema._$name$Primary,
    _$GatewayManifestSchema._$name$Fallback,
    _$GatewayManifestSchema._$name$StatusRoutes,
    _$GatewayManifestSchema._$name$AllowedOrigins,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$GatewayManifestSchema _$none = _$GatewayManifestSchema(0);
  static const int _$bit$Service = 1 << 0;
  static const _$GatewayManifestSchema _$flag$Service = _$GatewayManifestSchema(
    _$bit$Service,
  );
  static const int _$bit$Primary = 1 << 1;
  static const _$GatewayManifestSchema _$flag$Primary = _$GatewayManifestSchema(
    _$bit$Primary,
  );
  static const int _$bit$Fallback = 1 << 2;
  static const _$GatewayManifestSchema _$flag$Fallback =
      _$GatewayManifestSchema(_$bit$Fallback);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$GatewayManifestSchema _$golden = _$GatewayManifestSchema(
    _$bit$Service | _$bit$Primary | _$bit$Fallback,
  );

  @pragma('vm:prefer-inline')
  _$GatewayManifestSchema operator |(_$GatewayManifestSchema other) =>
      _$GatewayManifestSchema(_value | other._value);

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
    if ((_value & _$bit$Service) == 0) {
      _$missing.add(_$name$Service);
    }
    if ((_value & _$bit$Primary) == 0) {
      _$missing.add(_$name$Primary);
    }
    if ((_value & _$bit$Fallback) == 0) {
      _$missing.add(_$name$Fallback);
    }
    throw CodableException(
      'Missing required fields for GatewayManifest: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for GatewayManifest
// =============================================================================
final class GatewayManifestCodable implements KeyedCodable<GatewayManifest> {
  const GatewayManifestCodable();

  @override
  GatewayManifest decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$GatewayManifestSchema._$keyOptions,
    );

    String? _$v$Service;
    EndpointConfig? _$v$Primary;
    EndpointConfig? _$v$Fallback;
    Map<int, String> _$v$StatusRoutes = const {};
    List<String> _$v$AllowedOrigins = const [];
    var _$seen = _$GatewayManifestSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$GatewayManifestSchema._$keyOptions)) {
        case _$GatewayManifestSchema._$key$Service:
          if ((_$seen._value & _$GatewayManifestSchema._$bit$Service) != 0) {
            throw const CodableException('Duplicate field "service"');
          }
          _$v$Service = _$keyed.readString();
          _$seen |= _$GatewayManifestSchema._$flag$Service;
        case _$GatewayManifestSchema._$key$Primary:
          if ((_$seen._value & _$GatewayManifestSchema._$bit$Primary) != 0) {
            throw const CodableException('Duplicate field "primary"');
          }
          _$v$Primary = const EndpointConfigCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$GatewayManifestSchema._$flag$Primary;
        case _$GatewayManifestSchema._$key$Fallback:
          if ((_$seen._value & _$GatewayManifestSchema._$bit$Fallback) != 0) {
            throw const CodableException('Duplicate field "fallback"');
          }
          _$v$Fallback = const EndpointConfigCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$GatewayManifestSchema._$flag$Fallback;
        case _$GatewayManifestSchema._$key$StatusRoutes:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$StatusRoutes = _$m;
          }
        case _$GatewayManifestSchema._$key$AllowedOrigins:
          _$v$AllowedOrigins = _$keyed.decodeStringList();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return GatewayManifest(
      service: _$v$Service!,
      primary: _$v$Primary!,
      fallback: _$v$Fallback!,
      statusRoutes: _$v$StatusRoutes,
      allowedOrigins: _$v$AllowedOrigins,
    );
  }

  @override
  int encodedFieldCount(GatewayManifest _$instance) => 5;

  @override
  void encodeFields(GatewayManifest _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$GatewayManifestSchema._$name$Service,
      _$instance.service,
    );
    _$keyed.encodeValue(
      _$GatewayManifestSchema._$name$Primary,
      _$instance.primary,
      const EndpointConfigCodable(),
    );
    _$keyed.encodeValue(
      _$GatewayManifestSchema._$name$Fallback,
      _$instance.fallback,
      const EndpointConfigCodable(),
    );
    {
      final _$m = _$keyed
          .nestedEncoder(_$GatewayManifestSchema._$name$StatusRoutes)
          .map(length: _$instance.statusRoutes.length);
      for (final _$entry in _$instance.statusRoutes.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    _$keyed.encodeStringList(
      _$GatewayManifestSchema._$name$AllowedOrigins,
      _$instance.allowedOrigins,
    );
  }

  @override
  void encode(GatewayManifest _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 5));
  }
}
