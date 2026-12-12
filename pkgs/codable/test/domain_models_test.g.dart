// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'domain_models_test.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for Coordinate
// =============================================================================
extension type const _$CoordinateSchema(int _value) {
  // String Name Constants
  static const String _$name$Latitude = 'latitude';
  static const String _$alias$LatitudeLat = 'lat';
  static const String _$name$Longitude = 'longitude';
  static const String _$alias$LongitudeLon = 'lon';

  // Key Indices for selectKeyIndex()
  static const int _$key$Latitude = 0;
  static const int _$aliasKey$LatitudeLat = 1;
  static const int _$key$Longitude = 2;
  static const int _$aliasKey$LongitudeLon = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CoordinateSchema._$name$Latitude,
    _$CoordinateSchema._$alias$LatitudeLat,
    _$CoordinateSchema._$name$Longitude,
    _$CoordinateSchema._$alias$LongitudeLon,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CoordinateSchema _$none = _$CoordinateSchema(0);
  static const int _$bit$Latitude = 1 << 0;
  static const _$CoordinateSchema _$flag$Latitude = _$CoordinateSchema(
    _$bit$Latitude,
  );
  static const int _$bit$Longitude = 1 << 1;
  static const _$CoordinateSchema _$flag$Longitude = _$CoordinateSchema(
    _$bit$Longitude,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CoordinateSchema _$golden = _$CoordinateSchema(
    _$bit$Latitude | _$bit$Longitude,
  );

  @pragma('vm:prefer-inline')
  _$CoordinateSchema operator |(_$CoordinateSchema other) =>
      _$CoordinateSchema(_value | other._value);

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
    throw CodableException(
      'Missing required fields for Coordinate: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for Coordinate
// =============================================================================
final class CoordinateCodable implements KeyedCodable<Coordinate> {
  const CoordinateCodable();

  @override
  Coordinate decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CoordinateSchema._$keyOptions);

    double? _$v$Latitude;
    double? _$v$Longitude;
    var _$seen = _$CoordinateSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CoordinateSchema._$keyOptions)) {
        case _$CoordinateSchema._$key$Latitude:
        case _$CoordinateSchema._$aliasKey$LatitudeLat:
          if ((_$seen._value & _$CoordinateSchema._$bit$Latitude) != 0) {
            throw const CodableException('Duplicate field "latitude"');
          }
          _$v$Latitude = _$keyed.readDouble();
          _$seen |= _$CoordinateSchema._$flag$Latitude;
        case _$CoordinateSchema._$key$Longitude:
        case _$CoordinateSchema._$aliasKey$LongitudeLon:
          if ((_$seen._value & _$CoordinateSchema._$bit$Longitude) != 0) {
            throw const CodableException('Duplicate field "longitude"');
          }
          _$v$Longitude = _$keyed.readDouble();
          _$seen |= _$CoordinateSchema._$flag$Longitude;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return Coordinate(latitude: _$v$Latitude!, longitude: _$v$Longitude!);
  }

  List<Coordinate> decodeList(Decoder _$decoder) {
    final _$flatDoubles = _$decoder.decodeUniformDoubleList(const [
      ['latitude', 'lat'],
      ['longitude', 'lon'],
    ]);
    if (_$flatDoubles != null) {
      final _$count = _$flatDoubles.length ~/ 2;
      return List<Coordinate>.generate(
        _$count,
        (_$i) => Coordinate(
          latitude: _$flatDoubles[_$i * 2 + 0],
          longitude: _$flatDoubles[_$i * 2 + 1],
        ),
        growable: true,
      );
    }

    final _$unkeyed = _$decoder.unkeyed();
    final _$list = <Coordinate>[];
    while (_$unkeyed.moveNext()) {
      _$list.add(decode(_$unkeyed.nestedDecoder()));
    }
    return _$list;
  }

  @override
  int encodedFieldCount(Coordinate _$instance) => 2;

  @override
  void encodeFields(Coordinate _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeDouble(
      _$CoordinateSchema._$name$Latitude,
      _$instance.latitude,
    );
    _$keyed.encodeDouble(
      _$CoordinateSchema._$name$Longitude,
      _$instance.longitude,
    );
  }

