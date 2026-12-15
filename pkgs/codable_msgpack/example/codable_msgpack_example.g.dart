// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'codable_msgpack_example.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for TelemetryCoordinate
// =============================================================================
extension type const _$TelemetryCoordinateSchema(int _value) {
  // String Name Constants
  static const String _$name$Rack = 'rack';
  static const String _$name$Slot = 'slot';

  // Key Indices for selectKeyIndex()
  static const int _$key$Rack = 0;
  static const int _$key$Slot = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$TelemetryCoordinateSchema._$name$Rack,
    _$TelemetryCoordinateSchema._$name$Slot,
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
      'Missing required fields for TelemetryCoordinate: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for TelemetryCoordinate
// =============================================================================
final class TelemetryCoordinateCodable
    implements KeyedCodable<TelemetryCoordinate> {
  const TelemetryCoordinateCodable();

  @override
  TelemetryCoordinate decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TelemetryCoordinateSchema._$keyOptions,
    );

    int? _$v$Rack;
    int? _$v$Slot;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$TelemetryCoordinateSchema._$keyOptions,
      )) {
        case _$TelemetryCoordinateSchema._$key$Rack:
          if ((_$seen0 & _$TelemetryCoordinateSchema._$bit$Rack) != 0) {
            throw const CodableException(
              'Duplicate field "rack"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Rack = _$keyed.readInt();
          _$seen0 |= _$TelemetryCoordinateSchema._$bit$Rack;
        case _$TelemetryCoordinateSchema._$key$Slot:
          if ((_$seen0 & _$TelemetryCoordinateSchema._$bit$Slot) != 0) {
            throw const CodableException(
              'Duplicate field "slot"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Slot = _$keyed.readInt();
          _$seen0 |= _$TelemetryCoordinateSchema._$bit$Slot;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$TelemetryCoordinateSchema._$validate(_$seen0);

    return TelemetryCoordinate(_$v$Rack!, _$v$Slot!);
  }

  @override
  int encodedFieldCount(TelemetryCoordinate _$instance) => 2;

  @override
  void encodeFields(TelemetryCoordinate _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$TelemetryCoordinateSchema._$name$Rack, _$instance.rack);
    _$keyed.encodeInt(_$TelemetryCoordinateSchema._$name$Slot, _$instance.slot);
  }

  @override
  void encode(TelemetryCoordinate _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TelemetryBatch
// =============================================================================
extension type const _$TelemetryBatchSchema(int _value) {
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
    _$TelemetryBatchSchema._$name$BatchId,
    _$TelemetryBatchSchema._$name$RawSample,
    _$TelemetryBatchSchema._$name$Readings,
    _$TelemetryBatchSchema._$name$CalibrationOffsets,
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
      'Missing required fields for TelemetryBatch: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for TelemetryBatch
// =============================================================================
final class TelemetryBatchCodable implements KeyedCodable<TelemetryBatch> {
  const TelemetryBatchCodable();

  @override
  TelemetryBatch decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TelemetryBatchSchema._$keyOptions,
    );

    int? _$v$BatchId;
    Uint8List? _$v$RawSample;
    Float64List? _$v$Readings;
    Map<TelemetryCoordinate, double> _$v$CalibrationOffsets = const {};
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TelemetryBatchSchema._$keyOptions)) {
        case _$TelemetryBatchSchema._$key$BatchId:
          if ((_$seen0 & _$TelemetryBatchSchema._$bit$BatchId) != 0) {
            throw const CodableException(
              'Duplicate field "batchId"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$BatchId = _$keyed.readInt();
          _$seen0 |= _$TelemetryBatchSchema._$bit$BatchId;
        case _$TelemetryBatchSchema._$key$RawSample:
          if ((_$seen0 & _$TelemetryBatchSchema._$bit$RawSample) != 0) {
            throw const CodableException(
              'Duplicate field "rawSample"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$RawSample = _$keyed.readBytes();
          _$seen0 |= _$TelemetryBatchSchema._$bit$RawSample;
        case _$TelemetryBatchSchema._$key$Readings:
          if ((_$seen0 & _$TelemetryBatchSchema._$bit$Readings) != 0) {
            throw const CodableException(
              'Duplicate field "readings"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Readings = _$keyed.decodeFloat64List();
          _$seen0 |= _$TelemetryBatchSchema._$bit$Readings;
        case _$TelemetryBatchSchema._$key$CalibrationOffsets:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <TelemetryCoordinate, double>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = const TelemetryCoordinateCodable().decode(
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
    _$TelemetryBatchSchema._$validate(_$seen0);

    return TelemetryBatch(
      batchId: _$v$BatchId!,
      rawSample: _$v$RawSample!,
      readings: _$v$Readings!,
      calibrationOffsets: _$v$CalibrationOffsets,
    );
  }

  @override
  int encodedFieldCount(TelemetryBatch _$instance) => 4;

  @override
  void encodeFields(TelemetryBatch _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(
      _$TelemetryBatchSchema._$name$BatchId,
      _$instance.batchId,
    );
    _$keyed.encodeBytes(
      _$TelemetryBatchSchema._$name$RawSample,
      _$instance.rawSample,
    );
    _$keyed.encodeDoubleList(
      _$TelemetryBatchSchema._$name$Readings,
      _$instance.readings,
    );
    {
      final _$m = _$keyed
          .nestedEncoder(_$TelemetryBatchSchema._$name$CalibrationOffsets)
          .map(length: _$instance.calibrationOffsets.length);
      for (final _$entry in _$instance.calibrationOffsets.entries) {
        const TelemetryCoordinateCodable().encode(
          _$entry.key,
          _$m.keyEncoder(),
        );
        _$m.valueEncoder().singleValue().encodeDouble(_$entry.value);
      }
    }
  }

  @override
  void encode(TelemetryBatch _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 4));
  }
}
