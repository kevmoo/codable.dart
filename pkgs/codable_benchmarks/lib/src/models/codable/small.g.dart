// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'small.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for SmallLocation
// =============================================================================
extension type const _$SmallLocationSchema(int _value) {
  // String Name Constants
  static const String _$name$Latitude = 'latitude';
  static const String _$name$Longitude = 'longitude';
  static const String _$name$City = 'city';
  static const String _$name$Country = 'country';

  // Key Indices for selectKeyIndex()
  static const int _$key$Latitude = 0;
  static const int _$key$Longitude = 1;
  static const int _$key$City = 2;
  static const int _$key$Country = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$SmallLocationSchema._$name$Latitude,
    _$SmallLocationSchema._$name$Longitude,
    _$SmallLocationSchema._$name$City,
    _$SmallLocationSchema._$name$Country,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$SmallLocationSchema _$none = _$SmallLocationSchema(0);
  static const int _$bit$Latitude = 1 << 0;
  static const _$SmallLocationSchema _$flag$Latitude = _$SmallLocationSchema(
    _$bit$Latitude,
  );
  static const int _$bit$Longitude = 1 << 1;
  static const _$SmallLocationSchema _$flag$Longitude = _$SmallLocationSchema(
    _$bit$Longitude,
  );
  static const int _$bit$City = 1 << 2;
  static const _$SmallLocationSchema _$flag$City = _$SmallLocationSchema(
    _$bit$City,
  );
  static const int _$bit$Country = 1 << 3;
  static const _$SmallLocationSchema _$flag$Country = _$SmallLocationSchema(
    _$bit$Country,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$SmallLocationSchema _$golden = _$SmallLocationSchema(
    _$bit$Latitude | _$bit$Longitude | _$bit$City | _$bit$Country,
  );

  @pragma('vm:prefer-inline')
  _$SmallLocationSchema operator |(_$SmallLocationSchema other) =>
      _$SmallLocationSchema(_value | other._value);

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
    if ((_value & _$bit$Latitude) == 0) {
      _$missing.add(_$name$Latitude);
    }
    if ((_value & _$bit$Longitude) == 0) {
      _$missing.add(_$name$Longitude);
    }
    if ((_value & _$bit$City) == 0) {
      _$missing.add(_$name$City);
    }
    if ((_value & _$bit$Country) == 0) {
      _$missing.add(_$name$Country);
    }
    throw CodableException(
      'Missing required fields for SmallLocation: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for SmallLocation
// =============================================================================
final class SmallLocationCodable implements KeyedCodable<SmallLocation> {
  const SmallLocationCodable();

  @override
  SmallLocation decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$SmallLocationSchema._$keyOptions,
    );

    double? _$v$Latitude;
    double? _$v$Longitude;
    String? _$v$City;
    String? _$v$Country;
    var _$seen = _$SmallLocationSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SmallLocationSchema._$keyOptions)) {
        case _$SmallLocationSchema._$key$Latitude:
          if ((_$seen._value & _$SmallLocationSchema._$bit$Latitude) != 0) {
            throw const CodableException('Duplicate field "latitude"');
          }
          _$v$Latitude = _$keyed.readDouble();
          _$seen |= _$SmallLocationSchema._$flag$Latitude;
        case _$SmallLocationSchema._$key$Longitude:
          if ((_$seen._value & _$SmallLocationSchema._$bit$Longitude) != 0) {
            throw const CodableException('Duplicate field "longitude"');
          }
          _$v$Longitude = _$keyed.readDouble();
          _$seen |= _$SmallLocationSchema._$flag$Longitude;
        case _$SmallLocationSchema._$key$City:
          if ((_$seen._value & _$SmallLocationSchema._$bit$City) != 0) {
            throw const CodableException('Duplicate field "city"');
          }
          _$v$City = _$keyed.readString();
          _$seen |= _$SmallLocationSchema._$flag$City;
        case _$SmallLocationSchema._$key$Country:
          if ((_$seen._value & _$SmallLocationSchema._$bit$Country) != 0) {
            throw const CodableException('Duplicate field "country"');
          }
          _$v$Country = _$keyed.readString();
          _$seen |= _$SmallLocationSchema._$flag$Country;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return SmallLocation(
      latitude: _$v$Latitude!,
      longitude: _$v$Longitude!,
      city: _$v$City!,
      country: _$v$Country!,
    );
  }

