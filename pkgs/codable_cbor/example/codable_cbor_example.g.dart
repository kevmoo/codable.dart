// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'codable_cbor_example.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for SensorCoordinate
// =============================================================================
extension type const _$SensorCoordinateSchema(int _value) {
  // String Name Constants
  static const String _$name$Rack = 'rack';
  static const String _$name$Slot = 'slot';

  // Key Indices for selectKeyIndex()
  static const int _$key$Rack = 0;
  static const int _$key$Slot = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$SensorCoordinateSchema._$name$Rack,
    _$SensorCoordinateSchema._$name$Slot,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$SensorCoordinateSchema _$none = _$SensorCoordinateSchema(0);
  static const int _$bit$Rack = 1 << 0;
  static const _$SensorCoordinateSchema _$flag$Rack = _$SensorCoordinateSchema(
    _$bit$Rack,
  );
  static const int _$bit$Slot = 1 << 1;
  static const _$SensorCoordinateSchema _$flag$Slot = _$SensorCoordinateSchema(
    _$bit$Slot,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$SensorCoordinateSchema _$golden = _$SensorCoordinateSchema(
    _$bit$Rack | _$bit$Slot,
  );

  @pragma('vm:prefer-inline')
  _$SensorCoordinateSchema operator |(_$SensorCoordinateSchema other) =>
      _$SensorCoordinateSchema(_value | other._value);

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
    if ((_value & _$bit$Rack) == 0) {
      _$missing.add(_$name$Rack);
    }
    if ((_value & _$bit$Slot) == 0) {
      _$missing.add(_$name$Slot);
    }
    throw CodableException(
      'Missing required fields for SensorCoordinate: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for SensorCoordinate
// =============================================================================
final class SensorCoordinateCodable implements KeyedCodable<SensorCoordinate> {
  const SensorCoordinateCodable();

  @override
  SensorCoordinate decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$SensorCoordinateSchema._$keyOptions,
    );

    int? _$v$Rack;
    int? _$v$Slot;
    var _$seen = _$SensorCoordinateSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SensorCoordinateSchema._$keyOptions)) {
        case _$SensorCoordinateSchema._$key$Rack:
          if ((_$seen._value & _$SensorCoordinateSchema._$bit$Rack) != 0) {
            throw const CodableException('Duplicate field "rack"');
          }
          _$v$Rack = _$keyed.readInt();
          _$seen |= _$SensorCoordinateSchema._$flag$Rack;
        case _$SensorCoordinateSchema._$key$Slot:
          if ((_$seen._value & _$SensorCoordinateSchema._$bit$Slot) != 0) {
            throw const CodableException('Duplicate field "slot"');
          }
          _$v$Slot = _$keyed.readInt();
          _$seen |= _$SensorCoordinateSchema._$flag$Slot;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return SensorCoordinate(_$v$Rack!, _$v$Slot!);
  }

  @override
  int encodedFieldCount(SensorCoordinate _$instance) => 2;

