// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'cbor_codable_test.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for CborEnvelope
// =============================================================================
extension type const _$CborEnvelopeSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Priority = 'priority';
  static const String _$name$Body = 'body';
  static const String _$name$Digest = 'digest';
  static const String _$name$Headers = 'headers';
  static const String _$name$Metrics = 'metrics';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Priority = 1;
  static const int _$key$Body = 2;
  static const int _$key$Digest = 3;
  static const int _$key$Headers = 4;
  static const int _$key$Metrics = 5;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CborEnvelopeSchema._$name$Id,
    _$CborEnvelopeSchema._$name$Priority,
    _$CborEnvelopeSchema._$name$Body,
    _$CborEnvelopeSchema._$name$Digest,
    _$CborEnvelopeSchema._$name$Headers,
    _$CborEnvelopeSchema._$name$Metrics,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CborEnvelopeSchema _$none = _$CborEnvelopeSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$CborEnvelopeSchema _$flag$Id = _$CborEnvelopeSchema(_$bit$Id);
  static const int _$bit$Body = 1 << 1;
  static const _$CborEnvelopeSchema _$flag$Body = _$CborEnvelopeSchema(
    _$bit$Body,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CborEnvelopeSchema _$golden = _$CborEnvelopeSchema(
    _$bit$Id | _$bit$Body,
  );

  @pragma('vm:prefer-inline')
  _$CborEnvelopeSchema operator |(_$CborEnvelopeSchema other) =>
      _$CborEnvelopeSchema(_value | other._value);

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
    if ((_value & _$bit$Body) == 0) {
      _$missing.add(_$name$Body);
    }
    throw CodableException(
      'Missing required fields for CborEnvelope: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for FramePriority
  static final KeyOptions _$enum$FramePriority = KeyOptions.of(const [
    'low',
    'normal',
    'urgent',
  ]);
}

// =============================================================================
// 2. Companion Codable for CborEnvelope
// =============================================================================
final class CborEnvelopeCodable implements KeyedCodable<CborEnvelope> {
  const CborEnvelopeCodable();

  @override
  CborEnvelope decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CborEnvelopeSchema._$keyOptions);

    int? _$v$Id;
    FramePriority _$v$Priority = FramePriority.normal;
    Uint8List? _$v$Body;
    Uint8List? _$v$Digest;
    Map<int, String> _$v$Headers = const {};
    List<double> _$v$Metrics = const [];
    var _$seen = _$CborEnvelopeSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CborEnvelopeSchema._$keyOptions)) {
        case _$CborEnvelopeSchema._$key$Id:
          if ((_$seen._value & _$CborEnvelopeSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen |= _$CborEnvelopeSchema._$flag$Id;
        case _$CborEnvelopeSchema._$key$Priority:
          final _$enumIndex = _$keyed.selectStringIndex(
            _$CborEnvelopeSchema._$enum$FramePriority,
          );
          if (_$enumIndex >= 0 && _$enumIndex < FramePriority.values.length) {
            _$v$Priority = FramePriority.values[_$enumIndex];
          } else {
            throw const CodableException('Unknown FramePriority value');
          }
        case _$CborEnvelopeSchema._$key$Body:
          if ((_$seen._value & _$CborEnvelopeSchema._$bit$Body) != 0) {
            throw const CodableException('Duplicate field "body"');
          }
          _$v$Body = _$keyed.readBytes();
          _$seen |= _$CborEnvelopeSchema._$flag$Body;
        case _$CborEnvelopeSchema._$key$Digest:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Digest = null;
          } else {
            _$v$Digest = _$keyed.readBytes();
          }
        case _$CborEnvelopeSchema._$key$Headers:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$Headers = _$m;
          }
        case _$CborEnvelopeSchema._$key$Metrics:
          _$v$Metrics = _$keyed.decodeDoubleList();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CborEnvelope(
      id: _$v$Id!,
      priority: _$v$Priority,
      body: _$v$Body!,
      digest: _$v$Digest,
      headers: _$v$Headers,
      metrics: _$v$Metrics,
    );
  }

  @override
  int encodedFieldCount(CborEnvelope _$instance) {
    var _$count = 5;
    if (_$instance.digest != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(CborEnvelope _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$CborEnvelopeSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(
      _$CborEnvelopeSchema._$name$Priority,
      _$instance.priority.name,
    );
    _$keyed.encodeBytes(_$CborEnvelopeSchema._$name$Body, _$instance.body);
    final _$v$Digest = _$instance.digest;
    if (_$v$Digest != null) {
      _$keyed.encodeBytes(_$CborEnvelopeSchema._$name$Digest, _$v$Digest);
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$CborEnvelopeSchema._$name$Headers)
          .map(length: _$instance.headers.length);
      for (final _$entry in _$instance.headers.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    _$keyed.encodeDoubleList(
      _$CborEnvelopeSchema._$name$Metrics,
      _$instance.metrics,
    );
  }

  @override
  void encode(CborEnvelope _$instance, Encoder _$encoder) {
    var _$count = 5;
    final _$v$Digest = _$instance.digest;
    if (_$v$Digest != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(_$CborEnvelopeSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(
      _$CborEnvelopeSchema._$name$Priority,
      _$instance.priority.name,
    );
    _$keyed.encodeBytes(_$CborEnvelopeSchema._$name$Body, _$instance.body);
    if (_$v$Digest != null) {
      _$keyed.encodeBytes(_$CborEnvelopeSchema._$name$Digest, _$v$Digest);
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$CborEnvelopeSchema._$name$Headers)
          .map(length: _$instance.headers.length);
      for (final _$entry in _$instance.headers.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    _$keyed.encodeDoubleList(
      _$CborEnvelopeSchema._$name$Metrics,
      _$instance.metrics,
    );
  }
}
