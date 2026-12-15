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
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$SensorCoordinateSchema._$name$Rack,
    _$SensorCoordinateSchema._$name$Slot,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Rack = 1 << 0;
  static const int _$bit$Slot = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Rack | _$bit$Slot;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Rack) == 0) {
      _$missing.add(_$name$Rack);
    }
    if ((_$seen0 & _$bit$Slot) == 0) {
      _$missing.add(_$name$Slot);
    }
    throw CodableException(
      'Missing required fields for SensorCoordinate: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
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
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SensorCoordinateSchema._$keyOptions)) {
        case _$SensorCoordinateSchema._$key$Rack:
          if ((_$seen0 & _$SensorCoordinateSchema._$bit$Rack) != 0) {
            throw const CodableException(
              'Duplicate field "rack"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Rack = _$keyed.readInt();
          _$seen0 |= _$SensorCoordinateSchema._$bit$Rack;
        case _$SensorCoordinateSchema._$key$Slot:
          if ((_$seen0 & _$SensorCoordinateSchema._$bit$Slot) != 0) {
            throw const CodableException(
              'Duplicate field "slot"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Slot = _$keyed.readInt();
          _$seen0 |= _$SensorCoordinateSchema._$bit$Slot;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$SensorCoordinateSchema._$validate(_$seen0);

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
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$SensorBatchSchema._$name$BatchId,
    _$SensorBatchSchema._$name$RawSample,
    _$SensorBatchSchema._$name$Readings,
    _$SensorBatchSchema._$name$CalibrationOffsets,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$BatchId = 1 << 0;
  static const int _$bit$RawSample = 1 << 1;
  static const int _$bit$Readings = 1 << 2;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$BatchId | _$bit$RawSample | _$bit$Readings;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$BatchId) == 0) {
      _$missing.add(_$name$BatchId);
    }
    if ((_$seen0 & _$bit$RawSample) == 0) {
      _$missing.add(_$name$RawSample);
    }
    if ((_$seen0 & _$bit$Readings) == 0) {
      _$missing.add(_$name$Readings);
    }
    throw CodableException(
      'Missing required fields for SensorBatch: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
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
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SensorBatchSchema._$keyOptions)) {
        case _$SensorBatchSchema._$key$BatchId:
          if ((_$seen0 & _$SensorBatchSchema._$bit$BatchId) != 0) {
            throw const CodableException(
              'Duplicate field "batchId"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$BatchId = _$keyed.readInt();
          _$seen0 |= _$SensorBatchSchema._$bit$BatchId;
        case _$SensorBatchSchema._$key$RawSample:
          if ((_$seen0 & _$SensorBatchSchema._$bit$RawSample) != 0) {
            throw const CodableException(
              'Duplicate field "rawSample"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$RawSample = _$keyed.readBytes();
          _$seen0 |= _$SensorBatchSchema._$bit$RawSample;
        case _$SensorBatchSchema._$key$Readings:
          if ((_$seen0 & _$SensorBatchSchema._$bit$Readings) != 0) {
            throw const CodableException(
              'Duplicate field "readings"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Readings = _$keyed.decodeFloat64List();
          _$seen0 |= _$SensorBatchSchema._$bit$Readings;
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
    _$SensorBatchSchema._$validate(_$seen0);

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