  @override
  void encodeFields(SensorCoordinate _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$SensorCoordinateSchema._$name$Rack, _$instance.rack);
    _$keyed.encodeInt(_$SensorCoordinateSchema._$name$Slot, _$instance.slot);
  }

  @override
  void encode(SensorCoordinate _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for SensorBatch
// =============================================================================
extension type const _$SensorBatchSchema(int _value) {
  // String Name Constants
  static const String _$name$BatchId = 'batchId';
  static const String _$name$RawSample = 'rawSample';
  static const String _$name$Readings = 'readings';
  static const String _$name$CalibrationOffsets = 'calibrationOffsets';

  // Key Indices for selectKeyIndex()
  static const int _$key$BatchId = 0;
  static const int _$key$RawSample = 1;
  static const int _$key$Readings = 2;
  static const int _$key$CalibrationOffsets = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$SensorBatchSchema._$name$BatchId,
    _$SensorBatchSchema._$name$RawSample,
    _$SensorBatchSchema._$name$Readings,
    _$SensorBatchSchema._$name$CalibrationOffsets,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$SensorBatchSchema _$none = _$SensorBatchSchema(0);
  static const int _$bit$BatchId = 1 << 0;
  static const _$SensorBatchSchema _$flag$BatchId = _$SensorBatchSchema(
    _$bit$BatchId,
  );
  static const int _$bit$RawSample = 1 << 1;
  static const _$SensorBatchSchema _$flag$RawSample = _$SensorBatchSchema(
    _$bit$RawSample,
  );
  static const int _$bit$Readings = 1 << 2;
  static const _$SensorBatchSchema _$flag$Readings = _$SensorBatchSchema(
    _$bit$Readings,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$SensorBatchSchema _$golden = _$SensorBatchSchema(
    _$bit$BatchId | _$bit$RawSample | _$bit$Readings,
  );

  @pragma('vm:prefer-inline')
  _$SensorBatchSchema operator |(_$SensorBatchSchema other) =>
      _$SensorBatchSchema(_value | other._value);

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
    if ((_value & _$bit$BatchId) == 0) {
      _$missing.add(_$name$BatchId);
    }
    if ((_value & _$bit$RawSample) == 0) {
      _$missing.add(_$name$RawSample);
    }
    if ((_value & _$bit$Readings) == 0) {
      _$missing.add(_$name$Readings);
    }
    throw CodableException(
      'Missing required fields for SensorBatch: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for SensorBatch
// =============================================================================
final class SensorBatchCodable implements KeyedCodable<SensorBatch> {
  const SensorBatchCodable();

  @override
  SensorBatch decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$SensorBatchSchema._$keyOptions);

    int? _$v$BatchId;
    Uint8List? _$v$RawSample;
    Float64List? _$v$Readings;
    Map<SensorCoordinate, double> _$v$CalibrationOffsets = const {};
    var _$seen = _$SensorBatchSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SensorBatchSchema._$keyOptions)) {
        case _$SensorBatchSchema._$key$BatchId:
          if ((_$seen._value & _$SensorBatchSchema._$bit$BatchId) != 0) {
            throw const CodableException('Duplicate field "batchId"');
          }
          _$v$BatchId = _$keyed.readInt();
          _$seen |= _$SensorBatchSchema._$flag$BatchId;
        case _$SensorBatchSchema._$key$RawSample:
          if ((_$seen._value & _$SensorBatchSchema._$bit$RawSample) != 0) {
            throw const CodableException('Duplicate field "rawSample"');
          }
          _$v$RawSample = _$keyed.readBytes();
          _$seen |= _$SensorBatchSchema._$flag$RawSample;
        case _$SensorBatchSchema._$key$Readings:
          if ((_$seen._value & _$SensorBatchSchema._$bit$Readings) != 0) {
            throw const CodableException('Duplicate field "readings"');
          }
          _$v$Readings = _$keyed.decodeFloat64List();
          _$seen |= _$SensorBatchSchema._$flag$Readings;
        case _$SensorBatchSchema._$key$CalibrationOffsets:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <SensorCoordinate, double>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = const SensorCoordinateCodable().decode(
                _$mDecoder.keyDecoder(),
              );
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readDouble();
            }
            _$v$CalibrationOffsets = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return SensorBatch(
      batchId: _$v$BatchId!,
      rawSample: _$v$RawSample!,
      readings: _$v$Readings!,
      calibrationOffsets: _$v$CalibrationOffsets,
    );
  }

  @override
  int encodedFieldCount(SensorBatch _$instance) => 4;

  @override
  void encodeFields(SensorBatch _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$SensorBatchSchema._$name$BatchId, _$instance.batchId);
    _$keyed.encodeBytes(
      _$SensorBatchSchema._$name$RawSample,
      _$instance.rawSample,
    );
    _$keyed.encodeDoubleList(
      _$SensorBatchSchema._$name$Readings,
      _$instance.readings,
    );
    {
      final _$m = _$keyed
          .nestedEncoder(_$SensorBatchSchema._$name$CalibrationOffsets)
          .map(length: _$instance.calibrationOffsets.length);
      for (final _$entry in _$instance.calibrationOffsets.entries) {
        const SensorCoordinateCodable().encode(_$entry.key, _$m.keyEncoder());
        _$m.valueEncoder().singleValue().encodeDouble(_$entry.value);
      }
    }
  }

  @override
  void encode(SensorBatch _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 4));
  }
}
