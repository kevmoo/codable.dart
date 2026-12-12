// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'coordinate.dart';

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
