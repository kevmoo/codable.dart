// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'cross_format_test.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for RetryPolicy
// =============================================================================
extension type const _$RetryPolicySchema(int _value) {
  // String Name Constants
  static const String _$name$MaxAttempts = 'maxAttempts';
  static const String _$name$BackoffMultiplier = 'backoffMultiplier';

  // Key Indices for selectKeyIndex()
  static const int _$key$MaxAttempts = 0;
  static const int _$key$BackoffMultiplier = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$RetryPolicySchema._$name$MaxAttempts,
    _$RetryPolicySchema._$name$BackoffMultiplier,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$RetryPolicySchema _$none = _$RetryPolicySchema(0);
  static const int _$bit$MaxAttempts = 1 << 0;
  static const _$RetryPolicySchema _$flag$MaxAttempts = _$RetryPolicySchema(
    _$bit$MaxAttempts,
  );
  static const int _$bit$BackoffMultiplier = 1 << 1;
  static const _$RetryPolicySchema _$flag$BackoffMultiplier =
      _$RetryPolicySchema(_$bit$BackoffMultiplier);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$RetryPolicySchema _$golden = _$RetryPolicySchema(
    _$bit$MaxAttempts | _$bit$BackoffMultiplier,
  );

  @pragma('vm:prefer-inline')
  _$RetryPolicySchema operator |(_$RetryPolicySchema other) =>
      _$RetryPolicySchema(_value | other._value);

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
    if ((_value & _$bit$MaxAttempts) == 0) {
      _$missing.add(_$name$MaxAttempts);
    }
    if ((_value & _$bit$BackoffMultiplier) == 0) {
      _$missing.add(_$name$BackoffMultiplier);
    }
    throw CodableException(
      'Missing required fields for RetryPolicy: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for RetryPolicy
// =============================================================================
final class RetryPolicyCodable implements KeyedCodable<RetryPolicy> {
  const RetryPolicyCodable();

  @override
  RetryPolicy decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$RetryPolicySchema._$keyOptions);

    int? _$v$MaxAttempts;
    double? _$v$BackoffMultiplier;
    var _$seen = _$RetryPolicySchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$RetryPolicySchema._$keyOptions)) {
        case _$RetryPolicySchema._$key$MaxAttempts:
          if ((_$seen._value & _$RetryPolicySchema._$bit$MaxAttempts) != 0) {
            throw const CodableException('Duplicate field "maxAttempts"');
          }
          _$v$MaxAttempts = _$keyed.readInt();
          _$seen |= _$RetryPolicySchema._$flag$MaxAttempts;
        case _$RetryPolicySchema._$key$BackoffMultiplier:
          if ((_$seen._value & _$RetryPolicySchema._$bit$BackoffMultiplier) !=
              0) {
            throw const CodableException('Duplicate field "backoffMultiplier"');
          }
          _$v$BackoffMultiplier = _$keyed.readDouble();
          _$seen |= _$RetryPolicySchema._$flag$BackoffMultiplier;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return RetryPolicy(
      maxAttempts: _$v$MaxAttempts!,
      backoffMultiplier: _$v$BackoffMultiplier!,
    );
  }

  @override
  int encodedFieldCount(RetryPolicy _$instance) => 2;

  @override
  void encodeFields(RetryPolicy _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(
      _$RetryPolicySchema._$name$MaxAttempts,
      _$instance.maxAttempts,
    );
    _$keyed.encodeDouble(
      _$RetryPolicySchema._$name$BackoffMultiplier,
      _$instance.backoffMultiplier,
    );
  }

  @override
  void encode(RetryPolicy _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for SubtableSpec
// =============================================================================
extension type const _$SubtableSpecSchema(int _value) {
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
    _$SubtableSpecSchema._$name$Host,
    _$SubtableSpecSchema._$name$Port,
    _$SubtableSpecSchema._$name$Tls,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$SubtableSpecSchema _$none = _$SubtableSpecSchema(0);
  static const int _$bit$Host = 1 << 0;
  static const _$SubtableSpecSchema _$flag$Host = _$SubtableSpecSchema(
    _$bit$Host,
  );
  static const int _$bit$Port = 1 << 1;
  static const _$SubtableSpecSchema _$flag$Port = _$SubtableSpecSchema(
    _$bit$Port,
  );
  static const int _$bit$Tls = 1 << 2;
  static const _$SubtableSpecSchema _$flag$Tls = _$SubtableSpecSchema(
    _$bit$Tls,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$SubtableSpecSchema _$golden = _$SubtableSpecSchema(
    _$bit$Host | _$bit$Port | _$bit$Tls,
  );

  @pragma('vm:prefer-inline')
  _$SubtableSpecSchema operator |(_$SubtableSpecSchema other) =>
      _$SubtableSpecSchema(_value | other._value);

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
    if ((_value & _$bit$Tls) == 0) {
      _$missing.add(_$name$Tls);
    }
    throw CodableException(
      'Missing required fields for SubtableSpec: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for SubtableSpec
// =============================================================================
final class SubtableSpecCodable implements KeyedCodable<SubtableSpec> {
  const SubtableSpecCodable();

  @override
  SubtableSpec decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$SubtableSpecSchema._$keyOptions);

    String? _$v$Host;
    int? _$v$Port;
    bool? _$v$Tls;
    var _$seen = _$SubtableSpecSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SubtableSpecSchema._$keyOptions)) {
        case _$SubtableSpecSchema._$key$Host:
          if ((_$seen._value & _$SubtableSpecSchema._$bit$Host) != 0) {
            throw const CodableException('Duplicate field "host"');
          }
          _$v$Host = _$keyed.readString();
          _$seen |= _$SubtableSpecSchema._$flag$Host;
        case _$SubtableSpecSchema._$key$Port:
          if ((_$seen._value & _$SubtableSpecSchema._$bit$Port) != 0) {
            throw const CodableException('Duplicate field "port"');
          }
          _$v$Port = _$keyed.readInt();
          _$seen |= _$SubtableSpecSchema._$flag$Port;
        case _$SubtableSpecSchema._$key$Tls:
          if ((_$seen._value & _$SubtableSpecSchema._$bit$Tls) != 0) {
            throw const CodableException('Duplicate field "tls"');
          }
          _$v$Tls = _$keyed.readBool();
          _$seen |= _$SubtableSpecSchema._$flag$Tls;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return SubtableSpec(host: _$v$Host!, port: _$v$Port!, tls: _$v$Tls!);
  }

  @override
  int encodedFieldCount(SubtableSpec _$instance) => 3;

  @override
  void encodeFields(SubtableSpec _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$SubtableSpecSchema._$name$Host, _$instance.host);
    _$keyed.encodeInt(_$SubtableSpecSchema._$name$Port, _$instance.port);
    _$keyed.encodeBool(_$SubtableSpecSchema._$name$Tls, _$instance.tls);
  }

  @override
  void encode(SubtableSpec _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EndpointItem
// =============================================================================
extension type const _$EndpointItemSchema(int _value) {
  // String Name Constants
  static const String _$name$Retry = 'retry';
  static const String _$name$Path = 'path';
  static const String _$name$RateLimit = 'rateLimit';

  // Key Indices for selectKeyIndex()
  static const int _$key$Retry = 0;
  static const int _$key$Path = 1;
  static const int _$key$RateLimit = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$EndpointItemSchema._$name$Retry,
    _$EndpointItemSchema._$name$Path,
    _$EndpointItemSchema._$name$RateLimit,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$EndpointItemSchema _$none = _$EndpointItemSchema(0);
  static const int _$bit$Retry = 1 << 0;
  static const _$EndpointItemSchema _$flag$Retry = _$EndpointItemSchema(
    _$bit$Retry,
  );
  static const int _$bit$Path = 1 << 1;
  static const _$EndpointItemSchema _$flag$Path = _$EndpointItemSchema(
    _$bit$Path,
  );
  static const int _$bit$RateLimit = 1 << 2;
  static const _$EndpointItemSchema _$flag$RateLimit = _$EndpointItemSchema(
    _$bit$RateLimit,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$EndpointItemSchema _$golden = _$EndpointItemSchema(
    _$bit$Retry | _$bit$Path | _$bit$RateLimit,
  );

  @pragma('vm:prefer-inline')
  _$EndpointItemSchema operator |(_$EndpointItemSchema other) =>
      _$EndpointItemSchema(_value | other._value);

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
    if ((_value & _$bit$Retry) == 0) {
      _$missing.add(_$name$Retry);
    }
    if ((_value & _$bit$Path) == 0) {
      _$missing.add(_$name$Path);
    }
    if ((_value & _$bit$RateLimit) == 0) {
      _$missing.add(_$name$RateLimit);
    }
    throw CodableException(
      'Missing required fields for EndpointItem: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for EndpointItem
// =============================================================================
final class EndpointItemCodable implements KeyedCodable<EndpointItem> {
  const EndpointItemCodable();

  @override
  EndpointItem decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$EndpointItemSchema._$keyOptions);

    RetryPolicy? _$v$Retry;
    String? _$v$Path;
    int? _$v$RateLimit;
    var _$seen = _$EndpointItemSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EndpointItemSchema._$keyOptions)) {
        case _$EndpointItemSchema._$key$Retry:
          if ((_$seen._value & _$EndpointItemSchema._$bit$Retry) != 0) {
            throw const CodableException('Duplicate field "retry"');
          }
          _$v$Retry = const RetryPolicyCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$EndpointItemSchema._$flag$Retry;
        case _$EndpointItemSchema._$key$Path:
          if ((_$seen._value & _$EndpointItemSchema._$bit$Path) != 0) {
            throw const CodableException('Duplicate field "path"');
          }
          _$v$Path = _$keyed.readString();
          _$seen |= _$EndpointItemSchema._$flag$Path;
        case _$EndpointItemSchema._$key$RateLimit:
          if ((_$seen._value & _$EndpointItemSchema._$bit$RateLimit) != 0) {
            throw const CodableException('Duplicate field "rateLimit"');
          }
          _$v$RateLimit = _$keyed.readInt();
          _$seen |= _$EndpointItemSchema._$flag$RateLimit;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return EndpointItem(
      retry: _$v$Retry!,
      path: _$v$Path!,
      rateLimit: _$v$RateLimit!,
    );
  }

  @override
  int encodedFieldCount(EndpointItem _$instance) => 3;

  @override
  void encodeFields(EndpointItem _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$EndpointItemSchema._$name$Retry,
      _$instance.retry,
      const RetryPolicyCodable(),
    );
    _$keyed.encodeString(_$EndpointItemSchema._$name$Path, _$instance.path);
    _$keyed.encodeInt(
      _$EndpointItemSchema._$name$RateLimit,
      _$instance.rateLimit,
    );
  }

  @override
  void encode(EndpointItem _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for InterleavedServiceConfig
// =============================================================================
extension type const _$InterleavedServiceConfigSchema(int _value) {
  // String Name Constants
  static const String _$name$Subtable = 'subtable';
  static const String _$name$Items = 'items';
  static const String _$name$Version = 'version';
  static const String _$name$ServiceName = 'serviceName';
  static const String _$name$Enabled = 'enabled';

  // Key Indices for selectKeyIndex()
  static const int _$key$Subtable = 0;
  static const int _$key$Items = 1;
  static const int _$key$Version = 2;
  static const int _$key$ServiceName = 3;
  static const int _$key$Enabled = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$InterleavedServiceConfigSchema._$name$Subtable,
    _$InterleavedServiceConfigSchema._$name$Items,
    _$InterleavedServiceConfigSchema._$name$Version,
    _$InterleavedServiceConfigSchema._$name$ServiceName,
    _$InterleavedServiceConfigSchema._$name$Enabled,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$InterleavedServiceConfigSchema _$none =
      _$InterleavedServiceConfigSchema(0);
  static const int _$bit$Subtable = 1 << 0;
  static const _$InterleavedServiceConfigSchema _$flag$Subtable =
      _$InterleavedServiceConfigSchema(_$bit$Subtable);
  static const int _$bit$Items = 1 << 1;
  static const _$InterleavedServiceConfigSchema _$flag$Items =
      _$InterleavedServiceConfigSchema(_$bit$Items);
  static const int _$bit$Version = 1 << 2;
  static const _$InterleavedServiceConfigSchema _$flag$Version =
      _$InterleavedServiceConfigSchema(_$bit$Version);
  static const int _$bit$ServiceName = 1 << 3;
  static const _$InterleavedServiceConfigSchema _$flag$ServiceName =
      _$InterleavedServiceConfigSchema(_$bit$ServiceName);
  static const int _$bit$Enabled = 1 << 4;
  static const _$InterleavedServiceConfigSchema _$flag$Enabled =
      _$InterleavedServiceConfigSchema(_$bit$Enabled);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$InterleavedServiceConfigSchema _$golden =
      _$InterleavedServiceConfigSchema(
        _$bit$Subtable |
            _$bit$Items |
            _$bit$Version |
            _$bit$ServiceName |
            _$bit$Enabled,
      );

  @pragma('vm:prefer-inline')
  _$InterleavedServiceConfigSchema operator |(
    _$InterleavedServiceConfigSchema other,
  ) => _$InterleavedServiceConfigSchema(_value | other._value);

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
    if ((_value & _$bit$Subtable) == 0) {
      _$missing.add(_$name$Subtable);
    }
    if ((_value & _$bit$Items) == 0) {
      _$missing.add(_$name$Items);
    }
    if ((_value & _$bit$Version) == 0) {
      _$missing.add(_$name$Version);
    }
    if ((_value & _$bit$ServiceName) == 0) {
      _$missing.add(_$name$ServiceName);
    }
    if ((_value & _$bit$Enabled) == 0) {
      _$missing.add(_$name$Enabled);
    }
    throw CodableException(
      'Missing required fields for InterleavedServiceConfig: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for InterleavedServiceConfig
// =============================================================================
final class InterleavedServiceConfigCodable
    implements KeyedCodable<InterleavedServiceConfig> {
  const InterleavedServiceConfigCodable();

  @override
  InterleavedServiceConfig decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$InterleavedServiceConfigSchema._$keyOptions,
    );

    SubtableSpec? _$v$Subtable;
    List<EndpointItem>? _$v$Items;
    int? _$v$Version;
    String? _$v$ServiceName;
    bool? _$v$Enabled;
    var _$seen = _$InterleavedServiceConfigSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$InterleavedServiceConfigSchema._$keyOptions,
      )) {
        case _$InterleavedServiceConfigSchema._$key$Subtable:
          if ((_$seen._value &
                  _$InterleavedServiceConfigSchema._$bit$Subtable) !=
              0) {
            throw const CodableException('Duplicate field "subtable"');
          }
          _$v$Subtable = const SubtableSpecCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$InterleavedServiceConfigSchema._$flag$Subtable;
        case _$InterleavedServiceConfigSchema._$key$Items:
          if ((_$seen._value & _$InterleavedServiceConfigSchema._$bit$Items) !=
              0) {
            throw const CodableException('Duplicate field "items"');
          }
          _$v$Items = const EndpointItemCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$InterleavedServiceConfigSchema._$flag$Items;
        case _$InterleavedServiceConfigSchema._$key$Version:
          if ((_$seen._value &
                  _$InterleavedServiceConfigSchema._$bit$Version) !=
              0) {
            throw const CodableException('Duplicate field "version"');
          }
          _$v$Version = _$keyed.readInt();
          _$seen |= _$InterleavedServiceConfigSchema._$flag$Version;
        case _$InterleavedServiceConfigSchema._$key$ServiceName:
          if ((_$seen._value &
                  _$InterleavedServiceConfigSchema._$bit$ServiceName) !=
              0) {
            throw const CodableException('Duplicate field "serviceName"');
          }
          _$v$ServiceName = _$keyed.readString();
          _$seen |= _$InterleavedServiceConfigSchema._$flag$ServiceName;
        case _$InterleavedServiceConfigSchema._$key$Enabled:
          if ((_$seen._value &
                  _$InterleavedServiceConfigSchema._$bit$Enabled) !=
              0) {
            throw const CodableException('Duplicate field "enabled"');
          }
          _$v$Enabled = _$keyed.readBool();
          _$seen |= _$InterleavedServiceConfigSchema._$flag$Enabled;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return InterleavedServiceConfig(
      subtable: _$v$Subtable!,
      items: _$v$Items!,
      version: _$v$Version!,
      serviceName: _$v$ServiceName!,
      enabled: _$v$Enabled!,
    );
  }

  @override
  int encodedFieldCount(InterleavedServiceConfig _$instance) => 5;

  @override
  void encodeFields(InterleavedServiceConfig _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$InterleavedServiceConfigSchema._$name$Subtable,
      _$instance.subtable,
      const SubtableSpecCodable(),
    );
    _$keyed.encodeList(
      _$InterleavedServiceConfigSchema._$name$Items,
      _$instance.items,
      const EndpointItemCodable(),
    );
    _$keyed.encodeInt(
      _$InterleavedServiceConfigSchema._$name$Version,
      _$instance.version,
    );
    _$keyed.encodeString(
      _$InterleavedServiceConfigSchema._$name$ServiceName,
      _$instance.serviceName,
    );
    _$keyed.encodeBool(
      _$InterleavedServiceConfigSchema._$name$Enabled,
      _$instance.enabled,
    );
  }

  @override
  void encode(InterleavedServiceConfig _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 5));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EmptyMarker
// =============================================================================
extension type const _$EmptyMarkerSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const []);
}

// =============================================================================
// 2. Companion Codable for EmptyMarker
// =============================================================================
final class EmptyMarkerCodable implements KeyedCodable<EmptyMarker> {
  const EmptyMarkerCodable();

