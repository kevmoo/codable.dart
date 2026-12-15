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
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$DateTimeExampleSchema._$name$When,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$When = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$When;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$When) == 0) {
      _$missing.add(_$name$When);
    }
    throw CodableException(
      'Missing required fields for DateTimeExample: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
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
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DateTimeExampleSchema._$keyOptions)) {
        case _$DateTimeExampleSchema._$key$When:
          if ((_$seen0 & _$DateTimeExampleSchema._$bit$When) != 0) {
            throw const CodableException(
              'Duplicate field "when"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$When = _$keyed.decodeValue(const DateTimeEpochDecoder());
          _$seen0 |= _$DateTimeExampleSchema._$bit$When;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$DateTimeExampleSchema._$validate(_$seen0);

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