  @override
  int encodedFieldCount(SmallLocation _$instance) => 4;

  @override
  void encodeFields(SmallLocation _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeDouble(
      _$SmallLocationSchema._$name$Latitude,
      _$instance.latitude,
    );
    _$keyed.encodeDouble(
      _$SmallLocationSchema._$name$Longitude,
      _$instance.longitude,
    );
    _$keyed.encodeString(_$SmallLocationSchema._$name$City, _$instance.city);
    _$keyed.encodeString(
      _$SmallLocationSchema._$name$Country,
      _$instance.country,
    );
  }

  @override
  void encode(SmallLocation _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 4));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for SmallMetadata
// =============================================================================
extension type const _$SmallMetadataSchema(int _value) {
  // String Name Constants
  static const String _$name$LoginCount = 'loginCount';
  static const String _$name$LastLogin = 'lastLogin';
  static const String _$name$Location = 'location';

  // Key Indices for selectKeyIndex()
  static const int _$key$LoginCount = 0;
  static const int _$key$LastLogin = 1;
  static const int _$key$Location = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$SmallMetadataSchema._$name$LoginCount,
    _$SmallMetadataSchema._$name$LastLogin,
    _$SmallMetadataSchema._$name$Location,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$SmallMetadataSchema _$none = _$SmallMetadataSchema(0);
  static const int _$bit$LoginCount = 1 << 0;
  static const _$SmallMetadataSchema _$flag$LoginCount = _$SmallMetadataSchema(
    _$bit$LoginCount,
  );
  static const int _$bit$LastLogin = 1 << 1;
  static const _$SmallMetadataSchema _$flag$LastLogin = _$SmallMetadataSchema(
    _$bit$LastLogin,
  );
  static const int _$bit$Location = 1 << 2;
  static const _$SmallMetadataSchema _$flag$Location = _$SmallMetadataSchema(
    _$bit$Location,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$SmallMetadataSchema _$golden = _$SmallMetadataSchema(
    _$bit$LoginCount | _$bit$LastLogin | _$bit$Location,
  );

  @pragma('vm:prefer-inline')
  _$SmallMetadataSchema operator |(_$SmallMetadataSchema other) =>
      _$SmallMetadataSchema(_value | other._value);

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
    if ((_value & _$bit$LoginCount) == 0) {
      _$missing.add(_$name$LoginCount);
    }
    if ((_value & _$bit$LastLogin) == 0) {
      _$missing.add(_$name$LastLogin);
    }
    if ((_value & _$bit$Location) == 0) {
      _$missing.add(_$name$Location);
    }
    throw CodableException(
      'Missing required fields for SmallMetadata: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for SmallMetadata
// =============================================================================
final class SmallMetadataCodable implements KeyedCodable<SmallMetadata> {
  const SmallMetadataCodable();

  @override
  SmallMetadata decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$SmallMetadataSchema._$keyOptions,
    );

    int? _$v$LoginCount;
    String? _$v$LastLogin;
    SmallLocation? _$v$Location;
    var _$seen = _$SmallMetadataSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SmallMetadataSchema._$keyOptions)) {
        case _$SmallMetadataSchema._$key$LoginCount:
          if ((_$seen._value & _$SmallMetadataSchema._$bit$LoginCount) != 0) {
            throw const CodableException('Duplicate field "loginCount"');
          }
          _$v$LoginCount = _$keyed.readInt();
          _$seen |= _$SmallMetadataSchema._$flag$LoginCount;
        case _$SmallMetadataSchema._$key$LastLogin:
          if ((_$seen._value & _$SmallMetadataSchema._$bit$LastLogin) != 0) {
            throw const CodableException('Duplicate field "lastLogin"');
          }
          _$v$LastLogin = _$keyed.readString();
          _$seen |= _$SmallMetadataSchema._$flag$LastLogin;
        case _$SmallMetadataSchema._$key$Location:
          if ((_$seen._value & _$SmallMetadataSchema._$bit$Location) != 0) {
            throw const CodableException('Duplicate field "location"');
          }
          _$v$Location = const SmallLocationCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$SmallMetadataSchema._$flag$Location;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return SmallMetadata(
      loginCount: _$v$LoginCount!,
      lastLogin: _$v$LastLogin!,
      location: _$v$Location!,
    );
  }

