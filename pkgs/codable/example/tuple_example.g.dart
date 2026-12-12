// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'tuple_example.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for CoordinatePair
// =============================================================================
extension type const _$CoordinatePairSchema(int _value) {
  // String Name Constants
  static const String _$name$Location = 'location';

  // Key Indices for selectKeyIndex()
  static const int _$key$Location = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CoordinatePairSchema._$name$Location,
  ]);
}

// =============================================================================
// 2. Companion Codable for CoordinatePair
// =============================================================================
final class CoordinatePairCodable implements KeyedCodable<CoordinatePair> {
  const CoordinatePairCodable();

  @override
  CoordinatePair decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CoordinatePairSchema._$keyOptions,
    );

    Float64List? _$v$Location;
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CoordinatePairSchema._$keyOptions)) {
        case _$CoordinatePairSchema._$key$Location:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Location = null;
          } else {
            _$v$Location = _$keyed.decodeFloat64List();
            if (_$v$Location.length != 2) {
              throw CodableException(
                'Expected tuple of length 2 for "location", got ${_$v$Location.length}',
                actualValue: _$v$Location.length,
              );
            }
          }
        default:
          _$keyed.skipValue();
      }
    }

    return CoordinatePair(location: _$v$Location);
  }

  @override
  int encodedFieldCount(CoordinatePair _$instance) {
    var _$count = 0;
    if (_$instance.location != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(CoordinatePair _$instance, KeyedEncoder _$keyed) {
    final _$v$Location = _$instance.location;
    if (_$v$Location != null) {
      _$keyed.encodeDoubleList(
        _$CoordinatePairSchema._$name$Location,
        _$v$Location,
      );
    }
  }

  @override
  void encode(CoordinatePair _$instance, Encoder _$encoder) {
    var _$count = 0;
    final _$v$Location = _$instance.location;
    if (_$v$Location != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Location != null) {
      _$keyed.encodeDoubleList(
        _$CoordinatePairSchema._$name$Location,
        _$v$Location,
      );
    }
  }
}
