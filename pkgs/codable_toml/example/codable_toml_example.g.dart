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
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$DatabaseConfigSchema._$name$Host,
    _$DatabaseConfigSchema._$name$Port,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Host = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Host;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Host) == 0) {
      _$missing.add(_$name$Host);
    }
    throw CodableException(
      'Missing required fields for DatabaseConfig: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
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
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DatabaseConfigSchema._$keyOptions)) {
        case _$DatabaseConfigSchema._$key$Host:
          if ((_$seen0 & _$DatabaseConfigSchema._$bit$Host) != 0) {
            throw const CodableException(
              'Duplicate field "host"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Host = _$keyed.readString();
          _$seen0 |= _$DatabaseConfigSchema._$bit$Host;
        case _$DatabaseConfigSchema._$key$Port:
          _$v$Port = _$keyed.readInt();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$DatabaseConfigSchema._$validate(_$seen0);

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
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$EndpointRuleSchema._$name$Path,
    _$EndpointRuleSchema._$name$RateLimit,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Path = 1 << 0;
  static const int _$bit$RateLimit = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Path | _$bit$RateLimit;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Path) == 0) {
      _$missing.add(_$name$Path);
    }
    if ((_$seen0 & _$bit$RateLimit) == 0) {
      _$missing.add(_$name$RateLimit);
    }
    throw CodableException(
      'Missing required fields for EndpointRule: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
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
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EndpointRuleSchema._$keyOptions)) {
        case _$EndpointRuleSchema._$key$Path:
          if ((_$seen0 & _$EndpointRuleSchema._$bit$Path) != 0) {
            throw const CodableException(
              'Duplicate field "path"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Path = _$keyed.readString();
          _$seen0 |= _$EndpointRuleSchema._$bit$Path;
        case _$EndpointRuleSchema._$key$RateLimit:
          if ((_$seen0 & _$EndpointRuleSchema._$bit$RateLimit) != 0) {
            throw const CodableException(
              'Duplicate field "rateLimit"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$RateLimit = _$keyed.readInt();
          _$seen0 |= _$EndpointRuleSchema._$bit$RateLimit;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$EndpointRuleSchema._$validate(_$seen0);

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
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$ServiceManifestSchema._$name$Database,
    _$ServiceManifestSchema._$name$Endpoints,
    _$ServiceManifestSchema._$name$Service,
    _$ServiceManifestSchema._$name$DeployedAt,
    _$ServiceManifestSchema._$name$StatusLabels,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Database = 1 << 0;
  static const int _$bit$Service = 1 << 1;
  static const int _$bit$DeployedAt = 1 << 2;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$Database | _$bit$Service | _$bit$DeployedAt;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Database) == 0) {
      _$missing.add(_$name$Database);
    }
    if ((_$seen0 & _$bit$Service) == 0) {
      _$missing.add(_$name$Service);
    }
    if ((_$seen0 & _$bit$DeployedAt) == 0) {
      _$missing.add(_$name$DeployedAt);
    }
    throw CodableException(
      'Missing required fields for ServiceManifest: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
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
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ServiceManifestSchema._$keyOptions)) {
        case _$ServiceManifestSchema._$key$Database:
          if ((_$seen0 & _$ServiceManifestSchema._$bit$Database) != 0) {
            throw const CodableException(
              'Duplicate field "database"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Database = const DatabaseConfigCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$ServiceManifestSchema._$bit$Database;
        case _$ServiceManifestSchema._$key$Endpoints:
          _$v$Endpoints = const EndpointRuleCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$ServiceManifestSchema._$key$Service:
          if ((_$seen0 & _$ServiceManifestSchema._$bit$Service) != 0) {
            throw const CodableException(
              'Duplicate field "service"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Service = _$keyed.readString();
          _$seen0 |= _$ServiceManifestSchema._$bit$Service;
        case _$ServiceManifestSchema._$key$DeployedAt:
          if ((_$seen0 & _$ServiceManifestSchema._$bit$DeployedAt) != 0) {
            throw const CodableException(
              'Duplicate field "deployedAt"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$DeployedAt = _$keyed.decodeValue(const TomlDateTimeCodec());
          _$seen0 |= _$ServiceManifestSchema._$bit$DeployedAt;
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
    _$ServiceManifestSchema._$validate(_$seen0);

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
