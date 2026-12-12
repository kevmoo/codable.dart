// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'cross_format_test.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for AllOptionalPatch
// =============================================================================
extension type const _$AllOptionalPatchSchema(int _value) {
  // String Name Constants
  static const String _$name$Alpha = 'alpha';
  static const String _$name$Beta = 'beta';
  static const String _$name$Gamma = 'gamma';

  // Key Indices for selectKeyIndex()
  static const int _$key$Alpha = 0;
  static const int _$key$Beta = 1;
  static const int _$key$Gamma = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$AllOptionalPatchSchema._$name$Alpha,
    _$AllOptionalPatchSchema._$name$Beta,
    _$AllOptionalPatchSchema._$name$Gamma,
  ]);
}

// =============================================================================
// 2. Companion Codable for AllOptionalPatch
// =============================================================================
final class AllOptionalPatchCodable implements KeyedCodable<AllOptionalPatch> {
  const AllOptionalPatchCodable();

  @override
  AllOptionalPatch decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$AllOptionalPatchSchema._$keyOptions,
    );

    int? _$v$Alpha;
    String? _$v$Beta;
    bool? _$v$Gamma;
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$AllOptionalPatchSchema._$keyOptions)) {
        case _$AllOptionalPatchSchema._$key$Alpha:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Alpha = null;
          } else {
            _$v$Alpha = _$keyed.readInt();
          }
        case _$AllOptionalPatchSchema._$key$Beta:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Beta = null;
          } else {
            _$v$Beta = _$keyed.readString();
          }
        case _$AllOptionalPatchSchema._$key$Gamma:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Gamma = null;
          } else {
            _$v$Gamma = _$keyed.readBool();
          }
        default:
          _$keyed.skipValue();
      }
    }

    return AllOptionalPatch(alpha: _$v$Alpha, beta: _$v$Beta, gamma: _$v$Gamma);
  }

  @override
  int encodedFieldCount(AllOptionalPatch _$instance) {
    var _$count = 0;
    if (_$instance.alpha != null) _$count++;
    if (_$instance.beta != null) _$count++;
    if (_$instance.gamma != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(AllOptionalPatch _$instance, KeyedEncoder _$keyed) {
    final _$v$Alpha = _$instance.alpha;
    if (_$v$Alpha != null) {
      _$keyed.encodeInt(_$AllOptionalPatchSchema._$name$Alpha, _$v$Alpha);
    }
    final _$v$Beta = _$instance.beta;
    if (_$v$Beta != null) {
      _$keyed.encodeString(_$AllOptionalPatchSchema._$name$Beta, _$v$Beta);
    }
    final _$v$Gamma = _$instance.gamma;
    if (_$v$Gamma != null) {
      _$keyed.encodeBool(_$AllOptionalPatchSchema._$name$Gamma, _$v$Gamma);
    }
  }

  @override
  void encode(AllOptionalPatch _$instance, Encoder _$encoder) {
    var _$count = 0;
    final _$v$Alpha = _$instance.alpha;
    if (_$v$Alpha != null) _$count++;
    final _$v$Beta = _$instance.beta;
    if (_$v$Beta != null) _$count++;
    final _$v$Gamma = _$instance.gamma;
    if (_$v$Gamma != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Alpha != null) {
      _$keyed.encodeInt(_$AllOptionalPatchSchema._$name$Alpha, _$v$Alpha);
    }
    if (_$v$Beta != null) {
      _$keyed.encodeString(_$AllOptionalPatchSchema._$name$Beta, _$v$Beta);
    }
    if (_$v$Gamma != null) {
      _$keyed.encodeBool(_$AllOptionalPatchSchema._$name$Gamma, _$v$Gamma);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for WideNullableRecord
// =============================================================================
extension type const _$WideNullableRecordSchema(int _value) {
  // String Name Constants
  static const String _$name$F01 = 'f01';
  static const String _$name$F02 = 'f02';
  static const String _$name$F03 = 'f03';
  static const String _$name$F04 = 'f04';
  static const String _$name$F05 = 'f05';
  static const String _$name$F06 = 'f06';
  static const String _$name$F07 = 'f07';
  static const String _$name$F08 = 'f08';
  static const String _$name$F09 = 'f09';
  static const String _$name$F10 = 'f10';
  static const String _$name$F11 = 'f11';
  static const String _$name$F12 = 'f12';
  static const String _$name$F13 = 'f13';
  static const String _$name$F14 = 'f14';
  static const String _$name$F15 = 'f15';
  static const String _$name$F16 = 'f16';
  static const String _$name$F17 = 'f17';
  static const String _$name$F18 = 'f18';
  static const String _$name$F19 = 'f19';
  static const String _$name$F20 = 'f20';

  // Key Indices for selectKeyIndex()
  static const int _$key$F01 = 0;
  static const int _$key$F02 = 1;
  static const int _$key$F03 = 2;
  static const int _$key$F04 = 3;
  static const int _$key$F05 = 4;
  static const int _$key$F06 = 5;
  static const int _$key$F07 = 6;
  static const int _$key$F08 = 7;
  static const int _$key$F09 = 8;
  static const int _$key$F10 = 9;
  static const int _$key$F11 = 10;
  static const int _$key$F12 = 11;
  static const int _$key$F13 = 12;
  static const int _$key$F14 = 13;
  static const int _$key$F15 = 14;
  static const int _$key$F16 = 15;
  static const int _$key$F17 = 16;
  static const int _$key$F18 = 17;
  static const int _$key$F19 = 18;
  static const int _$key$F20 = 19;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$WideNullableRecordSchema._$name$F01,
    _$WideNullableRecordSchema._$name$F02,
    _$WideNullableRecordSchema._$name$F03,
    _$WideNullableRecordSchema._$name$F04,
    _$WideNullableRecordSchema._$name$F05,
    _$WideNullableRecordSchema._$name$F06,
    _$WideNullableRecordSchema._$name$F07,
    _$WideNullableRecordSchema._$name$F08,
    _$WideNullableRecordSchema._$name$F09,
    _$WideNullableRecordSchema._$name$F10,
    _$WideNullableRecordSchema._$name$F11,
    _$WideNullableRecordSchema._$name$F12,
    _$WideNullableRecordSchema._$name$F13,
    _$WideNullableRecordSchema._$name$F14,
    _$WideNullableRecordSchema._$name$F15,
    _$WideNullableRecordSchema._$name$F16,
    _$WideNullableRecordSchema._$name$F17,
    _$WideNullableRecordSchema._$name$F18,
    _$WideNullableRecordSchema._$name$F19,
    _$WideNullableRecordSchema._$name$F20,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$WideNullableRecordSchema _$none = _$WideNullableRecordSchema(
    0,
  );
  static const int _$bit$F01 = 1 << 0;
  static const _$WideNullableRecordSchema _$flag$F01 =
      _$WideNullableRecordSchema(_$bit$F01);
  static const int _$bit$F02 = 1 << 1;
  static const _$WideNullableRecordSchema _$flag$F02 =
      _$WideNullableRecordSchema(_$bit$F02);
  static const int _$bit$F03 = 1 << 2;
  static const _$WideNullableRecordSchema _$flag$F03 =
      _$WideNullableRecordSchema(_$bit$F03);
  static const int _$bit$F04 = 1 << 3;
  static const _$WideNullableRecordSchema _$flag$F04 =
      _$WideNullableRecordSchema(_$bit$F04);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$WideNullableRecordSchema _$golden = _$WideNullableRecordSchema(
    _$bit$F01 | _$bit$F02 | _$bit$F03 | _$bit$F04,
  );

  @pragma('vm:prefer-inline')
  _$WideNullableRecordSchema operator |(_$WideNullableRecordSchema other) =>
      _$WideNullableRecordSchema(_value | other._value);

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
    if ((_value & _$bit$F01) == 0) {
      _$missing.add(_$name$F01);
    }
    if ((_value & _$bit$F02) == 0) {
      _$missing.add(_$name$F02);
    }
    if ((_value & _$bit$F03) == 0) {
      _$missing.add(_$name$F03);
    }
    if ((_value & _$bit$F04) == 0) {
      _$missing.add(_$name$F04);
    }
    throw CodableException(
      'Missing required fields for WideNullableRecord: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for WideNullableRecord
// =============================================================================
final class WideNullableRecordCodable
    implements KeyedCodable<WideNullableRecord> {
  const WideNullableRecordCodable();

  @override
  WideNullableRecord decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$WideNullableRecordSchema._$keyOptions,
    );

    int? _$v$F01;
    String? _$v$F02;
    bool? _$v$F03;
    double? _$v$F04;
    int? _$v$F05;
    int? _$v$F06;
    int? _$v$F07;
    int? _$v$F08;
    String? _$v$F09;
    String? _$v$F10;
    String? _$v$F11;
    String? _$v$F12;
    bool? _$v$F13;
    bool? _$v$F14;
    double? _$v$F15;
    double? _$v$F16;
    int? _$v$F17;
    String? _$v$F18;
    bool? _$v$F19;
    int? _$v$F20;
    var _$seen = _$WideNullableRecordSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$WideNullableRecordSchema._$keyOptions)) {
        case _$WideNullableRecordSchema._$key$F01:
          if ((_$seen._value & _$WideNullableRecordSchema._$bit$F01) != 0) {
            throw const CodableException('Duplicate field "f01"');
          }
          _$v$F01 = _$keyed.readInt();
          _$seen |= _$WideNullableRecordSchema._$flag$F01;
        case _$WideNullableRecordSchema._$key$F02:
          if ((_$seen._value & _$WideNullableRecordSchema._$bit$F02) != 0) {
            throw const CodableException('Duplicate field "f02"');
          }
          _$v$F02 = _$keyed.readString();
          _$seen |= _$WideNullableRecordSchema._$flag$F02;
        case _$WideNullableRecordSchema._$key$F03:
          if ((_$seen._value & _$WideNullableRecordSchema._$bit$F03) != 0) {
            throw const CodableException('Duplicate field "f03"');
          }
          _$v$F03 = _$keyed.readBool();
          _$seen |= _$WideNullableRecordSchema._$flag$F03;
        case _$WideNullableRecordSchema._$key$F04:
          if ((_$seen._value & _$WideNullableRecordSchema._$bit$F04) != 0) {
            throw const CodableException('Duplicate field "f04"');
          }
          _$v$F04 = _$keyed.readDouble();
          _$seen |= _$WideNullableRecordSchema._$flag$F04;
        case _$WideNullableRecordSchema._$key$F05:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F05 = null;
          } else {
            _$v$F05 = _$keyed.readInt();
          }
        case _$WideNullableRecordSchema._$key$F06:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F06 = null;
          } else {
            _$v$F06 = _$keyed.readInt();
          }
        case _$WideNullableRecordSchema._$key$F07:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F07 = null;
          } else {
            _$v$F07 = _$keyed.readInt();
          }
        case _$WideNullableRecordSchema._$key$F08:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F08 = null;
          } else {
            _$v$F08 = _$keyed.readInt();
          }
        case _$WideNullableRecordSchema._$key$F09:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F09 = null;
          } else {
            _$v$F09 = _$keyed.readString();
          }
        case _$WideNullableRecordSchema._$key$F10:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F10 = null;
          } else {
            _$v$F10 = _$keyed.readString();
          }
        case _$WideNullableRecordSchema._$key$F11:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F11 = null;
          } else {
            _$v$F11 = _$keyed.readString();
          }
        case _$WideNullableRecordSchema._$key$F12:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F12 = null;
          } else {
            _$v$F12 = _$keyed.readString();
          }
        case _$WideNullableRecordSchema._$key$F13:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F13 = null;
          } else {
            _$v$F13 = _$keyed.readBool();
          }
        case _$WideNullableRecordSchema._$key$F14:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F14 = null;
          } else {
            _$v$F14 = _$keyed.readBool();
          }
        case _$WideNullableRecordSchema._$key$F15:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F15 = null;
          } else {
            _$v$F15 = _$keyed.readDouble();
          }
        case _$WideNullableRecordSchema._$key$F16:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F16 = null;
          } else {
            _$v$F16 = _$keyed.readDouble();
          }
        case _$WideNullableRecordSchema._$key$F17:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F17 = null;
          } else {
            _$v$F17 = _$keyed.readInt();
          }
        case _$WideNullableRecordSchema._$key$F18:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F18 = null;
          } else {
            _$v$F18 = _$keyed.readString();
          }
        case _$WideNullableRecordSchema._$key$F19:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F19 = null;
          } else {
            _$v$F19 = _$keyed.readBool();
          }
        case _$WideNullableRecordSchema._$key$F20:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$F20 = null;
          } else {
            _$v$F20 = _$keyed.readInt();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return WideNullableRecord(
      f01: _$v$F01!,
      f02: _$v$F02!,
      f03: _$v$F03!,
      f04: _$v$F04!,
      f05: _$v$F05,
      f06: _$v$F06,
      f07: _$v$F07,
      f08: _$v$F08,
      f09: _$v$F09,
      f10: _$v$F10,
      f11: _$v$F11,
      f12: _$v$F12,
      f13: _$v$F13,
      f14: _$v$F14,
      f15: _$v$F15,
      f16: _$v$F16,
      f17: _$v$F17,
      f18: _$v$F18,
      f19: _$v$F19,
      f20: _$v$F20,
    );
  }

  @override
  int encodedFieldCount(WideNullableRecord _$instance) {
    var _$count = 4;
    if (_$instance.f05 != null) _$count++;
    if (_$instance.f06 != null) _$count++;
    if (_$instance.f07 != null) _$count++;
    if (_$instance.f08 != null) _$count++;
    if (_$instance.f09 != null) _$count++;
    if (_$instance.f10 != null) _$count++;
    if (_$instance.f11 != null) _$count++;
    if (_$instance.f12 != null) _$count++;
    if (_$instance.f13 != null) _$count++;
    if (_$instance.f14 != null) _$count++;
    if (_$instance.f15 != null) _$count++;
    if (_$instance.f16 != null) _$count++;
    if (_$instance.f17 != null) _$count++;
    if (_$instance.f18 != null) _$count++;
    if (_$instance.f19 != null) _$count++;
    if (_$instance.f20 != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(WideNullableRecord _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F01, _$instance.f01);
    _$keyed.encodeString(_$WideNullableRecordSchema._$name$F02, _$instance.f02);
    _$keyed.encodeBool(_$WideNullableRecordSchema._$name$F03, _$instance.f03);
    _$keyed.encodeDouble(_$WideNullableRecordSchema._$name$F04, _$instance.f04);
    final _$v$F05 = _$instance.f05;
    if (_$v$F05 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F05, _$v$F05);
    }
    final _$v$F06 = _$instance.f06;
    if (_$v$F06 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F06, _$v$F06);
    }
    final _$v$F07 = _$instance.f07;
    if (_$v$F07 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F07, _$v$F07);
    }
    final _$v$F08 = _$instance.f08;
    if (_$v$F08 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F08, _$v$F08);
    }
    final _$v$F09 = _$instance.f09;
    if (_$v$F09 != null) {
      _$keyed.encodeString(_$WideNullableRecordSchema._$name$F09, _$v$F09);
    }
    final _$v$F10 = _$instance.f10;
    if (_$v$F10 != null) {
      _$keyed.encodeString(_$WideNullableRecordSchema._$name$F10, _$v$F10);
    }
    final _$v$F11 = _$instance.f11;
    if (_$v$F11 != null) {
      _$keyed.encodeString(_$WideNullableRecordSchema._$name$F11, _$v$F11);
    }
    final _$v$F12 = _$instance.f12;
    if (_$v$F12 != null) {
      _$keyed.encodeString(_$WideNullableRecordSchema._$name$F12, _$v$F12);
    }
    final _$v$F13 = _$instance.f13;
    if (_$v$F13 != null) {
      _$keyed.encodeBool(_$WideNullableRecordSchema._$name$F13, _$v$F13);
    }
    final _$v$F14 = _$instance.f14;
    if (_$v$F14 != null) {
      _$keyed.encodeBool(_$WideNullableRecordSchema._$name$F14, _$v$F14);
    }
    final _$v$F15 = _$instance.f15;
    if (_$v$F15 != null) {
      _$keyed.encodeDouble(_$WideNullableRecordSchema._$name$F15, _$v$F15);
    }
    final _$v$F16 = _$instance.f16;
    if (_$v$F16 != null) {
      _$keyed.encodeDouble(_$WideNullableRecordSchema._$name$F16, _$v$F16);
    }
    final _$v$F17 = _$instance.f17;
    if (_$v$F17 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F17, _$v$F17);
    }
    final _$v$F18 = _$instance.f18;
    if (_$v$F18 != null) {
      _$keyed.encodeString(_$WideNullableRecordSchema._$name$F18, _$v$F18);
    }
    final _$v$F19 = _$instance.f19;
    if (_$v$F19 != null) {
      _$keyed.encodeBool(_$WideNullableRecordSchema._$name$F19, _$v$F19);
    }
    final _$v$F20 = _$instance.f20;
    if (_$v$F20 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F20, _$v$F20);
    }
  }

  @override
  void encode(WideNullableRecord _$instance, Encoder _$encoder) {
    var _$count = 4;
    final _$v$F05 = _$instance.f05;
    if (_$v$F05 != null) _$count++;
    final _$v$F06 = _$instance.f06;
    if (_$v$F06 != null) _$count++;
    final _$v$F07 = _$instance.f07;
    if (_$v$F07 != null) _$count++;
    final _$v$F08 = _$instance.f08;
    if (_$v$F08 != null) _$count++;
    final _$v$F09 = _$instance.f09;
    if (_$v$F09 != null) _$count++;
    final _$v$F10 = _$instance.f10;
    if (_$v$F10 != null) _$count++;
    final _$v$F11 = _$instance.f11;
    if (_$v$F11 != null) _$count++;
    final _$v$F12 = _$instance.f12;
    if (_$v$F12 != null) _$count++;
    final _$v$F13 = _$instance.f13;
    if (_$v$F13 != null) _$count++;
    final _$v$F14 = _$instance.f14;
    if (_$v$F14 != null) _$count++;
    final _$v$F15 = _$instance.f15;
    if (_$v$F15 != null) _$count++;
    final _$v$F16 = _$instance.f16;
    if (_$v$F16 != null) _$count++;
    final _$v$F17 = _$instance.f17;
    if (_$v$F17 != null) _$count++;
    final _$v$F18 = _$instance.f18;
    if (_$v$F18 != null) _$count++;
    final _$v$F19 = _$instance.f19;
    if (_$v$F19 != null) _$count++;
    final _$v$F20 = _$instance.f20;
    if (_$v$F20 != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F01, _$instance.f01);
    _$keyed.encodeString(_$WideNullableRecordSchema._$name$F02, _$instance.f02);
    _$keyed.encodeBool(_$WideNullableRecordSchema._$name$F03, _$instance.f03);
    _$keyed.encodeDouble(_$WideNullableRecordSchema._$name$F04, _$instance.f04);
    if (_$v$F05 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F05, _$v$F05);
    }
    if (_$v$F06 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F06, _$v$F06);
    }
    if (_$v$F07 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F07, _$v$F07);
    }
    if (_$v$F08 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F08, _$v$F08);
    }
    if (_$v$F09 != null) {
      _$keyed.encodeString(_$WideNullableRecordSchema._$name$F09, _$v$F09);
    }
    if (_$v$F10 != null) {
      _$keyed.encodeString(_$WideNullableRecordSchema._$name$F10, _$v$F10);
    }
    if (_$v$F11 != null) {
      _$keyed.encodeString(_$WideNullableRecordSchema._$name$F11, _$v$F11);
    }
    if (_$v$F12 != null) {
      _$keyed.encodeString(_$WideNullableRecordSchema._$name$F12, _$v$F12);
    }
    if (_$v$F13 != null) {
      _$keyed.encodeBool(_$WideNullableRecordSchema._$name$F13, _$v$F13);
    }
    if (_$v$F14 != null) {
      _$keyed.encodeBool(_$WideNullableRecordSchema._$name$F14, _$v$F14);
    }
    if (_$v$F15 != null) {
      _$keyed.encodeDouble(_$WideNullableRecordSchema._$name$F15, _$v$F15);
    }
    if (_$v$F16 != null) {
      _$keyed.encodeDouble(_$WideNullableRecordSchema._$name$F16, _$v$F16);
    }
    if (_$v$F17 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F17, _$v$F17);
    }
    if (_$v$F18 != null) {
      _$keyed.encodeString(_$WideNullableRecordSchema._$name$F18, _$v$F18);
    }
    if (_$v$F19 != null) {
      _$keyed.encodeBool(_$WideNullableRecordSchema._$name$F19, _$v$F19);
    }
    if (_$v$F20 != null) {
      _$keyed.encodeInt(_$WideNullableRecordSchema._$name$F20, _$v$F20);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NestedMeta
// =============================================================================
extension type const _$NestedMetaSchema(int _value) {
  // String Name Constants
  static const String _$name$Region = 'region';
  static const String _$name$Revision = 'revision';
  static const String _$name$Note = 'note';

  // Key Indices for selectKeyIndex()
  static const int _$key$Region = 0;
  static const int _$key$Revision = 1;
  static const int _$key$Note = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NestedMetaSchema._$name$Region,
    _$NestedMetaSchema._$name$Revision,
    _$NestedMetaSchema._$name$Note,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$NestedMetaSchema _$none = _$NestedMetaSchema(0);
  static const int _$bit$Region = 1 << 0;
  static const _$NestedMetaSchema _$flag$Region = _$NestedMetaSchema(
    _$bit$Region,
  );
  static const int _$bit$Revision = 1 << 1;
  static const _$NestedMetaSchema _$flag$Revision = _$NestedMetaSchema(
    _$bit$Revision,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$NestedMetaSchema _$golden = _$NestedMetaSchema(
    _$bit$Region | _$bit$Revision,
  );

  @pragma('vm:prefer-inline')
  _$NestedMetaSchema operator |(_$NestedMetaSchema other) =>
      _$NestedMetaSchema(_value | other._value);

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
    if ((_value & _$bit$Region) == 0) {
      _$missing.add(_$name$Region);
    }
    if ((_value & _$bit$Revision) == 0) {
      _$missing.add(_$name$Revision);
    }
    throw CodableException(
      'Missing required fields for NestedMeta: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for NestedMeta
// =============================================================================
final class NestedMetaCodable implements KeyedCodable<NestedMeta> {
  const NestedMetaCodable();

  @override
  NestedMeta decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$NestedMetaSchema._$keyOptions);

    String? _$v$Region;
    int? _$v$Revision;
    String? _$v$Note;
    var _$seen = _$NestedMetaSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NestedMetaSchema._$keyOptions)) {
        case _$NestedMetaSchema._$key$Region:
          if ((_$seen._value & _$NestedMetaSchema._$bit$Region) != 0) {
            throw const CodableException('Duplicate field "region"');
          }
          _$v$Region = _$keyed.readString();
          _$seen |= _$NestedMetaSchema._$flag$Region;
        case _$NestedMetaSchema._$key$Revision:
          if ((_$seen._value & _$NestedMetaSchema._$bit$Revision) != 0) {
            throw const CodableException('Duplicate field "revision"');
          }
          _$v$Revision = _$keyed.readInt();
          _$seen |= _$NestedMetaSchema._$flag$Revision;
        case _$NestedMetaSchema._$key$Note:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Note = null;
          } else {
            _$v$Note = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return NestedMeta(
      region: _$v$Region!,
      revision: _$v$Revision!,
      note: _$v$Note,
    );
  }

  @override
  int encodedFieldCount(NestedMeta _$instance) {
    var _$count = 2;
    if (_$instance.note != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(NestedMeta _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$NestedMetaSchema._$name$Region, _$instance.region);
    _$keyed.encodeInt(_$NestedMetaSchema._$name$Revision, _$instance.revision);
    final _$v$Note = _$instance.note;
    if (_$v$Note != null) {
      _$keyed.encodeString(_$NestedMetaSchema._$name$Note, _$v$Note);
    }
  }

  @override
  void encode(NestedMeta _$instance, Encoder _$encoder) {
    var _$count = 2;
    final _$v$Note = _$instance.note;
    if (_$v$Note != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(_$NestedMetaSchema._$name$Region, _$instance.region);
    _$keyed.encodeInt(_$NestedMetaSchema._$name$Revision, _$instance.revision);
    if (_$v$Note != null) {
      _$keyed.encodeString(_$NestedMetaSchema._$name$Note, _$v$Note);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CrossFormatEnvelope
// =============================================================================
extension type const _$CrossFormatEnvelopeSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$PrimaryMeta = 'primaryMeta';
  static const String _$name$BackupMeta = 'backupMeta';
  static const String _$name$History = 'history';
  static const String _$name$Tags = 'tags';
  static const String _$name$Ports = 'ports';
  static const String _$name$Payload = 'payload';
  static const String _$name$Signature = 'signature';
  static const String _$name$Samples = 'samples';
  static const String _$name$Counters = 'counters';
  static const String _$name$StatusLabels = 'statusLabels';
  static const String _$name$Quotas = 'quotas';
  static const String _$name$PrimaryMetric = 'primaryMetric';
  static const String _$name$SecondaryMetric = 'secondaryMetric';
  static const String _$name$OptionalMetric = 'optionalMetric';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$PrimaryMeta = 1;
  static const int _$key$BackupMeta = 2;
  static const int _$key$History = 3;
  static const int _$key$Tags = 4;
  static const int _$key$Ports = 5;
  static const int _$key$Payload = 6;
  static const int _$key$Signature = 7;
  static const int _$key$Samples = 8;
  static const int _$key$Counters = 9;
  static const int _$key$StatusLabels = 10;
  static const int _$key$Quotas = 11;
  static const int _$key$PrimaryMetric = 12;
  static const int _$key$SecondaryMetric = 13;
  static const int _$key$OptionalMetric = 14;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CrossFormatEnvelopeSchema._$name$Id,
    _$CrossFormatEnvelopeSchema._$name$PrimaryMeta,
    _$CrossFormatEnvelopeSchema._$name$BackupMeta,
    _$CrossFormatEnvelopeSchema._$name$History,
    _$CrossFormatEnvelopeSchema._$name$Tags,
    _$CrossFormatEnvelopeSchema._$name$Ports,
    _$CrossFormatEnvelopeSchema._$name$Payload,
    _$CrossFormatEnvelopeSchema._$name$Signature,
    _$CrossFormatEnvelopeSchema._$name$Samples,
    _$CrossFormatEnvelopeSchema._$name$Counters,
    _$CrossFormatEnvelopeSchema._$name$StatusLabels,
    _$CrossFormatEnvelopeSchema._$name$Quotas,
    _$CrossFormatEnvelopeSchema._$name$PrimaryMetric,
    _$CrossFormatEnvelopeSchema._$name$SecondaryMetric,
    _$CrossFormatEnvelopeSchema._$name$OptionalMetric,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CrossFormatEnvelopeSchema _$none = _$CrossFormatEnvelopeSchema(
    0,
  );
  static const int _$bit$Id = 1 << 0;
  static const _$CrossFormatEnvelopeSchema _$flag$Id =
      _$CrossFormatEnvelopeSchema(_$bit$Id);
  static const int _$bit$PrimaryMeta = 1 << 1;
  static const _$CrossFormatEnvelopeSchema _$flag$PrimaryMeta =
      _$CrossFormatEnvelopeSchema(_$bit$PrimaryMeta);
  static const int _$bit$Payload = 1 << 2;
  static const _$CrossFormatEnvelopeSchema _$flag$Payload =
      _$CrossFormatEnvelopeSchema(_$bit$Payload);
  static const int _$bit$Samples = 1 << 3;
  static const _$CrossFormatEnvelopeSchema _$flag$Samples =
      _$CrossFormatEnvelopeSchema(_$bit$Samples);
  static const int _$bit$PrimaryMetric = 1 << 4;
  static const _$CrossFormatEnvelopeSchema _$flag$PrimaryMetric =
      _$CrossFormatEnvelopeSchema(_$bit$PrimaryMetric);
  static const int _$bit$SecondaryMetric = 1 << 5;
  static const _$CrossFormatEnvelopeSchema _$flag$SecondaryMetric =
      _$CrossFormatEnvelopeSchema(_$bit$SecondaryMetric);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CrossFormatEnvelopeSchema _$golden =
      _$CrossFormatEnvelopeSchema(
        _$bit$Id |
            _$bit$PrimaryMeta |
            _$bit$Payload |
            _$bit$Samples |
            _$bit$PrimaryMetric |
            _$bit$SecondaryMetric,
      );

  @pragma('vm:prefer-inline')
  _$CrossFormatEnvelopeSchema operator |(_$CrossFormatEnvelopeSchema other) =>
      _$CrossFormatEnvelopeSchema(_value | other._value);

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
    if ((_value & _$bit$PrimaryMeta) == 0) {
      _$missing.add(_$name$PrimaryMeta);
    }
    if ((_value & _$bit$Payload) == 0) {
      _$missing.add(_$name$Payload);
    }
    if ((_value & _$bit$Samples) == 0) {
      _$missing.add(_$name$Samples);
    }
    if ((_value & _$bit$PrimaryMetric) == 0) {
      _$missing.add(_$name$PrimaryMetric);
    }
    if ((_value & _$bit$SecondaryMetric) == 0) {
      _$missing.add(_$name$SecondaryMetric);
    }
    throw CodableException(
      'Missing required fields for CrossFormatEnvelope: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for RouteMethod
  static final KeyOptions _$enum$RouteMethod = KeyOptions.of(const [
    'get',
    'post',
    'put',
    'delete',
  ]);
}

// =============================================================================
// 2. Companion Codable for CrossFormatEnvelope
// =============================================================================
final class CrossFormatEnvelopeCodable
    implements KeyedCodable<CrossFormatEnvelope> {
  const CrossFormatEnvelopeCodable();

  @override
  CrossFormatEnvelope decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CrossFormatEnvelopeSchema._$keyOptions,
    );

    String? _$v$Id;
    NestedMeta? _$v$PrimaryMeta;
    NestedMeta? _$v$BackupMeta;
    List<NestedMeta> _$v$History = const [];
    Set<String> _$v$Tags = const {};
    Set<int> _$v$Ports = const {};
    Uint8List? _$v$Payload;
    Uint8List? _$v$Signature;
    Float64List? _$v$Samples;
    Map<String, int> _$v$Counters = const {};
    Map<int, String> _$v$StatusLabels = const {};
    Map<RouteMethod, int> _$v$Quotas = const {};
    num? _$v$PrimaryMetric;
    num? _$v$SecondaryMetric;
    num? _$v$OptionalMetric;
    var _$seen = _$CrossFormatEnvelopeSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$CrossFormatEnvelopeSchema._$keyOptions,
      )) {
        case _$CrossFormatEnvelopeSchema._$key$Id:
          if ((_$seen._value & _$CrossFormatEnvelopeSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readString();
          _$seen |= _$CrossFormatEnvelopeSchema._$flag$Id;
        case _$CrossFormatEnvelopeSchema._$key$PrimaryMeta:
          if ((_$seen._value & _$CrossFormatEnvelopeSchema._$bit$PrimaryMeta) !=
              0) {
            throw const CodableException('Duplicate field "primaryMeta"');
          }
          _$v$PrimaryMeta = const NestedMetaCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$CrossFormatEnvelopeSchema._$flag$PrimaryMeta;
        case _$CrossFormatEnvelopeSchema._$key$BackupMeta:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$BackupMeta = null;
          } else {
            _$v$BackupMeta = const NestedMetaCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        case _$CrossFormatEnvelopeSchema._$key$History:
          _$v$History = const NestedMetaCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$CrossFormatEnvelopeSchema._$key$Tags:
          _$v$Tags = _$keyed.decodeStringList().toSet();
        case _$CrossFormatEnvelopeSchema._$key$Ports:
          _$v$Ports = _$keyed.decodeIntList().toSet();
        case _$CrossFormatEnvelopeSchema._$key$Payload:
          if ((_$seen._value & _$CrossFormatEnvelopeSchema._$bit$Payload) !=
              0) {
            throw const CodableException('Duplicate field "payload"');
          }
          _$v$Payload = _$keyed.readBytes();
          _$seen |= _$CrossFormatEnvelopeSchema._$flag$Payload;
        case _$CrossFormatEnvelopeSchema._$key$Signature:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Signature = null;
          } else {
            _$v$Signature = _$keyed.readBytes();
          }
        case _$CrossFormatEnvelopeSchema._$key$Samples:
          if ((_$seen._value & _$CrossFormatEnvelopeSchema._$bit$Samples) !=
              0) {
            throw const CodableException('Duplicate field "samples"');
          }
          _$v$Samples = _$keyed.decodeFloat64List();
          _$seen |= _$CrossFormatEnvelopeSchema._$flag$Samples;
        case _$CrossFormatEnvelopeSchema._$key$Counters:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, int>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readInt();
            }
            _$v$Counters = _$m;
          }
        case _$CrossFormatEnvelopeSchema._$key$StatusLabels:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$StatusLabels = _$m;
          }
        case _$CrossFormatEnvelopeSchema._$key$Quotas:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <RouteMethod, int>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$rawEnum1Key = _$mDecoder
                  .keyDecoder()
                  .singleValue()
                  .readString();
              final _$enumIdx1Key = _$CrossFormatEnvelopeSchema
                  ._$enum$RouteMethod
                  .indexOf(_$rawEnum1Key);
              if (_$enumIdx1Key < 0) {
                throw CodableException(
                  'Unknown RouteMethod value: "${_$rawEnum1Key}"',
                  actualValue: _$rawEnum1Key,
                );
              }
              final _$key = RouteMethod.values[_$enumIdx1Key];
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readInt();
            }
            _$v$Quotas = _$m;
          }
        case _$CrossFormatEnvelopeSchema._$key$PrimaryMetric:
          if ((_$seen._value &
                  _$CrossFormatEnvelopeSchema._$bit$PrimaryMetric) !=
              0) {
            throw const CodableException('Duplicate field "primaryMetric"');
          }
          _$v$PrimaryMetric = _$keyed.readNum();
          _$seen |= _$CrossFormatEnvelopeSchema._$flag$PrimaryMetric;
        case _$CrossFormatEnvelopeSchema._$key$SecondaryMetric:
          if ((_$seen._value &
                  _$CrossFormatEnvelopeSchema._$bit$SecondaryMetric) !=
              0) {
            throw const CodableException('Duplicate field "secondaryMetric"');
          }
          _$v$SecondaryMetric = _$keyed.readNum();
          _$seen |= _$CrossFormatEnvelopeSchema._$flag$SecondaryMetric;
        case _$CrossFormatEnvelopeSchema._$key$OptionalMetric:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptionalMetric = null;
          } else {
            _$v$OptionalMetric = _$keyed.readNum();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CrossFormatEnvelope(
      id: _$v$Id!,
      primaryMeta: _$v$PrimaryMeta!,
      backupMeta: _$v$BackupMeta,
      history: _$v$History,
      tags: _$v$Tags,
      ports: _$v$Ports,
      payload: _$v$Payload!,
      signature: _$v$Signature,
      samples: _$v$Samples!,
      counters: _$v$Counters,
      statusLabels: _$v$StatusLabels,
      quotas: _$v$Quotas,
      primaryMetric: _$v$PrimaryMetric!,
      secondaryMetric: _$v$SecondaryMetric!,
      optionalMetric: _$v$OptionalMetric,
    );
  }

  @override
  int encodedFieldCount(CrossFormatEnvelope _$instance) {
    var _$count = 12;
    if (_$instance.backupMeta != null) _$count++;
    if (_$instance.signature != null) _$count++;
    if (_$instance.optionalMetric != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(CrossFormatEnvelope _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$CrossFormatEnvelopeSchema._$name$Id, _$instance.id);
    _$keyed.encodeValue(
      _$CrossFormatEnvelopeSchema._$name$PrimaryMeta,
      _$instance.primaryMeta,
      const NestedMetaCodable(),
    );
    final _$v$BackupMeta = _$instance.backupMeta;
    if (_$v$BackupMeta != null) {
      _$keyed.encodeValue(
        _$CrossFormatEnvelopeSchema._$name$BackupMeta,
        _$v$BackupMeta,
        const NestedMetaCodable(),
      );
    }
    _$keyed.encodeList(
      _$CrossFormatEnvelopeSchema._$name$History,
      _$instance.history,
      const NestedMetaCodable(),
    );
    _$keyed.encodeStringList(
      _$CrossFormatEnvelopeSchema._$name$Tags,
      _$instance.tags.toList(),
    );
    _$keyed.encodeIntList(
      _$CrossFormatEnvelopeSchema._$name$Ports,
      _$instance.ports.toList(),
    );
    _$keyed.encodeBytes(
      _$CrossFormatEnvelopeSchema._$name$Payload,
      _$instance.payload,
    );
    final _$v$Signature = _$instance.signature;
    if (_$v$Signature != null) {
      _$keyed.encodeBytes(
        _$CrossFormatEnvelopeSchema._$name$Signature,
        _$v$Signature,
      );
    }
    _$keyed.encodeDoubleList(
      _$CrossFormatEnvelopeSchema._$name$Samples,
      _$instance.samples,
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$CrossFormatEnvelopeSchema._$name$Counters)
          .keyed(length: _$instance.counters.length);
      for (final _$entry in _$instance.counters.entries) {
        _$k.encodeInt(_$entry.key, _$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$CrossFormatEnvelopeSchema._$name$StatusLabels)
          .map(length: _$instance.statusLabels.length);
      for (final _$entry in _$instance.statusLabels.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$CrossFormatEnvelopeSchema._$name$Quotas)
          .map(length: _$instance.quotas.length);
      for (final _$entry in _$instance.quotas.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeInt(_$entry.value);
      }
    }
    switch (_$instance.primaryMetric) {
      case final int _$v:
        _$keyed.encodeInt(
          _$CrossFormatEnvelopeSchema._$name$PrimaryMetric,
          _$v,
        );
      case final _$v:
        _$keyed.encodeDouble(
          _$CrossFormatEnvelopeSchema._$name$PrimaryMetric,
          _$v.toDouble(),
        );
    }
    switch (_$instance.secondaryMetric) {
      case final int _$v:
        _$keyed.encodeInt(
          _$CrossFormatEnvelopeSchema._$name$SecondaryMetric,
          _$v,
        );
      case final _$v:
        _$keyed.encodeDouble(
          _$CrossFormatEnvelopeSchema._$name$SecondaryMetric,
          _$v.toDouble(),
        );
    }
    final _$v$OptionalMetric = _$instance.optionalMetric;
    if (_$v$OptionalMetric != null) {
      switch (_$v$OptionalMetric) {
        case final int _$v:
          _$keyed.encodeInt(
            _$CrossFormatEnvelopeSchema._$name$OptionalMetric,
            _$v,
          );
        case final _$v:
          _$keyed.encodeDouble(
            _$CrossFormatEnvelopeSchema._$name$OptionalMetric,
            _$v.toDouble(),
          );
      }
    }
  }

  @override
  void encode(CrossFormatEnvelope _$instance, Encoder _$encoder) {
    var _$count = 12;
    final _$v$BackupMeta = _$instance.backupMeta;
    if (_$v$BackupMeta != null) _$count++;
    final _$v$Signature = _$instance.signature;
    if (_$v$Signature != null) _$count++;
    final _$v$OptionalMetric = _$instance.optionalMetric;
    if (_$v$OptionalMetric != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(_$CrossFormatEnvelopeSchema._$name$Id, _$instance.id);
    _$keyed.encodeValue(
      _$CrossFormatEnvelopeSchema._$name$PrimaryMeta,
      _$instance.primaryMeta,
      const NestedMetaCodable(),
    );
    if (_$v$BackupMeta != null) {
      _$keyed.encodeValue(
        _$CrossFormatEnvelopeSchema._$name$BackupMeta,
        _$v$BackupMeta,
        const NestedMetaCodable(),
      );
    }
    _$keyed.encodeList(
      _$CrossFormatEnvelopeSchema._$name$History,
      _$instance.history,
      const NestedMetaCodable(),
    );
    _$keyed.encodeStringList(
      _$CrossFormatEnvelopeSchema._$name$Tags,
      _$instance.tags.toList(),
    );
    _$keyed.encodeIntList(
      _$CrossFormatEnvelopeSchema._$name$Ports,
      _$instance.ports.toList(),
    );
    _$keyed.encodeBytes(
      _$CrossFormatEnvelopeSchema._$name$Payload,
      _$instance.payload,
    );
    if (_$v$Signature != null) {
      _$keyed.encodeBytes(
        _$CrossFormatEnvelopeSchema._$name$Signature,
        _$v$Signature,
      );
    }
    _$keyed.encodeDoubleList(
      _$CrossFormatEnvelopeSchema._$name$Samples,
      _$instance.samples,
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$CrossFormatEnvelopeSchema._$name$Counters)
          .keyed(length: _$instance.counters.length);
      for (final _$entry in _$instance.counters.entries) {
        _$k.encodeInt(_$entry.key, _$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$CrossFormatEnvelopeSchema._$name$StatusLabels)
          .map(length: _$instance.statusLabels.length);
      for (final _$entry in _$instance.statusLabels.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$CrossFormatEnvelopeSchema._$name$Quotas)
          .map(length: _$instance.quotas.length);
      for (final _$entry in _$instance.quotas.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeInt(_$entry.value);
      }
    }
    switch (_$instance.primaryMetric) {
      case final int _$v:
        _$keyed.encodeInt(
          _$CrossFormatEnvelopeSchema._$name$PrimaryMetric,
          _$v,
        );
      case final _$v:
        _$keyed.encodeDouble(
          _$CrossFormatEnvelopeSchema._$name$PrimaryMetric,
          _$v.toDouble(),
        );
    }
    switch (_$instance.secondaryMetric) {
      case final int _$v:
        _$keyed.encodeInt(
          _$CrossFormatEnvelopeSchema._$name$SecondaryMetric,
          _$v,
        );
      case final _$v:
        _$keyed.encodeDouble(
          _$CrossFormatEnvelopeSchema._$name$SecondaryMetric,
          _$v.toDouble(),
        );
    }
    if (_$v$OptionalMetric != null) {
      switch (_$v$OptionalMetric) {
        case final int _$v:
          _$keyed.encodeInt(
            _$CrossFormatEnvelopeSchema._$name$OptionalMetric,
            _$v,
          );
        case final _$v:
          _$keyed.encodeDouble(
            _$CrossFormatEnvelopeSchema._$name$OptionalMetric,
            _$v.toDouble(),
          );
      }
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CircleNode
// =============================================================================
extension type const _$CircleNodeSchema(int _value) {
  // String Name Constants
  static const String _$name$Radius = 'radius';
  static const String _$name$Label = 'label';
  static const String _$name$Kind = 'kind';

  // Key Indices for selectKeyIndex()
  static const int _$key$Radius = 0;
  static const int _$key$Label = 1;
  static const int _$key$Kind = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CircleNodeSchema._$name$Radius,
    _$CircleNodeSchema._$name$Label,
    _$CircleNodeSchema._$name$Kind,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CircleNodeSchema _$none = _$CircleNodeSchema(0);
  static const int _$bit$Radius = 1 << 0;
  static const _$CircleNodeSchema _$flag$Radius = _$CircleNodeSchema(
    _$bit$Radius,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CircleNodeSchema _$golden = _$CircleNodeSchema(_$bit$Radius);

  @pragma('vm:prefer-inline')
  _$CircleNodeSchema operator |(_$CircleNodeSchema other) =>
      _$CircleNodeSchema(_value | other._value);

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
    if ((_value & _$bit$Radius) == 0) {
      _$missing.add(_$name$Radius);
    }
    throw CodableException(
      'Missing required fields for CircleNode: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for CircleNode
// =============================================================================
final class CircleNodeCodable implements KeyedCodable<CircleNode> {
  const CircleNodeCodable();

  @override
  CircleNode decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CircleNodeSchema._$keyOptions);

    double? _$v$Radius;
    String? _$v$Label;
    String _$v$Kind = 'circle';
    var _$seen = _$CircleNodeSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CircleNodeSchema._$keyOptions)) {
        case _$CircleNodeSchema._$key$Radius:
          if ((_$seen._value & _$CircleNodeSchema._$bit$Radius) != 0) {
            throw const CodableException('Duplicate field "radius"');
          }
          _$v$Radius = _$keyed.readDouble();
          _$seen |= _$CircleNodeSchema._$flag$Radius;
        case _$CircleNodeSchema._$key$Label:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Label = null;
          } else {
            _$v$Label = _$keyed.readString();
          }
        case _$CircleNodeSchema._$key$Kind:
          _$v$Kind = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CircleNode(_$v$Radius!, label: _$v$Label, kind: _$v$Kind);
  }

  @override
  int encodedFieldCount(CircleNode _$instance) {
    var _$count = 2;
    if (_$instance.label != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(CircleNode _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeDouble(_$CircleNodeSchema._$name$Radius, _$instance.radius);
    final _$v$Label = _$instance.label;
    if (_$v$Label != null) {
      _$keyed.encodeString(_$CircleNodeSchema._$name$Label, _$v$Label);
    }
    _$keyed.encodeString(_$CircleNodeSchema._$name$Kind, _$instance.kind);
  }

  @override
  void encode(CircleNode _$instance, Encoder _$encoder) {
    var _$count = 2;
    final _$v$Label = _$instance.label;
    if (_$v$Label != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeDouble(_$CircleNodeSchema._$name$Radius, _$instance.radius);
    if (_$v$Label != null) {
      _$keyed.encodeString(_$CircleNodeSchema._$name$Label, _$v$Label);
    }
    _$keyed.encodeString(_$CircleNodeSchema._$name$Kind, _$instance.kind);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for PolygonNode
// =============================================================================
extension type const _$PolygonNodeSchema(int _value) {
  // String Name Constants
  static const String _$name$Vertices = 'vertices';
  static const String _$name$Closed = 'closed';
  static const String _$name$Kind = 'kind';

  // Key Indices for selectKeyIndex()
  static const int _$key$Vertices = 0;
  static const int _$key$Closed = 1;
  static const int _$key$Kind = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$PolygonNodeSchema._$name$Vertices,
    _$PolygonNodeSchema._$name$Closed,
    _$PolygonNodeSchema._$name$Kind,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$PolygonNodeSchema _$none = _$PolygonNodeSchema(0);
  static const int _$bit$Vertices = 1 << 0;
  static const _$PolygonNodeSchema _$flag$Vertices = _$PolygonNodeSchema(
    _$bit$Vertices,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PolygonNodeSchema _$golden = _$PolygonNodeSchema(
    _$bit$Vertices,
  );

  @pragma('vm:prefer-inline')
  _$PolygonNodeSchema operator |(_$PolygonNodeSchema other) =>
      _$PolygonNodeSchema(_value | other._value);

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
    if ((_value & _$bit$Vertices) == 0) {
      _$missing.add(_$name$Vertices);
    }
    throw CodableException(
      'Missing required fields for PolygonNode: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for PolygonNode
// =============================================================================
final class PolygonNodeCodable implements KeyedCodable<PolygonNode> {
  const PolygonNodeCodable();

  @override
  PolygonNode decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$PolygonNodeSchema._$keyOptions);

    List<int>? _$v$Vertices;
    bool _$v$Closed = true;
    String _$v$Kind = 'polygon';
    var _$seen = _$PolygonNodeSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PolygonNodeSchema._$keyOptions)) {
        case _$PolygonNodeSchema._$key$Vertices:
          if ((_$seen._value & _$PolygonNodeSchema._$bit$Vertices) != 0) {
            throw const CodableException('Duplicate field "vertices"');
          }
          _$v$Vertices = _$keyed.decodeIntList();
          _$seen |= _$PolygonNodeSchema._$flag$Vertices;
        case _$PolygonNodeSchema._$key$Closed:
          _$v$Closed = _$keyed.readBool();
        case _$PolygonNodeSchema._$key$Kind:
          _$v$Kind = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return PolygonNode(_$v$Vertices!, closed: _$v$Closed, kind: _$v$Kind);
  }

  @override
  int encodedFieldCount(PolygonNode _$instance) => 3;

  @override
  void encodeFields(PolygonNode _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeIntList(
      _$PolygonNodeSchema._$name$Vertices,
      _$instance.vertices,
    );
    _$keyed.encodeBool(_$PolygonNodeSchema._$name$Closed, _$instance.closed);
    _$keyed.encodeString(_$PolygonNodeSchema._$name$Kind, _$instance.kind);
  }

  @override
  void encode(PolygonNode _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for AdaptiveAuditEvent
// =============================================================================
extension type const _$AdaptiveAuditEventSchema(int _value) {
  // String Name Constants
  static const String _$name$Actor = 'actor';
  static const String _$name$OccurredAt = 'occurredAt';
  static const String _$name$ExpiresAt = 'expiresAt';
  static const String _$name$TraceId = 'traceId';

  // Key Indices for selectKeyIndex()
  static const int _$key$Actor = 0;
  static const int _$key$OccurredAt = 1;
  static const int _$key$ExpiresAt = 2;
  static const int _$key$TraceId = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$AdaptiveAuditEventSchema._$name$Actor,
    _$AdaptiveAuditEventSchema._$name$OccurredAt,
    _$AdaptiveAuditEventSchema._$name$ExpiresAt,
    _$AdaptiveAuditEventSchema._$name$TraceId,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$AdaptiveAuditEventSchema _$none = _$AdaptiveAuditEventSchema(
    0,
  );
  static const int _$bit$Actor = 1 << 0;
  static const _$AdaptiveAuditEventSchema _$flag$Actor =
      _$AdaptiveAuditEventSchema(_$bit$Actor);
  static const int _$bit$OccurredAt = 1 << 1;
  static const _$AdaptiveAuditEventSchema _$flag$OccurredAt =
      _$AdaptiveAuditEventSchema(_$bit$OccurredAt);
  static const int _$bit$TraceId = 1 << 2;
  static const _$AdaptiveAuditEventSchema _$flag$TraceId =
      _$AdaptiveAuditEventSchema(_$bit$TraceId);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$AdaptiveAuditEventSchema _$golden = _$AdaptiveAuditEventSchema(
    _$bit$Actor | _$bit$OccurredAt | _$bit$TraceId,
  );

  @pragma('vm:prefer-inline')
  _$AdaptiveAuditEventSchema operator |(_$AdaptiveAuditEventSchema other) =>
      _$AdaptiveAuditEventSchema(_value | other._value);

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
    if ((_value & _$bit$Actor) == 0) {
      _$missing.add(_$name$Actor);
    }
    if ((_value & _$bit$OccurredAt) == 0) {
      _$missing.add(_$name$OccurredAt);
    }
    if ((_value & _$bit$TraceId) == 0) {
      _$missing.add(_$name$TraceId);
    }
    throw CodableException(
      'Missing required fields for AdaptiveAuditEvent: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for AdaptiveAuditEvent
// =============================================================================
final class AdaptiveAuditEventCodable
    implements KeyedCodable<AdaptiveAuditEvent> {
  const AdaptiveAuditEventCodable();

  @override
  AdaptiveAuditEvent decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$AdaptiveAuditEventSchema._$keyOptions,
    );

    String? _$v$Actor;
    DateTime? _$v$OccurredAt;
    DateTime? _$v$ExpiresAt;
    Uint8List? _$v$TraceId;
    var _$seen = _$AdaptiveAuditEventSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$AdaptiveAuditEventSchema._$keyOptions)) {
        case _$AdaptiveAuditEventSchema._$key$Actor:
          if ((_$seen._value & _$AdaptiveAuditEventSchema._$bit$Actor) != 0) {
            throw const CodableException('Duplicate field "actor"');
          }
          _$v$Actor = _$keyed.readString();
          _$seen |= _$AdaptiveAuditEventSchema._$flag$Actor;
        case _$AdaptiveAuditEventSchema._$key$OccurredAt:
          if ((_$seen._value & _$AdaptiveAuditEventSchema._$bit$OccurredAt) !=
              0) {
            throw const CodableException('Duplicate field "occurredAt"');
          }
          _$v$OccurredAt = _$keyed.decodeValue(
            const AdaptiveEpochOrIsoDateTimeCodable(),
          );
          _$seen |= _$AdaptiveAuditEventSchema._$flag$OccurredAt;
        case _$AdaptiveAuditEventSchema._$key$ExpiresAt:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$ExpiresAt = null;
          } else {
            _$v$ExpiresAt = _$keyed.decodeValue(
              const AdaptiveEpochOrIsoDateTimeCodable(),
            );
          }
        case _$AdaptiveAuditEventSchema._$key$TraceId:
          if ((_$seen._value & _$AdaptiveAuditEventSchema._$bit$TraceId) != 0) {
            throw const CodableException('Duplicate field "traceId"');
          }
          _$v$TraceId = _$keyed.readBytes();
          _$seen |= _$AdaptiveAuditEventSchema._$flag$TraceId;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return AdaptiveAuditEvent(
      actor: _$v$Actor!,
      occurredAt: _$v$OccurredAt!,
      expiresAt: _$v$ExpiresAt,
      traceId: _$v$TraceId!,
    );
  }

  @override
  int encodedFieldCount(AdaptiveAuditEvent _$instance) {
    var _$count = 3;
    if (_$instance.expiresAt != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(AdaptiveAuditEvent _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$AdaptiveAuditEventSchema._$name$Actor,
      _$instance.actor,
    );
    _$keyed.encodeValue(
      _$AdaptiveAuditEventSchema._$name$OccurredAt,
      _$instance.occurredAt,
      const AdaptiveEpochOrIsoDateTimeCodable(),
    );
    final _$v$ExpiresAt = _$instance.expiresAt;
    if (_$v$ExpiresAt != null) {
      _$keyed.encodeValue(
        _$AdaptiveAuditEventSchema._$name$ExpiresAt,
        _$v$ExpiresAt,
        const AdaptiveEpochOrIsoDateTimeCodable(),
      );
    }
    _$keyed.encodeBytes(
      _$AdaptiveAuditEventSchema._$name$TraceId,
      _$instance.traceId,
    );
  }

  @override
  void encode(AdaptiveAuditEvent _$instance, Encoder _$encoder) {
    var _$count = 3;
    final _$v$ExpiresAt = _$instance.expiresAt;
    if (_$v$ExpiresAt != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(
      _$AdaptiveAuditEventSchema._$name$Actor,
      _$instance.actor,
    );
    _$keyed.encodeValue(
      _$AdaptiveAuditEventSchema._$name$OccurredAt,
      _$instance.occurredAt,
      const AdaptiveEpochOrIsoDateTimeCodable(),
    );
    if (_$v$ExpiresAt != null) {
      _$keyed.encodeValue(
        _$AdaptiveAuditEventSchema._$name$ExpiresAt,
        _$v$ExpiresAt,
        const AdaptiveEpochOrIsoDateTimeCodable(),
      );
    }
    _$keyed.encodeBytes(
      _$AdaptiveAuditEventSchema._$name$TraceId,
      _$instance.traceId,
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EmptyMarker
// =============================================================================
extension type const _$EmptyMarkerSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const []);
}

// =============================================================================
// 2. Companion Codable for EmptyMarker
// =============================================================================
final class EmptyMarkerCodable implements KeyedCodable<EmptyMarker> {
  const EmptyMarkerCodable();

  @override
  EmptyMarker decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$EmptyMarkerSchema._$keyOptions);

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EmptyMarkerSchema._$keyOptions)) {
        default:
          _$keyed.skipValue();
      }
    }

    return const EmptyMarker();
  }

  @override
  int encodedFieldCount(EmptyMarker _$instance) => 0;

  @override
  void encodeFields(EmptyMarker _$instance, KeyedEncoder _$keyed) {}

  @override
  void encode(EmptyMarker _$instance, Encoder _$encoder) {
    _$encoder.keyed(length: 0);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for MatrixCell
// =============================================================================
extension type const _$MatrixCellSchema(int _value) {
  // String Name Constants
  static const String _$name$X = 'x';
  static const String _$name$Y = 'y';

  // Key Indices for selectKeyIndex()
  static const int _$key$X = 0;
  static const int _$key$Y = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$MatrixCellSchema._$name$X,
    _$MatrixCellSchema._$name$Y,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$MatrixCellSchema _$none = _$MatrixCellSchema(0);
  static const int _$bit$X = 1 << 0;
  static const _$MatrixCellSchema _$flag$X = _$MatrixCellSchema(_$bit$X);
  static const int _$bit$Y = 1 << 1;
  static const _$MatrixCellSchema _$flag$Y = _$MatrixCellSchema(_$bit$Y);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$MatrixCellSchema _$golden = _$MatrixCellSchema(
    _$bit$X | _$bit$Y,
  );

  @pragma('vm:prefer-inline')
  _$MatrixCellSchema operator |(_$MatrixCellSchema other) =>
      _$MatrixCellSchema(_value | other._value);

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
    if ((_value & _$bit$X) == 0) {
      _$missing.add(_$name$X);
    }
    if ((_value & _$bit$Y) == 0) {
      _$missing.add(_$name$Y);
    }
    throw CodableException(
      'Missing required fields for MatrixCell: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for MatrixCell
// =============================================================================
final class MatrixCellCodable implements KeyedCodable<MatrixCell> {
  const MatrixCellCodable();

  @override
  MatrixCell decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$MatrixCellSchema._$keyOptions);

    int? _$v$X;
    int? _$v$Y;
    var _$seen = _$MatrixCellSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$MatrixCellSchema._$keyOptions)) {
        case _$MatrixCellSchema._$key$X:
          if ((_$seen._value & _$MatrixCellSchema._$bit$X) != 0) {
            throw const CodableException('Duplicate field "x"');
          }
          _$v$X = _$keyed.readInt();
          _$seen |= _$MatrixCellSchema._$flag$X;
        case _$MatrixCellSchema._$key$Y:
          if ((_$seen._value & _$MatrixCellSchema._$bit$Y) != 0) {
            throw const CodableException('Duplicate field "y"');
          }
          _$v$Y = _$keyed.readInt();
          _$seen |= _$MatrixCellSchema._$flag$Y;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return MatrixCell(_$v$X!, _$v$Y!);
  }

  @override
  int encodedFieldCount(MatrixCell _$instance) => 2;

  @override
  void encodeFields(MatrixCell _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$MatrixCellSchema._$name$X, _$instance.x);
    _$keyed.encodeInt(_$MatrixCellSchema._$name$Y, _$instance.y);
  }

  @override
  void encode(MatrixCell _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for MatrixBoard
// =============================================================================
extension type const _$MatrixBoardSchema(int _value) {
  // String Name Constants
  static const String _$name$Cells = 'cells';
  static const String _$name$NullableRows = 'nullableRows';

  // Key Indices for selectKeyIndex()
  static const int _$key$Cells = 0;
  static const int _$key$NullableRows = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$MatrixBoardSchema._$name$Cells,
    _$MatrixBoardSchema._$name$NullableRows,
  ]);
}

// =============================================================================
// 2. Companion Codable for MatrixBoard
// =============================================================================
final class MatrixBoardCodable implements KeyedCodable<MatrixBoard> {
  const MatrixBoardCodable();

  @override
  MatrixBoard decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$MatrixBoardSchema._$keyOptions);

    List<List<MatrixCell>> _$v$Cells = const [];
    List<List<MatrixCell>?> _$v$NullableRows = const [];
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$MatrixBoardSchema._$keyOptions)) {
        case _$MatrixBoardSchema._$key$Cells:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<MatrixCell>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeList(const MatrixCellCodable()));
            }
            _$v$Cells = _$l;
          }
        case _$MatrixBoardSchema._$key$NullableRows:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<MatrixCell>?>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeNullableList(const MatrixCellCodable()));
            }
            _$v$NullableRows = _$l;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return MatrixBoard(cells: _$v$Cells, nullableRows: _$v$NullableRows);
  }

  @override
  int encodedFieldCount(MatrixBoard _$instance) => 2;

  @override
  void encodeFields(MatrixBoard _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeList(
      _$MatrixBoardSchema._$name$Cells,
      _$instance.cells,
      Encodable.fromFunction((List<MatrixCell> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            const MatrixCellCodable().encode(_$elem, _$u.nestedEncoder());
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$MatrixBoardSchema._$name$NullableRows,
      _$instance.nullableRows,
      Encodable.fromFunction((List<MatrixCell>? _$item, _$e) {
        if (_$item case final _$val0?) {
          {
            final _$u1 = _$e.unkeyed(length: _$val0.length);
            for (final _$elem1 in _$val0) {
              const MatrixCellCodable().encode(_$elem1, _$u1.nestedEncoder());
            }
          }
        } else {
          _$e.singleValue().encodeNull();
        }
      }),
    );
  }

  @override
  void encode(MatrixBoard _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}