  @override
  EmptyMarker decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$EmptyMarkerSchema._$keyOptions);

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EmptyMarkerSchema._$keyOptions)) {
        default:
          _$keyed.skipValue();
      }
    }

    return const EmptyMarker();
  }

  @override
  int encodedFieldCount(EmptyMarker _$instance) => 0;

  @override
  void encodeFields(EmptyMarker _$instance, KeyedEncoder _$keyed) {}

  @override
  void encode(EmptyMarker _$instance, Encoder _$encoder) {
    _$encoder.keyed(length: 0);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for LevelC
// =============================================================================
extension type const _$LevelCSchema(int _value) {
  // String Name Constants
  static const String _$name$Region = 'region';
  static const String _$name$Replicas = 'replicas';

  // Key Indices for selectKeyIndex()
  static const int _$key$Region = 0;
  static const int _$key$Replicas = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$LevelCSchema._$name$Region,
    _$LevelCSchema._$name$Replicas,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$LevelCSchema _$none = _$LevelCSchema(0);
  static const int _$bit$Region = 1 << 0;
  static const _$LevelCSchema _$flag$Region = _$LevelCSchema(_$bit$Region);
  static const int _$bit$Replicas = 1 << 1;
  static const _$LevelCSchema _$flag$Replicas = _$LevelCSchema(_$bit$Replicas);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$LevelCSchema _$golden = _$LevelCSchema(
    _$bit$Region | _$bit$Replicas,
  );

  @pragma('vm:prefer-inline')
  _$LevelCSchema operator |(_$LevelCSchema other) =>
      _$LevelCSchema(_value | other._value);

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
    if ((_value & _$bit$Region) == 0) {
      _$missing.add(_$name$Region);
    }
    if ((_value & _$bit$Replicas) == 0) {
      _$missing.add(_$name$Replicas);
    }
    throw CodableException(
      'Missing required fields for LevelC: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for LevelC
// =============================================================================
final class LevelCCodable implements KeyedCodable<LevelC> {
  const LevelCCodable();

  @override
  LevelC decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$LevelCSchema._$keyOptions);

    String? _$v$Region;
    int? _$v$Replicas;
    var _$seen = _$LevelCSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$LevelCSchema._$keyOptions)) {
        case _$LevelCSchema._$key$Region:
          if ((_$seen._value & _$LevelCSchema._$bit$Region) != 0) {
            throw const CodableException('Duplicate field "region"');
          }
          _$v$Region = _$keyed.readString();
          _$seen |= _$LevelCSchema._$flag$Region;
        case _$LevelCSchema._$key$Replicas:
          if ((_$seen._value & _$LevelCSchema._$bit$Replicas) != 0) {
            throw const CodableException('Duplicate field "replicas"');
          }
          _$v$Replicas = _$keyed.readInt();
          _$seen |= _$LevelCSchema._$flag$Replicas;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return LevelC(region: _$v$Region!, replicas: _$v$Replicas!);
  }

  @override
  int encodedFieldCount(LevelC _$instance) => 2;

  @override
  void encodeFields(LevelC _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$LevelCSchema._$name$Region, _$instance.region);
    _$keyed.encodeInt(_$LevelCSchema._$name$Replicas, _$instance.replicas);
  }

  @override
  void encode(LevelC _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for LevelB
// =============================================================================
extension type const _$LevelBSchema(int _value) {
  // String Name Constants
  static const String _$name$C = 'c';

  // Key Indices for selectKeyIndex()
  static const int _$key$C = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$LevelBSchema._$name$C,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$LevelBSchema _$none = _$LevelBSchema(0);
  static const int _$bit$C = 1 << 0;
  static const _$LevelBSchema _$flag$C = _$LevelBSchema(_$bit$C);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$LevelBSchema _$golden = _$LevelBSchema(_$bit$C);

  @pragma('vm:prefer-inline')
  _$LevelBSchema operator |(_$LevelBSchema other) =>
      _$LevelBSchema(_value | other._value);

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
    if ((_value & _$bit$C) == 0) {
      _$missing.add(_$name$C);
    }
    throw CodableException(
      'Missing required fields for LevelB: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for LevelB
// =============================================================================
final class LevelBCodable implements KeyedCodable<LevelB> {
  const LevelBCodable();

  @override
  LevelB decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$LevelBSchema._$keyOptions);

    LevelC? _$v$C;
    var _$seen = _$LevelBSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$LevelBSchema._$keyOptions)) {
        case _$LevelBSchema._$key$C:
          if ((_$seen._value & _$LevelBSchema._$bit$C) != 0) {
            throw const CodableException('Duplicate field "c"');
          }
          _$v$C = const LevelCCodable().decode(_$keyed.nestedDecoder());
          _$seen |= _$LevelBSchema._$flag$C;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return LevelB(c: _$v$C!);
  }

  @override
  int encodedFieldCount(LevelB _$instance) => 1;

  @override
  void encodeFields(LevelB _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$LevelBSchema._$name$C,
      _$instance.c,
      const LevelCCodable(),
    );
  }

  @override
  void encode(LevelB _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for LevelA
// =============================================================================
extension type const _$LevelASchema(int _value) {
  // String Name Constants
  static const String _$name$B = 'b';

  // Key Indices for selectKeyIndex()
  static const int _$key$B = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$LevelASchema._$name$B,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$LevelASchema _$none = _$LevelASchema(0);
  static const int _$bit$B = 1 << 0;
  static const _$LevelASchema _$flag$B = _$LevelASchema(_$bit$B);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$LevelASchema _$golden = _$LevelASchema(_$bit$B);

  @pragma('vm:prefer-inline')
  _$LevelASchema operator |(_$LevelASchema other) =>
      _$LevelASchema(_value | other._value);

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
    if ((_value & _$bit$B) == 0) {
      _$missing.add(_$name$B);
    }
    throw CodableException(
      'Missing required fields for LevelA: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for LevelA
// =============================================================================
final class LevelACodable implements KeyedCodable<LevelA> {
  const LevelACodable();

  @override
  LevelA decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$LevelASchema._$keyOptions);

    LevelB? _$v$B;
    var _$seen = _$LevelASchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$LevelASchema._$keyOptions)) {
        case _$LevelASchema._$key$B:
          if ((_$seen._value & _$LevelASchema._$bit$B) != 0) {
            throw const CodableException('Duplicate field "b"');
          }
          _$v$B = const LevelBCodable().decode(_$keyed.nestedDecoder());
          _$seen |= _$LevelASchema._$flag$B;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return LevelA(b: _$v$B!);
  }

  @override
  int encodedFieldCount(LevelA _$instance) => 1;

  @override
  void encodeFields(LevelA _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$LevelASchema._$name$B,
      _$instance.b,
      const LevelBCodable(),
    );
  }

  @override
  void encode(LevelA _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for GridCell
// =============================================================================
extension type const _$GridCellSchema(int _value) {
  // String Name Constants
  static const String _$name$X = 'x';
  static const String _$name$Y = 'y';
  static const String _$name$Tag = 'tag';

  // Key Indices for selectKeyIndex()
  static const int _$key$X = 0;
  static const int _$key$Y = 1;
  static const int _$key$Tag = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$GridCellSchema._$name$X,
    _$GridCellSchema._$name$Y,
    _$GridCellSchema._$name$Tag,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$GridCellSchema _$none = _$GridCellSchema(0);
  static const int _$bit$X = 1 << 0;
  static const _$GridCellSchema _$flag$X = _$GridCellSchema(_$bit$X);
  static const int _$bit$Y = 1 << 1;
  static const _$GridCellSchema _$flag$Y = _$GridCellSchema(_$bit$Y);
  static const int _$bit$Tag = 1 << 2;
  static const _$GridCellSchema _$flag$Tag = _$GridCellSchema(_$bit$Tag);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$GridCellSchema _$golden = _$GridCellSchema(
    _$bit$X | _$bit$Y | _$bit$Tag,
  );

  @pragma('vm:prefer-inline')
  _$GridCellSchema operator |(_$GridCellSchema other) =>
      _$GridCellSchema(_value | other._value);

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
    if ((_value & _$bit$X) == 0) {
      _$missing.add(_$name$X);
    }
    if ((_value & _$bit$Y) == 0) {
      _$missing.add(_$name$Y);
    }
    if ((_value & _$bit$Tag) == 0) {
      _$missing.add(_$name$Tag);
    }
    throw CodableException(
      'Missing required fields for GridCell: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for GridCell
// =============================================================================
final class GridCellCodable implements KeyedCodable<GridCell> {
  const GridCellCodable();

  @override
  GridCell decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$GridCellSchema._$keyOptions);

    int? _$v$X;
    int? _$v$Y;
    String? _$v$Tag;
    var _$seen = _$GridCellSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$GridCellSchema._$keyOptions)) {
        case _$GridCellSchema._$key$X:
          if ((_$seen._value & _$GridCellSchema._$bit$X) != 0) {
            throw const CodableException('Duplicate field "x"');
          }
          _$v$X = _$keyed.readInt();
          _$seen |= _$GridCellSchema._$flag$X;
        case _$GridCellSchema._$key$Y:
          if ((_$seen._value & _$GridCellSchema._$bit$Y) != 0) {
            throw const CodableException('Duplicate field "y"');
          }
          _$v$Y = _$keyed.readInt();
          _$seen |= _$GridCellSchema._$flag$Y;
        case _$GridCellSchema._$key$Tag:
          if ((_$seen._value & _$GridCellSchema._$bit$Tag) != 0) {
            throw const CodableException('Duplicate field "tag"');
          }
          _$v$Tag = _$keyed.readString();
          _$seen |= _$GridCellSchema._$flag$Tag;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return GridCell(x: _$v$X!, y: _$v$Y!, tag: _$v$Tag!);
  }

  @override
  int encodedFieldCount(GridCell _$instance) => 3;

  @override
  void encodeFields(GridCell _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$GridCellSchema._$name$X, _$instance.x);
    _$keyed.encodeInt(_$GridCellSchema._$name$Y, _$instance.y);
    _$keyed.encodeString(_$GridCellSchema._$name$Tag, _$instance.tag);
  }

  @override
  void encode(GridCell _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for StructuralHierarchyModel
// =============================================================================
extension type const _$StructuralHierarchyModelSchema(int _value) {
  // String Name Constants
  static const String _$name$A = 'a';
  static const String _$name$Empty = 'empty';
  static const String _$name$EmptyItems = 'emptyItems';
  static const String _$name$ActiveItems = 'activeItems';
  static const String _$name$Matrix = 'matrix';
  static const String _$name$EmptyMatrix = 'emptyMatrix';
  static const String _$name$Title = 'title';

  // Key Indices for selectKeyIndex()
  static const int _$key$A = 0;
  static const int _$key$Empty = 1;
  static const int _$key$EmptyItems = 2;
  static const int _$key$ActiveItems = 3;
  static const int _$key$Matrix = 4;
  static const int _$key$EmptyMatrix = 5;
  static const int _$key$Title = 6;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$StructuralHierarchyModelSchema._$name$A,
    _$StructuralHierarchyModelSchema._$name$Empty,
    _$StructuralHierarchyModelSchema._$name$EmptyItems,
    _$StructuralHierarchyModelSchema._$name$ActiveItems,
    _$StructuralHierarchyModelSchema._$name$Matrix,
    _$StructuralHierarchyModelSchema._$name$EmptyMatrix,
    _$StructuralHierarchyModelSchema._$name$Title,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$StructuralHierarchyModelSchema _$none =
      _$StructuralHierarchyModelSchema(0);
  static const int _$bit$A = 1 << 0;
  static const _$StructuralHierarchyModelSchema _$flag$A =
      _$StructuralHierarchyModelSchema(_$bit$A);
  static const int _$bit$Empty = 1 << 1;
  static const _$StructuralHierarchyModelSchema _$flag$Empty =
      _$StructuralHierarchyModelSchema(_$bit$Empty);
  static const int _$bit$EmptyItems = 1 << 2;
  static const _$StructuralHierarchyModelSchema _$flag$EmptyItems =
      _$StructuralHierarchyModelSchema(_$bit$EmptyItems);
  static const int _$bit$ActiveItems = 1 << 3;
  static const _$StructuralHierarchyModelSchema _$flag$ActiveItems =
      _$StructuralHierarchyModelSchema(_$bit$ActiveItems);
  static const int _$bit$Matrix = 1 << 4;
  static const _$StructuralHierarchyModelSchema _$flag$Matrix =
      _$StructuralHierarchyModelSchema(_$bit$Matrix);
  static const int _$bit$EmptyMatrix = 1 << 5;
  static const _$StructuralHierarchyModelSchema _$flag$EmptyMatrix =
      _$StructuralHierarchyModelSchema(_$bit$EmptyMatrix);
  static const int _$bit$Title = 1 << 6;
  static const _$StructuralHierarchyModelSchema _$flag$Title =
      _$StructuralHierarchyModelSchema(_$bit$Title);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$StructuralHierarchyModelSchema _$golden =
      _$StructuralHierarchyModelSchema(
        _$bit$A |
            _$bit$Empty |
            _$bit$EmptyItems |
            _$bit$ActiveItems |
            _$bit$Matrix |
            _$bit$EmptyMatrix |
            _$bit$Title,
      );

  @pragma('vm:prefer-inline')
  _$StructuralHierarchyModelSchema operator |(
    _$StructuralHierarchyModelSchema other,
  ) => _$StructuralHierarchyModelSchema(_value | other._value);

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
    if ((_value & _$bit$A) == 0) {
      _$missing.add(_$name$A);
    }
    if ((_value & _$bit$Empty) == 0) {
      _$missing.add(_$name$Empty);
    }
    if ((_value & _$bit$EmptyItems) == 0) {
      _$missing.add(_$name$EmptyItems);
    }
    if ((_value & _$bit$ActiveItems) == 0) {
      _$missing.add(_$name$ActiveItems);
    }
    if ((_value & _$bit$Matrix) == 0) {
      _$missing.add(_$name$Matrix);
    }
    if ((_value & _$bit$EmptyMatrix) == 0) {
      _$missing.add(_$name$EmptyMatrix);
    }
    if ((_value & _$bit$Title) == 0) {
      _$missing.add(_$name$Title);
    }
    throw CodableException(
      'Missing required fields for StructuralHierarchyModel: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for StructuralHierarchyModel
// =============================================================================
final class StructuralHierarchyModelCodable
    implements KeyedCodable<StructuralHierarchyModel> {
  const StructuralHierarchyModelCodable();

  @override
  StructuralHierarchyModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$StructuralHierarchyModelSchema._$keyOptions,
    );

    LevelA? _$v$A;
    AllOptionalPatch? _$v$Empty;
    List<GridCell>? _$v$EmptyItems;
    List<GridCell>? _$v$ActiveItems;
    List<List<GridCell>>? _$v$Matrix;
    List<List<AllOptionalPatch>>? _$v$EmptyMatrix;
    String? _$v$Title;
    var _$seen = _$StructuralHierarchyModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$StructuralHierarchyModelSchema._$keyOptions,
      )) {
        case _$StructuralHierarchyModelSchema._$key$A:
          if ((_$seen._value & _$StructuralHierarchyModelSchema._$bit$A) != 0) {
            throw const CodableException('Duplicate field "a"');
          }
          _$v$A = const LevelACodable().decode(_$keyed.nestedDecoder());
          _$seen |= _$StructuralHierarchyModelSchema._$flag$A;
        case _$StructuralHierarchyModelSchema._$key$Empty:
          if ((_$seen._value & _$StructuralHierarchyModelSchema._$bit$Empty) !=
              0) {
            throw const CodableException('Duplicate field "empty"');
          }
          _$v$Empty = const AllOptionalPatchCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$StructuralHierarchyModelSchema._$flag$Empty;
        case _$StructuralHierarchyModelSchema._$key$EmptyItems:
          if ((_$seen._value &
                  _$StructuralHierarchyModelSchema._$bit$EmptyItems) !=
              0) {
            throw const CodableException('Duplicate field "emptyItems"');
          }
          _$v$EmptyItems = const GridCellCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$StructuralHierarchyModelSchema._$flag$EmptyItems;
        case _$StructuralHierarchyModelSchema._$key$ActiveItems:
          if ((_$seen._value &
                  _$StructuralHierarchyModelSchema._$bit$ActiveItems) !=
              0) {
            throw const CodableException('Duplicate field "activeItems"');
          }
          _$v$ActiveItems = const GridCellCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$StructuralHierarchyModelSchema._$flag$ActiveItems;
        case _$StructuralHierarchyModelSchema._$key$Matrix:
          if ((_$seen._value & _$StructuralHierarchyModelSchema._$bit$Matrix) !=
              0) {
            throw const CodableException('Duplicate field "matrix"');
          }
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<GridCell>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeList(const GridCellCodable()));
            }
            _$v$Matrix = _$l;
          }
          _$seen |= _$StructuralHierarchyModelSchema._$flag$Matrix;
        case _$StructuralHierarchyModelSchema._$key$EmptyMatrix:
          if ((_$seen._value &
                  _$StructuralHierarchyModelSchema._$bit$EmptyMatrix) !=
              0) {
            throw const CodableException('Duplicate field "emptyMatrix"');
          }
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<AllOptionalPatch>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeList(const AllOptionalPatchCodable()));
            }
            _$v$EmptyMatrix = _$l;
          }
          _$seen |= _$StructuralHierarchyModelSchema._$flag$EmptyMatrix;
        case _$StructuralHierarchyModelSchema._$key$Title:
          if ((_$seen._value & _$StructuralHierarchyModelSchema._$bit$Title) !=
              0) {
            throw const CodableException('Duplicate field "title"');
          }
          _$v$Title = _$keyed.readString();
          _$seen |= _$StructuralHierarchyModelSchema._$flag$Title;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return StructuralHierarchyModel(
      a: _$v$A!,
      empty: _$v$Empty!,
      emptyItems: _$v$EmptyItems!,
      activeItems: _$v$ActiveItems!,
      matrix: _$v$Matrix!,
      emptyMatrix: _$v$EmptyMatrix!,
      title: _$v$Title!,
    );
  }

  @override
  int encodedFieldCount(StructuralHierarchyModel _$instance) => 7;

  @override
  void encodeFields(StructuralHierarchyModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$StructuralHierarchyModelSchema._$name$A,
      _$instance.a,
      const LevelACodable(),
    );
    _$keyed.encodeValue(
      _$StructuralHierarchyModelSchema._$name$Empty,
      _$instance.empty,
      const AllOptionalPatchCodable(),
    );
    _$keyed.encodeList(
      _$StructuralHierarchyModelSchema._$name$EmptyItems,
      _$instance.emptyItems,
      const GridCellCodable(),
    );
    _$keyed.encodeList(
      _$StructuralHierarchyModelSchema._$name$ActiveItems,
      _$instance.activeItems,
      const GridCellCodable(),
    );
    _$keyed.encodeList(
      _$StructuralHierarchyModelSchema._$name$Matrix,
      _$instance.matrix,
      Encodable.fromFunction((List<GridCell> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            const GridCellCodable().encode(_$elem, _$u.nestedEncoder());
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$StructuralHierarchyModelSchema._$name$EmptyMatrix,
      _$instance.emptyMatrix,
      Encodable.fromFunction((List<AllOptionalPatch> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            const AllOptionalPatchCodable().encode(_$elem, _$u.nestedEncoder());
          }
        }
      }),
    );
    _$keyed.encodeString(
      _$StructuralHierarchyModelSchema._$name$Title,
      _$instance.title,
    );
  }

  @override
  void encode(StructuralHierarchyModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 7));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for AllOptionalPatch
