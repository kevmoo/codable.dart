// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, omit_local_variable_types, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'person_example.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for Person
// =============================================================================
extension type const _$PersonSchema(int _value) {
  // String Name Constants
  static const String _$name$FirstName = 'first_name';
  static const String _$name$LastName = 'last_name';
  static const String _$name$DateOfBirth = 'dob';
  static const String _$alias$DateOfBirthDateOfBirth = 'date_of_birth';
  static const String _$name$Homepage = 'homepage';
  static const String _$name$SessionTimeout = 'session_timeout';
  static const String _$name$Metadata = 'metadata';
  static const String _$name$OrderCount = 'order_count';

  // Key Indices for selectKeyIndex()
  static const int _$key$FirstName = 0;
  static const int _$key$LastName = 1;
  static const int _$key$DateOfBirth = 2;
  static const int _$aliasKey$DateOfBirthDateOfBirth = 3;
  static const int _$key$Homepage = 4;
  static const int _$key$SessionTimeout = 5;
  static const int _$key$Metadata = 6;
  static const int _$key$OrderCount = 7;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$PersonSchema._$name$FirstName,
    _$PersonSchema._$name$LastName,
    _$PersonSchema._$name$DateOfBirth,
    _$PersonSchema._$alias$DateOfBirthDateOfBirth,
    _$PersonSchema._$name$Homepage,
    _$PersonSchema._$name$SessionTimeout,
    _$PersonSchema._$name$Metadata,
    _$PersonSchema._$name$OrderCount,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$FirstName = 1 << 0;
  static const int _$bit$LastName = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$FirstName | _$bit$LastName;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$FirstName) == 0) {
      _$missing.add(_$name$FirstName);
    }
    if ((_$seen0 & _$bit$LastName) == 0) {
      _$missing.add(_$name$LastName);
    }
    throw CodableException(
      'Missing required fields for Person: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for Person
// =============================================================================
final class PersonCodable implements KeyedCodable<Person> {
  const PersonCodable();

  @override
  Person decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$PersonSchema._$keyOptions);

    String? _$v$FirstName;
    String? _$v$LastName;
    DateTime? _$v$DateOfBirth;
    Uri? _$v$Homepage;
    Duration _$v$SessionTimeout = const Duration(minutes: 30);
    Map<String, Object?> _$v$Metadata = const {};
    int _$v$OrderCount = 0;
    bool _$v$IsTransient = false;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PersonSchema._$keyOptions)) {
        case _$PersonSchema._$key$FirstName:
          if ((_$seen0 & _$PersonSchema._$bit$FirstName) != 0) {
            throw const CodableException(
              'Duplicate field "first_name"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$FirstName = _$keyed.readString();
          _$seen0 |= _$PersonSchema._$bit$FirstName;
        case _$PersonSchema._$key$LastName:
          if ((_$seen0 & _$PersonSchema._$bit$LastName) != 0) {
            throw const CodableException(
              'Duplicate field "last_name"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$LastName = _$keyed.readString();
          _$seen0 |= _$PersonSchema._$bit$LastName;
        case _$PersonSchema._$key$DateOfBirth:
        case _$PersonSchema._$aliasKey$DateOfBirthDateOfBirth:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$DateOfBirth = null;
          } else {
            _$v$DateOfBirth = _$keyed.decodeValue(dateTimeCodable);
          }
        case _$PersonSchema._$key$Homepage:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Homepage = null;
          } else {
            _$v$Homepage = _$keyed.decodeValue(uriCodable);
          }
        case _$PersonSchema._$key$SessionTimeout:
          _$v$SessionTimeout = _$keyed.decodeValue(durationCodable);
        case _$PersonSchema._$key$Metadata:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, Object?>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              if (_$k.isNextNull()) {
                _$k.readNull();
                _$m[_$key] = null;
              } else {
                _$m[_$key] = jsonValueCodable.decode(_$k.nestedDecoder());
              }
            }
            _$v$Metadata = _$m;
          }
        case _$PersonSchema._$key$OrderCount:
          _$v$OrderCount = _$keyed.readInt();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$PersonSchema._$validate(_$seen0);

    return Person(
      firstName: _$v$FirstName!,
      lastName: _$v$LastName!,
      dateOfBirth: _$v$DateOfBirth,
      homepage: _$v$Homepage,
      sessionTimeout: _$v$SessionTimeout,
      metadata: _$v$Metadata,
      orderCount: _$v$OrderCount,
      isTransient: _$v$IsTransient,
    );
  }

  @override
  int encodedFieldCount(Person _$instance) {
    var _$count = 5;
    if (_$instance.dateOfBirth != null) _$count++;
    if (_$instance.homepage != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(Person _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$PersonSchema._$name$FirstName, _$instance.firstName);
    _$keyed.encodeString(_$PersonSchema._$name$LastName, _$instance.lastName);
    final _$v$DateOfBirth = _$instance.dateOfBirth;
    if (_$v$DateOfBirth != null) {
      _$keyed.encodeValue(
        _$PersonSchema._$name$DateOfBirth,
        _$v$DateOfBirth,
        dateTimeCodable,
      );
    }
    final _$v$Homepage = _$instance.homepage;
    if (_$v$Homepage != null) {
      _$keyed.encodeValue(
        _$PersonSchema._$name$Homepage,
        _$v$Homepage,
        uriCodable,
      );
    }
    _$keyed.encodeValue(
      _$PersonSchema._$name$SessionTimeout,
      _$instance.sessionTimeout,
      durationCodable,
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$PersonSchema._$name$Metadata)
          .keyed(length: _$instance.metadata.length);
      for (final _$entry in _$instance.metadata.entries) {
        if (_$entry.value case final _$val1?) {
          jsonValueCodable.encode(_$val1, _$k.nestedEncoder(_$entry.key));
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    _$keyed.encodeInt(_$PersonSchema._$name$OrderCount, _$instance.orderCount);
  }

  @override
  void encode(Person _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for PatchProfile
// =============================================================================
extension type const _$PatchProfileSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Nickname = 'nickname';
  static const String _$name$OmittedWhenNull = 'omittedWhenNull';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Nickname = 1;
  static const int _$key$OmittedWhenNull = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$PatchProfileSchema._$name$Id,
    _$PatchProfileSchema._$name$Nickname,
    _$PatchProfileSchema._$name$OmittedWhenNull,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Id = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Id;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Id) == 0) {
      _$missing.add(_$name$Id);
    }
    throw CodableException(
      'Missing required fields for PatchProfile: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for PatchProfile
// =============================================================================
final class PatchProfileCodable implements KeyedCodable<PatchProfile> {
  const PatchProfileCodable();

  @override
  PatchProfile decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$PatchProfileSchema._$keyOptions);

    String? _$v$Id;
    String? _$v$Nickname;
    String? _$v$OmittedWhenNull;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PatchProfileSchema._$keyOptions)) {
        case _$PatchProfileSchema._$key$Id:
          if ((_$seen0 & _$PatchProfileSchema._$bit$Id) != 0) {
            throw const CodableException(
              'Duplicate field "id"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Id = _$keyed.readString();
          _$seen0 |= _$PatchProfileSchema._$bit$Id;
        case _$PatchProfileSchema._$key$Nickname:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Nickname = null;
          } else {
            _$v$Nickname = _$keyed.readString();
          }
        case _$PatchProfileSchema._$key$OmittedWhenNull:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OmittedWhenNull = null;
          } else {
            _$v$OmittedWhenNull = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$PatchProfileSchema._$validate(_$seen0);

    return PatchProfile(
      id: _$v$Id!,
      nickname: _$v$Nickname,
      omittedWhenNull: _$v$OmittedWhenNull,
    );
  }

  @override
  int encodedFieldCount(PatchProfile _$instance) {
    var _$count = 2;
    if (_$instance.omittedWhenNull != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(PatchProfile _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$PatchProfileSchema._$name$Id, _$instance.id);
    final _$v$Nickname = _$instance.nickname;
    if (_$v$Nickname != null) {
      _$keyed.encodeString(_$PatchProfileSchema._$name$Nickname, _$v$Nickname);
    } else {
      _$keyed.encodeNull(_$PatchProfileSchema._$name$Nickname);
    }
    final _$v$OmittedWhenNull = _$instance.omittedWhenNull;
    if (_$v$OmittedWhenNull != null) {
      _$keyed.encodeString(
        _$PatchProfileSchema._$name$OmittedWhenNull,
        _$v$OmittedWhenNull,
      );
    }
  }

  @override
  void encode(PatchProfile _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Preferences
// =============================================================================
extension type const _$PreferencesSchema(int _value) {
  // String Name Constants
  static const String _$name$Theme = 'theme';

  // Key Indices for selectKeyIndex()
  static const int _$key$Theme = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$PreferencesSchema._$name$Theme,
  ]);
}

// =============================================================================
// 2. Companion Codable for Preferences
// =============================================================================
final class PreferencesCodable implements KeyedCodable<Preferences> {
  const PreferencesCodable();

  @override
  Preferences decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$PreferencesSchema._$keyOptions);

    String? _$v$Theme = 'system';
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PreferencesSchema._$keyOptions)) {
        case _$PreferencesSchema._$key$Theme:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Theme = null;
          } else {
            _$v$Theme = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    return Preferences(theme: _$v$Theme);
  }

  @override
  int encodedFieldCount(Preferences _$instance) => 1;

  @override
  void encodeFields(Preferences _$instance, KeyedEncoder _$keyed) {
    final _$v$Theme = _$instance.theme;
    if (_$v$Theme != null) {
      _$keyed.encodeString(_$PreferencesSchema._$name$Theme, _$v$Theme);
    } else {
      _$keyed.encodeNull(_$PreferencesSchema._$name$Theme);
    }
  }

  @override
  void encode(Preferences _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}