  @override
  int encodedFieldCount(SmallMetadata _$instance) => 3;

  @override
  void encodeFields(SmallMetadata _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(
      _$SmallMetadataSchema._$name$LoginCount,
      _$instance.loginCount,
    );
    _$keyed.encodeString(
      _$SmallMetadataSchema._$name$LastLogin,
      _$instance.lastLogin,
    );
    _$keyed.encodeValue(
      _$SmallMetadataSchema._$name$Location,
      _$instance.location,
      const SmallLocationCodable(),
    );
  }

  @override
  void encode(SmallMetadata _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for SmallDocument
// =============================================================================
extension type const _$SmallDocumentSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Uuid = 'uuid';
  static const String _$name$Name = 'name';
  static const String _$name$Email = 'email';
  static const String _$name$IsActive = 'isActive';
  static const String _$name$Balance = 'balance';
  static const String _$name$Age = 'age';
  static const String _$name$Roles = 'roles';
  static const String _$name$Metadata = 'metadata';
  static const String _$name$Tags = 'tags';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Uuid = 1;
  static const int _$key$Name = 2;
  static const int _$key$Email = 3;
  static const int _$key$IsActive = 4;
  static const int _$key$Balance = 5;
  static const int _$key$Age = 6;
  static const int _$key$Roles = 7;
  static const int _$key$Metadata = 8;
  static const int _$key$Tags = 9;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$SmallDocumentSchema._$name$Id,
    _$SmallDocumentSchema._$name$Uuid,
    _$SmallDocumentSchema._$name$Name,
    _$SmallDocumentSchema._$name$Email,
    _$SmallDocumentSchema._$name$IsActive,
    _$SmallDocumentSchema._$name$Balance,
    _$SmallDocumentSchema._$name$Age,
    _$SmallDocumentSchema._$name$Roles,
    _$SmallDocumentSchema._$name$Metadata,
    _$SmallDocumentSchema._$name$Tags,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$SmallDocumentSchema _$none = _$SmallDocumentSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$SmallDocumentSchema _$flag$Id = _$SmallDocumentSchema(
    _$bit$Id,
  );
  static const int _$bit$Uuid = 1 << 1;
  static const _$SmallDocumentSchema _$flag$Uuid = _$SmallDocumentSchema(
    _$bit$Uuid,
  );
  static const int _$bit$Name = 1 << 2;
  static const _$SmallDocumentSchema _$flag$Name = _$SmallDocumentSchema(
    _$bit$Name,
  );
  static const int _$bit$Email = 1 << 3;
  static const _$SmallDocumentSchema _$flag$Email = _$SmallDocumentSchema(
    _$bit$Email,
  );
  static const int _$bit$IsActive = 1 << 4;
  static const _$SmallDocumentSchema _$flag$IsActive = _$SmallDocumentSchema(
    _$bit$IsActive,
  );
  static const int _$bit$Balance = 1 << 5;
  static const _$SmallDocumentSchema _$flag$Balance = _$SmallDocumentSchema(
    _$bit$Balance,
  );
  static const int _$bit$Age = 1 << 6;
  static const _$SmallDocumentSchema _$flag$Age = _$SmallDocumentSchema(
    _$bit$Age,
  );
  static const int _$bit$Roles = 1 << 7;
  static const _$SmallDocumentSchema _$flag$Roles = _$SmallDocumentSchema(
    _$bit$Roles,
  );
  static const int _$bit$Metadata = 1 << 8;
  static const _$SmallDocumentSchema _$flag$Metadata = _$SmallDocumentSchema(
    _$bit$Metadata,
  );
  static const int _$bit$Tags = 1 << 9;
  static const _$SmallDocumentSchema _$flag$Tags = _$SmallDocumentSchema(
    _$bit$Tags,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$SmallDocumentSchema _$golden = _$SmallDocumentSchema(
    _$bit$Id |
        _$bit$Uuid |
        _$bit$Name |
        _$bit$Email |
        _$bit$IsActive |
        _$bit$Balance |
        _$bit$Age |
        _$bit$Roles |
        _$bit$Metadata |
        _$bit$Tags,
  );

  @pragma('vm:prefer-inline')
  _$SmallDocumentSchema operator |(_$SmallDocumentSchema other) =>
      _$SmallDocumentSchema(_value | other._value);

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
    if ((_value & _$bit$Uuid) == 0) {
      _$missing.add(_$name$Uuid);
    }
    if ((_value & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    if ((_value & _$bit$Email) == 0) {
      _$missing.add(_$name$Email);
    }
    if ((_value & _$bit$IsActive) == 0) {
      _$missing.add(_$name$IsActive);
    }
    if ((_value & _$bit$Balance) == 0) {
      _$missing.add(_$name$Balance);
    }
    if ((_value & _$bit$Age) == 0) {
      _$missing.add(_$name$Age);
    }
    if ((_value & _$bit$Roles) == 0) {
      _$missing.add(_$name$Roles);
    }
    if ((_value & _$bit$Metadata) == 0) {
      _$missing.add(_$name$Metadata);
    }
    if ((_value & _$bit$Tags) == 0) {
      _$missing.add(_$name$Tags);
    }
    throw CodableException(
      'Missing required fields for SmallDocument: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for SmallDocument
// =============================================================================
final class SmallDocumentCodable implements KeyedCodable<SmallDocument> {
  const SmallDocumentCodable();

  @override
  SmallDocument decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$SmallDocumentSchema._$keyOptions,
    );

    int? _$v$Id;
    String? _$v$Uuid;
    String? _$v$Name;
    String? _$v$Email;
    bool? _$v$IsActive;
    double? _$v$Balance;
    int? _$v$Age;
    List<String>? _$v$Roles;
    SmallMetadata? _$v$Metadata;
    List<String>? _$v$Tags;
    var _$seen = _$SmallDocumentSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SmallDocumentSchema._$keyOptions)) {
        case _$SmallDocumentSchema._$key$Id:
          if ((_$seen._value & _$SmallDocumentSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen |= _$SmallDocumentSchema._$flag$Id;
        case _$SmallDocumentSchema._$key$Uuid:
          if ((_$seen._value & _$SmallDocumentSchema._$bit$Uuid) != 0) {
            throw const CodableException('Duplicate field "uuid"');
          }
          _$v$Uuid = _$keyed.readString();
          _$seen |= _$SmallDocumentSchema._$flag$Uuid;
        case _$SmallDocumentSchema._$key$Name:
          if ((_$seen._value & _$SmallDocumentSchema._$bit$Name) != 0) {
            throw const CodableException('Duplicate field "name"');
          }
          _$v$Name = _$keyed.readString();
          _$seen |= _$SmallDocumentSchema._$flag$Name;
        case _$SmallDocumentSchema._$key$Email:
          if ((_$seen._value & _$SmallDocumentSchema._$bit$Email) != 0) {
            throw const CodableException('Duplicate field "email"');
          }
          _$v$Email = _$keyed.readString();
          _$seen |= _$SmallDocumentSchema._$flag$Email;
        case _$SmallDocumentSchema._$key$IsActive:
          if ((_$seen._value & _$SmallDocumentSchema._$bit$IsActive) != 0) {
            throw const CodableException('Duplicate field "isActive"');
          }
          _$v$IsActive = _$keyed.readBool();
          _$seen |= _$SmallDocumentSchema._$flag$IsActive;
        case _$SmallDocumentSchema._$key$Balance:
          if ((_$seen._value & _$SmallDocumentSchema._$bit$Balance) != 0) {
            throw const CodableException('Duplicate field "balance"');
          }
          _$v$Balance = _$keyed.readDouble();
          _$seen |= _$SmallDocumentSchema._$flag$Balance;
        case _$SmallDocumentSchema._$key$Age:
          if ((_$seen._value & _$SmallDocumentSchema._$bit$Age) != 0) {
            throw const CodableException('Duplicate field "age"');
          }
          _$v$Age = _$keyed.readInt();
          _$seen |= _$SmallDocumentSchema._$flag$Age;
        case _$SmallDocumentSchema._$key$Roles:
          if ((_$seen._value & _$SmallDocumentSchema._$bit$Roles) != 0) {
            throw const CodableException('Duplicate field "roles"');
          }
          _$v$Roles = _$keyed.decodeStringList();
          _$seen |= _$SmallDocumentSchema._$flag$Roles;
        case _$SmallDocumentSchema._$key$Metadata:
          if ((_$seen._value & _$SmallDocumentSchema._$bit$Metadata) != 0) {
            throw const CodableException('Duplicate field "metadata"');
          }
          _$v$Metadata = const SmallMetadataCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$SmallDocumentSchema._$flag$Metadata;
        case _$SmallDocumentSchema._$key$Tags:
          if ((_$seen._value & _$SmallDocumentSchema._$bit$Tags) != 0) {
            throw const CodableException('Duplicate field "tags"');
          }
          _$v$Tags = _$keyed.decodeStringList();
          _$seen |= _$SmallDocumentSchema._$flag$Tags;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return SmallDocument(
      id: _$v$Id!,
      uuid: _$v$Uuid!,
      name: _$v$Name!,
      email: _$v$Email!,
      isActive: _$v$IsActive!,
      balance: _$v$Balance!,
      age: _$v$Age!,
      roles: _$v$Roles!,
      metadata: _$v$Metadata!,
      tags: _$v$Tags!,
    );
  }

  @override
  int encodedFieldCount(SmallDocument _$instance) => 10;

  @override
  void encodeFields(SmallDocument _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$SmallDocumentSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(_$SmallDocumentSchema._$name$Uuid, _$instance.uuid);
    _$keyed.encodeString(_$SmallDocumentSchema._$name$Name, _$instance.name);
    _$keyed.encodeString(_$SmallDocumentSchema._$name$Email, _$instance.email);
    _$keyed.encodeBool(
      _$SmallDocumentSchema._$name$IsActive,
      _$instance.isActive,
    );
    _$keyed.encodeDouble(
      _$SmallDocumentSchema._$name$Balance,
      _$instance.balance,
    );
    _$keyed.encodeInt(_$SmallDocumentSchema._$name$Age, _$instance.age);
    _$keyed.encodeStringList(
      _$SmallDocumentSchema._$name$Roles,
      _$instance.roles,
    );
    _$keyed.encodeValue(
      _$SmallDocumentSchema._$name$Metadata,
      _$instance.metadata,
      const SmallMetadataCodable(),
    );
    _$keyed.encodeStringList(
      _$SmallDocumentSchema._$name$Tags,
      _$instance.tags,
    );
  }

  @override
  void encode(SmallDocument _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 10));
  }
}
