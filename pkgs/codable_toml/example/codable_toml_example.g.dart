// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'codable_toml_example.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for DatabaseConfig
// =============================================================================
extension type const _$DatabaseConfigSchema(int _value) {
  // String Name Constants
  static const String _$name$Host = 'host';
  static const String _$name$Port = 'port';

  // Key Indices for selectKeyIndex()
  static const int _$key$Host = 0;
  static const int _$key$Port = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$DatabaseConfigSchema._$name$Host,
    _$DatabaseConfigSchema._$name$Port,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$DatabaseConfigSchema _$none = _$DatabaseConfigSchema(0);
  static const int _$bit$Host = 1 << 0;
  static const _$DatabaseConfigSchema _$flag$Host = _$DatabaseConfigSchema(
    _$bit$Host,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$DatabaseConfigSchema _$golden = _$DatabaseConfigSchema(
    _$bit$Host,
  );

  @pragma('vm:prefer-inline')
  _$DatabaseConfigSchema operator |(_$DatabaseConfigSchema other) =>
      _$DatabaseConfigSchema(_value | other._value);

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
    throw CodableException(
      'Missing required fields for DatabaseConfig: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for DatabaseConfig
// =============================================================================
final class DatabaseConfigCodable implements KeyedCodable<DatabaseConfig> {
  const DatabaseConfigCodable();

  @override
  DatabaseConfig decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$DatabaseConfigSchema._$keyOptions,
    );

    String? _$v$Host;
    int _$v$Port = 5432;
    var _$seen = _$DatabaseConfigSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DatabaseConfigSchema._$keyOptions)) {
        case _$DatabaseConfigSchema._$key$Host:
          if ((_$seen._value & _$DatabaseConfigSchema._$bit$Host) != 0) {
            throw const CodableException('Duplicate field "host"');
          }
          _$v$Host = _$keyed.readString();
          _$seen |= _$DatabaseConfigSchema._$flag$Host;
        case _$DatabaseConfigSchema._$key$Port:
          _$v$Port = _$keyed.readInt();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return DatabaseConfig(host: _$v$Host!, port: _$v$Port);
  }

  @override
  int encodedFieldCount(DatabaseConfig _$instance) => 2;

