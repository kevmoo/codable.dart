// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'custom_decoder_example.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for DateTimeExample
// =============================================================================
extension type const _$DateTimeExampleSchema(int _value) {
  // String Name Constants
  static const String _$name$When = 'when';

  // Key Indices for selectKeyIndex()
  static const int _$key$When = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$DateTimeExampleSchema._$name$When,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$DateTimeExampleSchema _$none = _$DateTimeExampleSchema(0);
  static const int _$bit$When = 1 << 0;
  static const _$DateTimeExampleSchema _$flag$When = _$DateTimeExampleSchema(
    _$bit$When,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$DateTimeExampleSchema _$golden = _$DateTimeExampleSchema(
    _$bit$When,
  );

  @pragma('vm:prefer-inline')
  _$DateTimeExampleSchema operator |(_$DateTimeExampleSchema other) =>
      _$DateTimeExampleSchema(_value | other._value);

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
    if ((_value & _$bit$When) == 0) {
      _$missing.add(_$name$When);
    }
    throw CodableException(
      'Missing required fields for DateTimeExample: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for DateTimeExample
// =============================================================================
final class DateTimeExampleCodable implements KeyedCodable<DateTimeExample> {
  const DateTimeExampleCodable();

  @override
  DateTimeExample decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$DateTimeExampleSchema._$keyOptions,
    );

    DateTime? _$v$When;
    var _$seen = _$DateTimeExampleSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DateTimeExampleSchema._$keyOptions)) {
        case _$DateTimeExampleSchema._$key$When:
          if ((_$seen._value & _$DateTimeExampleSchema._$bit$When) != 0) {
            throw const CodableException('Duplicate field "when"');
          }
          _$v$When = _$keyed.decodeValue(const DateTimeEpochDecoder());
          _$seen |= _$DateTimeExampleSchema._$flag$When;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return DateTimeExample(_$v$When!);
  }

  @override
  int encodedFieldCount(DateTimeExample _$instance) => 1;

  @override
  void encodeFields(DateTimeExample _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$DateTimeExampleSchema._$name$When,
      _$instance.when,
      const DateTimeEpochDecoder(),
    );
  }

  @override
  void encode(DateTimeExample _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}