  @override
  void encode(Coordinate _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for UserProfile
// =============================================================================
extension type const _$UserProfileSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Email = 'email';
  static const String _$name$Role = 'role';
  static const String _$name$Zip = 'zip';
  static const String _$name$Tags = 'tags';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Email = 1;
  static const int _$key$Role = 2;
  static const int _$key$Zip = 3;
  static const int _$key$Tags = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$UserProfileSchema._$name$Id,
    _$UserProfileSchema._$name$Email,
    _$UserProfileSchema._$name$Role,
    _$UserProfileSchema._$name$Zip,
    _$UserProfileSchema._$name$Tags,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$UserProfileSchema _$none = _$UserProfileSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$UserProfileSchema _$flag$Id = _$UserProfileSchema(_$bit$Id);
  static const int _$bit$Email = 1 << 1;
  static const _$UserProfileSchema _$flag$Email = _$UserProfileSchema(
    _$bit$Email,
  );
  static const int _$bit$Role = 1 << 2;
  static const _$UserProfileSchema _$flag$Role = _$UserProfileSchema(
    _$bit$Role,
  );
  static const int _$bit$Zip = 1 << 3;
  static const _$UserProfileSchema _$flag$Zip = _$UserProfileSchema(_$bit$Zip);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$UserProfileSchema _$golden = _$UserProfileSchema(
    _$bit$Id | _$bit$Email | _$bit$Role | _$bit$Zip,
  );

  @pragma('vm:prefer-inline')
  _$UserProfileSchema operator |(_$UserProfileSchema other) =>
      _$UserProfileSchema(_value | other._value);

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
    if ((_value & _$bit$Email) == 0) {
      _$missing.add(_$name$Email);
    }
    if ((_value & _$bit$Role) == 0) {
      _$missing.add(_$name$Role);
    }
    if ((_value & _$bit$Zip) == 0) {
      _$missing.add(_$name$Zip);
    }
    throw CodableException(
      'Missing required fields for UserProfile: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
    'admin',
    'member',
    'guest',
  ]);
}

// =============================================================================
// 2. Companion Codable for UserProfile
// =============================================================================
final class UserProfileCodable implements KeyedCodable<UserProfile> {
  const UserProfileCodable();