  @override
  void encodeFields(DatabaseConfig _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$DatabaseConfigSchema._$name$Host, _$instance.host);
    _$keyed.encodeInt(_$DatabaseConfigSchema._$name$Port, _$instance.port);
  }

  @override
  void encode(DatabaseConfig _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EndpointRule
// =============================================================================
extension type const _$EndpointRuleSchema(int _value) {
  // String Name Constants
  static const String _$name$Path = 'path';
  static const String _$name$RateLimit = 'rateLimit';

  // Key Indices for selectKeyIndex()
  static const int _$key$Path = 0;
  static const int _$key$RateLimit = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$EndpointRuleSchema._$name$Path,
    _$EndpointRuleSchema._$name$RateLimit,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$EndpointRuleSchema _$none = _$EndpointRuleSchema(0);
  static const int _$bit$Path = 1 << 0;
  static const _$EndpointRuleSchema _$flag$Path = _$EndpointRuleSchema(
    _$bit$Path,
  );
  static const int _$bit$RateLimit = 1 << 1;
  static const _$EndpointRuleSchema _$flag$RateLimit = _$EndpointRuleSchema(
    _$bit$RateLimit,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$EndpointRuleSchema _$golden = _$EndpointRuleSchema(
    _$bit$Path | _$bit$RateLimit,
  );

  @pragma('vm:prefer-inline')
  _$EndpointRuleSchema operator |(_$EndpointRuleSchema other) =>
      _$EndpointRuleSchema(_value | other._value);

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
    if ((_value & _$bit$Path) == 0) {
      _$missing.add(_$name$Path);
    }
    if ((_value & _$bit$RateLimit) == 0) {
      _$missing.add(_$name$RateLimit);
    }
    throw CodableException(
      'Missing required fields for EndpointRule: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for EndpointRule
// =============================================================================
final class EndpointRuleCodable implements KeyedCodable<EndpointRule> {
  const EndpointRuleCodable();

  @override
  EndpointRule decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$EndpointRuleSchema._$keyOptions);

    String? _$v$Path;
    int? _$v$RateLimit;
    var _$seen = _$EndpointRuleSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EndpointRuleSchema._$keyOptions)) {
        case _$EndpointRuleSchema._$key$Path:
          if ((_$seen._value & _$EndpointRuleSchema._$bit$Path) != 0) {
            throw const CodableException('Duplicate field "path"');
          }
          _$v$Path = _$keyed.readString();
          _$seen |= _$EndpointRuleSchema._$flag$Path;
        case _$EndpointRuleSchema._$key$RateLimit:
          if ((_$seen._value & _$EndpointRuleSchema._$bit$RateLimit) != 0) {
            throw const CodableException('Duplicate field "rateLimit"');
          }
          _$v$RateLimit = _$keyed.readInt();
          _$seen |= _$EndpointRuleSchema._$flag$RateLimit;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return EndpointRule(path: _$v$Path!, rateLimit: _$v$RateLimit!);
  }

  @override
  int encodedFieldCount(EndpointRule _$instance) => 2;

  @override
  void encodeFields(EndpointRule _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$EndpointRuleSchema._$name$Path, _$instance.path);
    _$keyed.encodeInt(
      _$EndpointRuleSchema._$name$RateLimit,
      _$instance.rateLimit,
    );
  }

  @override
  void encode(EndpointRule _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ServiceManifest
// =============================================================================
extension type const _$ServiceManifestSchema(int _value) {
  // String Name Constants
  static const String _$name$Database = 'database';
  static const String _$name$Endpoints = 'endpoints';
  static const String _$name$Service = 'service';
  static const String _$name$DeployedAt = 'deployedAt';
  static const String _$name$StatusLabels = 'statusLabels';

  // Key Indices for selectKeyIndex()
  static const int _$key$Database = 0;
  static const int _$key$Endpoints = 1;
  static const int _$key$Service = 2;
  static const int _$key$DeployedAt = 3;
  static const int _$key$StatusLabels = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ServiceManifestSchema._$name$Database,
    _$ServiceManifestSchema._$name$Endpoints,
    _$ServiceManifestSchema._$name$Service,
    _$ServiceManifestSchema._$name$DeployedAt,
    _$ServiceManifestSchema._$name$StatusLabels,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ServiceManifestSchema _$none = _$ServiceManifestSchema(0);
  static const int _$bit$Database = 1 << 0;
  static const _$ServiceManifestSchema _$flag$Database =
      _$ServiceManifestSchema(_$bit$Database);
  static const int _$bit$Service = 1 << 1;
  static const _$ServiceManifestSchema _$flag$Service = _$ServiceManifestSchema(
    _$bit$Service,
  );
  static const int _$bit$DeployedAt = 1 << 2;
  static const _$ServiceManifestSchema _$flag$DeployedAt =
      _$ServiceManifestSchema(_$bit$DeployedAt);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ServiceManifestSchema _$golden = _$ServiceManifestSchema(
    _$bit$Database | _$bit$Service | _$bit$DeployedAt,
  );

  @pragma('vm:prefer-inline')
  _$ServiceManifestSchema operator |(_$ServiceManifestSchema other) =>
      _$ServiceManifestSchema(_value | other._value);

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
    if ((_value & _$bit$Database) == 0) {
      _$missing.add(_$name$Database);
    }
    if ((_value & _$bit$Service) == 0) {
      _$missing.add(_$name$Service);
    }
    if ((_value & _$bit$DeployedAt) == 0) {
      _$missing.add(_$name$DeployedAt);
    }
    throw CodableException(
      'Missing required fields for ServiceManifest: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for ServiceManifest
// =============================================================================
final class ServiceManifestCodable implements KeyedCodable<ServiceManifest> {
  const ServiceManifestCodable();

  @override
  ServiceManifest decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$ServiceManifestSchema._$keyOptions,
    );

    DatabaseConfig? _$v$Database;
    List<EndpointRule> _$v$Endpoints = const [];
    String? _$v$Service;
    DateTime? _$v$DeployedAt;
    Map<int, String> _$v$StatusLabels = const {};
    var _$seen = _$ServiceManifestSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ServiceManifestSchema._$keyOptions)) {
        case _$ServiceManifestSchema._$key$Database:
          if ((_$seen._value & _$ServiceManifestSchema._$bit$Database) != 0) {
            throw const CodableException('Duplicate field "database"');
          }
          _$v$Database = const DatabaseConfigCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$ServiceManifestSchema._$flag$Database;
        case _$ServiceManifestSchema._$key$Endpoints:
          _$v$Endpoints = const EndpointRuleCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$ServiceManifestSchema._$key$Service:
          if ((_$seen._value & _$ServiceManifestSchema._$bit$Service) != 0) {
            throw const CodableException('Duplicate field "service"');
          }
          _$v$Service = _$keyed.readString();
          _$seen |= _$ServiceManifestSchema._$flag$Service;
        case _$ServiceManifestSchema._$key$DeployedAt:
          if ((_$seen._value & _$ServiceManifestSchema._$bit$DeployedAt) != 0) {
            throw const CodableException('Duplicate field "deployedAt"');
          }
          _$v$DeployedAt = _$keyed.decodeValue(const TomlDateTimeCodec());
          _$seen |= _$ServiceManifestSchema._$flag$DeployedAt;
        case _$ServiceManifestSchema._$key$StatusLabels:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$StatusLabels = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return ServiceManifest(
      database: _$v$Database!,
      endpoints: _$v$Endpoints,
      service: _$v$Service!,
      deployedAt: _$v$DeployedAt!,
      statusLabels: _$v$StatusLabels,
    );
  }

  @override
  int encodedFieldCount(ServiceManifest _$instance) => 5;

  @override
  void encodeFields(ServiceManifest _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$ServiceManifestSchema._$name$Database,
      _$instance.database,
      const DatabaseConfigCodable(),
    );
    _$keyed.encodeList(
      _$ServiceManifestSchema._$name$Endpoints,
      _$instance.endpoints,
      const EndpointRuleCodable(),
    );
    _$keyed.encodeString(
      _$ServiceManifestSchema._$name$Service,
      _$instance.service,
    );
    _$keyed.encodeValue(
      _$ServiceManifestSchema._$name$DeployedAt,
      _$instance.deployedAt,
      const TomlDateTimeCodec(),
    );
    {
      final _$m = _$keyed
          .nestedEncoder(_$ServiceManifestSchema._$name$StatusLabels)
          .map(length: _$instance.statusLabels.length);
      for (final _$entry in _$instance.statusLabels.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
  }

  @override
  void encode(ServiceManifest _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 5));
  }
}