// =============================================================================
extension type const _$AllOptionalPatchSchema(int _value) {
  // String Name Constants
  static const String _$name$Alpha = 'alpha';
  static const String _$name$Beta = 'beta';
  static const String _$name$Gamma = 'gamma';

  // Key Indices for selectKeyIndex()
  static const int _$key$Alpha = 0;
  static const int _$key$Beta = 1;
  static const int _$key$Gamma = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$AllOptionalPatchSchema._$name$Alpha,
    _$AllOptionalPatchSchema._$name$Beta,
    _$AllOptionalPatchSchema._$name$Gamma,
  ]);
}

// =============================================================================
// 2. Companion Codable for AllOptionalPatch
// =============================================================================
final class AllOptionalPatchCodable implements KeyedCodable<AllOptionalPatch> {
  const AllOptionalPatchCodable();

  @override
  AllOptionalPatch decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$AllOptionalPatchSchema._$keyOptions,
    );

    int? _$v$Alpha;
    String? _$v$Beta;
    bool? _$v$Gamma;
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$AllOptionalPatchSchema._$keyOptions)) {
        case _$AllOptionalPatchSchema._$key$Alpha:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Alpha = null;
          } else {
            _$v$Alpha = _$keyed.readInt();
          }
        case _$AllOptionalPatchSchema._$key$Beta:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Beta = null;
          } else {
            _$v$Beta = _$keyed.readString();
          }
        case _$AllOptionalPatchSchema._$key$Gamma:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Gamma = null;
          } else {
            _$v$Gamma = _$keyed.readBool();
          }
        default:
          _$keyed.skipValue();
      }
    }

    return AllOptionalPatch(alpha: _$v$Alpha, beta: _$v$Beta, gamma: _$v$Gamma);
  }

  @override
  int encodedFieldCount(AllOptionalPatch _$instance) {
    var _$count = 0;
    if (_$instance.alpha != null) _$count++;
    if (_$instance.beta != null) _$count++;
    if (_$instance.gamma != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(AllOptionalPatch _$instance, KeyedEncoder _$keyed) {
    final _$v$Alpha = _$instance.alpha;
    if (_$v$Alpha != null) {
      _$keyed.encodeInt(_$AllOptionalPatchSchema._$name$Alpha, _$v$Alpha);
    }
    final _$v$Beta = _$instance.beta;
    if (_$v$Beta != null) {
      _$keyed.encodeString(_$AllOptionalPatchSchema._$name$Beta, _$v$Beta);
    }
    final _$v$Gamma = _$instance.gamma;
    if (_$v$Gamma != null) {
      _$keyed.encodeBool(_$AllOptionalPatchSchema._$name$Gamma, _$v$Gamma);
    }
  }

  @override
  void encode(AllOptionalPatch _$instance, Encoder _$encoder) {
    var _$count = 0;
    final _$v$Alpha = _$instance.alpha;
    if (_$v$Alpha != null) _$count++;
    final _$v$Beta = _$instance.beta;
    if (_$v$Beta != null) _$count++;
    final _$v$Gamma = _$instance.gamma;
    if (_$v$Gamma != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Alpha != null) {
      _$keyed.encodeInt(_$AllOptionalPatchSchema._$name$Alpha, _$v$Alpha);
    }
    if (_$v$Beta != null) {
      _$keyed.encodeString(_$AllOptionalPatchSchema._$name$Beta, _$v$Beta);
    }
    if (_$v$Gamma != null) {
      _$keyed.encodeBool(_$AllOptionalPatchSchema._$name$Gamma, _$v$Gamma);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NullableShowcase
// =============================================================================
extension type const _$NullableShowcaseSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$OptInt = 'optInt';
  static const String _$name$OptDouble = 'optDouble';
  static const String _$name$OptString = 'optString';
  static const String _$name$OptBool = 'optBool';
  static const String _$name$OptStruct = 'optStruct';
  static const String _$name$OptEmpty = 'optEmpty';
  static const String _$name$OptBytes = 'optBytes';
  static const String _$name$OptStringList = 'optStringList';
  static const String _$name$OptStructList = 'optStructList';
  static const String _$name$OptIntSet = 'optIntSet';
  static const String _$name$OptStringMap = 'optStringMap';
  static const String _$name$OptIntMap = 'optIntMap';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$OptInt = 1;
  static const int _$key$OptDouble = 2;
  static const int _$key$OptString = 3;
  static const int _$key$OptBool = 4;
  static const int _$key$OptStruct = 5;
  static const int _$key$OptEmpty = 6;
  static const int _$key$OptBytes = 7;
  static const int _$key$OptStringList = 8;
  static const int _$key$OptStructList = 9;
  static const int _$key$OptIntSet = 10;
  static const int _$key$OptStringMap = 11;
  static const int _$key$OptIntMap = 12;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NullableShowcaseSchema._$name$Id,
    _$NullableShowcaseSchema._$name$OptInt,
    _$NullableShowcaseSchema._$name$OptDouble,
    _$NullableShowcaseSchema._$name$OptString,
    _$NullableShowcaseSchema._$name$OptBool,
    _$NullableShowcaseSchema._$name$OptStruct,
    _$NullableShowcaseSchema._$name$OptEmpty,
    _$NullableShowcaseSchema._$name$OptBytes,
    _$NullableShowcaseSchema._$name$OptStringList,
    _$NullableShowcaseSchema._$name$OptStructList,
    _$NullableShowcaseSchema._$name$OptIntSet,
    _$NullableShowcaseSchema._$name$OptStringMap,
    _$NullableShowcaseSchema._$name$OptIntMap,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$NullableShowcaseSchema _$none = _$NullableShowcaseSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$NullableShowcaseSchema _$flag$Id = _$NullableShowcaseSchema(
    _$bit$Id,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$NullableShowcaseSchema _$golden = _$NullableShowcaseSchema(
    _$bit$Id,
  );

  @pragma('vm:prefer-inline')
  _$NullableShowcaseSchema operator |(_$NullableShowcaseSchema other) =>
      _$NullableShowcaseSchema(_value | other._value);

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
    if ((_value & _$bit$Id) == 0) {
      _$missing.add(_$name$Id);
    }
    throw CodableException(
      'Missing required fields for NullableShowcase: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for NullableShowcase
// =============================================================================
final class NullableShowcaseCodable implements KeyedCodable<NullableShowcase> {
  const NullableShowcaseCodable();

  @override
  NullableShowcase decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NullableShowcaseSchema._$keyOptions,
    );

    String? _$v$Id;
    int? _$v$OptInt;
    double? _$v$OptDouble;
    String? _$v$OptString;
    bool? _$v$OptBool;
    LevelC? _$v$OptStruct;
    AllOptionalPatch? _$v$OptEmpty;
    Uint8List? _$v$OptBytes;
    List<String>? _$v$OptStringList;
    List<GridCell>? _$v$OptStructList;
    Set<int>? _$v$OptIntSet;
    Map<String, int>? _$v$OptStringMap;
    Map<int, String>? _$v$OptIntMap;
    var _$seen = _$NullableShowcaseSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NullableShowcaseSchema._$keyOptions)) {
        case _$NullableShowcaseSchema._$key$Id:
          if ((_$seen._value & _$NullableShowcaseSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readString();
          _$seen |= _$NullableShowcaseSchema._$flag$Id;
        case _$NullableShowcaseSchema._$key$OptInt:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptInt = null;
          } else {
            _$v$OptInt = _$keyed.readInt();
          }
        case _$NullableShowcaseSchema._$key$OptDouble:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptDouble = null;
          } else {
            _$v$OptDouble = _$keyed.readDouble();
          }
        case _$NullableShowcaseSchema._$key$OptString:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptString = null;
          } else {
            _$v$OptString = _$keyed.readString();
          }
        case _$NullableShowcaseSchema._$key$OptBool:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptBool = null;
          } else {
            _$v$OptBool = _$keyed.readBool();
          }
        case _$NullableShowcaseSchema._$key$OptStruct:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptStruct = null;
          } else {
            _$v$OptStruct = const LevelCCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        case _$NullableShowcaseSchema._$key$OptEmpty:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptEmpty = null;
          } else {
            _$v$OptEmpty = const AllOptionalPatchCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        case _$NullableShowcaseSchema._$key$OptBytes:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptBytes = null;
          } else {
            _$v$OptBytes = _$keyed.readBytes();
          }
        case _$NullableShowcaseSchema._$key$OptStringList:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptStringList = null;
          } else {
            _$v$OptStringList = _$keyed.decodeStringList();
          }
        case _$NullableShowcaseSchema._$key$OptStructList:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptStructList = null;
          } else {
            _$v$OptStructList = const GridCellCodable().decodeList(
              _$keyed.nestedDecoder(),
            );
          }
        case _$NullableShowcaseSchema._$key$OptIntSet:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptIntSet = null;
          } else {
            _$v$OptIntSet = _$keyed.decodeIntList().toSet();
          }
        case _$NullableShowcaseSchema._$key$OptStringMap:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptStringMap = null;
          } else {
            {
              final _$k = _$keyed.nestedDecoder().keyed();
              final _$m = <String, int>{};
              while (_$k.moveNextKey()) {
                final _$key = _$k.nextKey();
                _$m[_$key] = _$k.readInt();
              }
              _$v$OptStringMap = _$m;
            }
          }
        case _$NullableShowcaseSchema._$key$OptIntMap:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptIntMap = null;
          } else {
            {
              final _$mDecoder = _$keyed.nestedDecoder().map();
              final _$m = <int, String>{};
              while (_$mDecoder.moveNextEntry()) {
                final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
                _$m[_$key] = _$mDecoder
                    .valueDecoder()
                    .singleValue()
                    .readString();
              }
              _$v$OptIntMap = _$m;
            }
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return NullableShowcase(
      id: _$v$Id!,
      optInt: _$v$OptInt,
      optDouble: _$v$OptDouble,
      optString: _$v$OptString,
      optBool: _$v$OptBool,
      optStruct: _$v$OptStruct,
      optEmpty: _$v$OptEmpty,
      optBytes: _$v$OptBytes,
      optStringList: _$v$OptStringList,
      optStructList: _$v$OptStructList,
      optIntSet: _$v$OptIntSet,
      optStringMap: _$v$OptStringMap,
      optIntMap: _$v$OptIntMap,
    );
  }

  @override
  int encodedFieldCount(NullableShowcase _$instance) {
    var _$count = 1;
    if (_$instance.optInt != null) _$count++;
    if (_$instance.optDouble != null) _$count++;
    if (_$instance.optString != null) _$count++;
    if (_$instance.optBool != null) _$count++;
    if (_$instance.optStruct != null) _$count++;
    if (_$instance.optEmpty != null) _$count++;
    if (_$instance.optBytes != null) _$count++;
    if (_$instance.optStringList != null) _$count++;
    if (_$instance.optStructList != null) _$count++;
    if (_$instance.optIntSet != null) _$count++;
    if (_$instance.optStringMap != null) _$count++;
    if (_$instance.optIntMap != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(NullableShowcase _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$NullableShowcaseSchema._$name$Id, _$instance.id);
    final _$v$OptInt = _$instance.optInt;
    if (_$v$OptInt != null) {
      _$keyed.encodeInt(_$NullableShowcaseSchema._$name$OptInt, _$v$OptInt);
    }
    final _$v$OptDouble = _$instance.optDouble;
    if (_$v$OptDouble != null) {
      _$keyed.encodeDouble(
        _$NullableShowcaseSchema._$name$OptDouble,
        _$v$OptDouble,
      );
    }
    final _$v$OptString = _$instance.optString;
    if (_$v$OptString != null) {
      _$keyed.encodeString(
        _$NullableShowcaseSchema._$name$OptString,
        _$v$OptString,
      );
    }
    final _$v$OptBool = _$instance.optBool;
    if (_$v$OptBool != null) {
      _$keyed.encodeBool(_$NullableShowcaseSchema._$name$OptBool, _$v$OptBool);
    }
    final _$v$OptStruct = _$instance.optStruct;
    if (_$v$OptStruct != null) {
      _$keyed.encodeValue(
        _$NullableShowcaseSchema._$name$OptStruct,
        _$v$OptStruct,
        const LevelCCodable(),
      );
    }
    final _$v$OptEmpty = _$instance.optEmpty;
    if (_$v$OptEmpty != null) {
      _$keyed.encodeValue(
        _$NullableShowcaseSchema._$name$OptEmpty,
        _$v$OptEmpty,
        const AllOptionalPatchCodable(),
      );
    }
    final _$v$OptBytes = _$instance.optBytes;
    if (_$v$OptBytes != null) {
      _$keyed.encodeBytes(
        _$NullableShowcaseSchema._$name$OptBytes,
        _$v$OptBytes,
      );
    }
    final _$v$OptStringList = _$instance.optStringList;
    if (_$v$OptStringList != null) {
      _$keyed.encodeStringList(
        _$NullableShowcaseSchema._$name$OptStringList,
        _$v$OptStringList,
      );
    }
    final _$v$OptStructList = _$instance.optStructList;
    if (_$v$OptStructList != null) {
      _$keyed.encodeList(
        _$NullableShowcaseSchema._$name$OptStructList,
        _$v$OptStructList,
        const GridCellCodable(),
      );
    }
    final _$v$OptIntSet = _$instance.optIntSet;
    if (_$v$OptIntSet != null) {
      _$keyed.encodeIntList(
        _$NullableShowcaseSchema._$name$OptIntSet,
        _$v$OptIntSet.toList(),
      );
    }
    final _$v$OptStringMap = _$instance.optStringMap;
    if (_$v$OptStringMap != null) {
      {
        final _$k = _$keyed
            .nestedEncoder(_$NullableShowcaseSchema._$name$OptStringMap)
            .keyed(length: _$v$OptStringMap.length);
        for (final _$entry in _$v$OptStringMap.entries) {
          _$k.encodeInt(_$entry.key, _$entry.value);
        }
      }
    }
    final _$v$OptIntMap = _$instance.optIntMap;
    if (_$v$OptIntMap != null) {
      {
        final _$m = _$keyed
            .nestedEncoder(_$NullableShowcaseSchema._$name$OptIntMap)
            .map(length: _$v$OptIntMap.length);
        for (final _$entry in _$v$OptIntMap.entries) {
          _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
          _$m.valueEncoder().singleValue().encodeString(_$entry.value);
        }
      }
    }
  }

  @override
  void encode(NullableShowcase _$instance, Encoder _$encoder) {
    var _$count = 1;
    final _$v$OptInt = _$instance.optInt;
    if (_$v$OptInt != null) _$count++;
    final _$v$OptDouble = _$instance.optDouble;
    if (_$v$OptDouble != null) _$count++;
    final _$v$OptString = _$instance.optString;
    if (_$v$OptString != null) _$count++;
    final _$v$OptBool = _$instance.optBool;
    if (_$v$OptBool != null) _$count++;
    final _$v$OptStruct = _$instance.optStruct;
    if (_$v$OptStruct != null) _$count++;
    final _$v$OptEmpty = _$instance.optEmpty;
    if (_$v$OptEmpty != null) _$count++;
    final _$v$OptBytes = _$instance.optBytes;
    if (_$v$OptBytes != null) _$count++;
    final _$v$OptStringList = _$instance.optStringList;
    if (_$v$OptStringList != null) _$count++;
    final _$v$OptStructList = _$instance.optStructList;
    if (_$v$OptStructList != null) _$count++;
    final _$v$OptIntSet = _$instance.optIntSet;
    if (_$v$OptIntSet != null) _$count++;
    final _$v$OptStringMap = _$instance.optStringMap;
    if (_$v$OptStringMap != null) _$count++;
    final _$v$OptIntMap = _$instance.optIntMap;
    if (_$v$OptIntMap != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(_$NullableShowcaseSchema._$name$Id, _$instance.id);
    if (_$v$OptInt != null) {
      _$keyed.encodeInt(_$NullableShowcaseSchema._$name$OptInt, _$v$OptInt);
    }
    if (_$v$OptDouble != null) {
      _$keyed.encodeDouble(
        _$NullableShowcaseSchema._$name$OptDouble,
        _$v$OptDouble,
      );
    }
    if (_$v$OptString != null) {
      _$keyed.encodeString(
        _$NullableShowcaseSchema._$name$OptString,
        _$v$OptString,
      );
    }
    if (_$v$OptBool != null) {
      _$keyed.encodeBool(_$NullableShowcaseSchema._$name$OptBool, _$v$OptBool);
    }
    if (_$v$OptStruct != null) {
      _$keyed.encodeValue(
        _$NullableShowcaseSchema._$name$OptStruct,
        _$v$OptStruct,
        const LevelCCodable(),
      );
    }
    if (_$v$OptEmpty != null) {
      _$keyed.encodeValue(
        _$NullableShowcaseSchema._$name$OptEmpty,
        _$v$OptEmpty,
        const AllOptionalPatchCodable(),
      );
    }
    if (_$v$OptBytes != null) {
      _$keyed.encodeBytes(
        _$NullableShowcaseSchema._$name$OptBytes,
        _$v$OptBytes,
      );
    }
    if (_$v$OptStringList != null) {
      _$keyed.encodeStringList(
        _$NullableShowcaseSchema._$name$OptStringList,
        _$v$OptStringList,
      );
    }
    if (_$v$OptStructList != null) {
      _$keyed.encodeList(
        _$NullableShowcaseSchema._$name$OptStructList,
        _$v$OptStructList,
        const GridCellCodable(),
      );
    }
    if (_$v$OptIntSet != null) {
      _$keyed.encodeIntList(
        _$NullableShowcaseSchema._$name$OptIntSet,
        _$v$OptIntSet.toList(),
      );
    }
    if (_$v$OptStringMap != null) {
      {
        final _$k = _$keyed
            .nestedEncoder(_$NullableShowcaseSchema._$name$OptStringMap)
            .keyed(length: _$v$OptStringMap.length);
        for (final _$entry in _$v$OptStringMap.entries) {
          _$k.encodeInt(_$entry.key, _$entry.value);
        }
      }
    }
    if (_$v$OptIntMap != null) {
      {
        final _$m = _$keyed
            .nestedEncoder(_$NullableShowcaseSchema._$name$OptIntMap)
            .map(length: _$v$OptIntMap.length);
        for (final _$entry in _$v$OptIntMap.entries) {
          _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
          _$m.valueEncoder().singleValue().encodeString(_$entry.value);
        }
      }
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TypedFeaturesEnvelope
// =============================================================================
extension type const _$TypedFeaturesEnvelopeSchema(int _value) {
  // String Name Constants
  static const String _$name$StringBuckets = 'stringBuckets';
  static const String _$name$NamedTargets = 'namedTargets';
  static const String _$name$StatusMessages = 'statusMessages';
  static const String _$name$VerbQuotas = 'verbQuotas';
  static const String _$name$BinaryPayload = 'binaryPayload';
  static const String _$name$EmptyPayload = 'emptyPayload';
  static const String _$name$Coords = 'coords';
  static const String _$name$Normal = 'normal';

  // Key Indices for selectKeyIndex()
  static const int _$key$StringBuckets = 0;
  static const int _$key$NamedTargets = 1;
  static const int _$key$StatusMessages = 2;
  static const int _$key$VerbQuotas = 3;
  static const int _$key$BinaryPayload = 4;
  static const int _$key$EmptyPayload = 5;
  static const int _$key$Coords = 6;
  static const int _$key$Normal = 7;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TypedFeaturesEnvelopeSchema._$name$StringBuckets,
    _$TypedFeaturesEnvelopeSchema._$name$NamedTargets,
    _$TypedFeaturesEnvelopeSchema._$name$StatusMessages,
    _$TypedFeaturesEnvelopeSchema._$name$VerbQuotas,
    _$TypedFeaturesEnvelopeSchema._$name$BinaryPayload,
    _$TypedFeaturesEnvelopeSchema._$name$EmptyPayload,
    _$TypedFeaturesEnvelopeSchema._$name$Coords,
    _$TypedFeaturesEnvelopeSchema._$name$Normal,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TypedFeaturesEnvelopeSchema _$none =
      _$TypedFeaturesEnvelopeSchema(0);
  static const int _$bit$StringBuckets = 1 << 0;
  static const _$TypedFeaturesEnvelopeSchema _$flag$StringBuckets =
      _$TypedFeaturesEnvelopeSchema(_$bit$StringBuckets);
  static const int _$bit$NamedTargets = 1 << 1;
  static const _$TypedFeaturesEnvelopeSchema _$flag$NamedTargets =
      _$TypedFeaturesEnvelopeSchema(_$bit$NamedTargets);
  static const int _$bit$StatusMessages = 1 << 2;
  static const _$TypedFeaturesEnvelopeSchema _$flag$StatusMessages =
      _$TypedFeaturesEnvelopeSchema(_$bit$StatusMessages);
  static const int _$bit$VerbQuotas = 1 << 3;
  static const _$TypedFeaturesEnvelopeSchema _$flag$VerbQuotas =
      _$TypedFeaturesEnvelopeSchema(_$bit$VerbQuotas);
  static const int _$bit$BinaryPayload = 1 << 4;
  static const _$TypedFeaturesEnvelopeSchema _$flag$BinaryPayload =
      _$TypedFeaturesEnvelopeSchema(_$bit$BinaryPayload);
  static const int _$bit$EmptyPayload = 1 << 5;
  static const _$TypedFeaturesEnvelopeSchema _$flag$EmptyPayload =
      _$TypedFeaturesEnvelopeSchema(_$bit$EmptyPayload);
  static const int _$bit$Coords = 1 << 6;
  static const _$TypedFeaturesEnvelopeSchema _$flag$Coords =
      _$TypedFeaturesEnvelopeSchema(_$bit$Coords);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TypedFeaturesEnvelopeSchema _$golden =
      _$TypedFeaturesEnvelopeSchema(
        _$bit$StringBuckets |
            _$bit$NamedTargets |
            _$bit$StatusMessages |
            _$bit$VerbQuotas |
            _$bit$BinaryPayload |
            _$bit$EmptyPayload |
            _$bit$Coords,
      );

  @pragma('vm:prefer-inline')
  _$TypedFeaturesEnvelopeSchema operator |(
    _$TypedFeaturesEnvelopeSchema other,
  ) => _$TypedFeaturesEnvelopeSchema(_value | other._value);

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
    if ((_value & _$bit$StringBuckets) == 0) {
      _$missing.add(_$name$StringBuckets);
    }
    if ((_value & _$bit$NamedTargets) == 0) {
      _$missing.add(_$name$NamedTargets);
    }
    if ((_value & _$bit$StatusMessages) == 0) {
      _$missing.add(_$name$StatusMessages);
    }
    if ((_value & _$bit$VerbQuotas) == 0) {
      _$missing.add(_$name$VerbQuotas);
    }
    if ((_value & _$bit$BinaryPayload) == 0) {
      _$missing.add(_$name$BinaryPayload);
    }
    if ((_value & _$bit$EmptyPayload) == 0) {
      _$missing.add(_$name$EmptyPayload);
    }
    if ((_value & _$bit$Coords) == 0) {
      _$missing.add(_$name$Coords);
    }
    throw CodableException(
      'Missing required fields for TypedFeaturesEnvelope: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for HttpVerb
  static final KeyOptions _$enum$HttpVerb = KeyOptions.of(const [
    'get',
    'post',
    'put',
    'delete',
  ]);
}

// =============================================================================
// 2. Companion Codable for TypedFeaturesEnvelope
// =============================================================================
final class TypedFeaturesEnvelopeCodable
    implements KeyedCodable<TypedFeaturesEnvelope> {
  const TypedFeaturesEnvelopeCodable();

  @override
  TypedFeaturesEnvelope decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TypedFeaturesEnvelopeSchema._$keyOptions,
    );

    Map<String, List<int>>? _$v$StringBuckets;
    Map<String, LevelC>? _$v$NamedTargets;
    Map<int, String>? _$v$StatusMessages;
    Map<HttpVerb, int>? _$v$VerbQuotas;
    Uint8List? _$v$BinaryPayload;
    Uint8List? _$v$EmptyPayload;
    Float64List? _$v$Coords;
    Float64List? _$v$Normal;
    var _$seen = _$TypedFeaturesEnvelopeSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$TypedFeaturesEnvelopeSchema._$keyOptions,
      )) {
        case _$TypedFeaturesEnvelopeSchema._$key$StringBuckets:
          if ((_$seen._value &
                  _$TypedFeaturesEnvelopeSchema._$bit$StringBuckets) !=
              0) {
            throw const CodableException('Duplicate field "stringBuckets"');
          }
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, List<int>>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.decodeIntList();
            }
            _$v$StringBuckets = _$m;
          }
          _$seen |= _$TypedFeaturesEnvelopeSchema._$flag$StringBuckets;
        case _$TypedFeaturesEnvelopeSchema._$key$NamedTargets:
          if ((_$seen._value &
                  _$TypedFeaturesEnvelopeSchema._$bit$NamedTargets) !=
              0) {
            throw const CodableException('Duplicate field "namedTargets"');
          }
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, LevelC>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = const LevelCCodable().decode(_$k.nestedDecoder());
            }
            _$v$NamedTargets = _$m;
          }
          _$seen |= _$TypedFeaturesEnvelopeSchema._$flag$NamedTargets;
        case _$TypedFeaturesEnvelopeSchema._$key$StatusMessages:
          if ((_$seen._value &
                  _$TypedFeaturesEnvelopeSchema._$bit$StatusMessages) !=
              0) {
            throw const CodableException('Duplicate field "statusMessages"');
          }
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$StatusMessages = _$m;
          }
          _$seen |= _$TypedFeaturesEnvelopeSchema._$flag$StatusMessages;
        case _$TypedFeaturesEnvelopeSchema._$key$VerbQuotas:
          if ((_$seen._value &
                  _$TypedFeaturesEnvelopeSchema._$bit$VerbQuotas) !=
              0) {
            throw const CodableException('Duplicate field "verbQuotas"');
          }
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <HttpVerb, int>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$rawEnum1Key = _$mDecoder
                  .keyDecoder()
                  .singleValue()
                  .readString();
              final _$enumIdx1Key = _$TypedFeaturesEnvelopeSchema
                  ._$enum$HttpVerb
                  .indexOf(_$rawEnum1Key);
              if (_$enumIdx1Key < 0) {
                throw CodableException(
                  'Unknown HttpVerb value: "${_$rawEnum1Key}"',
                  actualValue: _$rawEnum1Key,
                );
              }
              final _$key = HttpVerb.values[_$enumIdx1Key];
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readInt();
            }
            _$v$VerbQuotas = _$m;
          }
          _$seen |= _$TypedFeaturesEnvelopeSchema._$flag$VerbQuotas;
        case _$TypedFeaturesEnvelopeSchema._$key$BinaryPayload:
          if ((_$seen._value &
                  _$TypedFeaturesEnvelopeSchema._$bit$BinaryPayload) !=
              0) {
            throw const CodableException('Duplicate field "binaryPayload"');
          }
          _$v$BinaryPayload = _$keyed.readBytes();
          _$seen |= _$TypedFeaturesEnvelopeSchema._$flag$BinaryPayload;
        case _$TypedFeaturesEnvelopeSchema._$key$EmptyPayload:
          if ((_$seen._value &
                  _$TypedFeaturesEnvelopeSchema._$bit$EmptyPayload) !=
              0) {
            throw const CodableException('Duplicate field "emptyPayload"');
          }
          _$v$EmptyPayload = _$keyed.readBytes();
          _$seen |= _$TypedFeaturesEnvelopeSchema._$flag$EmptyPayload;
        case _$TypedFeaturesEnvelopeSchema._$key$Coords:
          if ((_$seen._value & _$TypedFeaturesEnvelopeSchema._$bit$Coords) !=
              0) {
            throw const CodableException('Duplicate field "coords"');
          }
          _$v$Coords = _$keyed.decodeFloat64List();
          if (_$v$Coords.length != 2) {
            throw CodableException(
              'Expected tuple of length 2 for "coords", got ${_$v$Coords.length}',
              actualValue: _$v$Coords.length,
            );
          }
          _$seen |= _$TypedFeaturesEnvelopeSchema._$flag$Coords;
        case _$TypedFeaturesEnvelopeSchema._$key$Normal:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Normal = null;
          } else {
            _$v$Normal = _$keyed.decodeFloat64List();
            if (_$v$Normal.length != 4) {
              throw CodableException(
                'Expected tuple of length 4 for "normal", got ${_$v$Normal.length}',
                actualValue: _$v$Normal.length,
              );
            }
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return TypedFeaturesEnvelope(
      stringBuckets: _$v$StringBuckets!,
      namedTargets: _$v$NamedTargets!,
      statusMessages: _$v$StatusMessages!,
      verbQuotas: _$v$VerbQuotas!,
      binaryPayload: _$v$BinaryPayload!,
      emptyPayload: _$v$EmptyPayload!,
      coords: _$v$Coords!,
      normal: _$v$Normal,
    );
  }

  @override
  int encodedFieldCount(TypedFeaturesEnvelope _$instance) {
    var _$count = 7;
    if (_$instance.normal != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(TypedFeaturesEnvelope _$instance, KeyedEncoder _$keyed) {
    {
      final _$k = _$keyed
          .nestedEncoder(_$TypedFeaturesEnvelopeSchema._$name$StringBuckets)
          .keyed(length: _$instance.stringBuckets.length);
      for (final _$entry in _$instance.stringBuckets.entries) {
        _$k.encodeIntList(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$TypedFeaturesEnvelopeSchema._$name$NamedTargets)
          .keyed(length: _$instance.namedTargets.length);
      for (final _$entry in _$instance.namedTargets.entries) {
        const LevelCCodable().encode(
          _$entry.value,
          _$k.nestedEncoder(_$entry.key),
        );
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$TypedFeaturesEnvelopeSchema._$name$StatusMessages)
          .map(length: _$instance.statusMessages.length);
      for (final _$entry in _$instance.statusMessages.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$TypedFeaturesEnvelopeSchema._$name$VerbQuotas)
          .map(length: _$instance.verbQuotas.length);
      for (final _$entry in _$instance.verbQuotas.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeInt(_$entry.value);
      }
    }
    _$keyed.encodeBytes(
      _$TypedFeaturesEnvelopeSchema._$name$BinaryPayload,
      _$instance.binaryPayload,
    );
    _$keyed.encodeBytes(
      _$TypedFeaturesEnvelopeSchema._$name$EmptyPayload,
      _$instance.emptyPayload,
    );
    _$keyed.encodeDoubleList(
      _$TypedFeaturesEnvelopeSchema._$name$Coords,
      _$instance.coords,
    );
    final _$v$Normal = _$instance.normal;
    if (_$v$Normal != null) {
      _$keyed.encodeDoubleList(
        _$TypedFeaturesEnvelopeSchema._$name$Normal,
        _$v$Normal,
      );
    }
  }

  @override
  void encode(TypedFeaturesEnvelope _$instance, Encoder _$encoder) {
    var _$count = 7;
    final _$v$Normal = _$instance.normal;
    if (_$v$Normal != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    {
      final _$k = _$keyed
          .nestedEncoder(_$TypedFeaturesEnvelopeSchema._$name$StringBuckets)
          .keyed(length: _$instance.stringBuckets.length);
      for (final _$entry in _$instance.stringBuckets.entries) {
        _$k.encodeIntList(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$TypedFeaturesEnvelopeSchema._$name$NamedTargets)
          .keyed(length: _$instance.namedTargets.length);
      for (final _$entry in _$instance.namedTargets.entries) {
        const LevelCCodable().encode(
          _$entry.value,
          _$k.nestedEncoder(_$entry.key),
        );
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$TypedFeaturesEnvelopeSchema._$name$StatusMessages)
          .map(length: _$instance.statusMessages.length);
      for (final _$entry in _$instance.statusMessages.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$TypedFeaturesEnvelopeSchema._$name$VerbQuotas)
          .map(length: _$instance.verbQuotas.length);
      for (final _$entry in _$instance.verbQuotas.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeInt(_$entry.value);
      }
    }
    _$keyed.encodeBytes(
      _$TypedFeaturesEnvelopeSchema._$name$BinaryPayload,
      _$instance.binaryPayload,
    );
    _$keyed.encodeBytes(
      _$TypedFeaturesEnvelopeSchema._$name$EmptyPayload,
      _$instance.emptyPayload,
    );
    _$keyed.encodeDoubleList(
      _$TypedFeaturesEnvelopeSchema._$name$Coords,
      _$instance.coords,
    );
    if (_$v$Normal != null) {
      _$keyed.encodeDoubleList(
        _$TypedFeaturesEnvelopeSchema._$name$Normal,
        _$v$Normal,
      );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CircleSpec
// =============================================================================
extension type const _$CircleSpecSchema(int _value) {
  // String Name Constants
  static const String _$name$Meta = 'meta';
  static const String _$name$Radius = 'radius';
  static const String _$name$Label = 'label';
  static const String _$name$Kind = 'kind';

  // Key Indices for selectKeyIndex()
  static const int _$key$Meta = 0;
  static const int _$key$Radius = 1;
  static const int _$key$Label = 2;
  static const int _$key$Kind = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CircleSpecSchema._$name$Meta,
    _$CircleSpecSchema._$name$Radius,
    _$CircleSpecSchema._$name$Label,
    _$CircleSpecSchema._$name$Kind,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CircleSpecSchema _$none = _$CircleSpecSchema(0);
  static const int _$bit$Radius = 1 << 0;
  static const _$CircleSpecSchema _$flag$Radius = _$CircleSpecSchema(
    _$bit$Radius,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CircleSpecSchema _$golden = _$CircleSpecSchema(_$bit$Radius);

  @pragma('vm:prefer-inline')
  _$CircleSpecSchema operator |(_$CircleSpecSchema other) =>
      _$CircleSpecSchema(_value | other._value);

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
    if ((_value & _$bit$Radius) == 0) {
      _$missing.add(_$name$Radius);
    }
    throw CodableException(
      'Missing required fields for CircleSpec: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for CircleSpec
// =============================================================================
final class CircleSpecCodable implements KeyedCodable<CircleSpec> {
  const CircleSpecCodable();

  @override
  CircleSpec decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CircleSpecSchema._$keyOptions);

    LevelC? _$v$Meta;
    double? _$v$Radius;
    String? _$v$Label;
    String _$v$Kind = 'circle';
    var _$seen = _$CircleSpecSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CircleSpecSchema._$keyOptions)) {
        case _$CircleSpecSchema._$key$Meta:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Meta = null;
          } else {
            _$v$Meta = const LevelCCodable().decode(_$keyed.nestedDecoder());
          }
        case _$CircleSpecSchema._$key$Radius:
          if ((_$seen._value & _$CircleSpecSchema._$bit$Radius) != 0) {
            throw const CodableException('Duplicate field "radius"');
          }
          _$v$Radius = _$keyed.readDouble();
          _$seen |= _$CircleSpecSchema._$flag$Radius;
        case _$CircleSpecSchema._$key$Label:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Label = null;
          } else {
            _$v$Label = _$keyed.readString();
          }
        case _$CircleSpecSchema._$key$Kind:
          _$v$Kind = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CircleSpec(
      meta: _$v$Meta,
      radius: _$v$Radius!,
      label: _$v$Label,
      kind: _$v$Kind,
    );
  }

  @override
  int encodedFieldCount(CircleSpec _$instance) {
    var _$count = 2;
    if (_$instance.meta != null) _$count++;
    if (_$instance.label != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(CircleSpec _$instance, KeyedEncoder _$keyed) {
    final _$v$Meta = _$instance.meta;
    if (_$v$Meta != null) {
      _$keyed.encodeValue(
        _$CircleSpecSchema._$name$Meta,
        _$v$Meta,
        const LevelCCodable(),
      );
    }
    _$keyed.encodeDouble(_$CircleSpecSchema._$name$Radius, _$instance.radius);
    final _$v$Label = _$instance.label;
    if (_$v$Label != null) {
      _$keyed.encodeString(_$CircleSpecSchema._$name$Label, _$v$Label);
    }
    _$keyed.encodeString(_$CircleSpecSchema._$name$Kind, _$instance.kind);
  }

  @override
  void encode(CircleSpec _$instance, Encoder _$encoder) {
    var _$count = 2;
    final _$v$Meta = _$instance.meta;
    if (_$v$Meta != null) _$count++;
    final _$v$Label = _$instance.label;
    if (_$v$Label != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Meta != null) {
      _$keyed.encodeValue(
        _$CircleSpecSchema._$name$Meta,
        _$v$Meta,
        const LevelCCodable(),
      );
    }
    _$keyed.encodeDouble(_$CircleSpecSchema._$name$Radius, _$instance.radius);
    if (_$v$Label != null) {
      _$keyed.encodeString(_$CircleSpecSchema._$name$Label, _$v$Label);
    }
    _$keyed.encodeString(_$CircleSpecSchema._$name$Kind, _$instance.kind);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for PolygonSpec
// =============================================================================
extension type const _$PolygonSpecSchema(int _value) {
  // String Name Constants
  static const String _$name$Vertices = 'vertices';
  static const String _$name$Closed = 'closed';
  static const String _$name$Kind = 'kind';

  // Key Indices for selectKeyIndex()
  static const int _$key$Vertices = 0;
  static const int _$key$Closed = 1;
  static const int _$key$Kind = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$PolygonSpecSchema._$name$Vertices,
    _$PolygonSpecSchema._$name$Closed,
    _$PolygonSpecSchema._$name$Kind,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$PolygonSpecSchema _$none = _$PolygonSpecSchema(0);
  static const int _$bit$Vertices = 1 << 0;
  static const _$PolygonSpecSchema _$flag$Vertices = _$PolygonSpecSchema(
    _$bit$Vertices,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PolygonSpecSchema _$golden = _$PolygonSpecSchema(
    _$bit$Vertices,
  );

  @pragma('vm:prefer-inline')
  _$PolygonSpecSchema operator |(_$PolygonSpecSchema other) =>
      _$PolygonSpecSchema(_value | other._value);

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
    if ((_value & _$bit$Vertices) == 0) {
      _$missing.add(_$name$Vertices);
    }
    throw CodableException(
      'Missing required fields for PolygonSpec: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for PolygonSpec
// =============================================================================
final class PolygonSpecCodable implements KeyedCodable<PolygonSpec> {
  const PolygonSpecCodable();

  @override
  PolygonSpec decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$PolygonSpecSchema._$keyOptions);

    List<int>? _$v$Vertices;
    bool _$v$Closed = true;
    String _$v$Kind = 'polygon';
    var _$seen = _$PolygonSpecSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PolygonSpecSchema._$keyOptions)) {
        case _$PolygonSpecSchema._$key$Vertices:
          if ((_$seen._value & _$PolygonSpecSchema._$bit$Vertices) != 0) {
            throw const CodableException('Duplicate field "vertices"');
          }
          _$v$Vertices = _$keyed.decodeIntList();
          _$seen |= _$PolygonSpecSchema._$flag$Vertices;
        case _$PolygonSpecSchema._$key$Closed:
          _$v$Closed = _$keyed.readBool();
        case _$PolygonSpecSchema._$key$Kind:
          _$v$Kind = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return PolygonSpec(
      vertices: _$v$Vertices!,
      closed: _$v$Closed,
      kind: _$v$Kind,
    );
  }

  @override
  int encodedFieldCount(PolygonSpec _$instance) => 3;

  @override
  void encodeFields(PolygonSpec _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeIntList(
      _$PolygonSpecSchema._$name$Vertices,
      _$instance.vertices,
    );
    _$keyed.encodeBool(_$PolygonSpecSchema._$name$Closed, _$instance.closed);
    _$keyed.encodeString(_$PolygonSpecSchema._$name$Kind, _$instance.kind);
  }

  @override
  void encode(PolygonSpec _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for PolymorphicCanvas
// =============================================================================
extension type const _$PolymorphicCanvasSchema(int _value) {
  // String Name Constants
  static const String _$name$Hero = 'hero';
  static const String _$name$Secondary = 'secondary';
  static const String _$name$CanvasId = 'canvasId';

  // Key Indices for selectKeyIndex()
  static const int _$key$Hero = 0;
  static const int _$key$Secondary = 1;
  static const int _$key$CanvasId = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$PolymorphicCanvasSchema._$name$Hero,
    _$PolymorphicCanvasSchema._$name$Secondary,
    _$PolymorphicCanvasSchema._$name$CanvasId,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$PolymorphicCanvasSchema _$none = _$PolymorphicCanvasSchema(0);
  static const int _$bit$Hero = 1 << 0;
  static const _$PolymorphicCanvasSchema _$flag$Hero =
      _$PolymorphicCanvasSchema(_$bit$Hero);
  static const int _$bit$CanvasId = 1 << 1;
  static const _$PolymorphicCanvasSchema _$flag$CanvasId =
      _$PolymorphicCanvasSchema(_$bit$CanvasId);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PolymorphicCanvasSchema _$golden = _$PolymorphicCanvasSchema(
    _$bit$Hero | _$bit$CanvasId,
  );

  @pragma('vm:prefer-inline')
  _$PolymorphicCanvasSchema operator |(_$PolymorphicCanvasSchema other) =>
      _$PolymorphicCanvasSchema(_value | other._value);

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
    if ((_value & _$bit$Hero) == 0) {
      _$missing.add(_$name$Hero);
    }
    if ((_value & _$bit$CanvasId) == 0) {
      _$missing.add(_$name$CanvasId);
    }
    throw CodableException(
      'Missing required fields for PolymorphicCanvas: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for PolymorphicCanvas
// =============================================================================
final class PolymorphicCanvasCodable
    implements KeyedCodable<PolymorphicCanvas> {
  const PolymorphicCanvasCodable();

  @override
  PolymorphicCanvas decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$PolymorphicCanvasSchema._$keyOptions,
    );

    ShapeSpec? _$v$Hero;
    ShapeSpec? _$v$Secondary;
    String? _$v$CanvasId;
    var _$seen = _$PolymorphicCanvasSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PolymorphicCanvasSchema._$keyOptions)) {
        case _$PolymorphicCanvasSchema._$key$Hero:
          if ((_$seen._value & _$PolymorphicCanvasSchema._$bit$Hero) != 0) {
            throw const CodableException('Duplicate field "hero"');
          }
          _$v$Hero = _$keyed.decodeValue(const ShapeSpecCodable());
          _$seen |= _$PolymorphicCanvasSchema._$flag$Hero;
        case _$PolymorphicCanvasSchema._$key$Secondary:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Secondary = null;
          } else {
            _$v$Secondary = _$keyed.decodeValue(const ShapeSpecCodable());
          }
        case _$PolymorphicCanvasSchema._$key$CanvasId:
          if ((_$seen._value & _$PolymorphicCanvasSchema._$bit$CanvasId) != 0) {
            throw const CodableException('Duplicate field "canvasId"');
          }
          _$v$CanvasId = _$keyed.readString();
          _$seen |= _$PolymorphicCanvasSchema._$flag$CanvasId;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return PolymorphicCanvas(
      hero: _$v$Hero!,
      secondary: _$v$Secondary,
      canvasId: _$v$CanvasId!,
    );
  }

  @override
  int encodedFieldCount(PolymorphicCanvas _$instance) {
    var _$count = 2;
    if (_$instance.secondary != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(PolymorphicCanvas _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$PolymorphicCanvasSchema._$name$Hero,
      _$instance.hero,
      const ShapeSpecCodable(),
    );
    final _$v$Secondary = _$instance.secondary;
    if (_$v$Secondary != null) {
      _$keyed.encodeValue(
        _$PolymorphicCanvasSchema._$name$Secondary,
        _$v$Secondary,
        const ShapeSpecCodable(),
      );
    }
    _$keyed.encodeString(
      _$PolymorphicCanvasSchema._$name$CanvasId,
      _$instance.canvasId,
    );
  }

  @override
  void encode(PolymorphicCanvas _$instance, Encoder _$encoder) {
    var _$count = 2;
    final _$v$Secondary = _$instance.secondary;
    if (_$v$Secondary != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeValue(
      _$PolymorphicCanvasSchema._$name$Hero,
      _$instance.hero,
      const ShapeSpecCodable(),
    );
    if (_$v$Secondary != null) {
      _$keyed.encodeValue(
        _$PolymorphicCanvasSchema._$name$Secondary,
        _$v$Secondary,
        const ShapeSpecCodable(),
      );
    }
    _$keyed.encodeString(
      _$PolymorphicCanvasSchema._$name$CanvasId,
      _$instance.canvasId,
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TimestampCollisionModel
// =============================================================================
extension type const _$TimestampCollisionModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Timestamp = 'timestamp';
  static const String _$name$ExpiresAt = 'expiresAt';
  static const String _$name$RawIsoString = 'rawIsoString';
  static const String _$name$RawLocalDateString = 'rawLocalDateString';
  static const String _$name$RawLocalTimeString = 'rawLocalTimeString';

  // Key Indices for selectKeyIndex()
  static const int _$key$Timestamp = 0;
  static const int _$key$ExpiresAt = 1;
  static const int _$key$RawIsoString = 2;
  static const int _$key$RawLocalDateString = 3;
  static const int _$key$RawLocalTimeString = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TimestampCollisionModelSchema._$name$Timestamp,
    _$TimestampCollisionModelSchema._$name$ExpiresAt,
    _$TimestampCollisionModelSchema._$name$RawIsoString,
    _$TimestampCollisionModelSchema._$name$RawLocalDateString,
    _$TimestampCollisionModelSchema._$name$RawLocalTimeString,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TimestampCollisionModelSchema _$none =
      _$TimestampCollisionModelSchema(0);
  static const int _$bit$Timestamp = 1 << 0;
  static const _$TimestampCollisionModelSchema _$flag$Timestamp =
      _$TimestampCollisionModelSchema(_$bit$Timestamp);
  static const int _$bit$RawIsoString = 1 << 1;
  static const _$TimestampCollisionModelSchema _$flag$RawIsoString =
      _$TimestampCollisionModelSchema(_$bit$RawIsoString);
  static const int _$bit$RawLocalDateString = 1 << 2;
  static const _$TimestampCollisionModelSchema _$flag$RawLocalDateString =
      _$TimestampCollisionModelSchema(_$bit$RawLocalDateString);
  static const int _$bit$RawLocalTimeString = 1 << 3;
  static const _$TimestampCollisionModelSchema _$flag$RawLocalTimeString =
      _$TimestampCollisionModelSchema(_$bit$RawLocalTimeString);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TimestampCollisionModelSchema _$golden =
      _$TimestampCollisionModelSchema(
        _$bit$Timestamp |
            _$bit$RawIsoString |
            _$bit$RawLocalDateString |
            _$bit$RawLocalTimeString,
      );

  @pragma('vm:prefer-inline')
  _$TimestampCollisionModelSchema operator |(
    _$TimestampCollisionModelSchema other,
  ) => _$TimestampCollisionModelSchema(_value | other._value);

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
    if ((_value & _$bit$Timestamp) == 0) {
      _$missing.add(_$name$Timestamp);
    }
    if ((_value & _$bit$RawIsoString) == 0) {
      _$missing.add(_$name$RawIsoString);
    }
    if ((_value & _$bit$RawLocalDateString) == 0) {
      _$missing.add(_$name$RawLocalDateString);
    }
    if ((_value & _$bit$RawLocalTimeString) == 0) {
      _$missing.add(_$name$RawLocalTimeString);
    }
    throw CodableException(
      'Missing required fields for TimestampCollisionModel: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for TimestampCollisionModel
// =============================================================================
final class TimestampCollisionModelCodable
    implements KeyedCodable<TimestampCollisionModel> {
  const TimestampCollisionModelCodable();

  @override
  TimestampCollisionModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TimestampCollisionModelSchema._$keyOptions,
    );

    DateTime? _$v$Timestamp;
    DateTime? _$v$ExpiresAt;
    String? _$v$RawIsoString;
    String? _$v$RawLocalDateString;
    String? _$v$RawLocalTimeString;
    var _$seen = _$TimestampCollisionModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$TimestampCollisionModelSchema._$keyOptions,
      )) {
        case _$TimestampCollisionModelSchema._$key$Timestamp:
          if ((_$seen._value &
                  _$TimestampCollisionModelSchema._$bit$Timestamp) !=
              0) {
            throw const CodableException('Duplicate field "timestamp"');
          }
          _$v$Timestamp = _$keyed.decodeValue(const TomlDateTimeCodec());
          _$seen |= _$TimestampCollisionModelSchema._$flag$Timestamp;
        case _$TimestampCollisionModelSchema._$key$ExpiresAt:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$ExpiresAt = null;
          } else {
            _$v$ExpiresAt = _$keyed.decodeValue(const TomlDateTimeCodec());
          }
        case _$TimestampCollisionModelSchema._$key$RawIsoString:
          if ((_$seen._value &
                  _$TimestampCollisionModelSchema._$bit$RawIsoString) !=
              0) {
            throw const CodableException('Duplicate field "rawIsoString"');
          }
          _$v$RawIsoString = _$keyed.readString();
          _$seen |= _$TimestampCollisionModelSchema._$flag$RawIsoString;
        case _$TimestampCollisionModelSchema._$key$RawLocalDateString:
          if ((_$seen._value &
                  _$TimestampCollisionModelSchema._$bit$RawLocalDateString) !=
              0) {
            throw const CodableException(
              'Duplicate field "rawLocalDateString"',
            );
          }
          _$v$RawLocalDateString = _$keyed.readString();
          _$seen |= _$TimestampCollisionModelSchema._$flag$RawLocalDateString;
        case _$TimestampCollisionModelSchema._$key$RawLocalTimeString:
          if ((_$seen._value &
                  _$TimestampCollisionModelSchema._$bit$RawLocalTimeString) !=
              0) {
            throw const CodableException(
              'Duplicate field "rawLocalTimeString"',
            );
          }
          _$v$RawLocalTimeString = _$keyed.readString();
          _$seen |= _$TimestampCollisionModelSchema._$flag$RawLocalTimeString;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return TimestampCollisionModel(
      timestamp: _$v$Timestamp!,
      expiresAt: _$v$ExpiresAt,
      rawIsoString: _$v$RawIsoString!,
      rawLocalDateString: _$v$RawLocalDateString!,
      rawLocalTimeString: _$v$RawLocalTimeString!,
    );
  }

  @override
  int encodedFieldCount(TimestampCollisionModel _$instance) {
    var _$count = 4;
    if (_$instance.expiresAt != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(TimestampCollisionModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$TimestampCollisionModelSchema._$name$Timestamp,
      _$instance.timestamp,
      const TomlDateTimeCodec(),
    );
    final _$v$ExpiresAt = _$instance.expiresAt;
    if (_$v$ExpiresAt != null) {
      _$keyed.encodeValue(
        _$TimestampCollisionModelSchema._$name$ExpiresAt,
        _$v$ExpiresAt,
        const TomlDateTimeCodec(),
      );
    }
    _$keyed.encodeString(
      _$TimestampCollisionModelSchema._$name$RawIsoString,
      _$instance.rawIsoString,
    );
    _$keyed.encodeString(
      _$TimestampCollisionModelSchema._$name$RawLocalDateString,
      _$instance.rawLocalDateString,
    );
    _$keyed.encodeString(
      _$TimestampCollisionModelSchema._$name$RawLocalTimeString,
      _$instance.rawLocalTimeString,
    );
  }

  @override
  void encode(TimestampCollisionModel _$instance, Encoder _$encoder) {
    var _$count = 4;
    final _$v$ExpiresAt = _$instance.expiresAt;
    if (_$v$ExpiresAt != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeValue(
      _$TimestampCollisionModelSchema._$name$Timestamp,
      _$instance.timestamp,
      const TomlDateTimeCodec(),
    );
    if (_$v$ExpiresAt != null) {
      _$keyed.encodeValue(
        _$TimestampCollisionModelSchema._$name$ExpiresAt,
        _$v$ExpiresAt,
        const TomlDateTimeCodec(),
      );
    }
    _$keyed.encodeString(
      _$TimestampCollisionModelSchema._$name$RawIsoString,
      _$instance.rawIsoString,
    );
    _$keyed.encodeString(
      _$TimestampCollisionModelSchema._$name$RawLocalDateString,
      _$instance.rawLocalDateString,
    );
    _$keyed.encodeString(
      _$TimestampCollisionModelSchema._$name$RawLocalTimeString,
      _$instance.rawLocalTimeString,
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for LocalDateTimesRecord
// =============================================================================
extension type const _$LocalDateTimesRecordSchema(int _value) {
  // String Name Constants
  static const String _$name$OffsetInstant = 'offsetInstant';
  static const String _$name$LocalWallClock = 'localWallClock';
  static const String _$name$CalendarDay = 'calendarDay';
  static const String _$name$DailyWindow = 'dailyWindow';

  // Key Indices for selectKeyIndex()
  static const int _$key$OffsetInstant = 0;
  static const int _$key$LocalWallClock = 1;
  static const int _$key$CalendarDay = 2;
  static const int _$key$DailyWindow = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$LocalDateTimesRecordSchema._$name$OffsetInstant,
    _$LocalDateTimesRecordSchema._$name$LocalWallClock,
    _$LocalDateTimesRecordSchema._$name$CalendarDay,
    _$LocalDateTimesRecordSchema._$name$DailyWindow,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$LocalDateTimesRecordSchema _$none =
      _$LocalDateTimesRecordSchema(0);
  static const int _$bit$OffsetInstant = 1 << 0;
  static const _$LocalDateTimesRecordSchema _$flag$OffsetInstant =
      _$LocalDateTimesRecordSchema(_$bit$OffsetInstant);
  static const int _$bit$LocalWallClock = 1 << 1;
  static const _$LocalDateTimesRecordSchema _$flag$LocalWallClock =
      _$LocalDateTimesRecordSchema(_$bit$LocalWallClock);
  static const int _$bit$CalendarDay = 1 << 2;
  static const _$LocalDateTimesRecordSchema _$flag$CalendarDay =
      _$LocalDateTimesRecordSchema(_$bit$CalendarDay);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$LocalDateTimesRecordSchema _$golden =
      _$LocalDateTimesRecordSchema(
        _$bit$OffsetInstant | _$bit$LocalWallClock | _$bit$CalendarDay,
      );

  @pragma('vm:prefer-inline')
  _$LocalDateTimesRecordSchema operator |(_$LocalDateTimesRecordSchema other) =>
      _$LocalDateTimesRecordSchema(_value | other._value);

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
    if ((_value & _$bit$OffsetInstant) == 0) {
      _$missing.add(_$name$OffsetInstant);
    }
    if ((_value & _$bit$LocalWallClock) == 0) {
      _$missing.add(_$name$LocalWallClock);
    }
    if ((_value & _$bit$CalendarDay) == 0) {
      _$missing.add(_$name$CalendarDay);
    }
    throw CodableException(
      'Missing required fields for LocalDateTimesRecord: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for LocalDateTimesRecord
// =============================================================================
final class LocalDateTimesRecordCodable
    implements KeyedCodable<LocalDateTimesRecord> {
  const LocalDateTimesRecordCodable();

  @override
  LocalDateTimesRecord decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$LocalDateTimesRecordSchema._$keyOptions,
    );

    DateTime? _$v$OffsetInstant;
    DateTime? _$v$LocalWallClock;
    DateTime? _$v$CalendarDay;
    TomlDateTime? _$v$DailyWindow;
    var _$seen = _$LocalDateTimesRecordSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$LocalDateTimesRecordSchema._$keyOptions,
      )) {
        case _$LocalDateTimesRecordSchema._$key$OffsetInstant:
          if ((_$seen._value &
                  _$LocalDateTimesRecordSchema._$bit$OffsetInstant) !=
              0) {
            throw const CodableException('Duplicate field "offsetInstant"');
          }
          _$v$OffsetInstant = _$keyed.decodeValue(const TomlDateTimeCodec());
          _$seen |= _$LocalDateTimesRecordSchema._$flag$OffsetInstant;
        case _$LocalDateTimesRecordSchema._$key$LocalWallClock:
          if ((_$seen._value &
                  _$LocalDateTimesRecordSchema._$bit$LocalWallClock) !=
              0) {
            throw const CodableException('Duplicate field "localWallClock"');
          }
          _$v$LocalWallClock = _$keyed.decodeValue(const TomlDateTimeCodec());
          _$seen |= _$LocalDateTimesRecordSchema._$flag$LocalWallClock;
        case _$LocalDateTimesRecordSchema._$key$CalendarDay:
          if ((_$seen._value &
                  _$LocalDateTimesRecordSchema._$bit$CalendarDay) !=
              0) {
            throw const CodableException('Duplicate field "calendarDay"');
          }
          _$v$CalendarDay = _$keyed.decodeValue(const TomlDateTimeCodec());
          _$seen |= _$LocalDateTimesRecordSchema._$flag$CalendarDay;
        case _$LocalDateTimesRecordSchema._$key$DailyWindow:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$DailyWindow = null;
          } else {
            _$v$DailyWindow = _$keyed.decodeValue(const TomlDateTimeCodable());
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return LocalDateTimesRecord(
      offsetInstant: _$v$OffsetInstant!,
      localWallClock: _$v$LocalWallClock!,
      calendarDay: _$v$CalendarDay!,
      dailyWindow: _$v$DailyWindow,
    );
  }

  @override
  int encodedFieldCount(LocalDateTimesRecord _$instance) {
    var _$count = 3;
    if (_$instance.dailyWindow != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(LocalDateTimesRecord _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$LocalDateTimesRecordSchema._$name$OffsetInstant,
      _$instance.offsetInstant,
      const TomlDateTimeCodec(),
    );
    _$keyed.encodeValue(
      _$LocalDateTimesRecordSchema._$name$LocalWallClock,
      _$instance.localWallClock,
      const TomlDateTimeCodec(),
    );
    _$keyed.encodeValue(
      _$LocalDateTimesRecordSchema._$name$CalendarDay,
      _$instance.calendarDay,
      const TomlDateTimeCodec(),
    );
    final _$v$DailyWindow = _$instance.dailyWindow;
    if (_$v$DailyWindow != null) {
      _$keyed.encodeValue(
        _$LocalDateTimesRecordSchema._$name$DailyWindow,
        _$v$DailyWindow,
        const TomlDateTimeCodable(),
      );
    }
  }

  @override
  void encode(LocalDateTimesRecord _$instance, Encoder _$encoder) {
    var _$count = 3;
    final _$v$DailyWindow = _$instance.dailyWindow;
    if (_$v$DailyWindow != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeValue(
      _$LocalDateTimesRecordSchema._$name$OffsetInstant,
      _$instance.offsetInstant,
      const TomlDateTimeCodec(),
    );
    _$keyed.encodeValue(
      _$LocalDateTimesRecordSchema._$name$LocalWallClock,
      _$instance.localWallClock,
      const TomlDateTimeCodec(),
    );
    _$keyed.encodeValue(
      _$LocalDateTimesRecordSchema._$name$CalendarDay,
      _$instance.calendarDay,
      const TomlDateTimeCodec(),
    );
    if (_$v$DailyWindow != null) {
      _$keyed.encodeValue(
        _$LocalDateTimesRecordSchema._$name$DailyWindow,
        _$v$DailyWindow,
        const TomlDateTimeCodable(),
      );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NullableElementListModel
// =============================================================================
extension type const _$NullableElementListModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Values = 'values';

  // Key Indices for selectKeyIndex()
  static const int _$key$Values = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NullableElementListModelSchema._$name$Values,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$NullableElementListModelSchema _$none =
      _$NullableElementListModelSchema(0);
  static const int _$bit$Values = 1 << 0;
  static const _$NullableElementListModelSchema _$flag$Values =
      _$NullableElementListModelSchema(_$bit$Values);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$NullableElementListModelSchema _$golden =
      _$NullableElementListModelSchema(_$bit$Values);

  @pragma('vm:prefer-inline')
  _$NullableElementListModelSchema operator |(
    _$NullableElementListModelSchema other,
  ) => _$NullableElementListModelSchema(_value | other._value);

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
    if ((_value & _$bit$Values) == 0) {
      _$missing.add(_$name$Values);
    }
    throw CodableException(
      'Missing required fields for NullableElementListModel: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for NullableElementListModel
// =============================================================================
final class NullableElementListModelCodable
    implements KeyedCodable<NullableElementListModel> {
  const NullableElementListModelCodable();

  @override
  NullableElementListModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NullableElementListModelSchema._$keyOptions,
    );

    List<int?>? _$v$Values;
    var _$seen = _$NullableElementListModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$NullableElementListModelSchema._$keyOptions,
      )) {
        case _$NullableElementListModelSchema._$key$Values:
          if ((_$seen._value & _$NullableElementListModelSchema._$bit$Values) !=
              0) {
            throw const CodableException('Duplicate field "values"');
          }
          _$v$Values = _$keyed.decodeList<int?>(
            Decodable.fromFunction(
              (_$d) => _$d.singleValue().readNullableInt(),
            ),
          );
          _$seen |= _$NullableElementListModelSchema._$flag$Values;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return NullableElementListModel(values: _$v$Values!);
  }

  @override
  int encodedFieldCount(NullableElementListModel _$instance) => 1;

  @override
  void encodeFields(NullableElementListModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeList(
      _$NullableElementListModelSchema._$name$Values,
      _$instance.values,
      Encodable.fromFunction((int? _$item, _$e) {
        _$e.singleValue().encodeNullableInt(_$item);
      }),
    );
  }

  @override
  void encode(NullableElementListModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NullableStringMapModel
// =============================================================================
extension type const _$NullableStringMapModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Scores = 'scores';

  // Key Indices for selectKeyIndex()
  static const int _$key$Scores = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NullableStringMapModelSchema._$name$Scores,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$NullableStringMapModelSchema _$none =
      _$NullableStringMapModelSchema(0);
  static const int _$bit$Scores = 1 << 0;
  static const _$NullableStringMapModelSchema _$flag$Scores =
      _$NullableStringMapModelSchema(_$bit$Scores);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$NullableStringMapModelSchema _$golden =
      _$NullableStringMapModelSchema(_$bit$Scores);

  @pragma('vm:prefer-inline')
  _$NullableStringMapModelSchema operator |(
    _$NullableStringMapModelSchema other,
  ) => _$NullableStringMapModelSchema(_value | other._value);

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
    if ((_value & _$bit$Scores) == 0) {
      _$missing.add(_$name$Scores);
    }
    throw CodableException(
      'Missing required fields for NullableStringMapModel: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for NullableStringMapModel
// =============================================================================
final class NullableStringMapModelCodable
    implements KeyedCodable<NullableStringMapModel> {
  const NullableStringMapModelCodable();

  @override
  NullableStringMapModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NullableStringMapModelSchema._$keyOptions,
    );

    Map<String, int?>? _$v$Scores;
    var _$seen = _$NullableStringMapModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$NullableStringMapModelSchema._$keyOptions,
      )) {
        case _$NullableStringMapModelSchema._$key$Scores:
          if ((_$seen._value & _$NullableStringMapModelSchema._$bit$Scores) !=
              0) {
            throw const CodableException('Duplicate field "scores"');
          }
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, int?>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readNullableInt();
            }
            _$v$Scores = _$m;
          }
          _$seen |= _$NullableStringMapModelSchema._$flag$Scores;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return NullableStringMapModel(scores: _$v$Scores!);
  }

  @override
  int encodedFieldCount(NullableStringMapModel _$instance) => 1;

  @override
  void encodeFields(NullableStringMapModel _$instance, KeyedEncoder _$keyed) {
    {
      final _$k = _$keyed
          .nestedEncoder(_$NullableStringMapModelSchema._$name$Scores)
          .keyed(length: _$instance.scores.length);
      for (final _$entry in _$instance.scores.entries) {
        if (_$entry.value case final _$val1?) {
          _$k.encodeInt(_$entry.key, _$val1);
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
  }

  @override
  void encode(NullableStringMapModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NullableIntMapModel
// =============================================================================
extension type const _$NullableIntMapModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Buckets = 'buckets';

  // Key Indices for selectKeyIndex()
  static const int _$key$Buckets = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NullableIntMapModelSchema._$name$Buckets,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$NullableIntMapModelSchema _$none = _$NullableIntMapModelSchema(
    0,
  );
  static const int _$bit$Buckets = 1 << 0;
  static const _$NullableIntMapModelSchema _$flag$Buckets =
      _$NullableIntMapModelSchema(_$bit$Buckets);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$NullableIntMapModelSchema _$golden =
      _$NullableIntMapModelSchema(_$bit$Buckets);

  @pragma('vm:prefer-inline')
  _$NullableIntMapModelSchema operator |(_$NullableIntMapModelSchema other) =>
      _$NullableIntMapModelSchema(_value | other._value);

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
    if ((_value & _$bit$Buckets) == 0) {
      _$missing.add(_$name$Buckets);
    }
    throw CodableException(
      'Missing required fields for NullableIntMapModel: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for NullableIntMapModel
// =============================================================================
final class NullableIntMapModelCodable
    implements KeyedCodable<NullableIntMapModel> {
  const NullableIntMapModelCodable();

  @override
  NullableIntMapModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NullableIntMapModelSchema._$keyOptions,
    );

    Map<int, int?>? _$v$Buckets;
    var _$seen = _$NullableIntMapModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$NullableIntMapModelSchema._$keyOptions,
      )) {
        case _$NullableIntMapModelSchema._$key$Buckets:
          if ((_$seen._value & _$NullableIntMapModelSchema._$bit$Buckets) !=
              0) {
            throw const CodableException('Duplicate field "buckets"');
          }
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, int?>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              _$m[_$key] = _$mDecoder
                  .valueDecoder()
                  .singleValue()
                  .readNullableInt();
            }
            _$v$Buckets = _$m;
          }
          _$seen |= _$NullableIntMapModelSchema._$flag$Buckets;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return NullableIntMapModel(buckets: _$v$Buckets!);
  }

  @override
  int encodedFieldCount(NullableIntMapModel _$instance) => 1;

  @override
  void encodeFields(NullableIntMapModel _$instance, KeyedEncoder _$keyed) {
    {
      final _$m = _$keyed
          .nestedEncoder(_$NullableIntMapModelSchema._$name$Buckets)
          .map(length: _$instance.buckets.length);
      for (final _$entry in _$instance.buckets.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeNullableInt(_$entry.value);
      }
    }
  }

  @override
  void encode(NullableIntMapModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CompositeMapKeyModel
// =============================================================================
extension type const _$CompositeMapKeyModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Cells = 'cells';

  // Key Indices for selectKeyIndex()
  static const int _$key$Cells = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CompositeMapKeyModelSchema._$name$Cells,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CompositeMapKeyModelSchema _$none =
      _$CompositeMapKeyModelSchema(0);
  static const int _$bit$Cells = 1 << 0;
  static const _$CompositeMapKeyModelSchema _$flag$Cells =
      _$CompositeMapKeyModelSchema(_$bit$Cells);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CompositeMapKeyModelSchema _$golden =
      _$CompositeMapKeyModelSchema(_$bit$Cells);

  @pragma('vm:prefer-inline')
  _$CompositeMapKeyModelSchema operator |(_$CompositeMapKeyModelSchema other) =>
      _$CompositeMapKeyModelSchema(_value | other._value);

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
    if ((_value & _$bit$Cells) == 0) {
      _$missing.add(_$name$Cells);
    }
    throw CodableException(
      'Missing required fields for CompositeMapKeyModel: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for CompositeMapKeyModel
// =============================================================================
final class CompositeMapKeyModelCodable
    implements KeyedCodable<CompositeMapKeyModel> {
  const CompositeMapKeyModelCodable();

  @override
  CompositeMapKeyModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CompositeMapKeyModelSchema._$keyOptions,
    );

    Map<GridCell, String>? _$v$Cells;
    var _$seen = _$CompositeMapKeyModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$CompositeMapKeyModelSchema._$keyOptions,
      )) {
        case _$CompositeMapKeyModelSchema._$key$Cells:
          if ((_$seen._value & _$CompositeMapKeyModelSchema._$bit$Cells) != 0) {
            throw const CodableException('Duplicate field "cells"');
          }
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <GridCell, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = const GridCellCodable().decode(
                _$mDecoder.keyDecoder(),
              );
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$Cells = _$m;
          }
          _$seen |= _$CompositeMapKeyModelSchema._$flag$Cells;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CompositeMapKeyModel(cells: _$v$Cells!);
  }

  @override
  int encodedFieldCount(CompositeMapKeyModel _$instance) => 1;

  @override
  void encodeFields(CompositeMapKeyModel _$instance, KeyedEncoder _$keyed) {
    {
      final _$m = _$keyed
          .nestedEncoder(_$CompositeMapKeyModelSchema._$name$Cells)
          .map(length: _$instance.cells.length);
      for (final _$entry in _$instance.cells.entries) {
        const GridCellCodable().encode(_$entry.key, _$m.keyEncoder());
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
  }

  @override
  void encode(CompositeMapKeyModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for PagedEnvelope
// =============================================================================
extension type const _$PagedEnvelopeSchema(int _value) {
  // String Name Constants
  static const String _$name$Page = 'page';
  static const String _$name$Primary = 'primary';
  static const String _$name$Items = 'items';
  static const String _$name$Tagged = 'tagged';
  static const String _$name$NextPreview = 'nextPreview';

  // Key Indices for selectKeyIndex()
  static const int _$key$Page = 0;
  static const int _$key$Primary = 1;
  static const int _$key$Items = 2;
  static const int _$key$Tagged = 3;
  static const int _$key$NextPreview = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$PagedEnvelopeSchema._$name$Page,
    _$PagedEnvelopeSchema._$name$Primary,
    _$PagedEnvelopeSchema._$name$Items,
    _$PagedEnvelopeSchema._$name$Tagged,
    _$PagedEnvelopeSchema._$name$NextPreview,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$PagedEnvelopeSchema _$none = _$PagedEnvelopeSchema(0);
  static const int _$bit$Page = 1 << 0;
  static const _$PagedEnvelopeSchema _$flag$Page = _$PagedEnvelopeSchema(
    _$bit$Page,
  );
  static const int _$bit$Primary = 1 << 1;
  static const _$PagedEnvelopeSchema _$flag$Primary = _$PagedEnvelopeSchema(
    _$bit$Primary,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PagedEnvelopeSchema _$golden = _$PagedEnvelopeSchema(
    _$bit$Page | _$bit$Primary,
  );

  @pragma('vm:prefer-inline')
  _$PagedEnvelopeSchema operator |(_$PagedEnvelopeSchema other) =>
      _$PagedEnvelopeSchema(_value | other._value);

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
    if ((_value & _$bit$Page) == 0) {
      _$missing.add(_$name$Page);
    }
    if ((_value & _$bit$Primary) == 0) {
      _$missing.add(_$name$Primary);
    }
    throw CodableException(
      'Missing required fields for PagedEnvelope: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for PagedEnvelope
// =============================================================================
final class PagedEnvelopeCodable<T> implements KeyedCodable<PagedEnvelope<T>> {
  final Codable<T> _$t;

  const PagedEnvelopeCodable(this._$t);

  @override
  PagedEnvelope<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$PagedEnvelopeSchema._$keyOptions,
    );

    int? _$v$Page;
    T? _$v$Primary;
    List<T> _$v$Items = const [];
    Map<String, T> _$v$Tagged = const {};
    T? _$v$NextPreview;
    var _$seen = _$PagedEnvelopeSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PagedEnvelopeSchema._$keyOptions)) {
        case _$PagedEnvelopeSchema._$key$Page:
          if ((_$seen._value & _$PagedEnvelopeSchema._$bit$Page) != 0) {
            throw const CodableException('Duplicate field "page"');
          }
          _$v$Page = _$keyed.readInt();
          _$seen |= _$PagedEnvelopeSchema._$flag$Page;
        case _$PagedEnvelopeSchema._$key$Primary:
          if ((_$seen._value & _$PagedEnvelopeSchema._$bit$Primary) != 0) {
            throw const CodableException('Duplicate field "primary"');
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Primary = null as T;
          } else {
            _$v$Primary = _$keyed.decodeValue(this._$t);
          }
          _$seen |= _$PagedEnvelopeSchema._$flag$Primary;
        case _$PagedEnvelopeSchema._$key$Items:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <T>[];
            while (_$u.moveNext()) {
              if (null is T && _$u.isNextNull()) {
                _$u.readNull();
                _$l.add(null as T);
              } else {
                _$l.add(this._$t.decode(_$u.nestedDecoder()));
              }
            }
            _$v$Items = _$l;
          }
        case _$PagedEnvelopeSchema._$key$Tagged:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, T>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              if (null is T && _$k.isNextNull()) {
                _$k.readNull();
                _$m[_$key] = null as T;
              } else {
                _$m[_$key] = this._$t.decode(_$k.nestedDecoder());
              }
            }
            _$v$Tagged = _$m;
          }
        case _$PagedEnvelopeSchema._$key$NextPreview:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$NextPreview = null;
          } else {
            _$v$NextPreview = _$keyed.decodeValue(this._$t);
          }
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen |= _$PagedEnvelopeSchema._$flag$Primary;
    }
    // Inlined fast-path check
    _$seen._$validate();

    return PagedEnvelope<T>(
      page: _$v$Page!,
      primary: _$v$Primary as T,
      items: _$v$Items,
      tagged: _$v$Tagged,
      nextPreview: _$v$NextPreview,
    );
  }

  @override
  int encodedFieldCount(PagedEnvelope<T> _$instance) {
    var _$count = 3;
    if (_$instance.primary != null) _$count++;
    if (_$instance.nextPreview != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(PagedEnvelope<T> _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$PagedEnvelopeSchema._$name$Page, _$instance.page);
    final _$v$Primary = _$instance.primary;
    if (_$v$Primary != null) {
      _$keyed.encodeValue(
        _$PagedEnvelopeSchema._$name$Primary,
        _$v$Primary,
        this._$t,
      );
    }
    _$keyed.encodeList(
      _$PagedEnvelopeSchema._$name$Items,
      _$instance.items,
      Encodable.fromFunction((T _$item, _$e) {
        if (_$item case final _$val0?) {
          this._$t.encode(_$val0, _$e);
        } else {
          _$e.singleValue().encodeNull();
        }
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$PagedEnvelopeSchema._$name$Tagged)
          .keyed(length: _$instance.tagged.length);
      for (final _$entry in _$instance.tagged.entries) {
        if (_$entry.value case final _$val1?) {
          this._$t.encode(_$val1, _$k.nestedEncoder(_$entry.key));
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    final _$v$NextPreview = _$instance.nextPreview;
    if (_$v$NextPreview != null) {
      _$keyed.encodeValue(
        _$PagedEnvelopeSchema._$name$NextPreview,
        _$v$NextPreview,
        this._$t,
      );
    }
  }

  @override
  void encode(PagedEnvelope<T> _$instance, Encoder _$encoder) {
    var _$count = 3;
    final _$v$Primary = _$instance.primary;
    if (_$v$Primary != null) _$count++;
    final _$v$NextPreview = _$instance.nextPreview;
    if (_$v$NextPreview != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(_$PagedEnvelopeSchema._$name$Page, _$instance.page);
    if (_$v$Primary != null) {
      _$keyed.encodeValue(
        _$PagedEnvelopeSchema._$name$Primary,
        _$v$Primary,
        this._$t,
      );
    }
    _$keyed.encodeList(
      _$PagedEnvelopeSchema._$name$Items,
      _$instance.items,
      Encodable.fromFunction((T _$item, _$e) {
        if (_$item case final _$val0?) {
          this._$t.encode(_$val0, _$e);
        } else {
          _$e.singleValue().encodeNull();
        }
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$PagedEnvelopeSchema._$name$Tagged)
          .keyed(length: _$instance.tagged.length);
      for (final _$entry in _$instance.tagged.entries) {
        if (_$entry.value case final _$val1?) {
          this._$t.encode(_$val1, _$k.nestedEncoder(_$entry.key));
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    if (_$v$NextPreview != null) {
      _$keyed.encodeValue(
        _$PagedEnvelopeSchema._$name$NextPreview,
        _$v$NextPreview,
        this._$t,
      );
    }
  }
}

// =============================================================================
// 1. Polymorphic Schema Descriptor for PipelineStage
// =============================================================================
extension type const _$PipelineStageSchema(int _value) {
  static const String _$discriminatorKey = 'kind';
  static const String _$subtype$FetchStage = 'fetch_stage';
  static const String _$subtype$FilterStage = 'filter_expr';
}

// =============================================================================
// 2. Companion Codable for PipelineStage
// =============================================================================
final class PipelineStageCodable implements KeyedCodable<PipelineStage> {
  const PipelineStageCodable();

  @override
  PipelineStage decode(Decoder _$decoder) {
    final _$mapped = _$decoder.mapped();
    if (!_$mapped.containsKey(_$PipelineStageSchema._$discriminatorKey) ||
        _$mapped.isNull(_$PipelineStageSchema._$discriminatorKey)) {
      throw CodableException.missingKey(
        _$PipelineStageSchema._$discriminatorKey,
      );
    }
    final _$discriminator = _$mapped.readString(
      _$PipelineStageSchema._$discriminatorKey,
    );
    return switch (_$discriminator) {
      _$PipelineStageSchema._$subtype$FetchStage =>
        const FetchStageCodable().decode(_$decoder),
      _$PipelineStageSchema._$subtype$FilterStage =>
        const FilterStageCodable().decode(_$decoder),
      _ => throw CodableException.unknownSubtype(
        discriminatorKey: _$PipelineStageSchema._$discriminatorKey,
        subtypeValue: _$discriminator,
      ),
    };
  }

  @override
  int encodedFieldCount(PipelineStage _$instance) => switch (_$instance) {
    final FetchStage _$sub =>
      1 + const FetchStageCodable().encodedFieldCount(_$sub),
    final FilterStage _$sub =>
      1 + const FilterStageCodable().encodedFieldCount(_$sub),
  };

  @override
  void encodeFields(PipelineStage _$instance, KeyedEncoder _$keyed) {
    switch (_$instance) {
      case final FetchStage _$sub:
        _$keyed.encodeString(
          _$PipelineStageSchema._$discriminatorKey,
          _$PipelineStageSchema._$subtype$FetchStage,
        );
        const FetchStageCodable().encodeFields(_$sub, _$keyed);
      case final FilterStage _$sub:
        _$keyed.encodeString(
          _$PipelineStageSchema._$discriminatorKey,
          _$PipelineStageSchema._$subtype$FilterStage,
        );
        const FilterStageCodable().encodeFields(_$sub, _$keyed);
    }
  }

  @override
  void encode(PipelineStage _$instance, Encoder _$encoder) {
    switch (_$instance) {
      case final FetchStage _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const FetchStageCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$PipelineStageSchema._$discriminatorKey,
          _$PipelineStageSchema._$subtype$FetchStage,
        );
        const FetchStageCodable().encodeFields(_$sub, _$keyed);
      case final FilterStage _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const FilterStageCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$PipelineStageSchema._$discriminatorKey,
          _$PipelineStageSchema._$subtype$FilterStage,
        );
        const FilterStageCodable().encodeFields(_$sub, _$keyed);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for FetchStage
// =============================================================================
extension type const _$FetchStageSchema(int _value) {
  // String Name Constants
  static const String _$name$Source = 'source';
  static const String _$name$TimeoutMs = 'timeoutMs';
  static const String _$name$AuthHeader = 'authHeader';

  // Key Indices for selectKeyIndex()
  static const int _$key$Source = 0;
  static const int _$key$TimeoutMs = 1;
  static const int _$key$AuthHeader = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$FetchStageSchema._$name$Source,
    _$FetchStageSchema._$name$TimeoutMs,
    _$FetchStageSchema._$name$AuthHeader,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$FetchStageSchema _$none = _$FetchStageSchema(0);
  static const int _$bit$Source = 1 << 0;
  static const _$FetchStageSchema _$flag$Source = _$FetchStageSchema(
    _$bit$Source,
  );
  static const int _$bit$TimeoutMs = 1 << 1;
  static const _$FetchStageSchema _$flag$TimeoutMs = _$FetchStageSchema(
    _$bit$TimeoutMs,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$FetchStageSchema _$golden = _$FetchStageSchema(
    _$bit$Source | _$bit$TimeoutMs,
  );

  @pragma('vm:prefer-inline')
  _$FetchStageSchema operator |(_$FetchStageSchema other) =>
      _$FetchStageSchema(_value | other._value);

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
    if ((_value & _$bit$Source) == 0) {
      _$missing.add(_$name$Source);
    }
    if ((_value & _$bit$TimeoutMs) == 0) {
      _$missing.add(_$name$TimeoutMs);
    }
    throw CodableException(
      'Missing required fields for FetchStage: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for FetchStage
// =============================================================================
final class FetchStageCodable implements KeyedCodable<FetchStage> {
  const FetchStageCodable();

  @override
  FetchStage decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$FetchStageSchema._$keyOptions);

    LevelC? _$v$Source;
    int? _$v$TimeoutMs;
    String? _$v$AuthHeader;
    var _$seen = _$FetchStageSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$FetchStageSchema._$keyOptions)) {
        case _$FetchStageSchema._$key$Source:
          if ((_$seen._value & _$FetchStageSchema._$bit$Source) != 0) {
            throw const CodableException('Duplicate field "source"');
          }
          _$v$Source = const LevelCCodable().decode(_$keyed.nestedDecoder());
          _$seen |= _$FetchStageSchema._$flag$Source;
        case _$FetchStageSchema._$key$TimeoutMs:
          if ((_$seen._value & _$FetchStageSchema._$bit$TimeoutMs) != 0) {
            throw const CodableException('Duplicate field "timeoutMs"');
          }
          _$v$TimeoutMs = _$keyed.readInt();
          _$seen |= _$FetchStageSchema._$flag$TimeoutMs;
        case _$FetchStageSchema._$key$AuthHeader:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$AuthHeader = null;
          } else {
            _$v$AuthHeader = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return FetchStage(
      source: _$v$Source!,
      timeoutMs: _$v$TimeoutMs!,
      authHeader: _$v$AuthHeader,
    );
  }

  @override
  int encodedFieldCount(FetchStage _$instance) {
    var _$count = 2;
    if (_$instance.authHeader != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(FetchStage _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$FetchStageSchema._$name$Source,
      _$instance.source,
      const LevelCCodable(),
    );
    _$keyed.encodeInt(
      _$FetchStageSchema._$name$TimeoutMs,
      _$instance.timeoutMs,
    );
    final _$v$AuthHeader = _$instance.authHeader;
    if (_$v$AuthHeader != null) {
      _$keyed.encodeString(
        _$FetchStageSchema._$name$AuthHeader,
        _$v$AuthHeader,
      );
    }
  }

  @override
  void encode(FetchStage _$instance, Encoder _$encoder) {
    var _$count = 2;
    final _$v$AuthHeader = _$instance.authHeader;
    if (_$v$AuthHeader != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeValue(
      _$FetchStageSchema._$name$Source,
      _$instance.source,
      const LevelCCodable(),
    );
    _$keyed.encodeInt(
      _$FetchStageSchema._$name$TimeoutMs,
      _$instance.timeoutMs,
    );
    if (_$v$AuthHeader != null) {
      _$keyed.encodeString(
        _$FetchStageSchema._$name$AuthHeader,
        _$v$AuthHeader,
      );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for FilterStage
// =============================================================================
extension type const _$FilterStageSchema(int _value) {
  // String Name Constants
  static const String _$name$Predicates = 'predicates';
  static const String _$name$DropEmpty = 'dropEmpty';

  // Key Indices for selectKeyIndex()
  static const int _$key$Predicates = 0;
  static const int _$key$DropEmpty = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$FilterStageSchema._$name$Predicates,
    _$FilterStageSchema._$name$DropEmpty,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$FilterStageSchema _$none = _$FilterStageSchema(0);
  static const int _$bit$Predicates = 1 << 0;
  static const _$FilterStageSchema _$flag$Predicates = _$FilterStageSchema(
    _$bit$Predicates,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$FilterStageSchema _$golden = _$FilterStageSchema(
    _$bit$Predicates,
  );

  @pragma('vm:prefer-inline')
  _$FilterStageSchema operator |(_$FilterStageSchema other) =>
      _$FilterStageSchema(_value | other._value);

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
    if ((_value & _$bit$Predicates) == 0) {
      _$missing.add(_$name$Predicates);
    }
    throw CodableException(
      'Missing required fields for FilterStage: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for FilterStage
// =============================================================================
final class FilterStageCodable implements KeyedCodable<FilterStage> {
  const FilterStageCodable();

  @override
  FilterStage decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$FilterStageSchema._$keyOptions);

    List<String>? _$v$Predicates;
    bool _$v$DropEmpty = false;
    var _$seen = _$FilterStageSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$FilterStageSchema._$keyOptions)) {
        case _$FilterStageSchema._$key$Predicates:
          if ((_$seen._value & _$FilterStageSchema._$bit$Predicates) != 0) {
            throw const CodableException('Duplicate field "predicates"');
          }
          _$v$Predicates = _$keyed.decodeStringList();
          _$seen |= _$FilterStageSchema._$flag$Predicates;
        case _$FilterStageSchema._$key$DropEmpty:
          _$v$DropEmpty = _$keyed.readBool();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return FilterStage(predicates: _$v$Predicates!, dropEmpty: _$v$DropEmpty);
  }

  @override
  int encodedFieldCount(FilterStage _$instance) => 2;

  @override
  void encodeFields(FilterStage _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeStringList(
      _$FilterStageSchema._$name$Predicates,
      _$instance.predicates,
    );
    _$keyed.encodeBool(
      _$FilterStageSchema._$name$DropEmpty,
      _$instance.dropEmpty,
    );
  }

  @override
  void encode(FilterStage _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Polymorphic Schema Descriptor for StageResult
// =============================================================================
extension type const _$StageResultSchema(int _value) {
  static const String _$discriminatorKey = 'outcome';
  static const String _$subtype$StageOk = 'ok';
  static const String _$subtype$StageFailed = 'failed';
}

// =============================================================================
// 2. Companion Codable for StageResult
// =============================================================================
final class StageResultCodable<T> implements KeyedCodable<StageResult<T>> {
  final Codable<T> _$t;

  const StageResultCodable(this._$t);

  @override
  StageResult<T> decode(Decoder _$decoder) {
    final _$mapped = _$decoder.mapped();
    if (!_$mapped.containsKey(_$StageResultSchema._$discriminatorKey) ||
        _$mapped.isNull(_$StageResultSchema._$discriminatorKey)) {
      throw CodableException.missingKey(_$StageResultSchema._$discriminatorKey);
    }
    final _$discriminator = _$mapped.readString(
      _$StageResultSchema._$discriminatorKey,
    );
    return switch (_$discriminator) {
      _$StageResultSchema._$subtype$StageOk => StageOkCodable<T>(
        this._$t,
      ).decode(_$decoder),
      _$StageResultSchema._$subtype$StageFailed =>
        const StageFailedCodable().decode(_$decoder),
      _ => throw CodableException.unknownSubtype(
        discriminatorKey: _$StageResultSchema._$discriminatorKey,
        subtypeValue: _$discriminator,
      ),
    };
  }

  @override
  int encodedFieldCount(StageResult<T> _$instance) => switch (_$instance) {
    final StageOk<T> _$sub =>
      1 + StageOkCodable<T>(this._$t).encodedFieldCount(_$sub),
    final StageFailed _$sub =>
      1 + const StageFailedCodable().encodedFieldCount(_$sub),
  };

  @override
  void encodeFields(StageResult<T> _$instance, KeyedEncoder _$keyed) {
    switch (_$instance) {
      case final StageOk<T> _$sub:
        _$keyed.encodeString(
          _$StageResultSchema._$discriminatorKey,
          _$StageResultSchema._$subtype$StageOk,
        );
        StageOkCodable<T>(this._$t).encodeFields(_$sub, _$keyed);
      case final StageFailed _$sub:
        _$keyed.encodeString(
          _$StageResultSchema._$discriminatorKey,
          _$StageResultSchema._$subtype$StageFailed,
        );
        const StageFailedCodable().encodeFields(_$sub, _$keyed);
    }
  }

  @override
  void encode(StageResult<T> _$instance, Encoder _$encoder) {
    switch (_$instance) {
      case final StageOk<T> _$sub:
        final _$subCodec = StageOkCodable<T>(this._$t);
        final _$keyed = _$encoder.keyed(
          length: 1 + _$subCodec.encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$StageResultSchema._$discriminatorKey,
          _$StageResultSchema._$subtype$StageOk,
        );
        _$subCodec.encodeFields(_$sub, _$keyed);
      case final StageFailed _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const StageFailedCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$StageResultSchema._$discriminatorKey,
          _$StageResultSchema._$subtype$StageFailed,
        );
        const StageFailedCodable().encodeFields(_$sub, _$keyed);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for StageOk
// =============================================================================
extension type const _$StageOkSchema(int _value) {
  // String Name Constants
  static const String _$name$Data = 'data';
  static const String _$name$ElapsedMs = 'elapsedMs';

  // Key Indices for selectKeyIndex()
  static const int _$key$Data = 0;
  static const int _$key$ElapsedMs = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$StageOkSchema._$name$Data,
    _$StageOkSchema._$name$ElapsedMs,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$StageOkSchema _$none = _$StageOkSchema(0);
  static const int _$bit$Data = 1 << 0;
  static const _$StageOkSchema _$flag$Data = _$StageOkSchema(_$bit$Data);
  static const int _$bit$ElapsedMs = 1 << 1;
  static const _$StageOkSchema _$flag$ElapsedMs = _$StageOkSchema(
    _$bit$ElapsedMs,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$StageOkSchema _$golden = _$StageOkSchema(
    _$bit$Data | _$bit$ElapsedMs,
  );

  @pragma('vm:prefer-inline')
  _$StageOkSchema operator |(_$StageOkSchema other) =>
      _$StageOkSchema(_value | other._value);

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
    if ((_value & _$bit$Data) == 0) {
      _$missing.add(_$name$Data);
    }
    if ((_value & _$bit$ElapsedMs) == 0) {
      _$missing.add(_$name$ElapsedMs);
    }
    throw CodableException(
      'Missing required fields for StageOk: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for StageOk
// =============================================================================
final class StageOkCodable<T> implements KeyedCodable<StageOk<T>> {
  final Codable<T> _$t;

  const StageOkCodable(this._$t);

  @override
  StageOk<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$StageOkSchema._$keyOptions);

    T? _$v$Data;
    int? _$v$ElapsedMs;
    var _$seen = _$StageOkSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$StageOkSchema._$keyOptions)) {
        case _$StageOkSchema._$key$Data:
          if ((_$seen._value & _$StageOkSchema._$bit$Data) != 0) {
            throw const CodableException('Duplicate field "data"');
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Data = null as T;
          } else {
            _$v$Data = _$keyed.decodeValue(this._$t);
          }
          _$seen |= _$StageOkSchema._$flag$Data;
        case _$StageOkSchema._$key$ElapsedMs:
          if ((_$seen._value & _$StageOkSchema._$bit$ElapsedMs) != 0) {
            throw const CodableException('Duplicate field "elapsedMs"');
          }
          _$v$ElapsedMs = _$keyed.readInt();
          _$seen |= _$StageOkSchema._$flag$ElapsedMs;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen |= _$StageOkSchema._$flag$Data;
    }
    // Inlined fast-path check
    _$seen._$validate();

    return StageOk<T>(data: _$v$Data as T, elapsedMs: _$v$ElapsedMs!);
  }

  @override
  int encodedFieldCount(StageOk<T> _$instance) {
    var _$count = 1;
    if (_$instance.data != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(StageOk<T> _$instance, KeyedEncoder _$keyed) {
    final _$v$Data = _$instance.data;
    if (_$v$Data != null) {
      _$keyed.encodeValue(_$StageOkSchema._$name$Data, _$v$Data, this._$t);
    }
    _$keyed.encodeInt(_$StageOkSchema._$name$ElapsedMs, _$instance.elapsedMs);
  }

  @override
  void encode(StageOk<T> _$instance, Encoder _$encoder) {
    var _$count = 1;
    final _$v$Data = _$instance.data;
    if (_$v$Data != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Data != null) {
      _$keyed.encodeValue(_$StageOkSchema._$name$Data, _$v$Data, this._$t);
    }
    _$keyed.encodeInt(_$StageOkSchema._$name$ElapsedMs, _$instance.elapsedMs);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for StageFailed
// =============================================================================
extension type const _$StageFailedSchema(int _value) {
  // String Name Constants
  static const String _$name$ErrorCode = 'errorCode';

  // Key Indices for selectKeyIndex()
  static const int _$key$ErrorCode = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$StageFailedSchema._$name$ErrorCode,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$StageFailedSchema _$none = _$StageFailedSchema(0);
  static const int _$bit$ErrorCode = 1 << 0;
  static const _$StageFailedSchema _$flag$ErrorCode = _$StageFailedSchema(
    _$bit$ErrorCode,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$StageFailedSchema _$golden = _$StageFailedSchema(
    _$bit$ErrorCode,
  );

  @pragma('vm:prefer-inline')
  _$StageFailedSchema operator |(_$StageFailedSchema other) =>
      _$StageFailedSchema(_value | other._value);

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
    if ((_value & _$bit$ErrorCode) == 0) {
      _$missing.add(_$name$ErrorCode);
    }
    throw CodableException(
      'Missing required fields for StageFailed: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for StageFailed
// =============================================================================
final class StageFailedCodable implements KeyedCodable<StageFailed> {
  const StageFailedCodable();

  @override
  StageFailed decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$StageFailedSchema._$keyOptions);

    String? _$v$ErrorCode;
    var _$seen = _$StageFailedSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$StageFailedSchema._$keyOptions)) {
        case _$StageFailedSchema._$key$ErrorCode:
          if ((_$seen._value & _$StageFailedSchema._$bit$ErrorCode) != 0) {
            throw const CodableException('Duplicate field "errorCode"');
          }
          _$v$ErrorCode = _$keyed.readString();
          _$seen |= _$StageFailedSchema._$flag$ErrorCode;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return StageFailed(errorCode: _$v$ErrorCode!);
  }

  @override
  int encodedFieldCount(StageFailed _$instance) => 1;

  @override
  void encodeFields(StageFailed _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$StageFailedSchema._$name$ErrorCode,
      _$instance.errorCode,
    );
  }

  @override
  void encode(StageFailed _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for PipelineManifest
// =============================================================================
extension type const _$PipelineManifestSchema(int _value) {
  // String Name Constants
  static const String _$name$Targets = 'targets';
  static const String _$name$EntryStage = 'entryStage';
  static const String _$name$FallbackStage = 'fallbackStage';
  static const String _$name$Stages = 'stages';
  static const String _$name$StageById = 'stageById';
  static const String _$name$LastRun = 'lastRun';
  static const String _$name$RetryStatus = 'retryStatus';

  // Key Indices for selectKeyIndex()
  static const int _$key$Targets = 0;
  static const int _$key$EntryStage = 1;
  static const int _$key$FallbackStage = 2;
  static const int _$key$Stages = 3;
  static const int _$key$StageById = 4;
  static const int _$key$LastRun = 5;
  static const int _$key$RetryStatus = 6;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$PipelineManifestSchema._$name$Targets,
    _$PipelineManifestSchema._$name$EntryStage,
    _$PipelineManifestSchema._$name$FallbackStage,
    _$PipelineManifestSchema._$name$Stages,
    _$PipelineManifestSchema._$name$StageById,
    _$PipelineManifestSchema._$name$LastRun,
    _$PipelineManifestSchema._$name$RetryStatus,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$PipelineManifestSchema _$none = _$PipelineManifestSchema(0);
  static const int _$bit$Targets = 1 << 0;
  static const _$PipelineManifestSchema _$flag$Targets =
      _$PipelineManifestSchema(_$bit$Targets);
  static const int _$bit$EntryStage = 1 << 1;
  static const _$PipelineManifestSchema _$flag$EntryStage =
      _$PipelineManifestSchema(_$bit$EntryStage);
  static const int _$bit$LastRun = 1 << 2;
  static const _$PipelineManifestSchema _$flag$LastRun =
      _$PipelineManifestSchema(_$bit$LastRun);
  static const int _$bit$RetryStatus = 1 << 3;
  static const _$PipelineManifestSchema _$flag$RetryStatus =
      _$PipelineManifestSchema(_$bit$RetryStatus);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PipelineManifestSchema _$golden = _$PipelineManifestSchema(
    _$bit$Targets | _$bit$EntryStage | _$bit$LastRun | _$bit$RetryStatus,
  );

  @pragma('vm:prefer-inline')
  _$PipelineManifestSchema operator |(_$PipelineManifestSchema other) =>
      _$PipelineManifestSchema(_value | other._value);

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
    if ((_value & _$bit$Targets) == 0) {
      _$missing.add(_$name$Targets);
    }
    if ((_value & _$bit$EntryStage) == 0) {
      _$missing.add(_$name$EntryStage);
    }
    if ((_value & _$bit$LastRun) == 0) {
      _$missing.add(_$name$LastRun);
    }
    if ((_value & _$bit$RetryStatus) == 0) {
      _$missing.add(_$name$RetryStatus);
    }
    throw CodableException(
      'Missing required fields for PipelineManifest: ${_$missing.join(", ")}',
    );
  }

  // Cached Closed Codecs
  static final StageResultCodable<int> _$codec$0 = StageResultCodable<int>(
    Codable<int>.fromFunctions(
      decode: (_$d) {
        final _$res = _$d.singleValue().readInt();
        return _$res;
      },
      encode: (int _$v, _$e) {
        _$e.singleValue().encodeInt(_$v);
      },
    ),
  );
}

// =============================================================================
// 2. Companion Codable for PipelineManifest
// =============================================================================
final class PipelineManifestCodable implements KeyedCodable<PipelineManifest> {
  const PipelineManifestCodable();

  @override
  PipelineManifest decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$PipelineManifestSchema._$keyOptions,
    );

    PagedEnvelope<LevelC>? _$v$Targets;
    PipelineStage? _$v$EntryStage;
    PipelineStage? _$v$FallbackStage;
    List<PipelineStage> _$v$Stages = const [];
    Map<String, PipelineStage> _$v$StageById = const {};
    StageResult<GridCell>? _$v$LastRun;
    StageResult<int>? _$v$RetryStatus;
    var _$seen = _$PipelineManifestSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PipelineManifestSchema._$keyOptions)) {
        case _$PipelineManifestSchema._$key$Targets:
          if ((_$seen._value & _$PipelineManifestSchema._$bit$Targets) != 0) {
            throw const CodableException('Duplicate field "targets"');
          }
          _$v$Targets = const PagedEnvelopeCodable<LevelC>(LevelCCodable())
              .decode(_$keyed.nestedDecoder());
          _$seen |= _$PipelineManifestSchema._$flag$Targets;
        case _$PipelineManifestSchema._$key$EntryStage:
          if ((_$seen._value & _$PipelineManifestSchema._$bit$EntryStage) !=
              0) {
            throw const CodableException('Duplicate field "entryStage"');
          }
          _$v$EntryStage = const PipelineStageCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$PipelineManifestSchema._$flag$EntryStage;
        case _$PipelineManifestSchema._$key$FallbackStage:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$FallbackStage = null;
          } else {
            _$v$FallbackStage = const PipelineStageCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        case _$PipelineManifestSchema._$key$Stages:
          _$v$Stages = const PipelineStageCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$PipelineManifestSchema._$key$StageById:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, PipelineStage>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = const PipelineStageCodable().decode(
                _$k.nestedDecoder(),
              );
            }
            _$v$StageById = _$m;
          }
        case _$PipelineManifestSchema._$key$LastRun:
          if ((_$seen._value & _$PipelineManifestSchema._$bit$LastRun) != 0) {
            throw const CodableException('Duplicate field "lastRun"');
          }
          _$v$LastRun = const StageResultCodable<GridCell>(GridCellCodable())
              .decode(_$keyed.nestedDecoder());
          _$seen |= _$PipelineManifestSchema._$flag$LastRun;
        case _$PipelineManifestSchema._$key$RetryStatus:
          if ((_$seen._value & _$PipelineManifestSchema._$bit$RetryStatus) !=
              0) {
            throw const CodableException('Duplicate field "retryStatus"');
          }
          _$v$RetryStatus = _$PipelineManifestSchema._$codec$0.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$PipelineManifestSchema._$flag$RetryStatus;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return PipelineManifest(
      targets: _$v$Targets!,
      entryStage: _$v$EntryStage!,
      fallbackStage: _$v$FallbackStage,
      stages: _$v$Stages,
      stageById: _$v$StageById,
      lastRun: _$v$LastRun!,
      retryStatus: _$v$RetryStatus!,
    );
  }

  @override
  int encodedFieldCount(PipelineManifest _$instance) {
    var _$count = 6;
    if (_$instance.fallbackStage != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(PipelineManifest _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$PipelineManifestSchema._$name$Targets,
      _$instance.targets,
      const PagedEnvelopeCodable<LevelC>(LevelCCodable()),
    );
    _$keyed.encodeValue(
      _$PipelineManifestSchema._$name$EntryStage,
      _$instance.entryStage,
      const PipelineStageCodable(),
    );
    final _$v$FallbackStage = _$instance.fallbackStage;
    if (_$v$FallbackStage != null) {
      _$keyed.encodeValue(
        _$PipelineManifestSchema._$name$FallbackStage,
        _$v$FallbackStage,
        const PipelineStageCodable(),
      );
    }
    _$keyed.encodeList(
      _$PipelineManifestSchema._$name$Stages,
      _$instance.stages,
      const PipelineStageCodable(),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$PipelineManifestSchema._$name$StageById)
          .keyed(length: _$instance.stageById.length);
      for (final _$entry in _$instance.stageById.entries) {
        const PipelineStageCodable().encode(
          _$entry.value,
          _$k.nestedEncoder(_$entry.key),
        );
      }
    }
    _$keyed.encodeValue(
      _$PipelineManifestSchema._$name$LastRun,
      _$instance.lastRun,
      const StageResultCodable<GridCell>(GridCellCodable()),
    );
    _$keyed.encodeValue(
      _$PipelineManifestSchema._$name$RetryStatus,
      _$instance.retryStatus,
      _$PipelineManifestSchema._$codec$0,
    );
  }

  @override
  void encode(PipelineManifest _$instance, Encoder _$encoder) {
    var _$count = 6;
    final _$v$FallbackStage = _$instance.fallbackStage;
    if (_$v$FallbackStage != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeValue(
      _$PipelineManifestSchema._$name$Targets,
      _$instance.targets,
      const PagedEnvelopeCodable<LevelC>(LevelCCodable()),
    );
    _$keyed.encodeValue(
      _$PipelineManifestSchema._$name$EntryStage,
      _$instance.entryStage,
      const PipelineStageCodable(),
    );
    if (_$v$FallbackStage != null) {
      _$keyed.encodeValue(
        _$PipelineManifestSchema._$name$FallbackStage,
        _$v$FallbackStage,
        const PipelineStageCodable(),
      );
    }
    _$keyed.encodeList(
      _$PipelineManifestSchema._$name$Stages,
      _$instance.stages,
      const PipelineStageCodable(),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$PipelineManifestSchema._$name$StageById)
          .keyed(length: _$instance.stageById.length);
      for (final _$entry in _$instance.stageById.entries) {
        const PipelineStageCodable().encode(
          _$entry.value,
          _$k.nestedEncoder(_$entry.key),
        );
      }
    }
    _$keyed.encodeValue(
      _$PipelineManifestSchema._$name$LastRun,
      _$instance.lastRun,
      const StageResultCodable<GridCell>(GridCellCodable()),
    );
    _$keyed.encodeValue(
      _$PipelineManifestSchema._$name$RetryStatus,
      _$instance.retryStatus,
      _$PipelineManifestSchema._$codec$0,
    );
  }
}