  @override
  UserProfile decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$UserProfileSchema._$keyOptions);

    String? _$v$Id;
    String? _$v$Email;
    UserRole? _$v$Role;
    String? _$v$Zip;
    List<String> _$v$Tags = const [];
    var _$seen = _$UserProfileSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$UserProfileSchema._$keyOptions)) {
        case _$UserProfileSchema._$key$Id:
          if ((_$seen._value & _$UserProfileSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readString();
          _$seen |= _$UserProfileSchema._$flag$Id;
        case _$UserProfileSchema._$key$Email:
          if ((_$seen._value & _$UserProfileSchema._$bit$Email) != 0) {
            throw const CodableException('Duplicate field "email"');
          }
          _$v$Email = _$keyed.readString();
          _$seen |= _$UserProfileSchema._$flag$Email;
        case _$UserProfileSchema._$key$Role:
          if ((_$seen._value & _$UserProfileSchema._$bit$Role) != 0) {
            throw const CodableException('Duplicate field "role"');
          }
          final _$enumIndex = _$keyed.selectStringIndex(
            _$UserProfileSchema._$enum$UserRole,
          );
          if (_$enumIndex >= 0 && _$enumIndex < UserRole.values.length) {
            _$v$Role = UserRole.values[_$enumIndex];
          } else {
            throw const CodableException('Unknown UserRole value');
          }
          _$seen |= _$UserProfileSchema._$flag$Role;
        case _$UserProfileSchema._$key$Zip:
          if ((_$seen._value & _$UserProfileSchema._$bit$Zip) != 0) {
            throw const CodableException('Duplicate field "zip"');
          }
          _$v$Zip = _$keyed.decodeValue(const ZipCodeDecoder());
          _$seen |= _$UserProfileSchema._$flag$Zip;
        case _$UserProfileSchema._$key$Tags:
          _$v$Tags = _$keyed.decodeStringList();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return UserProfile(
      id: _$v$Id!,
      email: _$v$Email!,
      role: _$v$Role!,
      zip: _$v$Zip!,
      tags: _$v$Tags,
    );
  }

  @override
  int encodedFieldCount(UserProfile _$instance) => 5;

  @override
  void encodeFields(UserProfile _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$UserProfileSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(_$UserProfileSchema._$name$Email, _$instance.email);
    _$keyed.encodeString(_$UserProfileSchema._$name$Role, _$instance.role.name);
    _$keyed.encodeValue(
      _$UserProfileSchema._$name$Zip,
      _$instance.zip,
      const ZipCodeDecoder(),
    );
    _$keyed.encodeStringList(_$UserProfileSchema._$name$Tags, _$instance.tags);
  }

  @override
  void encode(UserProfile _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 5));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Car
// =============================================================================
extension type const _$CarSchema(int _value) {
  // String Name Constants
  static const String _$name$MaxSpeed = 'maxSpeed';
  static const String _$name$Doors = 'doors';

  // Key Indices for selectKeyIndex()
  static const int _$key$MaxSpeed = 0;
  static const int _$key$Doors = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CarSchema._$name$MaxSpeed,
    _$CarSchema._$name$Doors,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CarSchema _$none = _$CarSchema(0);
  static const int _$bit$MaxSpeed = 1 << 0;
  static const _$CarSchema _$flag$MaxSpeed = _$CarSchema(_$bit$MaxSpeed);
  static const int _$bit$Doors = 1 << 1;
  static const _$CarSchema _$flag$Doors = _$CarSchema(_$bit$Doors);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CarSchema _$golden = _$CarSchema(_$bit$MaxSpeed | _$bit$Doors);

  @pragma('vm:prefer-inline')
  _$CarSchema operator |(_$CarSchema other) =>
      _$CarSchema(_value | other._value);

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
    if ((_value & _$bit$MaxSpeed) == 0) {
      _$missing.add(_$name$MaxSpeed);
    }
    if ((_value & _$bit$Doors) == 0) {
      _$missing.add(_$name$Doors);
    }
    throw CodableException(
      'Missing required fields for Car: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for Car
// =============================================================================
final class CarCodable implements KeyedCodable<Car> {
  const CarCodable();

  @override
  Car decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CarSchema._$keyOptions);

    int? _$v$MaxSpeed;
    int? _$v$Doors;
    var _$seen = _$CarSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CarSchema._$keyOptions)) {
        case _$CarSchema._$key$MaxSpeed:
          if ((_$seen._value & _$CarSchema._$bit$MaxSpeed) != 0) {
            throw const CodableException('Duplicate field "maxSpeed"');
          }
          _$v$MaxSpeed = _$keyed.readInt();
          _$seen |= _$CarSchema._$flag$MaxSpeed;
        case _$CarSchema._$key$Doors:
          if ((_$seen._value & _$CarSchema._$bit$Doors) != 0) {
            throw const CodableException('Duplicate field "doors"');
          }
          _$v$Doors = _$keyed.readInt();
          _$seen |= _$CarSchema._$flag$Doors;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return Car(maxSpeed: _$v$MaxSpeed!, doors: _$v$Doors!);
  }

  @override
  int encodedFieldCount(Car _$instance) => 2;

  @override
  void encodeFields(Car _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$CarSchema._$name$MaxSpeed, _$instance.maxSpeed);
    _$keyed.encodeInt(_$CarSchema._$name$Doors, _$instance.doors);
  }

  @override
  void encode(Car _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Bicycle
// =============================================================================
extension type const _$BicycleSchema(int _value) {
  // String Name Constants
  static const String _$name$MaxSpeed = 'maxSpeed';
  static const String _$name$HasBell = 'hasBell';

  // Key Indices for selectKeyIndex()
  static const int _$key$MaxSpeed = 0;
  static const int _$key$HasBell = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$BicycleSchema._$name$MaxSpeed,
    _$BicycleSchema._$name$HasBell,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$BicycleSchema _$none = _$BicycleSchema(0);
  static const int _$bit$MaxSpeed = 1 << 0;
  static const _$BicycleSchema _$flag$MaxSpeed = _$BicycleSchema(
    _$bit$MaxSpeed,
  );
  static const int _$bit$HasBell = 1 << 1;
  static const _$BicycleSchema _$flag$HasBell = _$BicycleSchema(_$bit$HasBell);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$BicycleSchema _$golden = _$BicycleSchema(
    _$bit$MaxSpeed | _$bit$HasBell,
  );

  @pragma('vm:prefer-inline')
  _$BicycleSchema operator |(_$BicycleSchema other) =>
      _$BicycleSchema(_value | other._value);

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
    if ((_value & _$bit$MaxSpeed) == 0) {
      _$missing.add(_$name$MaxSpeed);
    }
    if ((_value & _$bit$HasBell) == 0) {
      _$missing.add(_$name$HasBell);
    }
    throw CodableException(
      'Missing required fields for Bicycle: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for Bicycle
// =============================================================================
final class BicycleCodable implements KeyedCodable<Bicycle> {
  const BicycleCodable();

  @override
  Bicycle decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$BicycleSchema._$keyOptions);

    int? _$v$MaxSpeed;
    bool? _$v$HasBell;
    var _$seen = _$BicycleSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$BicycleSchema._$keyOptions)) {
        case _$BicycleSchema._$key$MaxSpeed:
          if ((_$seen._value & _$BicycleSchema._$bit$MaxSpeed) != 0) {
            throw const CodableException('Duplicate field "maxSpeed"');
          }
          _$v$MaxSpeed = _$keyed.readInt();
          _$seen |= _$BicycleSchema._$flag$MaxSpeed;
        case _$BicycleSchema._$key$HasBell:
          if ((_$seen._value & _$BicycleSchema._$bit$HasBell) != 0) {
            throw const CodableException('Duplicate field "hasBell"');
          }
          _$v$HasBell = _$keyed.readBool();
          _$seen |= _$BicycleSchema._$flag$HasBell;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return Bicycle(maxSpeed: _$v$MaxSpeed!, hasBell: _$v$HasBell!);
  }

  @override
  int encodedFieldCount(Bicycle _$instance) => 2;

  @override
  void encodeFields(Bicycle _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$BicycleSchema._$name$MaxSpeed, _$instance.maxSpeed);
    _$keyed.encodeBool(_$BicycleSchema._$name$HasBell, _$instance.hasBell);
  }

  @override
  void encode(Bicycle _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TelemetryPacket
// =============================================================================
extension type const _$TelemetryPacketSchema(int _value) {
  // String Name Constants
  static const String _$name$PacketId = 'packetId';
  static const String _$name$RegionZip = 'regionZip';
  static const String _$name$StatusCode = 'statusCode';
  static const String _$name$Reading = 'reading';
  static const String _$name$Delta = 'delta';
  static const String _$name$History = 'history';
  static const String _$name$Counters = 'counters';
  static const String _$name$Vehicle = 'vehicle';
  static const String _$name$Notes = 'notes';

  // Key Indices for selectKeyIndex()
  static const int _$key$PacketId = 0;
  static const int _$key$RegionZip = 1;
  static const int _$key$StatusCode = 2;
  static const int _$key$Reading = 3;
  static const int _$key$Delta = 4;
  static const int _$key$History = 5;
  static const int _$key$Counters = 6;
  static const int _$key$Vehicle = 7;
  static const int _$key$Notes = 8;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TelemetryPacketSchema._$name$PacketId,
    _$TelemetryPacketSchema._$name$RegionZip,
    _$TelemetryPacketSchema._$name$StatusCode,
    _$TelemetryPacketSchema._$name$Reading,
    _$TelemetryPacketSchema._$name$Delta,
    _$TelemetryPacketSchema._$name$History,
    _$TelemetryPacketSchema._$name$Counters,
    _$TelemetryPacketSchema._$name$Vehicle,
    _$TelemetryPacketSchema._$name$Notes,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TelemetryPacketSchema _$none = _$TelemetryPacketSchema(0);
  static const int _$bit$PacketId = 1 << 0;
  static const _$TelemetryPacketSchema _$flag$PacketId =
      _$TelemetryPacketSchema(_$bit$PacketId);
  static const int _$bit$RegionZip = 1 << 1;
  static const _$TelemetryPacketSchema _$flag$RegionZip =
      _$TelemetryPacketSchema(_$bit$RegionZip);
  static const int _$bit$StatusCode = 1 << 2;
  static const _$TelemetryPacketSchema _$flag$StatusCode =
      _$TelemetryPacketSchema(_$bit$StatusCode);
  static const int _$bit$Reading = 1 << 3;
  static const _$TelemetryPacketSchema _$flag$Reading = _$TelemetryPacketSchema(
    _$bit$Reading,
  );
  static const int _$bit$Vehicle = 1 << 4;
  static const _$TelemetryPacketSchema _$flag$Vehicle = _$TelemetryPacketSchema(
    _$bit$Vehicle,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TelemetryPacketSchema _$golden = _$TelemetryPacketSchema(
    _$bit$PacketId |
        _$bit$RegionZip |
        _$bit$StatusCode |
        _$bit$Reading |
        _$bit$Vehicle,
  );

  @pragma('vm:prefer-inline')
  _$TelemetryPacketSchema operator |(_$TelemetryPacketSchema other) =>
      _$TelemetryPacketSchema(_value | other._value);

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
    if ((_value & _$bit$PacketId) == 0) {
      _$missing.add(_$name$PacketId);
    }
    if ((_value & _$bit$RegionZip) == 0) {
      _$missing.add(_$name$RegionZip);
    }
    if ((_value & _$bit$StatusCode) == 0) {
      _$missing.add(_$name$StatusCode);
    }
    if ((_value & _$bit$Reading) == 0) {
      _$missing.add(_$name$Reading);
    }
    if ((_value & _$bit$Vehicle) == 0) {
      _$missing.add(_$name$Vehicle);
    }
    throw CodableException(
      'Missing required fields for TelemetryPacket: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for TelemetryPacket
// =============================================================================
final class TelemetryPacketCodable implements KeyedCodable<TelemetryPacket> {
  const TelemetryPacketCodable();

  @override
  TelemetryPacket decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TelemetryPacketSchema._$keyOptions,
    );

    String? _$v$PacketId;
    String? _$v$RegionZip;
    String? _$v$StatusCode;
    num? _$v$Reading;
    num? _$v$Delta;
    List<num> _$v$History = const [];
    Map<String, num> _$v$Counters = const {};
    Vehicle? _$v$Vehicle;
    String? _$v$Notes;
    var _$seen = _$TelemetryPacketSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TelemetryPacketSchema._$keyOptions)) {
        case _$TelemetryPacketSchema._$key$PacketId:
          if ((_$seen._value & _$TelemetryPacketSchema._$bit$PacketId) != 0) {
            throw const CodableException('Duplicate field "packetId"');
          }
          _$v$PacketId = _$keyed.decodeValue(const FlexibleIdDecoder());
          _$seen |= _$TelemetryPacketSchema._$flag$PacketId;
        case _$TelemetryPacketSchema._$key$RegionZip:
          if ((_$seen._value & _$TelemetryPacketSchema._$bit$RegionZip) != 0) {
            throw const CodableException('Duplicate field "regionZip"');
          }
          _$v$RegionZip = _$keyed.decodeValue(const ZipCodeDecoder());
          _$seen |= _$TelemetryPacketSchema._$flag$RegionZip;
        case _$TelemetryPacketSchema._$key$StatusCode:
          if ((_$seen._value & _$TelemetryPacketSchema._$bit$StatusCode) != 0) {
            throw const CodableException('Duplicate field "statusCode"');
          }
          _$v$StatusCode = _$keyed.readString();
          _$seen |= _$TelemetryPacketSchema._$flag$StatusCode;
        case _$TelemetryPacketSchema._$key$Reading:
          if ((_$seen._value & _$TelemetryPacketSchema._$bit$Reading) != 0) {
            throw const CodableException('Duplicate field "reading"');
          }
          _$v$Reading = _$keyed.readNum();
          _$seen |= _$TelemetryPacketSchema._$flag$Reading;
        case _$TelemetryPacketSchema._$key$Delta:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Delta = null;
          } else {
            _$v$Delta = _$keyed.readNum();
          }
        case _$TelemetryPacketSchema._$key$History:
          _$v$History = _$keyed.decodeList<num>(
            Decodable.fromFunction((_$d) => _$d.singleValue().readNum()),
          );
        case _$TelemetryPacketSchema._$key$Counters:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, num>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readNum();
            }
            _$v$Counters = _$m;
          }
        case _$TelemetryPacketSchema._$key$Vehicle:
          if ((_$seen._value & _$TelemetryPacketSchema._$bit$Vehicle) != 0) {
            throw const CodableException('Duplicate field "vehicle"');
          }
          _$v$Vehicle = _$keyed.decodeValue(const VehicleSuperDecodable());
          _$seen |= _$TelemetryPacketSchema._$flag$Vehicle;
        case _$TelemetryPacketSchema._$key$Notes:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Notes = null;
          } else {
            _$v$Notes = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return TelemetryPacket(
      packetId: _$v$PacketId!,
      regionZip: _$v$RegionZip!,
      statusCode: _$v$StatusCode!,
      reading: _$v$Reading!,
      delta: _$v$Delta,
      history: _$v$History,
      counters: _$v$Counters,
      vehicle: _$v$Vehicle!,
      notes: _$v$Notes,
    );
  }

  @override
  int encodedFieldCount(TelemetryPacket _$instance) {
    var _$count = 7;
    if (_$instance.delta != null) _$count++;
    if (_$instance.notes != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(TelemetryPacket _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$TelemetryPacketSchema._$name$PacketId,
      _$instance.packetId,
    );
    _$keyed.encodeValue(
      _$TelemetryPacketSchema._$name$RegionZip,
      _$instance.regionZip,
      const ZipCodeDecoder(),
    );
    _$keyed.encodeValue(
      _$TelemetryPacketSchema._$name$StatusCode,
      _$instance.statusCode,
      const UpperCodeEncoder(),
    );
    switch (_$instance.reading) {
      case final int _$v:
        _$keyed.encodeInt(_$TelemetryPacketSchema._$name$Reading, _$v);
      case final _$v:
        _$keyed.encodeDouble(
          _$TelemetryPacketSchema._$name$Reading,
          _$v.toDouble(),
        );
    }
    final _$v$Delta = _$instance.delta;
    if (_$v$Delta != null) {
      switch (_$v$Delta) {
        case final int _$v:
          _$keyed.encodeInt(_$TelemetryPacketSchema._$name$Delta, _$v);
        case final _$v:
          _$keyed.encodeDouble(
            _$TelemetryPacketSchema._$name$Delta,
            _$v.toDouble(),
          );
      }
    }
    _$keyed.encodeList(
      _$TelemetryPacketSchema._$name$History,
      _$instance.history,
      Encodable.fromFunction((num _$item, _$e) {
        switch (_$item) {
          case final int _$v:
            _$e.singleValue().encodeInt(_$v);
          case final _$v:
            _$e.singleValue().encodeDouble(_$v.toDouble());
        }
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$TelemetryPacketSchema._$name$Counters)
          .keyed(length: _$instance.counters.length);
      for (final _$entry in _$instance.counters.entries) {
        switch (_$entry.value) {
          case final int _$v:
            _$k.encodeInt(_$entry.key, _$v);
          case final _$v:
            _$k.encodeDouble(_$entry.key, _$v.toDouble());
        }
      }
    }
    _$keyed.encodeValue(
      _$TelemetryPacketSchema._$name$Vehicle,
      _$instance.vehicle,
      const VehicleCodable(),
    );
    final _$v$Notes = _$instance.notes;
    if (_$v$Notes != null) {
      _$keyed.encodeString(_$TelemetryPacketSchema._$name$Notes, _$v$Notes);
    }
  }

  @override
  void encode(TelemetryPacket _$instance, Encoder _$encoder) {
    var _$count = 7;
    final _$v$Delta = _$instance.delta;
    if (_$v$Delta != null) _$count++;
    final _$v$Notes = _$instance.notes;
    if (_$v$Notes != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(
      _$TelemetryPacketSchema._$name$PacketId,
      _$instance.packetId,
    );
    _$keyed.encodeValue(
      _$TelemetryPacketSchema._$name$RegionZip,
      _$instance.regionZip,
      const ZipCodeDecoder(),
    );
    _$keyed.encodeValue(
      _$TelemetryPacketSchema._$name$StatusCode,
      _$instance.statusCode,
      const UpperCodeEncoder(),
    );
    switch (_$instance.reading) {
      case final int _$v:
        _$keyed.encodeInt(_$TelemetryPacketSchema._$name$Reading, _$v);
      case final _$v:
        _$keyed.encodeDouble(
          _$TelemetryPacketSchema._$name$Reading,
          _$v.toDouble(),
        );
    }
    if (_$v$Delta != null) {
      switch (_$v$Delta) {
        case final int _$v:
          _$keyed.encodeInt(_$TelemetryPacketSchema._$name$Delta, _$v);
        case final _$v:
          _$keyed.encodeDouble(
            _$TelemetryPacketSchema._$name$Delta,
            _$v.toDouble(),
          );
      }
    }
    _$keyed.encodeList(
      _$TelemetryPacketSchema._$name$History,
      _$instance.history,
      Encodable.fromFunction((num _$item, _$e) {
        switch (_$item) {
          case final int _$v:
            _$e.singleValue().encodeInt(_$v);
          case final _$v:
            _$e.singleValue().encodeDouble(_$v.toDouble());
        }
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$TelemetryPacketSchema._$name$Counters)
          .keyed(length: _$instance.counters.length);
      for (final _$entry in _$instance.counters.entries) {
        switch (_$entry.value) {
          case final int _$v:
            _$k.encodeInt(_$entry.key, _$v);
          case final _$v:
            _$k.encodeDouble(_$entry.key, _$v.toDouble());
        }
      }
    }
    _$keyed.encodeValue(
      _$TelemetryPacketSchema._$name$Vehicle,
      _$instance.vehicle,
      const VehicleCodable(),
    );
    if (_$v$Notes != null) {
      _$keyed.encodeString(_$TelemetryPacketSchema._$name$Notes, _$v$Notes);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for UserWithLocation
// =============================================================================
extension type const _$UserWithLocationSchema(int _value) {
  // String Name Constants
  static const String _$name$Profile = 'profile';
  static const String _$name$Location = 'location';

  // Key Indices for selectKeyIndex()
  static const int _$key$Profile = 0;
  static const int _$key$Location = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$UserWithLocationSchema._$name$Profile,
    _$UserWithLocationSchema._$name$Location,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$UserWithLocationSchema _$none = _$UserWithLocationSchema(0);
  static const int _$bit$Profile = 1 << 0;
  static const _$UserWithLocationSchema _$flag$Profile =
      _$UserWithLocationSchema(_$bit$Profile);
  static const int _$bit$Location = 1 << 1;
  static const _$UserWithLocationSchema _$flag$Location =
      _$UserWithLocationSchema(_$bit$Location);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$UserWithLocationSchema _$golden = _$UserWithLocationSchema(
    _$bit$Profile | _$bit$Location,
  );

  @pragma('vm:prefer-inline')
  _$UserWithLocationSchema operator |(_$UserWithLocationSchema other) =>
      _$UserWithLocationSchema(_value | other._value);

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
    if ((_value & _$bit$Profile) == 0) {
      _$missing.add(_$name$Profile);
    }
    if ((_value & _$bit$Location) == 0) {
      _$missing.add(_$name$Location);
    }
    throw CodableException(
      'Missing required fields for UserWithLocation: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for UserWithLocation
// =============================================================================
final class UserWithLocationCodable implements KeyedCodable<UserWithLocation> {
  const UserWithLocationCodable();

  @override
  UserWithLocation decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$UserWithLocationSchema._$keyOptions,
    );

    UserProfile? _$v$Profile;
    Coordinate? _$v$Location;
    var _$seen = _$UserWithLocationSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$UserWithLocationSchema._$keyOptions)) {
        case _$UserWithLocationSchema._$key$Profile:
          if ((_$seen._value & _$UserWithLocationSchema._$bit$Profile) != 0) {
            throw const CodableException('Duplicate field "profile"');
          }
          _$v$Profile = const UserProfileCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$UserWithLocationSchema._$flag$Profile;
        case _$UserWithLocationSchema._$key$Location:
          if ((_$seen._value & _$UserWithLocationSchema._$bit$Location) != 0) {
            throw const CodableException('Duplicate field "location"');
          }
          _$v$Location = const CoordinateCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$UserWithLocationSchema._$flag$Location;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return UserWithLocation(profile: _$v$Profile!, location: _$v$Location!);
  }

  @override
  int encodedFieldCount(UserWithLocation _$instance) => 2;

  @override
  void encodeFields(UserWithLocation _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$UserWithLocationSchema._$name$Profile,
      _$instance.profile,
      const UserProfileCodable(),
    );
    _$keyed.encodeValue(
      _$UserWithLocationSchema._$name$Location,
      _$instance.location,
      const CoordinateCodable(),
    );
  }

  @override
  void encode(UserWithLocation _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}
