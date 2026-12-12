// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'polymorphic_example.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Polymorphic Schema Descriptor for Vehicle
// =============================================================================
extension type const _$VehicleSchema(int _value) {
  static const String _$discriminatorKey = 'type';
  static const String _$subtype$Car = 'car';
  static const String _$subtype$Bicycle = 'bicycle';
  static const String _$subtype$CargoVan = 'cargo_van';
}

// =============================================================================
// 2. Companion Codable for Vehicle
// =============================================================================
final class VehicleCodable implements KeyedCodable<Vehicle> {
  const VehicleCodable();

  @override
  Vehicle decode(Decoder _$decoder) {
    final _$mapped = _$decoder.mapped();
    if (!_$mapped.containsKey(_$VehicleSchema._$discriminatorKey) ||
        _$mapped.isNull(_$VehicleSchema._$discriminatorKey)) {
      throw CodableException.missingKey(_$VehicleSchema._$discriminatorKey);
    }
    final _$discriminator = _$mapped.readString(
      _$VehicleSchema._$discriminatorKey,
    );
    return switch (_$discriminator) {
      _$VehicleSchema._$subtype$Car => const CarCodable().decode(_$decoder),
      _$VehicleSchema._$subtype$Bicycle => const BicycleCodable().decode(
        _$decoder,
      ),
      _$VehicleSchema._$subtype$CargoVan => const CargoVanCodable().decode(
        _$decoder,
      ),
      _ => throw CodableException.unknownSubtype(
        discriminatorKey: _$VehicleSchema._$discriminatorKey,
        subtypeValue: _$discriminator,
      ),
    };
  }

  @override
  int encodedFieldCount(Vehicle _$instance) => switch (_$instance) {
    final Car _$sub => 1 + const CarCodable().encodedFieldCount(_$sub),
    final Bicycle _$sub => 1 + const BicycleCodable().encodedFieldCount(_$sub),
    final CargoVan _$sub =>
      1 + const CargoVanCodable().encodedFieldCount(_$sub),
  };

  @override
  void encodeFields(Vehicle _$instance, KeyedEncoder _$keyed) {
    switch (_$instance) {
      case final Car _$sub:
        _$keyed.encodeString(
          _$VehicleSchema._$discriminatorKey,
          _$VehicleSchema._$subtype$Car,
        );
        const CarCodable().encodeFields(_$sub, _$keyed);
      case final Bicycle _$sub:
        _$keyed.encodeString(
          _$VehicleSchema._$discriminatorKey,
          _$VehicleSchema._$subtype$Bicycle,
        );
        const BicycleCodable().encodeFields(_$sub, _$keyed);
      case final CargoVan _$sub:
        _$keyed.encodeString(
          _$VehicleSchema._$discriminatorKey,
          _$VehicleSchema._$subtype$CargoVan,
        );
        const CargoVanCodable().encodeFields(_$sub, _$keyed);
    }
  }

  @override
  void encode(Vehicle _$instance, Encoder _$encoder) {
    switch (_$instance) {
      case final Car _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const CarCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$VehicleSchema._$discriminatorKey,
          _$VehicleSchema._$subtype$Car,
        );
        const CarCodable().encodeFields(_$sub, _$keyed);
      case final Bicycle _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const BicycleCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$VehicleSchema._$discriminatorKey,
          _$VehicleSchema._$subtype$Bicycle,
        );
        const BicycleCodable().encodeFields(_$sub, _$keyed);
      case final CargoVan _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const CargoVanCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$VehicleSchema._$discriminatorKey,
          _$VehicleSchema._$subtype$CargoVan,
        );
        const CargoVanCodable().encodeFields(_$sub, _$keyed);
    }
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
// 1. Unified Schema Descriptor for CargoVan
// =============================================================================
extension type const _$CargoVanSchema(int _value) {
  // String Name Constants
  static const String _$name$MaxSpeed = 'maxSpeed';
  static const String _$name$PayloadTons = 'payloadTons';

  // Key Indices for selectKeyIndex()
  static const int _$key$MaxSpeed = 0;
  static const int _$key$PayloadTons = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CargoVanSchema._$name$MaxSpeed,
    _$CargoVanSchema._$name$PayloadTons,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CargoVanSchema _$none = _$CargoVanSchema(0);
  static const int _$bit$MaxSpeed = 1 << 0;
  static const _$CargoVanSchema _$flag$MaxSpeed = _$CargoVanSchema(
    _$bit$MaxSpeed,
  );
  static const int _$bit$PayloadTons = 1 << 1;
  static const _$CargoVanSchema _$flag$PayloadTons = _$CargoVanSchema(
    _$bit$PayloadTons,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CargoVanSchema _$golden = _$CargoVanSchema(
    _$bit$MaxSpeed | _$bit$PayloadTons,
  );

  @pragma('vm:prefer-inline')
  _$CargoVanSchema operator |(_$CargoVanSchema other) =>
      _$CargoVanSchema(_value | other._value);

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
    if ((_value & _$bit$PayloadTons) == 0) {
      _$missing.add(_$name$PayloadTons);
    }
    throw CodableException(
      'Missing required fields for CargoVan: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for CargoVan
// =============================================================================
final class CargoVanCodable implements KeyedCodable<CargoVan> {
  const CargoVanCodable();

  @override
  CargoVan decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CargoVanSchema._$keyOptions);

    int? _$v$MaxSpeed;
    double? _$v$PayloadTons;
    var _$seen = _$CargoVanSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CargoVanSchema._$keyOptions)) {
        case _$CargoVanSchema._$key$MaxSpeed:
          if ((_$seen._value & _$CargoVanSchema._$bit$MaxSpeed) != 0) {
            throw const CodableException('Duplicate field "maxSpeed"');
          }
          _$v$MaxSpeed = _$keyed.readInt();
          _$seen |= _$CargoVanSchema._$flag$MaxSpeed;
        case _$CargoVanSchema._$key$PayloadTons:
          if ((_$seen._value & _$CargoVanSchema._$bit$PayloadTons) != 0) {
            throw const CodableException('Duplicate field "payloadTons"');
          }
          _$v$PayloadTons = _$keyed.readDouble();
          _$seen |= _$CargoVanSchema._$flag$PayloadTons;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CargoVan(maxSpeed: _$v$MaxSpeed!, payloadTons: _$v$PayloadTons!);
  }

  @override
  int encodedFieldCount(CargoVan _$instance) => 2;

  @override
  void encodeFields(CargoVan _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$CargoVanSchema._$name$MaxSpeed, _$instance.maxSpeed);
    _$keyed.encodeDouble(
      _$CargoVanSchema._$name$PayloadTons,
      _$instance.payloadTons,
    );
  }

  @override
  void encode(CargoVan _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}
