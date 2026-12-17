// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'test_models.dart';

// =============================================================================
// 1. Unified Schema Descriptor for Point
// =============================================================================
extension type const _$PointSchema(int _value) {
  // String Name Constants
  static const String _$name$X = 'x';
  static const String _$name$Y = 'y';

  // Key Indices for selectKeyIndex()
  static const int _$key$X = 0;
  static const int _$key$Y = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$PointSchema._$name$X,
    _$PointSchema._$name$Y,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$X = 1 << 0;
  static const int _$bit$Y = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$X | _$bit$Y;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$X) == 0) {
      _$missing.add(_$name$X);
    }
    if ((_$seen0 & _$bit$Y) == 0) {
      _$missing.add(_$name$Y);
    }
    throw CodableException(
      'Missing required fields for Point: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for Point
// =============================================================================
final class PointCodable implements KeyedCodable<Point> {
  const PointCodable();

  @override
  Point decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$PointSchema._$keyOptions);

    double? _$v$X;
    double? _$v$Y;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PointSchema._$keyOptions)) {
        case _$PointSchema._$key$X:
          if ((_$seen0 & _$PointSchema._$bit$X) != 0) {
            throw const CodableException(
              'Duplicate field "x"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$X = _$keyed.readDouble();
          _$seen0 |= _$PointSchema._$bit$X;
        case _$PointSchema._$key$Y:
          if ((_$seen0 & _$PointSchema._$bit$Y) != 0) {
            throw const CodableException(
              'Duplicate field "y"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Y = _$keyed.readDouble();
          _$seen0 |= _$PointSchema._$bit$Y;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$PointSchema._$validate(_$seen0);

    return Point(_$v$X!, _$v$Y!);
  }

  @override
  int encodedFieldCount(Point _$instance) => 2;

  @override
  void encodeFields(Point _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeDouble(_$PointSchema._$name$X, _$instance.x);
    _$keyed.encodeDouble(_$PointSchema._$name$Y, _$instance.y);
  }

  @override
  void encode(Point _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for UserAccount
// =============================================================================
extension type const _$UserAccountSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$EmailAddress = 'email_address';
  static const String _$alias$EmailAddressEmail = 'email';
  static const String _$alias$EmailAddressContactEmail = 'contact_email';
  static const String _$name$Role = 'role';
  static const String _$name$Tags = 'tags';
  static const String _$name$Location = 'location';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$EmailAddress = 1;
  static const int _$aliasKey$EmailAddressEmail = 2;
  static const int _$aliasKey$EmailAddressContactEmail = 3;
  static const int _$key$Role = 4;
  static const int _$key$Tags = 5;
  static const int _$key$Location = 6;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$UserAccountSchema._$name$Id,
    _$UserAccountSchema._$name$EmailAddress,
    _$UserAccountSchema._$alias$EmailAddressEmail,
    _$UserAccountSchema._$alias$EmailAddressContactEmail,
    _$UserAccountSchema._$name$Role,
    _$UserAccountSchema._$name$Tags,
    _$UserAccountSchema._$name$Location,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Id = 1 << 0;
  static const int _$bit$EmailAddress = 1 << 1;
  static const int _$bit$Role = 1 << 2;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Id | _$bit$EmailAddress | _$bit$Role;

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
    if ((_$seen0 & _$bit$EmailAddress) == 0) {
      _$missing.add(_$name$EmailAddress);
    }
    if ((_$seen0 & _$bit$Role) == 0) {
      _$missing.add(_$name$Role);
    }
    throw CodableException(
      'Missing required fields for UserAccount: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);
}

// =============================================================================
// 2. Companion Codable for UserAccount
// =============================================================================
final class UserAccountCodable implements KeyedCodable<UserAccount> {
  const UserAccountCodable();

  @override
  UserAccount decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$UserAccountSchema._$keyOptions);

    String? _$v$Id;
    String? _$v$EmailAddress;
    UserRole? _$v$Role;
    List<String> _$v$Tags = const [];
    Float64List? _$v$Location;
    String _$v$InternalId = '';
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$UserAccountSchema._$keyOptions)) {
        case _$UserAccountSchema._$key$Id:
          if ((_$seen0 & _$UserAccountSchema._$bit$Id) != 0) {
            throw const CodableException(
              'Duplicate field "id"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Id = _$keyed.readString();
          _$seen0 |= _$UserAccountSchema._$bit$Id;
        case _$UserAccountSchema._$key$EmailAddress:
        case _$UserAccountSchema._$aliasKey$EmailAddressEmail:
        case _$UserAccountSchema._$aliasKey$EmailAddressContactEmail:
          if ((_$seen0 & _$UserAccountSchema._$bit$EmailAddress) != 0) {
            throw const CodableException(
              'Duplicate field "email_address"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$EmailAddress = _$keyed.readString();
          _$seen0 |= _$UserAccountSchema._$bit$EmailAddress;
        case _$UserAccountSchema._$key$Role:
          if ((_$seen0 & _$UserAccountSchema._$bit$Role) != 0) {
            throw const CodableException(
              'Duplicate field "role"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          final _$enumIndex = _$keyed.selectStringIndex(
            _$UserAccountSchema._$enum$UserRole,
          );
          if (_$enumIndex >= 0 && _$enumIndex < UserRole.values.length) {
            _$v$Role = UserRole.values[_$enumIndex];
          } else {
            throw const CodableException(
              'Unknown UserRole value',
              kind: CodableErrorKind.invalidValue,
            );
          }
          _$seen0 |= _$UserAccountSchema._$bit$Role;
        case _$UserAccountSchema._$key$Tags:
          _$v$Tags = _$keyed.decodeStringList();
        case _$UserAccountSchema._$key$Location:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Location = null;
          } else {
            _$v$Location = _$keyed.decodeFloat64List();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$UserAccountSchema._$validate(_$seen0);

    return UserAccount(
      id: _$v$Id!,
      emailAddress: _$v$EmailAddress!,
      role: _$v$Role!,
      tags: _$v$Tags,
      location: _$v$Location,
      internalId: _$v$InternalId,
    );
  }

  @override
  int encodedFieldCount(UserAccount _$instance) {
    var _$count = 4;
    if (_$instance.location != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(UserAccount _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$UserAccountSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(
      _$UserAccountSchema._$name$EmailAddress,
      _$instance.emailAddress,
    );
    _$keyed.encodeString(_$UserAccountSchema._$name$Role, _$instance.role.name);
    _$keyed.encodeStringList(_$UserAccountSchema._$name$Tags, _$instance.tags);
    final _$v$Location = _$instance.location;
    if (_$v$Location != null) {
      _$keyed.encodeDoubleList(
        _$UserAccountSchema._$name$Location,
        _$v$Location,
      );
    }
  }

  @override
  void encode(UserAccount _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Address
// =============================================================================
extension type const _$AddressSchema(int _value) {
  // String Name Constants
  static const String _$name$City = 'city';
  static const String _$name$Street = 'street';

  // Key Indices for selectKeyIndex()
  static const int _$key$City = 0;
  static const int _$key$Street = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$AddressSchema._$name$City,
    _$AddressSchema._$name$Street,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$City = 1 << 0;
  static const int _$bit$Street = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$City | _$bit$Street;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$City) == 0) {
      _$missing.add(_$name$City);
    }
    if ((_$seen0 & _$bit$Street) == 0) {
      _$missing.add(_$name$Street);
    }
    throw CodableException(
      'Missing required fields for Address: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for Address
// =============================================================================
final class AddressCodable implements KeyedCodable<Address> {
  const AddressCodable();

  @override
  Address decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$AddressSchema._$keyOptions);

    String? _$v$City;
    String? _$v$Street;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$AddressSchema._$keyOptions)) {
        case _$AddressSchema._$key$City:
          if ((_$seen0 & _$AddressSchema._$bit$City) != 0) {
            throw const CodableException(
              'Duplicate field "city"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$City = _$keyed.readString();
          _$seen0 |= _$AddressSchema._$bit$City;
        case _$AddressSchema._$key$Street:
          if ((_$seen0 & _$AddressSchema._$bit$Street) != 0) {
            throw const CodableException(
              'Duplicate field "street"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Street = _$keyed.readString();
          _$seen0 |= _$AddressSchema._$bit$Street;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$AddressSchema._$validate(_$seen0);

    return Address(city: _$v$City!, street: _$v$Street!);
  }

  @override
  int encodedFieldCount(Address _$instance) => 2;

  @override
  void encodeFields(Address _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$AddressSchema._$name$City, _$instance.city);
    _$keyed.encodeString(_$AddressSchema._$name$Street, _$instance.street);
  }

  @override
  void encode(Address _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Enterprise
// =============================================================================
extension type const _$EnterpriseSchema(int _value) {
  // String Name Constants
  static const String _$name$Name = 'name';
  static const String _$name$Headquarter = 'headquarter';
  static const String _$name$Branches = 'branches';
  static const String _$name$Categories = 'categories';
  static const String _$name$HeadcountByDept = 'headcountByDept';

  // Key Indices for selectKeyIndex()
  static const int _$key$Name = 0;
  static const int _$key$Headquarter = 1;
  static const int _$key$Branches = 2;
  static const int _$key$Categories = 3;
  static const int _$key$HeadcountByDept = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$EnterpriseSchema._$name$Name,
    _$EnterpriseSchema._$name$Headquarter,
    _$EnterpriseSchema._$name$Branches,
    _$EnterpriseSchema._$name$Categories,
    _$EnterpriseSchema._$name$HeadcountByDept,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Name = 1 << 0;
  static const int _$bit$Headquarter = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Name | _$bit$Headquarter;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    if ((_$seen0 & _$bit$Headquarter) == 0) {
      _$missing.add(_$name$Headquarter);
    }
    throw CodableException(
      'Missing required fields for Enterprise: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for Enterprise
// =============================================================================
final class EnterpriseCodable implements KeyedCodable<Enterprise> {
  const EnterpriseCodable();

  @override
  Enterprise decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$EnterpriseSchema._$keyOptions);

    String? _$v$Name;
    Address? _$v$Headquarter;
    List<Address> _$v$Branches = const [];
    Set<String> _$v$Categories = const {};
    Map<String, int> _$v$HeadcountByDept = const {};
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EnterpriseSchema._$keyOptions)) {
        case _$EnterpriseSchema._$key$Name:
          if ((_$seen0 & _$EnterpriseSchema._$bit$Name) != 0) {
            throw const CodableException(
              'Duplicate field "name"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Name = _$keyed.readString();
          _$seen0 |= _$EnterpriseSchema._$bit$Name;
        case _$EnterpriseSchema._$key$Headquarter:
          if ((_$seen0 & _$EnterpriseSchema._$bit$Headquarter) != 0) {
            throw const CodableException(
              'Duplicate field "headquarter"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Headquarter = const AddressCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$EnterpriseSchema._$bit$Headquarter;
        case _$EnterpriseSchema._$key$Branches:
          _$v$Branches = const AddressCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$EnterpriseSchema._$key$Categories:
          _$v$Categories = _$keyed.decodeStringList().toSet();
        case _$EnterpriseSchema._$key$HeadcountByDept:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, int>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readInt();
            }
            _$v$HeadcountByDept = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$EnterpriseSchema._$validate(_$seen0);

    return Enterprise(
      name: _$v$Name!,
      headquarter: _$v$Headquarter!,
      branches: _$v$Branches,
      categories: _$v$Categories,
      headcountByDept: _$v$HeadcountByDept,
    );
  }

  @override
  int encodedFieldCount(Enterprise _$instance) => 5;

  @override
  void encodeFields(Enterprise _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$EnterpriseSchema._$name$Name, _$instance.name);
    _$keyed.encodeValue(
      _$EnterpriseSchema._$name$Headquarter,
      _$instance.headquarter,
      const AddressCodable(),
    );
    _$keyed.encodeList(
      _$EnterpriseSchema._$name$Branches,
      _$instance.branches,
      const AddressCodable(),
    );
    _$keyed.encodeStringList(
      _$EnterpriseSchema._$name$Categories,
      _$instance.categories.toList(),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$EnterpriseSchema._$name$HeadcountByDept)
          .keyed(length: _$instance.headcountByDept.length);
      for (final _$entry in _$instance.headcountByDept.entries) {
        _$k.encodeInt(_$entry.key, _$entry.value);
      }
    }
  }

  @override
  void encode(Enterprise _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 5));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for UserProfileCustom
// =============================================================================
extension type const _$UserProfileCustomSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Zip = 'zip';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Zip = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$UserProfileCustomSchema._$name$Id,
    _$UserProfileCustomSchema._$name$Zip,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Id = 1 << 0;
  static const int _$bit$Zip = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Id | _$bit$Zip;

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
    if ((_$seen0 & _$bit$Zip) == 0) {
      _$missing.add(_$name$Zip);
    }
    throw CodableException(
      'Missing required fields for UserProfileCustom: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for UserProfileCustom
// =============================================================================
final class UserProfileCustomCodable
    implements KeyedCodable<UserProfileCustom> {
  const UserProfileCustomCodable();

  @override
  UserProfileCustom decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$UserProfileCustomSchema._$keyOptions,
    );

    String? _$v$Id;
    String? _$v$Zip;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$UserProfileCustomSchema._$keyOptions)) {
        case _$UserProfileCustomSchema._$key$Id:
          if ((_$seen0 & _$UserProfileCustomSchema._$bit$Id) != 0) {
            throw const CodableException(
              'Duplicate field "id"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Id = _$keyed.readString();
          _$seen0 |= _$UserProfileCustomSchema._$bit$Id;
        case _$UserProfileCustomSchema._$key$Zip:
          if ((_$seen0 & _$UserProfileCustomSchema._$bit$Zip) != 0) {
            throw const CodableException(
              'Duplicate field "zip"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Zip = _$keyed.decodeValue(const ZipCodeDecoder());
          _$seen0 |= _$UserProfileCustomSchema._$bit$Zip;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$UserProfileCustomSchema._$validate(_$seen0);

    return UserProfileCustom(id: _$v$Id!, zip: _$v$Zip!);
  }

  @override
  int encodedFieldCount(UserProfileCustom _$instance) => 2;

  @override
  void encodeFields(UserProfileCustom _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$UserProfileCustomSchema._$name$Id, _$instance.id);
    _$keyed.encodeValue(
      _$UserProfileCustomSchema._$name$Zip,
      _$instance.zip,
      const ZipCodeDecoder(),
    );
  }

  @override
  void encode(UserProfileCustom _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CodableKeyVariantsModel
// =============================================================================
extension type const _$CodableKeyVariantsModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Zip = 'zip';
  static const String _$name$DecodeOnlyZip = 'decodeOnlyZip';
  static const String _$name$UpperCode = 'upperCode';
  static const String _$name$CreatedAt = 'createdAt';

  // Key Indices for selectKeyIndex()
  static const int _$key$Zip = 0;
  static const int _$key$DecodeOnlyZip = 1;
  static const int _$key$UpperCode = 2;
  static const int _$key$CreatedAt = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CodableKeyVariantsModelSchema._$name$Zip,
    _$CodableKeyVariantsModelSchema._$name$DecodeOnlyZip,
    _$CodableKeyVariantsModelSchema._$name$UpperCode,
    _$CodableKeyVariantsModelSchema._$name$CreatedAt,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Zip = 1 << 0;
  static const int _$bit$DecodeOnlyZip = 1 << 1;
  static const int _$bit$UpperCode = 1 << 2;
  static const int _$bit$CreatedAt = 1 << 3;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$Zip | _$bit$DecodeOnlyZip | _$bit$UpperCode | _$bit$CreatedAt;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Zip) == 0) {
      _$missing.add(_$name$Zip);
    }
    if ((_$seen0 & _$bit$DecodeOnlyZip) == 0) {
      _$missing.add(_$name$DecodeOnlyZip);
    }
    if ((_$seen0 & _$bit$UpperCode) == 0) {
      _$missing.add(_$name$UpperCode);
    }
    if ((_$seen0 & _$bit$CreatedAt) == 0) {
      _$missing.add(_$name$CreatedAt);
    }
    throw CodableException(
      'Missing required fields for CodableKeyVariantsModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for CodableKeyVariantsModel
// =============================================================================
final class CodableKeyVariantsModelCodable
    implements KeyedCodable<CodableKeyVariantsModel> {
  const CodableKeyVariantsModelCodable();

  @override
  CodableKeyVariantsModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CodableKeyVariantsModelSchema._$keyOptions,
    );

    String? _$v$Zip;
    String? _$v$DecodeOnlyZip;
    String? _$v$UpperCode;
    DateTime? _$v$CreatedAt;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$CodableKeyVariantsModelSchema._$keyOptions,
      )) {
        case _$CodableKeyVariantsModelSchema._$key$Zip:
          if ((_$seen0 & _$CodableKeyVariantsModelSchema._$bit$Zip) != 0) {
            throw const CodableException(
              'Duplicate field "zip"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Zip = _$keyed.decodeValue(const ZipCodeDecoder());
          _$seen0 |= _$CodableKeyVariantsModelSchema._$bit$Zip;
        case _$CodableKeyVariantsModelSchema._$key$DecodeOnlyZip:
          if ((_$seen0 & _$CodableKeyVariantsModelSchema._$bit$DecodeOnlyZip) !=
              0) {
            throw const CodableException(
              'Duplicate field "decodeOnlyZip"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$DecodeOnlyZip = _$keyed.decodeValue(const ZipDecodeOnly());
          _$seen0 |= _$CodableKeyVariantsModelSchema._$bit$DecodeOnlyZip;
        case _$CodableKeyVariantsModelSchema._$key$UpperCode:
          if ((_$seen0 & _$CodableKeyVariantsModelSchema._$bit$UpperCode) !=
              0) {
            throw const CodableException(
              'Duplicate field "upperCode"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$UpperCode = _$keyed.readString();
          _$seen0 |= _$CodableKeyVariantsModelSchema._$bit$UpperCode;
        case _$CodableKeyVariantsModelSchema._$key$CreatedAt:
          if ((_$seen0 & _$CodableKeyVariantsModelSchema._$bit$CreatedAt) !=
              0) {
            throw const CodableException(
              'Duplicate field "createdAt"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$CreatedAt = _$keyed.decodeValue(const EpochMsDateTimeDecoder());
          _$seen0 |= _$CodableKeyVariantsModelSchema._$bit$CreatedAt;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CodableKeyVariantsModelSchema._$validate(_$seen0);

    return CodableKeyVariantsModel(
      zip: _$v$Zip!,
      decodeOnlyZip: _$v$DecodeOnlyZip!,
      upperCode: _$v$UpperCode!,
      createdAt: _$v$CreatedAt!,
    );
  }

  @override
  int encodedFieldCount(CodableKeyVariantsModel _$instance) => 4;

  @override
  void encodeFields(CodableKeyVariantsModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$CodableKeyVariantsModelSchema._$name$Zip,
      _$instance.zip,
      const ZipCodeDecoder(),
    );
    _$keyed.encodeString(
      _$CodableKeyVariantsModelSchema._$name$DecodeOnlyZip,
      _$instance.decodeOnlyZip,
    );
    _$keyed.encodeValue(
      _$CodableKeyVariantsModelSchema._$name$UpperCode,
      _$instance.upperCode,
      const UpperCaseStringEncoder(),
    );
    _$keyed.encodeValue(
      _$CodableKeyVariantsModelSchema._$name$CreatedAt,
      _$instance.createdAt,
      const EpochMsDateTimeEncoder(),
    );
  }

  @override
  void encode(CodableKeyVariantsModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 4));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NumericMeasurement
// =============================================================================
extension type const _$NumericMeasurementSchema(int _value) {
  // String Name Constants
  static const String _$name$Score = 'score';
  static const String _$name$OptionalScore = 'optionalScore';
  static const String _$name$Samples = 'samples';
  static const String _$name$NullableSamples = 'nullableSamples';
  static const String _$name$DistinctValues = 'distinctValues';
  static const String _$name$Metrics = 'metrics';
  static const String _$name$NullableMetrics = 'nullableMetrics';

  // Key Indices for selectKeyIndex()
  static const int _$key$Score = 0;
  static const int _$key$OptionalScore = 1;
  static const int _$key$Samples = 2;
  static const int _$key$NullableSamples = 3;
  static const int _$key$DistinctValues = 4;
  static const int _$key$Metrics = 5;
  static const int _$key$NullableMetrics = 6;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$NumericMeasurementSchema._$name$Score,
    _$NumericMeasurementSchema._$name$OptionalScore,
    _$NumericMeasurementSchema._$name$Samples,
    _$NumericMeasurementSchema._$name$NullableSamples,
    _$NumericMeasurementSchema._$name$DistinctValues,
    _$NumericMeasurementSchema._$name$Metrics,
    _$NumericMeasurementSchema._$name$NullableMetrics,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Score = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Score;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Score) == 0) {
      _$missing.add(_$name$Score);
    }
    throw CodableException(
      'Missing required fields for NumericMeasurement: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for NumericMeasurement
// =============================================================================
final class NumericMeasurementCodable
    implements KeyedCodable<NumericMeasurement> {
  const NumericMeasurementCodable();

  @override
  NumericMeasurement decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NumericMeasurementSchema._$keyOptions,
    );

    num? _$v$Score;
    num? _$v$OptionalScore;
    List<num> _$v$Samples = const [];
    List<num?> _$v$NullableSamples = const [];
    Set<num> _$v$DistinctValues = const {};
    Map<String, num> _$v$Metrics = const {};
    Map<String, num?> _$v$NullableMetrics = const {};
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NumericMeasurementSchema._$keyOptions)) {
        case _$NumericMeasurementSchema._$key$Score:
          if ((_$seen0 & _$NumericMeasurementSchema._$bit$Score) != 0) {
            throw const CodableException(
              'Duplicate field "score"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Score = _$keyed.readNum();
          _$seen0 |= _$NumericMeasurementSchema._$bit$Score;
        case _$NumericMeasurementSchema._$key$OptionalScore:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptionalScore = null;
          } else {
            _$v$OptionalScore = _$keyed.readNum();
          }
        case _$NumericMeasurementSchema._$key$Samples:
          _$v$Samples = _$keyed.decodeList<num>(
            Decodable.fromFunction((_$d) => _$d.singleValue().readNum()),
          );
        case _$NumericMeasurementSchema._$key$NullableSamples:
          _$v$NullableSamples = _$keyed.decodeList<num?>(
            Decodable.fromFunction(
              (_$d) => _$d.singleValue().readNullableNum(),
            ),
          );
        case _$NumericMeasurementSchema._$key$DistinctValues:
          _$v$DistinctValues = _$keyed
              .decodeList<num>(
                Decodable.fromFunction((_$d) => _$d.singleValue().readNum()),
              )
              .toSet();
        case _$NumericMeasurementSchema._$key$Metrics:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, num>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readNum();
            }
            _$v$Metrics = _$m;
          }
        case _$NumericMeasurementSchema._$key$NullableMetrics:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, num?>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readNullableNum();
            }
            _$v$NullableMetrics = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$NumericMeasurementSchema._$validate(_$seen0);

    return NumericMeasurement(
      score: _$v$Score!,
      optionalScore: _$v$OptionalScore,
      samples: _$v$Samples,
      nullableSamples: _$v$NullableSamples,
      distinctValues: _$v$DistinctValues,
      metrics: _$v$Metrics,
      nullableMetrics: _$v$NullableMetrics,
    );
  }

  @override
  int encodedFieldCount(NumericMeasurement _$instance) {
    var _$count = 6;
    if (_$instance.optionalScore != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(NumericMeasurement _$instance, KeyedEncoder _$keyed) {
    switch (_$instance.score) {
      case final int _$v:
        _$keyed.encodeInt(_$NumericMeasurementSchema._$name$Score, _$v);
      case final _$v:
        _$keyed.encodeDouble(
          _$NumericMeasurementSchema._$name$Score,
          _$v.toDouble(),
        );
    }
    final _$v$OptionalScore = _$instance.optionalScore;
    if (_$v$OptionalScore != null) {
      switch (_$v$OptionalScore) {
        case final int _$v:
          _$keyed.encodeInt(
            _$NumericMeasurementSchema._$name$OptionalScore,
            _$v,
          );
        case final _$v:
          _$keyed.encodeDouble(
            _$NumericMeasurementSchema._$name$OptionalScore,
            _$v.toDouble(),
          );
      }
    }
    _$keyed.encodeList(
      _$NumericMeasurementSchema._$name$Samples,
      _$instance.samples,
      Encodable.fromFunction((num _$item, _$e) {
        switch (_$item) {
          case final int _$v:
            _$e.singleValue().encodeInt(_$v);
          case final _$v:
            _$e.singleValue().encodeDouble(_$v.toDouble());
        }
      }),
    );
    _$keyed.encodeList(
      _$NumericMeasurementSchema._$name$NullableSamples,
      _$instance.nullableSamples,
      Encodable.fromFunction((num? _$item, _$e) {
        switch (_$item) {
          case null:
            _$e.singleValue().encodeNull();
          case final int _$v:
            _$e.singleValue().encodeInt(_$v);
          case final _$v:
            _$e.singleValue().encodeDouble(_$v.toDouble());
        }
      }),
    );
    _$keyed.encodeList(
      _$NumericMeasurementSchema._$name$DistinctValues,
      _$instance.distinctValues,
      Encodable.fromFunction((num _$item, _$e) {
        switch (_$item) {
          case final int _$v:
            _$e.singleValue().encodeInt(_$v);
          case final _$v:
            _$e.singleValue().encodeDouble(_$v.toDouble());
        }
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$NumericMeasurementSchema._$name$Metrics)
          .keyed(length: _$instance.metrics.length);
      for (final _$entry in _$instance.metrics.entries) {
        switch (_$entry.value) {
          case final int _$v:
            _$k.encodeInt(_$entry.key, _$v);
          case final _$v:
            _$k.encodeDouble(_$entry.key, _$v.toDouble());
        }
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$NumericMeasurementSchema._$name$NullableMetrics)
          .keyed(length: _$instance.nullableMetrics.length);
      for (final _$entry in _$instance.nullableMetrics.entries) {
        switch (_$entry.value) {
          case null:
            _$k.encodeNull(_$entry.key);
          case final int _$v:
            _$k.encodeInt(_$entry.key, _$v);
          case final _$v:
            _$k.encodeDouble(_$entry.key, _$v.toDouble());
        }
      }
    }
  }

  @override
  void encode(NumericMeasurement _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Team
// =============================================================================
extension type const _$TeamSchema(int _value) {
  // String Name Constants
  static const String _$name$Name = 'name';
  static const String _$name$Roles = 'roles';
  static const String _$name$NullableTags = 'nullableTags';
  static const String _$name$Scores = 'scores';

  // Key Indices for selectKeyIndex()
  static const int _$key$Name = 0;
  static const int _$key$Roles = 1;
  static const int _$key$NullableTags = 2;
  static const int _$key$Scores = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$TeamSchema._$name$Name,
    _$TeamSchema._$name$Roles,
    _$TeamSchema._$name$NullableTags,
    _$TeamSchema._$name$Scores,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Name = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Name;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    throw CodableException(
      'Missing required fields for Team: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);
}

// =============================================================================
// 2. Companion Codable for Team
// =============================================================================
final class TeamCodable implements KeyedCodable<Team> {
  const TeamCodable();

  @override
  Team decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$TeamSchema._$keyOptions);

    String? _$v$Name;
    List<UserRole> _$v$Roles = const [];
    Set<String?> _$v$NullableTags = const {};
    Map<String, int?> _$v$Scores = const {};
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TeamSchema._$keyOptions)) {
        case _$TeamSchema._$key$Name:
          if ((_$seen0 & _$TeamSchema._$bit$Name) != 0) {
            throw const CodableException(
              'Duplicate field "name"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Name = _$keyed.readString();
          _$seen0 |= _$TeamSchema._$bit$Name;
        case _$TeamSchema._$key$Roles:
          _$v$Roles = _$keyed.decodeList(
            Decodable.fromFunction((_$d) {
              final _$raw = _$d.singleValue().readString();
              final _$idx = _$TeamSchema._$enum$UserRole.indexOf(_$raw);
              if (_$idx < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$raw}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$raw,
                );
              }
              return UserRole.values[_$idx];
            }),
          );
        case _$TeamSchema._$key$NullableTags:
          _$v$NullableTags = _$keyed
              .decodeList<String?>(
                Decodable.fromFunction(
                  (_$d) => _$d.singleValue().readNullableString(),
                ),
              )
              .toSet();
        case _$TeamSchema._$key$Scores:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, int?>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readNullableInt();
            }
            _$v$Scores = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$TeamSchema._$validate(_$seen0);

    return Team(
      name: _$v$Name!,
      roles: _$v$Roles,
      nullableTags: _$v$NullableTags,
      scores: _$v$Scores,
    );
  }

  @override
  int encodedFieldCount(Team _$instance) => 4;

  @override
  void encodeFields(Team _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$TeamSchema._$name$Name, _$instance.name);
    _$keyed.encodeList(
      _$TeamSchema._$name$Roles,
      _$instance.roles,
      Encodable.fromFunction((UserRole _$item, _$e) {
        _$e.singleValue().encodeString(_$item.name);
      }),
    );
    _$keyed.encodeList(
      _$TeamSchema._$name$NullableTags,
      _$instance.nullableTags,
      Encodable.fromFunction((String? _$item, _$e) {
        _$e.singleValue().encodeNullableString(_$item);
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$TeamSchema._$name$Scores)
          .keyed(length: _$instance.scores.length);
      for (final _$entry in _$instance.scores.entries) {
        if (_$entry.value case final _$val1?) {
          _$k.encodeInt(_$entry.key, _$val1);
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
  }

  @override
  void encode(Team _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 4));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for PrimitiveCollectionsModel
// =============================================================================
extension type const _$PrimitiveCollectionsModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Ints = 'ints';
  static const String _$name$Doubles = 'doubles';
  static const String _$name$Strings = 'strings';
  static const String _$name$Bools = 'bools';
  static const String _$name$Float64s = 'float64s';
  static const String _$name$Matrix = 'matrix';
  static const String _$name$NestedFloats = 'nestedFloats';

  // Key Indices for selectKeyIndex()
  static const int _$key$Ints = 0;
  static const int _$key$Doubles = 1;
  static const int _$key$Strings = 2;
  static const int _$key$Bools = 3;
  static const int _$key$Float64s = 4;
  static const int _$key$Matrix = 5;
  static const int _$key$NestedFloats = 6;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$PrimitiveCollectionsModelSchema._$name$Ints,
    _$PrimitiveCollectionsModelSchema._$name$Doubles,
    _$PrimitiveCollectionsModelSchema._$name$Strings,
    _$PrimitiveCollectionsModelSchema._$name$Bools,
    _$PrimitiveCollectionsModelSchema._$name$Float64s,
    _$PrimitiveCollectionsModelSchema._$name$Matrix,
    _$PrimitiveCollectionsModelSchema._$name$NestedFloats,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Float64s = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Float64s;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Float64s) == 0) {
      _$missing.add(_$name$Float64s);
    }
    throw CodableException(
      'Missing required fields for PrimitiveCollectionsModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for PrimitiveCollectionsModel
// =============================================================================
final class PrimitiveCollectionsModelCodable
    implements KeyedCodable<PrimitiveCollectionsModel> {
  const PrimitiveCollectionsModelCodable();

  @override
  PrimitiveCollectionsModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$PrimitiveCollectionsModelSchema._$keyOptions,
    );

    List<int> _$v$Ints = const [];
    List<double> _$v$Doubles = const [];
    List<String> _$v$Strings = const [];
    List<bool> _$v$Bools = const [];
    Float64List? _$v$Float64s;
    List<List<double>> _$v$Matrix = const [];
    List<Float64List> _$v$NestedFloats = const [];
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$PrimitiveCollectionsModelSchema._$keyOptions,
      )) {
        case _$PrimitiveCollectionsModelSchema._$key$Ints:
          _$v$Ints = _$keyed.decodeIntList();
        case _$PrimitiveCollectionsModelSchema._$key$Doubles:
          _$v$Doubles = _$keyed.decodeDoubleList();
        case _$PrimitiveCollectionsModelSchema._$key$Strings:
          _$v$Strings = _$keyed.decodeStringList();
        case _$PrimitiveCollectionsModelSchema._$key$Bools:
          _$v$Bools = _$keyed.decodeBoolList();
        case _$PrimitiveCollectionsModelSchema._$key$Float64s:
          if ((_$seen0 & _$PrimitiveCollectionsModelSchema._$bit$Float64s) !=
              0) {
            throw const CodableException(
              'Duplicate field "float64s"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Float64s = _$keyed.decodeFloat64List();
          _$seen0 |= _$PrimitiveCollectionsModelSchema._$bit$Float64s;
        case _$PrimitiveCollectionsModelSchema._$key$Matrix:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<double>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeDoubleList());
            }
            _$v$Matrix = _$l;
          }
        case _$PrimitiveCollectionsModelSchema._$key$NestedFloats:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <Float64List>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeFloat64List());
            }
            _$v$NestedFloats = _$l;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$PrimitiveCollectionsModelSchema._$validate(_$seen0);

    return PrimitiveCollectionsModel(
      ints: _$v$Ints,
      doubles: _$v$Doubles,
      strings: _$v$Strings,
      bools: _$v$Bools,
      float64s: _$v$Float64s!,
      matrix: _$v$Matrix,
      nestedFloats: _$v$NestedFloats,
    );
  }

  @override
  int encodedFieldCount(PrimitiveCollectionsModel _$instance) => 7;

  @override
  void encodeFields(
    PrimitiveCollectionsModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeIntList(
      _$PrimitiveCollectionsModelSchema._$name$Ints,
      _$instance.ints,
    );
    _$keyed.encodeDoubleList(
      _$PrimitiveCollectionsModelSchema._$name$Doubles,
      _$instance.doubles,
    );
    _$keyed.encodeStringList(
      _$PrimitiveCollectionsModelSchema._$name$Strings,
      _$instance.strings,
    );
    _$keyed.encodeBoolList(
      _$PrimitiveCollectionsModelSchema._$name$Bools,
      _$instance.bools,
    );
    _$keyed.encodeDoubleList(
      _$PrimitiveCollectionsModelSchema._$name$Float64s,
      _$instance.float64s,
    );
    _$keyed.encodeList(
      _$PrimitiveCollectionsModelSchema._$name$Matrix,
      _$instance.matrix,
      Encodable.fromFunction((List<double> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeDouble(_$elem);
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$PrimitiveCollectionsModelSchema._$name$NestedFloats,
      _$instance.nestedFloats,
      Encodable.fromFunction((Float64List _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeDouble(_$elem);
          }
        }
      }),
    );
  }

  @override
  void encode(PrimitiveCollectionsModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 7));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for BinaryPayloadModel
// =============================================================================
extension type const _$BinaryPayloadModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Payload = 'payload';
  static const String _$name$Signature = 'signature';
  static const String _$name$Chunks = 'chunks';
  static const String _$name$NullableChunks = 'nullableChunks';
  static const String _$name$NamedBlobs = 'namedBlobs';

  // Key Indices for selectKeyIndex()
  static const int _$key$Payload = 0;
  static const int _$key$Signature = 1;
  static const int _$key$Chunks = 2;
  static const int _$key$NullableChunks = 3;
  static const int _$key$NamedBlobs = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$BinaryPayloadModelSchema._$name$Payload,
    _$BinaryPayloadModelSchema._$name$Signature,
    _$BinaryPayloadModelSchema._$name$Chunks,
    _$BinaryPayloadModelSchema._$name$NullableChunks,
    _$BinaryPayloadModelSchema._$name$NamedBlobs,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Payload = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Payload;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Payload) == 0) {
      _$missing.add(_$name$Payload);
    }
    throw CodableException(
      'Missing required fields for BinaryPayloadModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for BinaryPayloadModel
// =============================================================================
final class BinaryPayloadModelCodable
    implements KeyedCodable<BinaryPayloadModel> {
  const BinaryPayloadModelCodable();

  @override
  BinaryPayloadModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$BinaryPayloadModelSchema._$keyOptions,
    );

    Uint8List? _$v$Payload;
    Uint8List? _$v$Signature;
    List<Uint8List> _$v$Chunks = const [];
    List<Uint8List?> _$v$NullableChunks = const [];
    Map<String, Uint8List> _$v$NamedBlobs = const {};
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$BinaryPayloadModelSchema._$keyOptions)) {
        case _$BinaryPayloadModelSchema._$key$Payload:
          if ((_$seen0 & _$BinaryPayloadModelSchema._$bit$Payload) != 0) {
            throw const CodableException(
              'Duplicate field "payload"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Payload = _$keyed.readBytes();
          _$seen0 |= _$BinaryPayloadModelSchema._$bit$Payload;
        case _$BinaryPayloadModelSchema._$key$Signature:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Signature = null;
          } else {
            _$v$Signature = _$keyed.readBytes();
          }
        case _$BinaryPayloadModelSchema._$key$Chunks:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <Uint8List>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.readBytes());
            }
            _$v$Chunks = _$l;
          }
        case _$BinaryPayloadModelSchema._$key$NullableChunks:
          _$v$NullableChunks = _$keyed.decodeList<Uint8List?>(
            Decodable.fromFunction(
              (_$d) => _$d.singleValue().readNullableBytes(),
            ),
          );
        case _$BinaryPayloadModelSchema._$key$NamedBlobs:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, Uint8List>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readBytes();
            }
            _$v$NamedBlobs = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$BinaryPayloadModelSchema._$validate(_$seen0);

    return BinaryPayloadModel(
      payload: _$v$Payload!,
      signature: _$v$Signature,
      chunks: _$v$Chunks,
      nullableChunks: _$v$NullableChunks,
      namedBlobs: _$v$NamedBlobs,
    );
  }

  @override
  int encodedFieldCount(BinaryPayloadModel _$instance) {
    var _$count = 4;
    if (_$instance.signature != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(BinaryPayloadModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeBytes(
      _$BinaryPayloadModelSchema._$name$Payload,
      _$instance.payload,
    );
    final _$v$Signature = _$instance.signature;
    if (_$v$Signature != null) {
      _$keyed.encodeBytes(
        _$BinaryPayloadModelSchema._$name$Signature,
        _$v$Signature,
      );
    }
    _$keyed.encodeList(
      _$BinaryPayloadModelSchema._$name$Chunks,
      _$instance.chunks,
      Encodable.fromFunction((Uint8List _$item, _$e) {
        _$e.singleValue().encodeBytes(_$item);
      }),
    );
    _$keyed.encodeList(
      _$BinaryPayloadModelSchema._$name$NullableChunks,
      _$instance.nullableChunks,
      Encodable.fromFunction((Uint8List? _$item, _$e) {
        _$e.singleValue().encodeNullableBytes(_$item);
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$BinaryPayloadModelSchema._$name$NamedBlobs)
          .keyed(length: _$instance.namedBlobs.length);
      for (final _$entry in _$instance.namedBlobs.entries) {
        _$k.encodeBytes(_$entry.key, _$entry.value);
      }
    }
  }

  @override
  void encode(BinaryPayloadModel _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TypedKeyMapModel
// =============================================================================
extension type const _$TypedKeyMapModelSchema(int _value) {
  // String Name Constants
  static const String _$name$StatusMessages = 'statusMessages';
  static const String _$name$RoleCounts = 'roleCounts';
  static const String _$name$FlagWeights = 'flagWeights';
  static const String _$name$Buckets = 'buckets';

  // Key Indices for selectKeyIndex()
  static const int _$key$StatusMessages = 0;
  static const int _$key$RoleCounts = 1;
  static const int _$key$FlagWeights = 2;
  static const int _$key$Buckets = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$TypedKeyMapModelSchema._$name$StatusMessages,
    _$TypedKeyMapModelSchema._$name$RoleCounts,
    _$TypedKeyMapModelSchema._$name$FlagWeights,
    _$TypedKeyMapModelSchema._$name$Buckets,
  ]);

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);
}

// =============================================================================
// 2. Companion Codable for TypedKeyMapModel
// =============================================================================
final class TypedKeyMapModelCodable implements KeyedCodable<TypedKeyMapModel> {
  const TypedKeyMapModelCodable();

  @override
  TypedKeyMapModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TypedKeyMapModelSchema._$keyOptions,
    );

    Map<int, String> _$v$StatusMessages = const {};
    Map<UserRole, int> _$v$RoleCounts = const {};
    Map<bool, double> _$v$FlagWeights = const {};
    Map<String, List<int>> _$v$Buckets = const {};
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TypedKeyMapModelSchema._$keyOptions)) {
        case _$TypedKeyMapModelSchema._$key$StatusMessages:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$StatusMessages = _$m;
          }
        case _$TypedKeyMapModelSchema._$key$RoleCounts:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <UserRole, int>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$rawEnum1Key = _$mDecoder
                  .keyDecoder()
                  .singleValue()
                  .readString();
              final _$enumIdx1Key = _$TypedKeyMapModelSchema._$enum$UserRole
                  .indexOf(_$rawEnum1Key);
              if (_$enumIdx1Key < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$rawEnum1Key}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$rawEnum1Key,
                );
              }
              final _$key = UserRole.values[_$enumIdx1Key];
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readInt();
            }
            _$v$RoleCounts = _$m;
          }
        case _$TypedKeyMapModelSchema._$key$FlagWeights:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <bool, double>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readBool();
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readDouble();
            }
            _$v$FlagWeights = _$m;
          }
        case _$TypedKeyMapModelSchema._$key$Buckets:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, List<int>>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.decodeIntList();
            }
            _$v$Buckets = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return TypedKeyMapModel(
      statusMessages: _$v$StatusMessages,
      roleCounts: _$v$RoleCounts,
      flagWeights: _$v$FlagWeights,
      buckets: _$v$Buckets,
    );
  }

  @override
  int encodedFieldCount(TypedKeyMapModel _$instance) => 4;

  @override
  void encodeFields(TypedKeyMapModel _$instance, KeyedEncoder _$keyed) {
    {
      final _$m = _$keyed
          .nestedEncoder(_$TypedKeyMapModelSchema._$name$StatusMessages)
          .map(length: _$instance.statusMessages.length);
      for (final _$entry in _$instance.statusMessages.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$TypedKeyMapModelSchema._$name$RoleCounts)
          .map(length: _$instance.roleCounts.length);
      for (final _$entry in _$instance.roleCounts.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeInt(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$TypedKeyMapModelSchema._$name$FlagWeights)
          .map(length: _$instance.flagWeights.length);
      for (final _$entry in _$instance.flagWeights.entries) {
        _$m.keyEncoder().singleValue().encodeBool(_$entry.key);
        _$m.valueEncoder().singleValue().encodeDouble(_$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$TypedKeyMapModelSchema._$name$Buckets)
          .keyed(length: _$instance.buckets.length);
      for (final _$entry in _$instance.buckets.entries) {
        _$k.encodeIntList(_$entry.key, _$entry.value);
      }
    }
  }

  @override
  void encode(TypedKeyMapModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 4));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CompositeKeyMapModel
// =============================================================================
extension type const _$CompositeKeyMapModelSchema(int _value) {
  // String Name Constants
  static const String _$name$LabelsByPoint = 'labelsByPoint';

  // Key Indices for selectKeyIndex()
  static const int _$key$LabelsByPoint = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CompositeKeyMapModelSchema._$name$LabelsByPoint,
  ]);
}

// =============================================================================
// 2. Companion Codable for CompositeKeyMapModel
// =============================================================================
final class CompositeKeyMapModelCodable
    implements KeyedCodable<CompositeKeyMapModel> {
  const CompositeKeyMapModelCodable();

  @override
  CompositeKeyMapModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CompositeKeyMapModelSchema._$keyOptions,
    );

    Map<Point, String> _$v$LabelsByPoint = const {};
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$CompositeKeyMapModelSchema._$keyOptions,
      )) {
        case _$CompositeKeyMapModelSchema._$key$LabelsByPoint:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <Point, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = const PointCodable().decode(
                _$mDecoder.keyDecoder(),
              );
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$LabelsByPoint = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return CompositeKeyMapModel(labelsByPoint: _$v$LabelsByPoint);
  }

  @override
  int encodedFieldCount(CompositeKeyMapModel _$instance) => 1;

  @override
  void encodeFields(CompositeKeyMapModel _$instance, KeyedEncoder _$keyed) {
    {
      final _$m = _$keyed
          .nestedEncoder(_$CompositeKeyMapModelSchema._$name$LabelsByPoint)
          .map(length: _$instance.labelsByPoint.length);
      for (final _$entry in _$instance.labelsByPoint.entries) {
        const PointCodable().encode(_$entry.key, _$m.keyEncoder());
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
  }

  @override
  void encode(CompositeKeyMapModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for StringKeyedNestedMapModel
// =============================================================================
extension type const _$StringKeyedNestedMapModelSchema(int _value) {
  // String Name Constants
  static const String _$name$RolesByUser = 'rolesByUser';
  static const String _$name$OfficesByCode = 'officesByCode';
  static const String _$name$NestedCounts = 'nestedCounts';

  // Key Indices for selectKeyIndex()
  static const int _$key$RolesByUser = 0;
  static const int _$key$OfficesByCode = 1;
  static const int _$key$NestedCounts = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$StringKeyedNestedMapModelSchema._$name$RolesByUser,
    _$StringKeyedNestedMapModelSchema._$name$OfficesByCode,
    _$StringKeyedNestedMapModelSchema._$name$NestedCounts,
  ]);

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);
}

// =============================================================================
// 2. Companion Codable for StringKeyedNestedMapModel
// =============================================================================
final class StringKeyedNestedMapModelCodable
    implements KeyedCodable<StringKeyedNestedMapModel> {
  const StringKeyedNestedMapModelCodable();

  @override
  StringKeyedNestedMapModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$StringKeyedNestedMapModelSchema._$keyOptions,
    );

    Map<String, UserRole> _$v$RolesByUser = const {};
    Map<String, Address?> _$v$OfficesByCode = const {};
    Map<String, Map<String, int>> _$v$NestedCounts = const {};
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$StringKeyedNestedMapModelSchema._$keyOptions,
      )) {
        case _$StringKeyedNestedMapModelSchema._$key$RolesByUser:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, UserRole>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              final _$rawEnum1 = _$k.readString();
              final _$enumIdx1 = _$StringKeyedNestedMapModelSchema
                  ._$enum$UserRole
                  .indexOf(_$rawEnum1);
              if (_$enumIdx1 < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$rawEnum1}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$rawEnum1,
                );
              }
              _$m[_$key] = UserRole.values[_$enumIdx1];
            }
            _$v$RolesByUser = _$m;
          }
        case _$StringKeyedNestedMapModelSchema._$key$OfficesByCode:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, Address?>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              if (_$k.isNextNull()) {
                _$k.readNull();
                _$m[_$key] = null;
              } else {
                _$m[_$key] = const AddressCodable().decode(_$k.nestedDecoder());
              }
            }
            _$v$OfficesByCode = _$m;
          }
        case _$StringKeyedNestedMapModelSchema._$key$NestedCounts:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, Map<String, int>>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              {
                final _$k1 = _$k.nestedDecoder().keyed();
                final _$m1 = <String, int>{};
                while (_$k1.moveNextKey()) {
                  final _$key1 = _$k1.nextKey();
                  _$m1[_$key1] = _$k1.readInt();
                }
                _$m[_$key] = _$m1;
              }
            }
            _$v$NestedCounts = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return StringKeyedNestedMapModel(
      rolesByUser: _$v$RolesByUser,
      officesByCode: _$v$OfficesByCode,
      nestedCounts: _$v$NestedCounts,
    );
  }

  @override
  int encodedFieldCount(StringKeyedNestedMapModel _$instance) => 3;

  @override
  void encodeFields(
    StringKeyedNestedMapModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    {
      final _$k = _$keyed
          .nestedEncoder(_$StringKeyedNestedMapModelSchema._$name$RolesByUser)
          .keyed(length: _$instance.rolesByUser.length);
      for (final _$entry in _$instance.rolesByUser.entries) {
        _$k.encodeString(_$entry.key, _$entry.value.name);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$StringKeyedNestedMapModelSchema._$name$OfficesByCode)
          .keyed(length: _$instance.officesByCode.length);
      for (final _$entry in _$instance.officesByCode.entries) {
        if (_$entry.value case final _$val1?) {
          const AddressCodable().encode(_$val1, _$k.nestedEncoder(_$entry.key));
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$StringKeyedNestedMapModelSchema._$name$NestedCounts)
          .keyed(length: _$instance.nestedCounts.length);
      for (final _$entry in _$instance.nestedCounts.entries) {
        {
          final _$k1 = _$k
              .nestedEncoder(_$entry.key)
              .keyed(length: _$entry.value.length);
          for (final _$entry1 in _$entry.value.entries) {
            _$k1.encodeInt(_$entry1.key, _$entry1.value);
          }
        }
      }
    }
  }

  @override
  void encode(StringKeyedNestedMapModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NullableGetterTelemetry
// =============================================================================
extension type const _$NullableGetterTelemetrySchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Tag = 'tag';
  static const String _$name$Score = 'score';
  static const String _$name$Location = 'location';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Tag = 1;
  static const int _$key$Score = 2;
  static const int _$key$Location = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$NullableGetterTelemetrySchema._$name$Id,
    _$NullableGetterTelemetrySchema._$name$Tag,
    _$NullableGetterTelemetrySchema._$name$Score,
    _$NullableGetterTelemetrySchema._$name$Location,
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
      'Missing required fields for NullableGetterTelemetry: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for NullableGetterTelemetry
// =============================================================================
final class NullableGetterTelemetryCodable
    implements KeyedCodable<NullableGetterTelemetry> {
  const NullableGetterTelemetryCodable();

  @override
  NullableGetterTelemetry decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NullableGetterTelemetrySchema._$keyOptions,
    );

    String? _$v$Id;
    String? _$v$Tag;
    int? _$v$Score;
    Address? _$v$Location;
    void Function(String)? _$v$OnRead;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$NullableGetterTelemetrySchema._$keyOptions,
      )) {
        case _$NullableGetterTelemetrySchema._$key$Id:
          if ((_$seen0 & _$NullableGetterTelemetrySchema._$bit$Id) != 0) {
            throw const CodableException(
              'Duplicate field "id"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Id = _$keyed.readString();
          _$seen0 |= _$NullableGetterTelemetrySchema._$bit$Id;
        case _$NullableGetterTelemetrySchema._$key$Tag:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Tag = null;
          } else {
            _$v$Tag = _$keyed.readString();
          }
        case _$NullableGetterTelemetrySchema._$key$Score:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Score = null;
          } else {
            _$v$Score = _$keyed.readInt();
          }
        case _$NullableGetterTelemetrySchema._$key$Location:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Location = null;
          } else {
            _$v$Location = const AddressCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$NullableGetterTelemetrySchema._$validate(_$seen0);

    return NullableGetterTelemetry(
      id: _$v$Id!,
      tag: _$v$Tag,
      score: _$v$Score,
      location: _$v$Location,
      onRead: _$v$OnRead,
    );
  }

  @override
  int encodedFieldCount(NullableGetterTelemetry _$instance) {
    var _$count = 1;
    if (_$instance.tag != null) _$count++;
    if (_$instance.score != null) _$count++;
    if (_$instance.location != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(NullableGetterTelemetry _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$NullableGetterTelemetrySchema._$name$Id,
      _$instance.id,
    );
    final _$v$Tag = _$instance.tag;
    if (_$v$Tag != null) {
      _$keyed.encodeString(_$NullableGetterTelemetrySchema._$name$Tag, _$v$Tag);
    }
    final _$v$Score = _$instance.score;
    if (_$v$Score != null) {
      _$keyed.encodeInt(
        _$NullableGetterTelemetrySchema._$name$Score,
        _$v$Score,
      );
    }
    final _$v$Location = _$instance.location;
    if (_$v$Location != null) {
      _$keyed.encodeValue(
        _$NullableGetterTelemetrySchema._$name$Location,
        _$v$Location,
        const AddressCodable(),
      );
    }
  }

  @override
  void encode(NullableGetterTelemetry _$instance, Encoder _$encoder) {
    var _$count = 1;
    final _$v$Tag = _$instance.tag;
    if (_$v$Tag != null) _$count++;
    final _$v$Score = _$instance.score;
    if (_$v$Score != null) _$count++;
    final _$v$Location = _$instance.location;
    if (_$v$Location != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(
      _$NullableGetterTelemetrySchema._$name$Id,
      _$instance.id,
    );
    if (_$v$Tag != null) {
      _$keyed.encodeString(_$NullableGetterTelemetrySchema._$name$Tag, _$v$Tag);
    }
    if (_$v$Score != null) {
      _$keyed.encodeInt(
        _$NullableGetterTelemetrySchema._$name$Score,
        _$v$Score,
      );
    }
    if (_$v$Location != null) {
      _$keyed.encodeValue(
        _$NullableGetterTelemetrySchema._$name$Location,
        _$v$Location,
        const AddressCodable(),
      );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for AllNullableModel
// =============================================================================
extension type const _$AllNullableModelSchema(int _value) {
  // String Name Constants
  static const String _$name$A = 'a';
  static const String _$name$B = 'b';
  static const String _$name$Items = 'items';
  static const String _$name$Roles = 'roles';
  static const String _$name$Labels = 'labels';
  static const String _$name$Codes = 'codes';

  // Key Indices for selectKeyIndex()
  static const int _$key$A = 0;
  static const int _$key$B = 1;
  static const int _$key$Items = 2;
  static const int _$key$Roles = 3;
  static const int _$key$Labels = 4;
  static const int _$key$Codes = 5;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$AllNullableModelSchema._$name$A,
    _$AllNullableModelSchema._$name$B,
    _$AllNullableModelSchema._$name$Items,
    _$AllNullableModelSchema._$name$Roles,
    _$AllNullableModelSchema._$name$Labels,
    _$AllNullableModelSchema._$name$Codes,
  ]);

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);
}

// =============================================================================
// 2. Companion Codable for AllNullableModel
// =============================================================================
final class AllNullableModelCodable implements KeyedCodable<AllNullableModel> {
  const AllNullableModelCodable();

  @override
  AllNullableModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$AllNullableModelSchema._$keyOptions,
    );

    int? _$v$A;
    String? _$v$B;
    List<int>? _$v$Items;
    Set<UserRole>? _$v$Roles;
    Map<String, int>? _$v$Labels;
    Map<int, String>? _$v$Codes;
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$AllNullableModelSchema._$keyOptions)) {
        case _$AllNullableModelSchema._$key$A:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$A = null;
          } else {
            _$v$A = _$keyed.readInt();
          }
        case _$AllNullableModelSchema._$key$B:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$B = null;
          } else {
            _$v$B = _$keyed.readString();
          }
        case _$AllNullableModelSchema._$key$Items:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Items = null;
          } else {
            _$v$Items = _$keyed.decodeIntList();
          }
        case _$AllNullableModelSchema._$key$Roles:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Roles = null;
          } else {
            _$v$Roles = _$keyed
                .decodeList(
                  Decodable.fromFunction((_$d) {
                    final _$raw = _$d.singleValue().readString();
                    final _$idx = _$AllNullableModelSchema._$enum$UserRole
                        .indexOf(_$raw);
                    if (_$idx < 0) {
                      throw CodableException(
                        'Unknown UserRole value: "${_$raw}"',
                        kind: CodableErrorKind.invalidValue,
                        actualValue: _$raw,
                      );
                    }
                    return UserRole.values[_$idx];
                  }),
                )
                .toSet();
          }
        case _$AllNullableModelSchema._$key$Labels:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Labels = null;
          } else {
            {
              final _$k = _$keyed.nestedDecoder().keyed();
              final _$m = <String, int>{};
              while (_$k.moveNextKey()) {
                final _$key = _$k.nextKey();
                _$m[_$key] = _$k.readInt();
              }
              _$v$Labels = _$m;
            }
          }
        case _$AllNullableModelSchema._$key$Codes:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Codes = null;
          } else {
            {
              final _$mDecoder = _$keyed.nestedDecoder().map();
              final _$m = <int, String>{};
              while (_$mDecoder.moveNextEntry()) {
                final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
                _$m[_$key] = _$mDecoder
                    .valueDecoder()
                    .singleValue()
                    .readString();
              }
              _$v$Codes = _$m;
            }
          }
        default:
          _$keyed.skipValue();
      }
    }

    return AllNullableModel(
      a: _$v$A,
      b: _$v$B,
      items: _$v$Items,
      roles: _$v$Roles,
      labels: _$v$Labels,
      codes: _$v$Codes,
    );
  }

  @override
  int encodedFieldCount(AllNullableModel _$instance) {
    var _$count = 0;
    if (_$instance.a != null) _$count++;
    if (_$instance.b != null) _$count++;
    if (_$instance.items != null) _$count++;
    if (_$instance.roles != null) _$count++;
    if (_$instance.labels != null) _$count++;
    if (_$instance.codes != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(AllNullableModel _$instance, KeyedEncoder _$keyed) {
    final _$v$A = _$instance.a;
    if (_$v$A != null) {
      _$keyed.encodeInt(_$AllNullableModelSchema._$name$A, _$v$A);
    }
    final _$v$B = _$instance.b;
    if (_$v$B != null) {
      _$keyed.encodeString(_$AllNullableModelSchema._$name$B, _$v$B);
    }
    final _$v$Items = _$instance.items;
    if (_$v$Items != null) {
      _$keyed.encodeIntList(_$AllNullableModelSchema._$name$Items, _$v$Items);
    }
    final _$v$Roles = _$instance.roles;
    if (_$v$Roles != null) {
      _$keyed.encodeList(
        _$AllNullableModelSchema._$name$Roles,
        _$v$Roles,
        Encodable.fromFunction((UserRole _$item, _$e) {
          _$e.singleValue().encodeString(_$item.name);
        }),
      );
    }
    final _$v$Labels = _$instance.labels;
    if (_$v$Labels != null) {
      {
        final _$k = _$keyed
            .nestedEncoder(_$AllNullableModelSchema._$name$Labels)
            .keyed(length: _$v$Labels.length);
        for (final _$entry in _$v$Labels.entries) {
          _$k.encodeInt(_$entry.key, _$entry.value);
        }
      }
    }
    final _$v$Codes = _$instance.codes;
    if (_$v$Codes != null) {
      {
        final _$m = _$keyed
            .nestedEncoder(_$AllNullableModelSchema._$name$Codes)
            .map(length: _$v$Codes.length);
        for (final _$entry in _$v$Codes.entries) {
          _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
          _$m.valueEncoder().singleValue().encodeString(_$entry.value);
        }
      }
    }
  }

  @override
  void encode(AllNullableModel _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EmptyRecord
// =============================================================================
extension type const _$EmptyRecordSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const []);
}

// =============================================================================
// 2. Companion Codable for EmptyRecord
// =============================================================================
final class EmptyRecordCodable implements KeyedCodable<EmptyRecord> {
  const EmptyRecordCodable();

  @override
  EmptyRecord decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$EmptyRecordSchema._$keyOptions);

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EmptyRecordSchema._$keyOptions)) {
        default:
          _$keyed.skipValue();
      }
    }

    return const EmptyRecord();
  }

  @override
  int encodedFieldCount(EmptyRecord _$instance) => 0;

  @override
  void encodeFields(EmptyRecord _$instance, KeyedEncoder _$keyed) {}

  @override
  void encode(EmptyRecord _$instance, Encoder _$encoder) {
    _$encoder.keyed(length: 0);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for HugeModel63
// =============================================================================
extension type const _$HugeModel63Schema(int _value) {
  // String Name Constants
  static const String _$name$F00 = 'f00';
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
  static const String _$name$F21 = 'f21';
  static const String _$name$F22 = 'f22';
  static const String _$name$F23 = 'f23';
  static const String _$name$F24 = 'f24';
  static const String _$name$F25 = 'f25';
  static const String _$name$F26 = 'f26';
  static const String _$name$F27 = 'f27';
  static const String _$name$F28 = 'f28';
  static const String _$name$F29 = 'f29';
  static const String _$name$F30 = 'f30';
  static const String _$name$F31 = 'f31';
  static const String _$name$F32 = 'f32';
  static const String _$name$F33 = 'f33';
  static const String _$name$F34 = 'f34';
  static const String _$name$F35 = 'f35';
  static const String _$name$F36 = 'f36';
  static const String _$name$F37 = 'f37';
  static const String _$name$F38 = 'f38';
  static const String _$name$F39 = 'f39';
  static const String _$name$F40 = 'f40';
  static const String _$name$F41 = 'f41';
  static const String _$name$F42 = 'f42';
  static const String _$name$F43 = 'f43';
  static const String _$name$F44 = 'f44';
  static const String _$name$F45 = 'f45';
  static const String _$name$F46 = 'f46';
  static const String _$name$F47 = 'f47';
  static const String _$name$F48 = 'f48';
  static const String _$name$F49 = 'f49';
  static const String _$name$F50 = 'f50';
  static const String _$name$F51 = 'f51';
  static const String _$name$F52 = 'f52';
  static const String _$name$F53 = 'f53';
  static const String _$name$F54 = 'f54';
  static const String _$name$F55 = 'f55';
  static const String _$name$F56 = 'f56';
  static const String _$name$F57 = 'f57';
  static const String _$name$F58 = 'f58';
  static const String _$name$F59 = 'f59';
  static const String _$name$F60 = 'f60';
  static const String _$name$F61 = 'f61';
  static const String _$name$F62 = 'f62';

  // Key Indices for selectKeyIndex()
  static const int _$key$F00 = 0;
  static const int _$key$F01 = 1;
  static const int _$key$F02 = 2;
  static const int _$key$F03 = 3;
  static const int _$key$F04 = 4;
  static const int _$key$F05 = 5;
  static const int _$key$F06 = 6;
  static const int _$key$F07 = 7;
  static const int _$key$F08 = 8;
  static const int _$key$F09 = 9;
  static const int _$key$F10 = 10;
  static const int _$key$F11 = 11;
  static const int _$key$F12 = 12;
  static const int _$key$F13 = 13;
  static const int _$key$F14 = 14;
  static const int _$key$F15 = 15;
  static const int _$key$F16 = 16;
  static const int _$key$F17 = 17;
  static const int _$key$F18 = 18;
  static const int _$key$F19 = 19;
  static const int _$key$F20 = 20;
  static const int _$key$F21 = 21;
  static const int _$key$F22 = 22;
  static const int _$key$F23 = 23;
  static const int _$key$F24 = 24;
  static const int _$key$F25 = 25;
  static const int _$key$F26 = 26;
  static const int _$key$F27 = 27;
  static const int _$key$F28 = 28;
  static const int _$key$F29 = 29;
  static const int _$key$F30 = 30;
  static const int _$key$F31 = 31;
  static const int _$key$F32 = 32;
  static const int _$key$F33 = 33;
  static const int _$key$F34 = 34;
  static const int _$key$F35 = 35;
  static const int _$key$F36 = 36;
  static const int _$key$F37 = 37;
  static const int _$key$F38 = 38;
  static const int _$key$F39 = 39;
  static const int _$key$F40 = 40;
  static const int _$key$F41 = 41;
  static const int _$key$F42 = 42;
  static const int _$key$F43 = 43;
  static const int _$key$F44 = 44;
  static const int _$key$F45 = 45;
  static const int _$key$F46 = 46;
  static const int _$key$F47 = 47;
  static const int _$key$F48 = 48;
  static const int _$key$F49 = 49;
  static const int _$key$F50 = 50;
  static const int _$key$F51 = 51;
  static const int _$key$F52 = 52;
  static const int _$key$F53 = 53;
  static const int _$key$F54 = 54;
  static const int _$key$F55 = 55;
  static const int _$key$F56 = 56;
  static const int _$key$F57 = 57;
  static const int _$key$F58 = 58;
  static const int _$key$F59 = 59;
  static const int _$key$F60 = 60;
  static const int _$key$F61 = 61;
  static const int _$key$F62 = 62;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$HugeModel63Schema._$name$F00,
    _$HugeModel63Schema._$name$F01,
    _$HugeModel63Schema._$name$F02,
    _$HugeModel63Schema._$name$F03,
    _$HugeModel63Schema._$name$F04,
    _$HugeModel63Schema._$name$F05,
    _$HugeModel63Schema._$name$F06,
    _$HugeModel63Schema._$name$F07,
    _$HugeModel63Schema._$name$F08,
    _$HugeModel63Schema._$name$F09,
    _$HugeModel63Schema._$name$F10,
    _$HugeModel63Schema._$name$F11,
    _$HugeModel63Schema._$name$F12,
    _$HugeModel63Schema._$name$F13,
    _$HugeModel63Schema._$name$F14,
    _$HugeModel63Schema._$name$F15,
    _$HugeModel63Schema._$name$F16,
    _$HugeModel63Schema._$name$F17,
    _$HugeModel63Schema._$name$F18,
    _$HugeModel63Schema._$name$F19,
    _$HugeModel63Schema._$name$F20,
    _$HugeModel63Schema._$name$F21,
    _$HugeModel63Schema._$name$F22,
    _$HugeModel63Schema._$name$F23,
    _$HugeModel63Schema._$name$F24,
    _$HugeModel63Schema._$name$F25,
    _$HugeModel63Schema._$name$F26,
    _$HugeModel63Schema._$name$F27,
    _$HugeModel63Schema._$name$F28,
    _$HugeModel63Schema._$name$F29,
    _$HugeModel63Schema._$name$F30,
    _$HugeModel63Schema._$name$F31,
    _$HugeModel63Schema._$name$F32,
    _$HugeModel63Schema._$name$F33,
    _$HugeModel63Schema._$name$F34,
    _$HugeModel63Schema._$name$F35,
    _$HugeModel63Schema._$name$F36,
    _$HugeModel63Schema._$name$F37,
    _$HugeModel63Schema._$name$F38,
    _$HugeModel63Schema._$name$F39,
    _$HugeModel63Schema._$name$F40,
    _$HugeModel63Schema._$name$F41,
    _$HugeModel63Schema._$name$F42,
    _$HugeModel63Schema._$name$F43,
    _$HugeModel63Schema._$name$F44,
    _$HugeModel63Schema._$name$F45,
    _$HugeModel63Schema._$name$F46,
    _$HugeModel63Schema._$name$F47,
    _$HugeModel63Schema._$name$F48,
    _$HugeModel63Schema._$name$F49,
    _$HugeModel63Schema._$name$F50,
    _$HugeModel63Schema._$name$F51,
    _$HugeModel63Schema._$name$F52,
    _$HugeModel63Schema._$name$F53,
    _$HugeModel63Schema._$name$F54,
    _$HugeModel63Schema._$name$F55,
    _$HugeModel63Schema._$name$F56,
    _$HugeModel63Schema._$name$F57,
    _$HugeModel63Schema._$name$F58,
    _$HugeModel63Schema._$name$F59,
    _$HugeModel63Schema._$name$F60,
    _$HugeModel63Schema._$name$F61,
    _$HugeModel63Schema._$name$F62,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$F00 = 1 << 0;
  static const int _$bit$F01 = 1 << 1;
  static const int _$bit$F02 = 1 << 2;
  static const int _$bit$F03 = 1 << 3;
  static const int _$bit$F04 = 1 << 4;
  static const int _$bit$F05 = 1 << 5;
  static const int _$bit$F06 = 1 << 6;
  static const int _$bit$F07 = 1 << 7;
  static const int _$bit$F08 = 1 << 8;
  static const int _$bit$F09 = 1 << 9;
  static const int _$bit$F10 = 1 << 10;
  static const int _$bit$F11 = 1 << 11;
  static const int _$bit$F12 = 1 << 12;
  static const int _$bit$F13 = 1 << 13;
  static const int _$bit$F14 = 1 << 14;
  static const int _$bit$F15 = 1 << 15;
  static const int _$bit$F16 = 1 << 16;
  static const int _$bit$F17 = 1 << 17;
  static const int _$bit$F18 = 1 << 18;
  static const int _$bit$F19 = 1 << 19;
  static const int _$bit$F20 = 1 << 20;
  static const int _$bit$F21 = 1 << 21;
  static const int _$bit$F22 = 1 << 22;
  static const int _$bit$F23 = 1 << 23;
  static const int _$bit$F24 = 1 << 24;
  static const int _$bit$F25 = 1 << 25;
  static const int _$bit$F26 = 1 << 26;
  static const int _$bit$F27 = 1 << 27;
  static const int _$bit$F28 = 1 << 28;
  static const int _$bit$F29 = 1 << 29;
  static const int _$bit$F30 = 1 << 0;
  static const int _$bit$F31 = 1 << 1;
  static const int _$bit$F32 = 1 << 2;
  static const int _$bit$F33 = 1 << 3;
  static const int _$bit$F34 = 1 << 4;
  static const int _$bit$F35 = 1 << 5;
  static const int _$bit$F36 = 1 << 6;
  static const int _$bit$F37 = 1 << 7;
  static const int _$bit$F38 = 1 << 8;
  static const int _$bit$F39 = 1 << 9;
  static const int _$bit$F40 = 1 << 10;
  static const int _$bit$F41 = 1 << 11;
  static const int _$bit$F42 = 1 << 12;
  static const int _$bit$F43 = 1 << 13;
  static const int _$bit$F44 = 1 << 14;
  static const int _$bit$F45 = 1 << 15;
  static const int _$bit$F46 = 1 << 16;
  static const int _$bit$F47 = 1 << 17;
  static const int _$bit$F48 = 1 << 18;
  static const int _$bit$F49 = 1 << 19;
  static const int _$bit$F50 = 1 << 20;
  static const int _$bit$F51 = 1 << 21;
  static const int _$bit$F52 = 1 << 22;
  static const int _$bit$F53 = 1 << 23;
  static const int _$bit$F54 = 1 << 24;
  static const int _$bit$F55 = 1 << 25;
  static const int _$bit$F56 = 1 << 26;
  static const int _$bit$F57 = 1 << 27;
  static const int _$bit$F58 = 1 << 28;
  static const int _$bit$F59 = 1 << 29;
  static const int _$bit$F60 = 1 << 0;
  static const int _$bit$F61 = 1 << 1;
  static const int _$bit$F62 = 1 << 2;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$F00 |
      _$bit$F01 |
      _$bit$F02 |
      _$bit$F03 |
      _$bit$F04 |
      _$bit$F05 |
      _$bit$F06 |
      _$bit$F07 |
      _$bit$F08 |
      _$bit$F09 |
      _$bit$F10 |
      _$bit$F11 |
      _$bit$F12 |
      _$bit$F13 |
      _$bit$F14 |
      _$bit$F15 |
      _$bit$F16 |
      _$bit$F17 |
      _$bit$F18 |
      _$bit$F19 |
      _$bit$F20 |
      _$bit$F21 |
      _$bit$F22 |
      _$bit$F23 |
      _$bit$F24 |
      _$bit$F25 |
      _$bit$F26 |
      _$bit$F27 |
      _$bit$F28 |
      _$bit$F29;
  static const int _$golden1 =
      _$bit$F30 |
      _$bit$F31 |
      _$bit$F32 |
      _$bit$F33 |
      _$bit$F34 |
      _$bit$F35 |
      _$bit$F36 |
      _$bit$F37 |
      _$bit$F38 |
      _$bit$F39 |
      _$bit$F40 |
      _$bit$F41 |
      _$bit$F42 |
      _$bit$F43 |
      _$bit$F44 |
      _$bit$F45 |
      _$bit$F46 |
      _$bit$F47 |
      _$bit$F48 |
      _$bit$F49 |
      _$bit$F50 |
      _$bit$F51 |
      _$bit$F52 |
      _$bit$F53 |
      _$bit$F54 |
      _$bit$F55 |
      _$bit$F56 |
      _$bit$F57 |
      _$bit$F58 |
      _$bit$F59;
  static const int _$golden2 = _$bit$F60 | _$bit$F61 | _$bit$F62;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0, int _$seen1, int _$seen2) {
    if ((_$seen0 & _$golden0) != _$golden0 ||
        (_$seen1 & _$golden1) != _$golden1 ||
        (_$seen2 & _$golden2) != _$golden2) {
      _$throwMissingFields(_$seen0, _$seen1, _$seen2);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0, int _$seen1, int _$seen2) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$F00) == 0) {
      _$missing.add(_$name$F00);
    }
    if ((_$seen0 & _$bit$F01) == 0) {
      _$missing.add(_$name$F01);
    }
    if ((_$seen0 & _$bit$F02) == 0) {
      _$missing.add(_$name$F02);
    }
    if ((_$seen0 & _$bit$F03) == 0) {
      _$missing.add(_$name$F03);
    }
    if ((_$seen0 & _$bit$F04) == 0) {
      _$missing.add(_$name$F04);
    }
    if ((_$seen0 & _$bit$F05) == 0) {
      _$missing.add(_$name$F05);
    }
    if ((_$seen0 & _$bit$F06) == 0) {
      _$missing.add(_$name$F06);
    }
    if ((_$seen0 & _$bit$F07) == 0) {
      _$missing.add(_$name$F07);
    }
    if ((_$seen0 & _$bit$F08) == 0) {
      _$missing.add(_$name$F08);
    }
    if ((_$seen0 & _$bit$F09) == 0) {
      _$missing.add(_$name$F09);
    }
    if ((_$seen0 & _$bit$F10) == 0) {
      _$missing.add(_$name$F10);
    }
    if ((_$seen0 & _$bit$F11) == 0) {
      _$missing.add(_$name$F11);
    }
    if ((_$seen0 & _$bit$F12) == 0) {
      _$missing.add(_$name$F12);
    }
    if ((_$seen0 & _$bit$F13) == 0) {
      _$missing.add(_$name$F13);
    }
    if ((_$seen0 & _$bit$F14) == 0) {
      _$missing.add(_$name$F14);
    }
    if ((_$seen0 & _$bit$F15) == 0) {
      _$missing.add(_$name$F15);
    }
    if ((_$seen0 & _$bit$F16) == 0) {
      _$missing.add(_$name$F16);
    }
    if ((_$seen0 & _$bit$F17) == 0) {
      _$missing.add(_$name$F17);
    }
    if ((_$seen0 & _$bit$F18) == 0) {
      _$missing.add(_$name$F18);
    }
    if ((_$seen0 & _$bit$F19) == 0) {
      _$missing.add(_$name$F19);
    }
    if ((_$seen0 & _$bit$F20) == 0) {
      _$missing.add(_$name$F20);
    }
    if ((_$seen0 & _$bit$F21) == 0) {
      _$missing.add(_$name$F21);
    }
    if ((_$seen0 & _$bit$F22) == 0) {
      _$missing.add(_$name$F22);
    }
    if ((_$seen0 & _$bit$F23) == 0) {
      _$missing.add(_$name$F23);
    }
    if ((_$seen0 & _$bit$F24) == 0) {
      _$missing.add(_$name$F24);
    }
    if ((_$seen0 & _$bit$F25) == 0) {
      _$missing.add(_$name$F25);
    }
    if ((_$seen0 & _$bit$F26) == 0) {
      _$missing.add(_$name$F26);
    }
    if ((_$seen0 & _$bit$F27) == 0) {
      _$missing.add(_$name$F27);
    }
    if ((_$seen0 & _$bit$F28) == 0) {
      _$missing.add(_$name$F28);
    }
    if ((_$seen0 & _$bit$F29) == 0) {
      _$missing.add(_$name$F29);
    }
    if ((_$seen1 & _$bit$F30) == 0) {
      _$missing.add(_$name$F30);
    }
    if ((_$seen1 & _$bit$F31) == 0) {
      _$missing.add(_$name$F31);
    }
    if ((_$seen1 & _$bit$F32) == 0) {
      _$missing.add(_$name$F32);
    }
    if ((_$seen1 & _$bit$F33) == 0) {
      _$missing.add(_$name$F33);
    }
    if ((_$seen1 & _$bit$F34) == 0) {
      _$missing.add(_$name$F34);
    }
    if ((_$seen1 & _$bit$F35) == 0) {
      _$missing.add(_$name$F35);
    }
    if ((_$seen1 & _$bit$F36) == 0) {
      _$missing.add(_$name$F36);
    }
    if ((_$seen1 & _$bit$F37) == 0) {
      _$missing.add(_$name$F37);
    }
    if ((_$seen1 & _$bit$F38) == 0) {
      _$missing.add(_$name$F38);
    }
    if ((_$seen1 & _$bit$F39) == 0) {
      _$missing.add(_$name$F39);
    }
    if ((_$seen1 & _$bit$F40) == 0) {
      _$missing.add(_$name$F40);
    }
    if ((_$seen1 & _$bit$F41) == 0) {
      _$missing.add(_$name$F41);
    }
    if ((_$seen1 & _$bit$F42) == 0) {
      _$missing.add(_$name$F42);
    }
    if ((_$seen1 & _$bit$F43) == 0) {
      _$missing.add(_$name$F43);
    }
    if ((_$seen1 & _$bit$F44) == 0) {
      _$missing.add(_$name$F44);
    }
    if ((_$seen1 & _$bit$F45) == 0) {
      _$missing.add(_$name$F45);
    }
    if ((_$seen1 & _$bit$F46) == 0) {
      _$missing.add(_$name$F46);
    }
    if ((_$seen1 & _$bit$F47) == 0) {
      _$missing.add(_$name$F47);
    }
    if ((_$seen1 & _$bit$F48) == 0) {
      _$missing.add(_$name$F48);
    }
    if ((_$seen1 & _$bit$F49) == 0) {
      _$missing.add(_$name$F49);
    }
    if ((_$seen1 & _$bit$F50) == 0) {
      _$missing.add(_$name$F50);
    }
    if ((_$seen1 & _$bit$F51) == 0) {
      _$missing.add(_$name$F51);
    }
    if ((_$seen1 & _$bit$F52) == 0) {
      _$missing.add(_$name$F52);
    }
    if ((_$seen1 & _$bit$F53) == 0) {
      _$missing.add(_$name$F53);
    }
    if ((_$seen1 & _$bit$F54) == 0) {
      _$missing.add(_$name$F54);
    }
    if ((_$seen1 & _$bit$F55) == 0) {
      _$missing.add(_$name$F55);
    }
    if ((_$seen1 & _$bit$F56) == 0) {
      _$missing.add(_$name$F56);
    }
    if ((_$seen1 & _$bit$F57) == 0) {
      _$missing.add(_$name$F57);
    }
    if ((_$seen1 & _$bit$F58) == 0) {
      _$missing.add(_$name$F58);
    }
    if ((_$seen1 & _$bit$F59) == 0) {
      _$missing.add(_$name$F59);
    }
    if ((_$seen2 & _$bit$F60) == 0) {
      _$missing.add(_$name$F60);
    }
    if ((_$seen2 & _$bit$F61) == 0) {
      _$missing.add(_$name$F61);
    }
    if ((_$seen2 & _$bit$F62) == 0) {
      _$missing.add(_$name$F62);
    }
    throw CodableException(
      'Missing required fields for HugeModel63: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for HugeModel63
// =============================================================================
final class HugeModel63Codable implements KeyedCodable<HugeModel63> {
  const HugeModel63Codable();

  @override
  HugeModel63 decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$HugeModel63Schema._$keyOptions);

    int? _$v$F00;
    int? _$v$F01;
    int? _$v$F02;
    int? _$v$F03;
    int? _$v$F04;
    int? _$v$F05;
    int? _$v$F06;
    int? _$v$F07;
    int? _$v$F08;
    int? _$v$F09;
    int? _$v$F10;
    int? _$v$F11;
    int? _$v$F12;
    int? _$v$F13;
    int? _$v$F14;
    int? _$v$F15;
    int? _$v$F16;
    int? _$v$F17;
    int? _$v$F18;
    int? _$v$F19;
    int? _$v$F20;
    int? _$v$F21;
    int? _$v$F22;
    int? _$v$F23;
    int? _$v$F24;
    int? _$v$F25;
    int? _$v$F26;
    int? _$v$F27;
    int? _$v$F28;
    int? _$v$F29;
    int? _$v$F30;
    int? _$v$F31;
    int? _$v$F32;
    int? _$v$F33;
    int? _$v$F34;
    int? _$v$F35;
    int? _$v$F36;
    int? _$v$F37;
    int? _$v$F38;
    int? _$v$F39;
    int? _$v$F40;
    int? _$v$F41;
    int? _$v$F42;
    int? _$v$F43;
    int? _$v$F44;
    int? _$v$F45;
    int? _$v$F46;
    int? _$v$F47;
    int? _$v$F48;
    int? _$v$F49;
    int? _$v$F50;
    int? _$v$F51;
    int? _$v$F52;
    int? _$v$F53;
    int? _$v$F54;
    int? _$v$F55;
    int? _$v$F56;
    int? _$v$F57;
    int? _$v$F58;
    int? _$v$F59;
    int? _$v$F60;
    int? _$v$F61;
    int? _$v$F62;
    var _$seen0 = 0;
    var _$seen1 = 0;
    var _$seen2 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$HugeModel63Schema._$keyOptions)) {
        case _$HugeModel63Schema._$key$F00:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F00) != 0) {
            throw const CodableException(
              'Duplicate field "f00"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F00 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F00;
        case _$HugeModel63Schema._$key$F01:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F01) != 0) {
            throw const CodableException(
              'Duplicate field "f01"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F01 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F01;
        case _$HugeModel63Schema._$key$F02:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F02) != 0) {
            throw const CodableException(
              'Duplicate field "f02"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F02 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F02;
        case _$HugeModel63Schema._$key$F03:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F03) != 0) {
            throw const CodableException(
              'Duplicate field "f03"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F03 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F03;
        case _$HugeModel63Schema._$key$F04:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F04) != 0) {
            throw const CodableException(
              'Duplicate field "f04"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F04 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F04;
        case _$HugeModel63Schema._$key$F05:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F05) != 0) {
            throw const CodableException(
              'Duplicate field "f05"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F05 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F05;
        case _$HugeModel63Schema._$key$F06:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F06) != 0) {
            throw const CodableException(
              'Duplicate field "f06"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F06 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F06;
        case _$HugeModel63Schema._$key$F07:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F07) != 0) {
            throw const CodableException(
              'Duplicate field "f07"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F07 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F07;
        case _$HugeModel63Schema._$key$F08:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F08) != 0) {
            throw const CodableException(
              'Duplicate field "f08"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F08 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F08;
        case _$HugeModel63Schema._$key$F09:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F09) != 0) {
            throw const CodableException(
              'Duplicate field "f09"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F09 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F09;
        case _$HugeModel63Schema._$key$F10:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F10) != 0) {
            throw const CodableException(
              'Duplicate field "f10"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F10 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F10;
        case _$HugeModel63Schema._$key$F11:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F11) != 0) {
            throw const CodableException(
              'Duplicate field "f11"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F11 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F11;
        case _$HugeModel63Schema._$key$F12:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F12) != 0) {
            throw const CodableException(
              'Duplicate field "f12"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F12 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F12;
        case _$HugeModel63Schema._$key$F13:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F13) != 0) {
            throw const CodableException(
              'Duplicate field "f13"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F13 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F13;
        case _$HugeModel63Schema._$key$F14:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F14) != 0) {
            throw const CodableException(
              'Duplicate field "f14"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F14 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F14;
        case _$HugeModel63Schema._$key$F15:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F15) != 0) {
            throw const CodableException(
              'Duplicate field "f15"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F15 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F15;
        case _$HugeModel63Schema._$key$F16:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F16) != 0) {
            throw const CodableException(
              'Duplicate field "f16"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F16 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F16;
        case _$HugeModel63Schema._$key$F17:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F17) != 0) {
            throw const CodableException(
              'Duplicate field "f17"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F17 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F17;
        case _$HugeModel63Schema._$key$F18:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F18) != 0) {
            throw const CodableException(
              'Duplicate field "f18"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F18 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F18;
        case _$HugeModel63Schema._$key$F19:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F19) != 0) {
            throw const CodableException(
              'Duplicate field "f19"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F19 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F19;
        case _$HugeModel63Schema._$key$F20:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F20) != 0) {
            throw const CodableException(
              'Duplicate field "f20"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F20 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F20;
        case _$HugeModel63Schema._$key$F21:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F21) != 0) {
            throw const CodableException(
              'Duplicate field "f21"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F21 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F21;
        case _$HugeModel63Schema._$key$F22:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F22) != 0) {
            throw const CodableException(
              'Duplicate field "f22"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F22 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F22;
        case _$HugeModel63Schema._$key$F23:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F23) != 0) {
            throw const CodableException(
              'Duplicate field "f23"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F23 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F23;
        case _$HugeModel63Schema._$key$F24:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F24) != 0) {
            throw const CodableException(
              'Duplicate field "f24"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F24 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F24;
        case _$HugeModel63Schema._$key$F25:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F25) != 0) {
            throw const CodableException(
              'Duplicate field "f25"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F25 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F25;
        case _$HugeModel63Schema._$key$F26:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F26) != 0) {
            throw const CodableException(
              'Duplicate field "f26"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F26 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F26;
        case _$HugeModel63Schema._$key$F27:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F27) != 0) {
            throw const CodableException(
              'Duplicate field "f27"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F27 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F27;
        case _$HugeModel63Schema._$key$F28:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F28) != 0) {
            throw const CodableException(
              'Duplicate field "f28"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F28 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F28;
        case _$HugeModel63Schema._$key$F29:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F29) != 0) {
            throw const CodableException(
              'Duplicate field "f29"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F29 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F29;
        case _$HugeModel63Schema._$key$F30:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F30) != 0) {
            throw const CodableException(
              'Duplicate field "f30"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F30 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F30;
        case _$HugeModel63Schema._$key$F31:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F31) != 0) {
            throw const CodableException(
              'Duplicate field "f31"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F31 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F31;
        case _$HugeModel63Schema._$key$F32:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F32) != 0) {
            throw const CodableException(
              'Duplicate field "f32"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F32 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F32;
        case _$HugeModel63Schema._$key$F33:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F33) != 0) {
            throw const CodableException(
              'Duplicate field "f33"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F33 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F33;
        case _$HugeModel63Schema._$key$F34:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F34) != 0) {
            throw const CodableException(
              'Duplicate field "f34"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F34 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F34;
        case _$HugeModel63Schema._$key$F35:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F35) != 0) {
            throw const CodableException(
              'Duplicate field "f35"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F35 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F35;
        case _$HugeModel63Schema._$key$F36:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F36) != 0) {
            throw const CodableException(
              'Duplicate field "f36"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F36 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F36;
        case _$HugeModel63Schema._$key$F37:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F37) != 0) {
            throw const CodableException(
              'Duplicate field "f37"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F37 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F37;
        case _$HugeModel63Schema._$key$F38:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F38) != 0) {
            throw const CodableException(
              'Duplicate field "f38"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F38 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F38;
        case _$HugeModel63Schema._$key$F39:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F39) != 0) {
            throw const CodableException(
              'Duplicate field "f39"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F39 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F39;
        case _$HugeModel63Schema._$key$F40:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F40) != 0) {
            throw const CodableException(
              'Duplicate field "f40"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F40 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F40;
        case _$HugeModel63Schema._$key$F41:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F41) != 0) {
            throw const CodableException(
              'Duplicate field "f41"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F41 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F41;
        case _$HugeModel63Schema._$key$F42:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F42) != 0) {
            throw const CodableException(
              'Duplicate field "f42"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F42 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F42;
        case _$HugeModel63Schema._$key$F43:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F43) != 0) {
            throw const CodableException(
              'Duplicate field "f43"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F43 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F43;
        case _$HugeModel63Schema._$key$F44:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F44) != 0) {
            throw const CodableException(
              'Duplicate field "f44"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F44 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F44;
        case _$HugeModel63Schema._$key$F45:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F45) != 0) {
            throw const CodableException(
              'Duplicate field "f45"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F45 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F45;
        case _$HugeModel63Schema._$key$F46:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F46) != 0) {
            throw const CodableException(
              'Duplicate field "f46"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F46 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F46;
        case _$HugeModel63Schema._$key$F47:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F47) != 0) {
            throw const CodableException(
              'Duplicate field "f47"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F47 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F47;
        case _$HugeModel63Schema._$key$F48:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F48) != 0) {
            throw const CodableException(
              'Duplicate field "f48"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F48 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F48;
        case _$HugeModel63Schema._$key$F49:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F49) != 0) {
            throw const CodableException(
              'Duplicate field "f49"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F49 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F49;
        case _$HugeModel63Schema._$key$F50:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F50) != 0) {
            throw const CodableException(
              'Duplicate field "f50"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F50 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F50;
        case _$HugeModel63Schema._$key$F51:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F51) != 0) {
            throw const CodableException(
              'Duplicate field "f51"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F51 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F51;
        case _$HugeModel63Schema._$key$F52:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F52) != 0) {
            throw const CodableException(
              'Duplicate field "f52"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F52 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F52;
        case _$HugeModel63Schema._$key$F53:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F53) != 0) {
            throw const CodableException(
              'Duplicate field "f53"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F53 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F53;
        case _$HugeModel63Schema._$key$F54:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F54) != 0) {
            throw const CodableException(
              'Duplicate field "f54"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F54 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F54;
        case _$HugeModel63Schema._$key$F55:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F55) != 0) {
            throw const CodableException(
              'Duplicate field "f55"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F55 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F55;
        case _$HugeModel63Schema._$key$F56:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F56) != 0) {
            throw const CodableException(
              'Duplicate field "f56"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F56 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F56;
        case _$HugeModel63Schema._$key$F57:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F57) != 0) {
            throw const CodableException(
              'Duplicate field "f57"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F57 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F57;
        case _$HugeModel63Schema._$key$F58:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F58) != 0) {
            throw const CodableException(
              'Duplicate field "f58"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F58 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F58;
        case _$HugeModel63Schema._$key$F59:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F59) != 0) {
            throw const CodableException(
              'Duplicate field "f59"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F59 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F59;
        case _$HugeModel63Schema._$key$F60:
          if ((_$seen2 & _$HugeModel63Schema._$bit$F60) != 0) {
            throw const CodableException(
              'Duplicate field "f60"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F60 = _$keyed.readInt();
          _$seen2 |= _$HugeModel63Schema._$bit$F60;
        case _$HugeModel63Schema._$key$F61:
          if ((_$seen2 & _$HugeModel63Schema._$bit$F61) != 0) {
            throw const CodableException(
              'Duplicate field "f61"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F61 = _$keyed.readInt();
          _$seen2 |= _$HugeModel63Schema._$bit$F61;
        case _$HugeModel63Schema._$key$F62:
          if ((_$seen2 & _$HugeModel63Schema._$bit$F62) != 0) {
            throw const CodableException(
              'Duplicate field "f62"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F62 = _$keyed.readInt();
          _$seen2 |= _$HugeModel63Schema._$bit$F62;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$HugeModel63Schema._$validate(_$seen0, _$seen1, _$seen2);

    return HugeModel63(
      f00: _$v$F00!,
      f01: _$v$F01!,
      f02: _$v$F02!,
      f03: _$v$F03!,
      f04: _$v$F04!,
      f05: _$v$F05!,
      f06: _$v$F06!,
      f07: _$v$F07!,
      f08: _$v$F08!,
      f09: _$v$F09!,
      f10: _$v$F10!,
      f11: _$v$F11!,
      f12: _$v$F12!,
      f13: _$v$F13!,
      f14: _$v$F14!,
      f15: _$v$F15!,
      f16: _$v$F16!,
      f17: _$v$F17!,
      f18: _$v$F18!,
      f19: _$v$F19!,
      f20: _$v$F20!,
      f21: _$v$F21!,
      f22: _$v$F22!,
      f23: _$v$F23!,
      f24: _$v$F24!,
      f25: _$v$F25!,
      f26: _$v$F26!,
      f27: _$v$F27!,
      f28: _$v$F28!,
      f29: _$v$F29!,
      f30: _$v$F30!,
      f31: _$v$F31!,
      f32: _$v$F32!,
      f33: _$v$F33!,
      f34: _$v$F34!,
      f35: _$v$F35!,
      f36: _$v$F36!,
      f37: _$v$F37!,
      f38: _$v$F38!,
      f39: _$v$F39!,
      f40: _$v$F40!,
      f41: _$v$F41!,
      f42: _$v$F42!,
      f43: _$v$F43!,
      f44: _$v$F44!,
      f45: _$v$F45!,
      f46: _$v$F46!,
      f47: _$v$F47!,
      f48: _$v$F48!,
      f49: _$v$F49!,
      f50: _$v$F50!,
      f51: _$v$F51!,
      f52: _$v$F52!,
      f53: _$v$F53!,
      f54: _$v$F54!,
      f55: _$v$F55!,
      f56: _$v$F56!,
      f57: _$v$F57!,
      f58: _$v$F58!,
      f59: _$v$F59!,
      f60: _$v$F60!,
      f61: _$v$F61!,
      f62: _$v$F62!,
    );
  }

  @override
  int encodedFieldCount(HugeModel63 _$instance) => 63;

  @override
  void encodeFields(HugeModel63 _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F00, _$instance.f00);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F01, _$instance.f01);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F02, _$instance.f02);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F03, _$instance.f03);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F04, _$instance.f04);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F05, _$instance.f05);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F06, _$instance.f06);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F07, _$instance.f07);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F08, _$instance.f08);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F09, _$instance.f09);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F10, _$instance.f10);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F11, _$instance.f11);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F12, _$instance.f12);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F13, _$instance.f13);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F14, _$instance.f14);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F15, _$instance.f15);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F16, _$instance.f16);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F17, _$instance.f17);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F18, _$instance.f18);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F19, _$instance.f19);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F20, _$instance.f20);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F21, _$instance.f21);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F22, _$instance.f22);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F23, _$instance.f23);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F24, _$instance.f24);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F25, _$instance.f25);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F26, _$instance.f26);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F27, _$instance.f27);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F28, _$instance.f28);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F29, _$instance.f29);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F30, _$instance.f30);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F31, _$instance.f31);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F32, _$instance.f32);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F33, _$instance.f33);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F34, _$instance.f34);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F35, _$instance.f35);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F36, _$instance.f36);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F37, _$instance.f37);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F38, _$instance.f38);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F39, _$instance.f39);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F40, _$instance.f40);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F41, _$instance.f41);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F42, _$instance.f42);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F43, _$instance.f43);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F44, _$instance.f44);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F45, _$instance.f45);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F46, _$instance.f46);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F47, _$instance.f47);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F48, _$instance.f48);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F49, _$instance.f49);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F50, _$instance.f50);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F51, _$instance.f51);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F52, _$instance.f52);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F53, _$instance.f53);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F54, _$instance.f54);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F55, _$instance.f55);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F56, _$instance.f56);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F57, _$instance.f57);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F58, _$instance.f58);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F59, _$instance.f59);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F60, _$instance.f60);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F61, _$instance.f61);
    _$keyed.encodeInt(_$HugeModel63Schema._$name$F62, _$instance.f62);
  }

  @override
  void encode(HugeModel63 _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 63));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NestedModelGrid
// =============================================================================
extension type const _$NestedModelGridSchema(int _value) {
  // String Name Constants
  static const String _$name$Rows = 'rows';
  static const String _$name$NullableRows = 'nullableRows';
  static const String _$name$SparseRows = 'sparseRows';
  static const String _$name$Cube = 'cube';

  // Key Indices for selectKeyIndex()
  static const int _$key$Rows = 0;
  static const int _$key$NullableRows = 1;
  static const int _$key$SparseRows = 2;
  static const int _$key$Cube = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$NestedModelGridSchema._$name$Rows,
    _$NestedModelGridSchema._$name$NullableRows,
    _$NestedModelGridSchema._$name$SparseRows,
    _$NestedModelGridSchema._$name$Cube,
  ]);
}

// =============================================================================
// 2. Companion Codable for NestedModelGrid
// =============================================================================
final class NestedModelGridCodable implements KeyedCodable<NestedModelGrid> {
  const NestedModelGridCodable();

  @override
  NestedModelGrid decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NestedModelGridSchema._$keyOptions,
    );

    List<List<Point>> _$v$Rows = const [];
    List<List<Point>?> _$v$NullableRows = const [];
    List<List<Point?>> _$v$SparseRows = const [];
    List<List<List<Point>>> _$v$Cube = const [];
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NestedModelGridSchema._$keyOptions)) {
        case _$NestedModelGridSchema._$key$Rows:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<Point>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeList(const PointCodable()));
            }
            _$v$Rows = _$l;
          }
        case _$NestedModelGridSchema._$key$NullableRows:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<Point>?>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeNullableList(const PointCodable()));
            }
            _$v$NullableRows = _$l;
          }
        case _$NestedModelGridSchema._$key$SparseRows:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<Point?>>[];
            while (_$u.moveNext()) {
              _$l.add(
                _$u.decodeList(
                  Decodable.fromFunction((_$d) {
                    if (_$d.peekKind() == ValueKind.nullValue) {
                      _$d.singleValue().readNull();
                      return null;
                    }
                    return const PointCodable().decode(_$d);
                  }),
                ),
              );
            }
            _$v$SparseRows = _$l;
          }
        case _$NestedModelGridSchema._$key$Cube:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<List<Point>>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeList((const PointCodable()).list));
            }
            _$v$Cube = _$l;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return NestedModelGrid(
      rows: _$v$Rows,
      nullableRows: _$v$NullableRows,
      sparseRows: _$v$SparseRows,
      cube: _$v$Cube,
    );
  }

  @override
  int encodedFieldCount(NestedModelGrid _$instance) => 4;

  @override
  void encodeFields(NestedModelGrid _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeList(
      _$NestedModelGridSchema._$name$Rows,
      _$instance.rows,
      Encodable.fromFunction((List<Point> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            const PointCodable().encode(_$elem, _$u.nestedEncoder());
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedModelGridSchema._$name$NullableRows,
      _$instance.nullableRows,
      Encodable.fromFunction((List<Point>? _$item, _$e) {
        if (_$item case final _$val0?) {
          {
            final _$u1 = _$e.unkeyed(length: _$val0.length);
            for (final _$elem1 in _$val0) {
              const PointCodable().encode(_$elem1, _$u1.nestedEncoder());
            }
          }
        } else {
          _$e.singleValue().encodeNull();
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedModelGridSchema._$name$SparseRows,
      _$instance.sparseRows,
      Encodable.fromFunction((List<Point?> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            if (_$elem case final _$val1?) {
              const PointCodable().encode(_$val1, _$u.nestedEncoder());
            } else {
              _$u.nestedEncoder().singleValue().encodeNull();
            }
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedModelGridSchema._$name$Cube,
      _$instance.cube,
      Encodable.fromFunction((List<List<Point>> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            {
              final _$u1 = _$u.nestedEncoder().unkeyed(length: _$elem.length);
              for (final _$elem1 in _$elem) {
                const PointCodable().encode(_$elem1, _$u1.nestedEncoder());
              }
            }
          }
        }
      }),
    );
  }

  @override
  void encode(NestedModelGrid _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 4));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NestedCollectionMatrix
// =============================================================================
extension type const _$NestedCollectionMatrixSchema(int _value) {
  // String Name Constants
  static const String _$name$Tensor3d = 'tensor3d';
  static const String _$name$PointSets = 'pointSets';
  static const String _$name$IntRowsSet = 'intRowsSet';
  static const String _$name$MapGrid = 'mapGrid';
  static const String _$name$RoleSets = 'roleSets';

  // Key Indices for selectKeyIndex()
  static const int _$key$Tensor3d = 0;
  static const int _$key$PointSets = 1;
  static const int _$key$IntRowsSet = 2;
  static const int _$key$MapGrid = 3;
  static const int _$key$RoleSets = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$NestedCollectionMatrixSchema._$name$Tensor3d,
    _$NestedCollectionMatrixSchema._$name$PointSets,
    _$NestedCollectionMatrixSchema._$name$IntRowsSet,
    _$NestedCollectionMatrixSchema._$name$MapGrid,
    _$NestedCollectionMatrixSchema._$name$RoleSets,
  ]);

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);
}

// =============================================================================
// 2. Companion Codable for NestedCollectionMatrix
// =============================================================================
final class NestedCollectionMatrixCodable
    implements KeyedCodable<NestedCollectionMatrix> {
  const NestedCollectionMatrixCodable();

  @override
  NestedCollectionMatrix decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NestedCollectionMatrixSchema._$keyOptions,
    );

    List<List<Float64List>> _$v$Tensor3d = const [];
    List<Set<Point>> _$v$PointSets = const [];
    Set<List<int>> _$v$IntRowsSet = const {};
    List<List<Map<String, int>>> _$v$MapGrid = const [];
    List<Set<UserRole>> _$v$RoleSets = const [];
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$NestedCollectionMatrixSchema._$keyOptions,
      )) {
        case _$NestedCollectionMatrixSchema._$key$Tensor3d:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<Float64List>>[];
            while (_$u.moveNext()) {
              final _$u1 = _$u.nestedDecoder().unkeyed();
              final _$l1 = <Float64List>[];
              while (_$u1.moveNext()) {
                _$l1.add(_$u1.decodeFloat64List());
              }
              _$l.add(_$l1);
            }
            _$v$Tensor3d = _$l;
          }
        case _$NestedCollectionMatrixSchema._$key$PointSets:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <Set<Point>>[];
            while (_$u.moveNext()) {
              final _$item = const PointCodable()
                  .decodeList(_$u.nestedDecoder())
                  .toSet();
              _$l.add(_$item);
            }
            _$v$PointSets = _$l;
          }
        case _$NestedCollectionMatrixSchema._$key$IntRowsSet:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$s = <List<int>>{};
            while (_$u.moveNext()) {
              _$s.add(_$u.decodeIntList());
            }
            _$v$IntRowsSet = _$s;
          }
        case _$NestedCollectionMatrixSchema._$key$MapGrid:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<Map<String, int>>>[];
            while (_$u.moveNext()) {
              _$l.add(
                _$u.decodeList(
                  Decodable.fromFunction((_$d) {
                    Map<String, int> _$res;
                    {
                      final _$k = _$d.keyed();
                      final _$m = <String, int>{};
                      while (_$k.moveNextKey()) {
                        final _$key = _$k.nextKey();
                        _$m[_$key] = _$k.readInt();
                      }
                      _$res = _$m;
                    }
                    return _$res;
                  }),
                ),
              );
            }
            _$v$MapGrid = _$l;
          }
        case _$NestedCollectionMatrixSchema._$key$RoleSets:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <Set<UserRole>>[];
            while (_$u.moveNext()) {
              Set<UserRole> _$item;
              {
                final _$u1 = _$u.nestedDecoder().unkeyed();
                final _$s1 = <UserRole>{};
                while (_$u1.moveNext()) {
                  final _$rawEnum2 = _$u1
                      .nestedDecoder()
                      .singleValue()
                      .readString();
                  final _$enumIdx2 = _$NestedCollectionMatrixSchema
                      ._$enum$UserRole
                      .indexOf(_$rawEnum2);
                  if (_$enumIdx2 < 0) {
                    throw CodableException(
                      'Unknown UserRole value: "${_$rawEnum2}"',
                      kind: CodableErrorKind.invalidValue,
                      actualValue: _$rawEnum2,
                    );
                  }
                  final _$item1 = UserRole.values[_$enumIdx2];
                  _$s1.add(_$item1);
                }
                _$item = _$s1;
              }
              _$l.add(_$item);
            }
            _$v$RoleSets = _$l;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return NestedCollectionMatrix(
      tensor3d: _$v$Tensor3d,
      pointSets: _$v$PointSets,
      intRowsSet: _$v$IntRowsSet,
      mapGrid: _$v$MapGrid,
      roleSets: _$v$RoleSets,
    );
  }

  @override
  int encodedFieldCount(NestedCollectionMatrix _$instance) => 5;

  @override
  void encodeFields(NestedCollectionMatrix _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeList(
      _$NestedCollectionMatrixSchema._$name$Tensor3d,
      _$instance.tensor3d,
      Encodable.fromFunction((List<Float64List> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            {
              final _$u1 = _$u.nestedEncoder().unkeyed(length: _$elem.length);
              for (final _$elem1 in _$elem) {
                _$u1.encodeDouble(_$elem1);
              }
            }
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedCollectionMatrixSchema._$name$PointSets,
      _$instance.pointSets,
      Encodable.fromFunction((Set<Point> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            const PointCodable().encode(_$elem, _$u.nestedEncoder());
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedCollectionMatrixSchema._$name$IntRowsSet,
      _$instance.intRowsSet,
      Encodable.fromFunction((List<int> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeInt(_$elem);
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedCollectionMatrixSchema._$name$MapGrid,
      _$instance.mapGrid,
      Encodable.fromFunction((List<Map<String, int>> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            {
              final _$k1 = _$u.nestedEncoder().keyed(length: _$elem.length);
              for (final _$entry1 in _$elem.entries) {
                _$k1.encodeInt(_$entry1.key, _$entry1.value);
              }
            }
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedCollectionMatrixSchema._$name$RoleSets,
      _$instance.roleSets,
      Encodable.fromFunction((Set<UserRole> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.nestedEncoder().singleValue().encodeString(_$elem.name);
          }
        }
      }),
    );
  }

  @override
  void encode(NestedCollectionMatrix _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 5));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for DefaultValuesModel
// =============================================================================
extension type const _$DefaultValuesModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Label = 'label';
  static const String _$name$EscapedNote = 'escapedNote';
  static const String _$name$RetryCount = 'retryCount';
  static const String _$name$Factor = 'factor';
  static const String _$name$Enabled = 'enabled';
  static const String _$name$Role = 'role';
  static const String _$name$Tags = 'tags';
  static const String _$name$Metadata = 'metadata';
  static const String _$name$Origin = 'origin';
  static const String _$name$NullableOverride = 'nullableOverride';
  static const String _$name$OmittedDefaultKeepCtor = 'explicit_name';
  static const String _$name$Weights = 'weights';
  static const String _$name$HexDouble = 'hexDouble';
  static const String _$name$ZeroDouble = 'zeroDouble';
  static const String _$name$CountNum = 'countNum';
  static const String _$name$EmptySet = 'emptySet';
  static const String _$name$EmptyMap = 'emptyMap';
  static const String _$name$NestedIntRows = 'nestedIntRows';
  static const String _$name$NestedStringIntMaps = 'nestedStringIntMaps';

  // Key Indices for selectKeyIndex()
  static const int _$key$Label = 0;
  static const int _$key$EscapedNote = 1;
  static const int _$key$RetryCount = 2;
  static const int _$key$Factor = 3;
  static const int _$key$Enabled = 4;
  static const int _$key$Role = 5;
  static const int _$key$Tags = 6;
  static const int _$key$Metadata = 7;
  static const int _$key$Origin = 8;
  static const int _$key$NullableOverride = 9;
  static const int _$key$OmittedDefaultKeepCtor = 10;
  static const int _$key$Weights = 11;
  static const int _$key$HexDouble = 12;
  static const int _$key$ZeroDouble = 13;
  static const int _$key$CountNum = 14;
  static const int _$key$EmptySet = 15;
  static const int _$key$EmptyMap = 16;
  static const int _$key$NestedIntRows = 17;
  static const int _$key$NestedStringIntMaps = 18;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$DefaultValuesModelSchema._$name$Label,
    _$DefaultValuesModelSchema._$name$EscapedNote,
    _$DefaultValuesModelSchema._$name$RetryCount,
    _$DefaultValuesModelSchema._$name$Factor,
    _$DefaultValuesModelSchema._$name$Enabled,
    _$DefaultValuesModelSchema._$name$Role,
    _$DefaultValuesModelSchema._$name$Tags,
    _$DefaultValuesModelSchema._$name$Metadata,
    _$DefaultValuesModelSchema._$name$Origin,
    _$DefaultValuesModelSchema._$name$NullableOverride,
    _$DefaultValuesModelSchema._$name$OmittedDefaultKeepCtor,
    _$DefaultValuesModelSchema._$name$Weights,
    _$DefaultValuesModelSchema._$name$HexDouble,
    _$DefaultValuesModelSchema._$name$ZeroDouble,
    _$DefaultValuesModelSchema._$name$CountNum,
    _$DefaultValuesModelSchema._$name$EmptySet,
    _$DefaultValuesModelSchema._$name$EmptyMap,
    _$DefaultValuesModelSchema._$name$NestedIntRows,
    _$DefaultValuesModelSchema._$name$NestedStringIntMaps,
  ]);

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);
}

// =============================================================================
// 2. Companion Codable for DefaultValuesModel
// =============================================================================
final class DefaultValuesModelCodable
    implements KeyedCodable<DefaultValuesModel> {
  const DefaultValuesModelCodable();

  @override
  DefaultValuesModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$DefaultValuesModelSchema._$keyOptions,
    );

    String _$v$Label = 'guest';
    String _$v$EscapedNote = 'it\'s \$5\n';
    int _$v$RetryCount = 42;
    double _$v$Factor = 2.5;
    bool _$v$Enabled = true;
    UserRole _$v$Role = UserRole.guest;
    List<String> _$v$Tags = const ['alpha', 'beta'];
    Map<String, int> _$v$Metadata = const {'env': 1};
    Point _$v$Origin = const Point(1.5, -2.5);
    String? _$v$NullableOverride;
    String? _$v$OmittedDefaultKeepCtor = 'kept_ctor_default';
    List<double> _$v$Weights = const [1, 2];
    double _$v$HexDouble = 0x10;
    double _$v$ZeroDouble = 0;
    num _$v$CountNum = 1;
    Set<String> _$v$EmptySet = const {};
    Map<String, int> _$v$EmptyMap = const {};
    List<List<int>> _$v$NestedIntRows = const [
      <int>[],
      [1],
    ];
    List<Map<String, int>> _$v$NestedStringIntMaps = const [<String, int>{}];
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DefaultValuesModelSchema._$keyOptions)) {
        case _$DefaultValuesModelSchema._$key$Label:
          _$v$Label = _$keyed.readString();
        case _$DefaultValuesModelSchema._$key$EscapedNote:
          _$v$EscapedNote = _$keyed.readString();
        case _$DefaultValuesModelSchema._$key$RetryCount:
          _$v$RetryCount = _$keyed.readInt();
        case _$DefaultValuesModelSchema._$key$Factor:
          _$v$Factor = _$keyed.readDouble();
        case _$DefaultValuesModelSchema._$key$Enabled:
          _$v$Enabled = _$keyed.readBool();
        case _$DefaultValuesModelSchema._$key$Role:
          final _$enumIndex = _$keyed.selectStringIndex(
            _$DefaultValuesModelSchema._$enum$UserRole,
          );
          if (_$enumIndex >= 0 && _$enumIndex < UserRole.values.length) {
            _$v$Role = UserRole.values[_$enumIndex];
          } else {
            throw const CodableException(
              'Unknown UserRole value',
              kind: CodableErrorKind.invalidValue,
            );
          }
        case _$DefaultValuesModelSchema._$key$Tags:
          _$v$Tags = _$keyed.decodeStringList();
        case _$DefaultValuesModelSchema._$key$Metadata:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, int>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readInt();
            }
            _$v$Metadata = _$m;
          }
        case _$DefaultValuesModelSchema._$key$Origin:
          _$v$Origin = const PointCodable().decode(_$keyed.nestedDecoder());
        case _$DefaultValuesModelSchema._$key$NullableOverride:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$NullableOverride = null;
          } else {
            _$v$NullableOverride = _$keyed.readString();
          }
        case _$DefaultValuesModelSchema._$key$OmittedDefaultKeepCtor:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OmittedDefaultKeepCtor = null;
          } else {
            _$v$OmittedDefaultKeepCtor = _$keyed.readString();
          }
        case _$DefaultValuesModelSchema._$key$Weights:
          _$v$Weights = _$keyed.decodeDoubleList();
        case _$DefaultValuesModelSchema._$key$HexDouble:
          _$v$HexDouble = _$keyed.readDouble();
        case _$DefaultValuesModelSchema._$key$ZeroDouble:
          _$v$ZeroDouble = _$keyed.readDouble();
        case _$DefaultValuesModelSchema._$key$CountNum:
          _$v$CountNum = _$keyed.readNum();
        case _$DefaultValuesModelSchema._$key$EmptySet:
          _$v$EmptySet = _$keyed.decodeStringList().toSet();
        case _$DefaultValuesModelSchema._$key$EmptyMap:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, int>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readInt();
            }
            _$v$EmptyMap = _$m;
          }
        case _$DefaultValuesModelSchema._$key$NestedIntRows:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<int>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeIntList());
            }
            _$v$NestedIntRows = _$l;
          }
        case _$DefaultValuesModelSchema._$key$NestedStringIntMaps:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <Map<String, int>>[];
            while (_$u.moveNext()) {
              Map<String, int> _$item;
              {
                final _$k1 = _$u.nestedDecoder().keyed();
                final _$m1 = <String, int>{};
                while (_$k1.moveNextKey()) {
                  final _$key1 = _$k1.nextKey();
                  _$m1[_$key1] = _$k1.readInt();
                }
                _$item = _$m1;
              }
              _$l.add(_$item);
            }
            _$v$NestedStringIntMaps = _$l;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return DefaultValuesModel(
      label: _$v$Label,
      escapedNote: _$v$EscapedNote,
      retryCount: _$v$RetryCount,
      factor: _$v$Factor,
      enabled: _$v$Enabled,
      role: _$v$Role,
      tags: _$v$Tags,
      metadata: _$v$Metadata,
      origin: _$v$Origin,
      nullableOverride: _$v$NullableOverride,
      omittedDefaultKeepCtor: _$v$OmittedDefaultKeepCtor,
      weights: _$v$Weights,
      hexDouble: _$v$HexDouble,
      zeroDouble: _$v$ZeroDouble,
      countNum: _$v$CountNum,
      emptySet: _$v$EmptySet,
      emptyMap: _$v$EmptyMap,
      nestedIntRows: _$v$NestedIntRows,
      nestedStringIntMaps: _$v$NestedStringIntMaps,
    );
  }

  @override
  int encodedFieldCount(DefaultValuesModel _$instance) {
    var _$count = 18;
    if (_$instance.nullableOverride != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(DefaultValuesModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$DefaultValuesModelSchema._$name$Label,
      _$instance.label,
    );
    _$keyed.encodeString(
      _$DefaultValuesModelSchema._$name$EscapedNote,
      _$instance.escapedNote,
    );
    _$keyed.encodeInt(
      _$DefaultValuesModelSchema._$name$RetryCount,
      _$instance.retryCount,
    );
    _$keyed.encodeDouble(
      _$DefaultValuesModelSchema._$name$Factor,
      _$instance.factor,
    );
    _$keyed.encodeBool(
      _$DefaultValuesModelSchema._$name$Enabled,
      _$instance.enabled,
    );
    _$keyed.encodeString(
      _$DefaultValuesModelSchema._$name$Role,
      _$instance.role.name,
    );
    _$keyed.encodeStringList(
      _$DefaultValuesModelSchema._$name$Tags,
      _$instance.tags,
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$DefaultValuesModelSchema._$name$Metadata)
          .keyed(length: _$instance.metadata.length);
      for (final _$entry in _$instance.metadata.entries) {
        _$k.encodeInt(_$entry.key, _$entry.value);
      }
    }
    _$keyed.encodeValue(
      _$DefaultValuesModelSchema._$name$Origin,
      _$instance.origin,
      const PointCodable(),
    );
    final _$v$NullableOverride = _$instance.nullableOverride;
    if (_$v$NullableOverride != null) {
      _$keyed.encodeString(
        _$DefaultValuesModelSchema._$name$NullableOverride,
        _$v$NullableOverride,
      );
    }
    final _$v$OmittedDefaultKeepCtor = _$instance.omittedDefaultKeepCtor;
    if (_$v$OmittedDefaultKeepCtor != null) {
      _$keyed.encodeString(
        _$DefaultValuesModelSchema._$name$OmittedDefaultKeepCtor,
        _$v$OmittedDefaultKeepCtor,
      );
    } else {
      _$keyed.encodeNull(
        _$DefaultValuesModelSchema._$name$OmittedDefaultKeepCtor,
      );
    }
    _$keyed.encodeDoubleList(
      _$DefaultValuesModelSchema._$name$Weights,
      _$instance.weights,
    );
    _$keyed.encodeDouble(
      _$DefaultValuesModelSchema._$name$HexDouble,
      _$instance.hexDouble,
    );
    _$keyed.encodeDouble(
      _$DefaultValuesModelSchema._$name$ZeroDouble,
      _$instance.zeroDouble,
    );
    switch (_$instance.countNum) {
      case final int _$v:
        _$keyed.encodeInt(_$DefaultValuesModelSchema._$name$CountNum, _$v);
      case final _$v:
        _$keyed.encodeDouble(
          _$DefaultValuesModelSchema._$name$CountNum,
          _$v.toDouble(),
        );
    }
    _$keyed.encodeStringList(
      _$DefaultValuesModelSchema._$name$EmptySet,
      _$instance.emptySet.toList(),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$DefaultValuesModelSchema._$name$EmptyMap)
          .keyed(length: _$instance.emptyMap.length);
      for (final _$entry in _$instance.emptyMap.entries) {
        _$k.encodeInt(_$entry.key, _$entry.value);
      }
    }
    _$keyed.encodeList(
      _$DefaultValuesModelSchema._$name$NestedIntRows,
      _$instance.nestedIntRows,
      Encodable.fromFunction((List<int> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeInt(_$elem);
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$DefaultValuesModelSchema._$name$NestedStringIntMaps,
      _$instance.nestedStringIntMaps,
      Encodable.fromFunction((Map<String, int> _$item, _$e) {
        {
          final _$k = _$e.keyed(length: _$item.length);
          for (final _$entry in _$item.entries) {
            _$k.encodeInt(_$entry.key, _$entry.value);
          }
        }
      }),
    );
  }

  @override
  void encode(DefaultValuesModel _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for PortableTypedDataModel
// =============================================================================
extension type const _$PortableTypedDataModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Uint8 = 'uint8';
  static const String _$name$Uint8Clamped = 'uint8Clamped';
  static const String _$name$Uint16 = 'uint16';
  static const String _$name$Uint32 = 'uint32';
  static const String _$name$Int8 = 'int8';
  static const String _$name$Int16 = 'int16';
  static const String _$name$Int32 = 'int32';
  static const String _$name$Float32 = 'float32';
  static const String _$name$Float64 = 'float64';
  static const String _$name$NullableInt16 = 'nullableInt16';
  static const String _$name$NullableFloat32 = 'nullableFloat32';
  static const String _$name$NestedInt16s = 'nestedInt16s';
  static const String _$name$SparseInt16s = 'sparseInt16s';
  static const String _$name$StringKeyedUint16s = 'stringKeyedUint16s';
  static const String _$name$IntKeyedInt8s = 'intKeyedInt8s';

  // Key Indices for selectKeyIndex()
  static const int _$key$Uint8 = 0;
  static const int _$key$Uint8Clamped = 1;
  static const int _$key$Uint16 = 2;
  static const int _$key$Uint32 = 3;
  static const int _$key$Int8 = 4;
  static const int _$key$Int16 = 5;
  static const int _$key$Int32 = 6;
  static const int _$key$Float32 = 7;
  static const int _$key$Float64 = 8;
  static const int _$key$NullableInt16 = 9;
  static const int _$key$NullableFloat32 = 10;
  static const int _$key$NestedInt16s = 11;
  static const int _$key$SparseInt16s = 12;
  static const int _$key$StringKeyedUint16s = 13;
  static const int _$key$IntKeyedInt8s = 14;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$PortableTypedDataModelSchema._$name$Uint8,
    _$PortableTypedDataModelSchema._$name$Uint8Clamped,
    _$PortableTypedDataModelSchema._$name$Uint16,
    _$PortableTypedDataModelSchema._$name$Uint32,
    _$PortableTypedDataModelSchema._$name$Int8,
    _$PortableTypedDataModelSchema._$name$Int16,
    _$PortableTypedDataModelSchema._$name$Int32,
    _$PortableTypedDataModelSchema._$name$Float32,
    _$PortableTypedDataModelSchema._$name$Float64,
    _$PortableTypedDataModelSchema._$name$NullableInt16,
    _$PortableTypedDataModelSchema._$name$NullableFloat32,
    _$PortableTypedDataModelSchema._$name$NestedInt16s,
    _$PortableTypedDataModelSchema._$name$SparseInt16s,
    _$PortableTypedDataModelSchema._$name$StringKeyedUint16s,
    _$PortableTypedDataModelSchema._$name$IntKeyedInt8s,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Uint8 = 1 << 0;
  static const int _$bit$Uint8Clamped = 1 << 1;
  static const int _$bit$Uint16 = 1 << 2;
  static const int _$bit$Uint32 = 1 << 3;
  static const int _$bit$Int8 = 1 << 4;
  static const int _$bit$Int16 = 1 << 5;
  static const int _$bit$Int32 = 1 << 6;
  static const int _$bit$Float32 = 1 << 7;
  static const int _$bit$Float64 = 1 << 8;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$Uint8 |
      _$bit$Uint8Clamped |
      _$bit$Uint16 |
      _$bit$Uint32 |
      _$bit$Int8 |
      _$bit$Int16 |
      _$bit$Int32 |
      _$bit$Float32 |
      _$bit$Float64;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Uint8) == 0) {
      _$missing.add(_$name$Uint8);
    }
    if ((_$seen0 & _$bit$Uint8Clamped) == 0) {
      _$missing.add(_$name$Uint8Clamped);
    }
    if ((_$seen0 & _$bit$Uint16) == 0) {
      _$missing.add(_$name$Uint16);
    }
    if ((_$seen0 & _$bit$Uint32) == 0) {
      _$missing.add(_$name$Uint32);
    }
    if ((_$seen0 & _$bit$Int8) == 0) {
      _$missing.add(_$name$Int8);
    }
    if ((_$seen0 & _$bit$Int16) == 0) {
      _$missing.add(_$name$Int16);
    }
    if ((_$seen0 & _$bit$Int32) == 0) {
      _$missing.add(_$name$Int32);
    }
    if ((_$seen0 & _$bit$Float32) == 0) {
      _$missing.add(_$name$Float32);
    }
    if ((_$seen0 & _$bit$Float64) == 0) {
      _$missing.add(_$name$Float64);
    }
    throw CodableException(
      'Missing required fields for PortableTypedDataModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for PortableTypedDataModel
// =============================================================================
final class PortableTypedDataModelCodable
    implements KeyedCodable<PortableTypedDataModel> {
  const PortableTypedDataModelCodable();

  @override
  PortableTypedDataModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$PortableTypedDataModelSchema._$keyOptions,
    );

    Uint8List? _$v$Uint8;
    Uint8ClampedList? _$v$Uint8Clamped;
    Uint16List? _$v$Uint16;
    Uint32List? _$v$Uint32;
    Int8List? _$v$Int8;
    Int16List? _$v$Int16;
    Int32List? _$v$Int32;
    Float32List? _$v$Float32;
    Float64List? _$v$Float64;
    Int16List? _$v$NullableInt16;
    Float32List? _$v$NullableFloat32;
    List<Int16List> _$v$NestedInt16s = const [];
    List<Int16List?> _$v$SparseInt16s = const [];
    Map<String, Uint16List> _$v$StringKeyedUint16s = const {};
    Map<int, Int8List> _$v$IntKeyedInt8s = const {};
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$PortableTypedDataModelSchema._$keyOptions,
      )) {
        case _$PortableTypedDataModelSchema._$key$Uint8:
          if ((_$seen0 & _$PortableTypedDataModelSchema._$bit$Uint8) != 0) {
            throw const CodableException(
              'Duplicate field "uint8"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Uint8 = _$keyed.readBytes();
          _$seen0 |= _$PortableTypedDataModelSchema._$bit$Uint8;
        case _$PortableTypedDataModelSchema._$key$Uint8Clamped:
          if ((_$seen0 & _$PortableTypedDataModelSchema._$bit$Uint8Clamped) !=
              0) {
            throw const CodableException(
              'Duplicate field "uint8Clamped"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Uint8Clamped = Uint8ClampedList.fromList(_$keyed.decodeIntList());
          _$seen0 |= _$PortableTypedDataModelSchema._$bit$Uint8Clamped;
        case _$PortableTypedDataModelSchema._$key$Uint16:
          if ((_$seen0 & _$PortableTypedDataModelSchema._$bit$Uint16) != 0) {
            throw const CodableException(
              'Duplicate field "uint16"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Uint16 = Uint16List.fromList(_$keyed.decodeIntList());
          _$seen0 |= _$PortableTypedDataModelSchema._$bit$Uint16;
        case _$PortableTypedDataModelSchema._$key$Uint32:
          if ((_$seen0 & _$PortableTypedDataModelSchema._$bit$Uint32) != 0) {
            throw const CodableException(
              'Duplicate field "uint32"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Uint32 = Uint32List.fromList(_$keyed.decodeIntList());
          _$seen0 |= _$PortableTypedDataModelSchema._$bit$Uint32;
        case _$PortableTypedDataModelSchema._$key$Int8:
          if ((_$seen0 & _$PortableTypedDataModelSchema._$bit$Int8) != 0) {
            throw const CodableException(
              'Duplicate field "int8"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Int8 = Int8List.fromList(_$keyed.decodeIntList());
          _$seen0 |= _$PortableTypedDataModelSchema._$bit$Int8;
        case _$PortableTypedDataModelSchema._$key$Int16:
          if ((_$seen0 & _$PortableTypedDataModelSchema._$bit$Int16) != 0) {
            throw const CodableException(
              'Duplicate field "int16"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Int16 = Int16List.fromList(_$keyed.decodeIntList());
          _$seen0 |= _$PortableTypedDataModelSchema._$bit$Int16;
        case _$PortableTypedDataModelSchema._$key$Int32:
          if ((_$seen0 & _$PortableTypedDataModelSchema._$bit$Int32) != 0) {
            throw const CodableException(
              'Duplicate field "int32"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Int32 = Int32List.fromList(_$keyed.decodeIntList());
          _$seen0 |= _$PortableTypedDataModelSchema._$bit$Int32;
        case _$PortableTypedDataModelSchema._$key$Float32:
          if ((_$seen0 & _$PortableTypedDataModelSchema._$bit$Float32) != 0) {
            throw const CodableException(
              'Duplicate field "float32"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Float32 = Float32List.fromList(_$keyed.decodeDoubleList());
          _$seen0 |= _$PortableTypedDataModelSchema._$bit$Float32;
        case _$PortableTypedDataModelSchema._$key$Float64:
          if ((_$seen0 & _$PortableTypedDataModelSchema._$bit$Float64) != 0) {
            throw const CodableException(
              'Duplicate field "float64"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Float64 = _$keyed.decodeFloat64List();
          _$seen0 |= _$PortableTypedDataModelSchema._$bit$Float64;
        case _$PortableTypedDataModelSchema._$key$NullableInt16:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$NullableInt16 = null;
          } else {
            _$v$NullableInt16 = Int16List.fromList(_$keyed.decodeIntList());
          }
        case _$PortableTypedDataModelSchema._$key$NullableFloat32:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$NullableFloat32 = null;
          } else {
            _$v$NullableFloat32 = Float32List.fromList(
              _$keyed.decodeDoubleList(),
            );
          }
        case _$PortableTypedDataModelSchema._$key$NestedInt16s:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <Int16List>[];
            while (_$u.moveNext()) {
              _$l.add(Int16List.fromList(_$u.decodeIntList()));
            }
            _$v$NestedInt16s = _$l;
          }
        case _$PortableTypedDataModelSchema._$key$SparseInt16s:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <Int16List?>[];
            while (_$u.moveNext()) {
              Int16List? _$item;
              final _$dec1 = _$u.nestedDecoder();
              if (_$dec1.peekKind() == ValueKind.nullValue) {
                _$dec1.singleValue().readNull();
                _$item = null;
              } else {
                {
                  final _$u2 = _$dec1.unkeyed();
                  final _$l2 = <int>[];
                  while (_$u2.moveNext()) {
                    _$l2.add(_$u2.readInt());
                  }
                  _$item = Int16List.fromList(_$l2);
                }
              }
              _$l.add(_$item);
            }
            _$v$SparseInt16s = _$l;
          }
        case _$PortableTypedDataModelSchema._$key$StringKeyedUint16s:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, Uint16List>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = Uint16List.fromList(_$k.decodeIntList());
            }
            _$v$StringKeyedUint16s = _$m;
          }
        case _$PortableTypedDataModelSchema._$key$IntKeyedInt8s:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, Int8List>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              {
                final _$u1Val = _$mDecoder.valueDecoder().unkeyed();
                final _$l1Val = <int>[];
                while (_$u1Val.moveNext()) {
                  _$l1Val.add(_$u1Val.readInt());
                }
                _$m[_$key] = Int8List.fromList(_$l1Val);
              }
            }
            _$v$IntKeyedInt8s = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$PortableTypedDataModelSchema._$validate(_$seen0);

    return PortableTypedDataModel(
      uint8: _$v$Uint8!,
      uint8Clamped: _$v$Uint8Clamped!,
      uint16: _$v$Uint16!,
      uint32: _$v$Uint32!,
      int8: _$v$Int8!,
      int16: _$v$Int16!,
      int32: _$v$Int32!,
      float32: _$v$Float32!,
      float64: _$v$Float64!,
      nullableInt16: _$v$NullableInt16,
      nullableFloat32: _$v$NullableFloat32,
      nestedInt16s: _$v$NestedInt16s,
      sparseInt16s: _$v$SparseInt16s,
      stringKeyedUint16s: _$v$StringKeyedUint16s,
      intKeyedInt8s: _$v$IntKeyedInt8s,
    );
  }

  @override
  int encodedFieldCount(PortableTypedDataModel _$instance) {
    var _$count = 13;
    if (_$instance.nullableInt16 != null) _$count++;
    if (_$instance.nullableFloat32 != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(PortableTypedDataModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeBytes(
      _$PortableTypedDataModelSchema._$name$Uint8,
      _$instance.uint8,
    );
    _$keyed.encodeIntList(
      _$PortableTypedDataModelSchema._$name$Uint8Clamped,
      _$instance.uint8Clamped,
    );
    _$keyed.encodeIntList(
      _$PortableTypedDataModelSchema._$name$Uint16,
      _$instance.uint16,
    );
    _$keyed.encodeIntList(
      _$PortableTypedDataModelSchema._$name$Uint32,
      _$instance.uint32,
    );
    _$keyed.encodeIntList(
      _$PortableTypedDataModelSchema._$name$Int8,
      _$instance.int8,
    );
    _$keyed.encodeIntList(
      _$PortableTypedDataModelSchema._$name$Int16,
      _$instance.int16,
    );
    _$keyed.encodeIntList(
      _$PortableTypedDataModelSchema._$name$Int32,
      _$instance.int32,
    );
    _$keyed.encodeDoubleList(
      _$PortableTypedDataModelSchema._$name$Float32,
      _$instance.float32,
    );
    _$keyed.encodeDoubleList(
      _$PortableTypedDataModelSchema._$name$Float64,
      _$instance.float64,
    );
    final _$v$NullableInt16 = _$instance.nullableInt16;
    if (_$v$NullableInt16 != null) {
      _$keyed.encodeIntList(
        _$PortableTypedDataModelSchema._$name$NullableInt16,
        _$v$NullableInt16,
      );
    }
    final _$v$NullableFloat32 = _$instance.nullableFloat32;
    if (_$v$NullableFloat32 != null) {
      _$keyed.encodeDoubleList(
        _$PortableTypedDataModelSchema._$name$NullableFloat32,
        _$v$NullableFloat32,
      );
    }
    _$keyed.encodeList(
      _$PortableTypedDataModelSchema._$name$NestedInt16s,
      _$instance.nestedInt16s,
      Encodable.fromFunction((Int16List _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeInt(_$elem);
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$PortableTypedDataModelSchema._$name$SparseInt16s,
      _$instance.sparseInt16s,
      Encodable.fromFunction((Int16List? _$item, _$e) {
        if (_$item case final _$val0?) {
          {
            final _$u1 = _$e.unkeyed(length: _$val0.length);
            for (final _$elem1 in _$val0) {
              _$u1.encodeInt(_$elem1);
            }
          }
        } else {
          _$e.singleValue().encodeNull();
        }
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(
            _$PortableTypedDataModelSchema._$name$StringKeyedUint16s,
          )
          .keyed(length: _$instance.stringKeyedUint16s.length);
      for (final _$entry in _$instance.stringKeyedUint16s.entries) {
        _$k.encodeIntList(_$entry.key, _$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$PortableTypedDataModelSchema._$name$IntKeyedInt8s)
          .map(length: _$instance.intKeyedInt8s.length);
      for (final _$entry in _$instance.intKeyedInt8s.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        {
          final _$u1 = _$m.valueEncoder().unkeyed(length: _$entry.value.length);
          for (final _$elem1 in _$entry.value) {
            _$u1.encodeInt(_$elem1);
          }
        }
      }
    }
  }

  @override
  void encode(PortableTypedDataModel _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Vm64BitTypedDataModel
// =============================================================================
extension type const _$Vm64BitTypedDataModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Int64 = 'int64';
  static const String _$name$Uint64 = 'uint64';
  static const String _$name$NullableInt64 = 'nullableInt64';
  static const String _$name$NullableUint64 = 'nullableUint64';
  static const String _$name$NestedUint64s = 'nestedUint64s';
  static const String _$name$NamedUint64s = 'namedUint64s';

  // Key Indices for selectKeyIndex()
  static const int _$key$Int64 = 0;
  static const int _$key$Uint64 = 1;
  static const int _$key$NullableInt64 = 2;
  static const int _$key$NullableUint64 = 3;
  static const int _$key$NestedUint64s = 4;
  static const int _$key$NamedUint64s = 5;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$Vm64BitTypedDataModelSchema._$name$Int64,
    _$Vm64BitTypedDataModelSchema._$name$Uint64,
    _$Vm64BitTypedDataModelSchema._$name$NullableInt64,
    _$Vm64BitTypedDataModelSchema._$name$NullableUint64,
    _$Vm64BitTypedDataModelSchema._$name$NestedUint64s,
    _$Vm64BitTypedDataModelSchema._$name$NamedUint64s,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Int64 = 1 << 0;
  static const int _$bit$Uint64 = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Int64 | _$bit$Uint64;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Int64) == 0) {
      _$missing.add(_$name$Int64);
    }
    if ((_$seen0 & _$bit$Uint64) == 0) {
      _$missing.add(_$name$Uint64);
    }
    throw CodableException(
      'Missing required fields for Vm64BitTypedDataModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for Vm64BitTypedDataModel
// =============================================================================
final class Vm64BitTypedDataModelCodable
    implements KeyedCodable<Vm64BitTypedDataModel> {
  const Vm64BitTypedDataModelCodable();

  @override
  Vm64BitTypedDataModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$Vm64BitTypedDataModelSchema._$keyOptions,
    );

    Int64List? _$v$Int64;
    Uint64List? _$v$Uint64;
    Int64List? _$v$NullableInt64;
    Uint64List? _$v$NullableUint64;
    List<Uint64List> _$v$NestedUint64s = const [];
    Map<String, Uint64List> _$v$NamedUint64s = const {};
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$Vm64BitTypedDataModelSchema._$keyOptions,
      )) {
        case _$Vm64BitTypedDataModelSchema._$key$Int64:
          if ((_$seen0 & _$Vm64BitTypedDataModelSchema._$bit$Int64) != 0) {
            throw const CodableException(
              'Duplicate field "int64"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Int64 = Int64List.fromList(_$keyed.decodeIntList());
          _$seen0 |= _$Vm64BitTypedDataModelSchema._$bit$Int64;
        case _$Vm64BitTypedDataModelSchema._$key$Uint64:
          if ((_$seen0 & _$Vm64BitTypedDataModelSchema._$bit$Uint64) != 0) {
            throw const CodableException(
              'Duplicate field "uint64"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Uint64 = Uint64List.fromList(_$keyed.decodeIntList());
          _$seen0 |= _$Vm64BitTypedDataModelSchema._$bit$Uint64;
        case _$Vm64BitTypedDataModelSchema._$key$NullableInt64:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$NullableInt64 = null;
          } else {
            _$v$NullableInt64 = Int64List.fromList(_$keyed.decodeIntList());
          }
        case _$Vm64BitTypedDataModelSchema._$key$NullableUint64:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$NullableUint64 = null;
          } else {
            _$v$NullableUint64 = Uint64List.fromList(_$keyed.decodeIntList());
          }
        case _$Vm64BitTypedDataModelSchema._$key$NestedUint64s:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <Uint64List>[];
            while (_$u.moveNext()) {
              _$l.add(Uint64List.fromList(_$u.decodeIntList()));
            }
            _$v$NestedUint64s = _$l;
          }
        case _$Vm64BitTypedDataModelSchema._$key$NamedUint64s:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, Uint64List>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = Uint64List.fromList(_$k.decodeIntList());
            }
            _$v$NamedUint64s = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$Vm64BitTypedDataModelSchema._$validate(_$seen0);

    return Vm64BitTypedDataModel(
      int64: _$v$Int64!,
      uint64: _$v$Uint64!,
      nullableInt64: _$v$NullableInt64,
      nullableUint64: _$v$NullableUint64,
      nestedUint64s: _$v$NestedUint64s,
      namedUint64s: _$v$NamedUint64s,
    );
  }

  @override
  int encodedFieldCount(Vm64BitTypedDataModel _$instance) {
    var _$count = 4;
    if (_$instance.nullableInt64 != null) _$count++;
    if (_$instance.nullableUint64 != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(Vm64BitTypedDataModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeIntList(
      _$Vm64BitTypedDataModelSchema._$name$Int64,
      _$instance.int64,
    );
    _$keyed.encodeIntList(
      _$Vm64BitTypedDataModelSchema._$name$Uint64,
      _$instance.uint64,
    );
    final _$v$NullableInt64 = _$instance.nullableInt64;
    if (_$v$NullableInt64 != null) {
      _$keyed.encodeIntList(
        _$Vm64BitTypedDataModelSchema._$name$NullableInt64,
        _$v$NullableInt64,
      );
    }
    final _$v$NullableUint64 = _$instance.nullableUint64;
    if (_$v$NullableUint64 != null) {
      _$keyed.encodeIntList(
        _$Vm64BitTypedDataModelSchema._$name$NullableUint64,
        _$v$NullableUint64,
      );
    }
    _$keyed.encodeList(
      _$Vm64BitTypedDataModelSchema._$name$NestedUint64s,
      _$instance.nestedUint64s,
      Encodable.fromFunction((Uint64List _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeInt(_$elem);
          }
        }
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$Vm64BitTypedDataModelSchema._$name$NamedUint64s)
          .keyed(length: _$instance.namedUint64s.length);
      for (final _$entry in _$instance.namedUint64s.entries) {
        _$k.encodeIntList(_$entry.key, _$entry.value);
      }
    }
  }

  @override
  void encode(Vm64BitTypedDataModel _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EnumCollectionsAndAliasesModel
// =============================================================================
extension type const _$EnumCollectionsAndAliasesModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Roles = 'roles';
  static const String _$name$NullableRoles = 'nullableRoles';
  static const String _$name$RoleSet = 'roleSet';
  static const String _$name$RolesByKey = 'rolesByKey';
  static const String _$name$RolesById = 'rolesById';
  static const String _$name$CountsByRole = 'countsByRole';
  static const String _$name$RoleTransitions = 'roleTransitions';
  static const String _$name$NullableRoleTransitions =
      'nullableRoleTransitions';
  static const String _$name$Slug = 'slug';
  static const String _$alias$SlugFooBar = 'foo-bar';
  static const String _$alias$SlugFooBar$2 = 'foo_bar';

  // Key Indices for selectKeyIndex()
  static const int _$key$Roles = 0;
  static const int _$key$NullableRoles = 1;
  static const int _$key$RoleSet = 2;
  static const int _$key$RolesByKey = 3;
  static const int _$key$RolesById = 4;
  static const int _$key$CountsByRole = 5;
  static const int _$key$RoleTransitions = 6;
  static const int _$key$NullableRoleTransitions = 7;
  static const int _$key$Slug = 8;
  static const int _$aliasKey$SlugFooBar = 9;
  static const int _$aliasKey$SlugFooBar$2 = 10;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$EnumCollectionsAndAliasesModelSchema._$name$Roles,
    _$EnumCollectionsAndAliasesModelSchema._$name$NullableRoles,
    _$EnumCollectionsAndAliasesModelSchema._$name$RoleSet,
    _$EnumCollectionsAndAliasesModelSchema._$name$RolesByKey,
    _$EnumCollectionsAndAliasesModelSchema._$name$RolesById,
    _$EnumCollectionsAndAliasesModelSchema._$name$CountsByRole,
    _$EnumCollectionsAndAliasesModelSchema._$name$RoleTransitions,
    _$EnumCollectionsAndAliasesModelSchema._$name$NullableRoleTransitions,
    _$EnumCollectionsAndAliasesModelSchema._$name$Slug,
    _$EnumCollectionsAndAliasesModelSchema._$alias$SlugFooBar,
    _$EnumCollectionsAndAliasesModelSchema._$alias$SlugFooBar$2,
  ]);

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);
}

// =============================================================================
// 2. Companion Codable for EnumCollectionsAndAliasesModel
// =============================================================================
final class EnumCollectionsAndAliasesModelCodable
    implements KeyedCodable<EnumCollectionsAndAliasesModel> {
  const EnumCollectionsAndAliasesModelCodable();

  @override
  EnumCollectionsAndAliasesModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$EnumCollectionsAndAliasesModelSchema._$keyOptions,
    );

    List<UserRole> _$v$Roles = const [];
    List<UserRole?> _$v$NullableRoles = const [];
    Set<UserRole> _$v$RoleSet = const {};
    Map<String, UserRole> _$v$RolesByKey = const {};
    Map<int, UserRole> _$v$RolesById = const {};
    Map<UserRole, int> _$v$CountsByRole = const {};
    Map<UserRole, UserRole> _$v$RoleTransitions = const {};
    Map<UserRole, UserRole?> _$v$NullableRoleTransitions = const {};
    String _$v$Slug = '';
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$EnumCollectionsAndAliasesModelSchema._$keyOptions,
      )) {
        case _$EnumCollectionsAndAliasesModelSchema._$key$Roles:
          _$v$Roles = _$keyed.decodeList(
            Decodable.fromFunction((_$d) {
              final _$raw = _$d.singleValue().readString();
              final _$idx = _$EnumCollectionsAndAliasesModelSchema
                  ._$enum$UserRole
                  .indexOf(_$raw);
              if (_$idx < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$raw}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$raw,
                );
              }
              return UserRole.values[_$idx];
            }),
          );
        case _$EnumCollectionsAndAliasesModelSchema._$key$NullableRoles:
          _$v$NullableRoles = _$keyed.decodeList(
            Decodable.fromFunction((_$d) {
              final _$raw = _$d.singleValue().readNullableString();
              if (_$raw == null) return null;
              final _$idx = _$EnumCollectionsAndAliasesModelSchema
                  ._$enum$UserRole
                  .indexOf(_$raw);
              if (_$idx < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$raw}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$raw,
                );
              }
              return UserRole.values[_$idx];
            }),
          );
        case _$EnumCollectionsAndAliasesModelSchema._$key$RoleSet:
          _$v$RoleSet = _$keyed
              .decodeList(
                Decodable.fromFunction((_$d) {
                  final _$raw = _$d.singleValue().readString();
                  final _$idx = _$EnumCollectionsAndAliasesModelSchema
                      ._$enum$UserRole
                      .indexOf(_$raw);
                  if (_$idx < 0) {
                    throw CodableException(
                      'Unknown UserRole value: "${_$raw}"',
                      kind: CodableErrorKind.invalidValue,
                      actualValue: _$raw,
                    );
                  }
                  return UserRole.values[_$idx];
                }),
              )
              .toSet();
        case _$EnumCollectionsAndAliasesModelSchema._$key$RolesByKey:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, UserRole>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              final _$rawEnum1 = _$k.readString();
              final _$enumIdx1 = _$EnumCollectionsAndAliasesModelSchema
                  ._$enum$UserRole
                  .indexOf(_$rawEnum1);
              if (_$enumIdx1 < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$rawEnum1}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$rawEnum1,
                );
              }
              _$m[_$key] = UserRole.values[_$enumIdx1];
            }
            _$v$RolesByKey = _$m;
          }
        case _$EnumCollectionsAndAliasesModelSchema._$key$RolesById:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, UserRole>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              final _$rawEnum1Val = _$mDecoder
                  .valueDecoder()
                  .singleValue()
                  .readString();
              final _$enumIdx1Val = _$EnumCollectionsAndAliasesModelSchema
                  ._$enum$UserRole
                  .indexOf(_$rawEnum1Val);
              if (_$enumIdx1Val < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$rawEnum1Val}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$rawEnum1Val,
                );
              }
              _$m[_$key] = UserRole.values[_$enumIdx1Val];
            }
            _$v$RolesById = _$m;
          }
        case _$EnumCollectionsAndAliasesModelSchema._$key$CountsByRole:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <UserRole, int>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$rawEnum1Key = _$mDecoder
                  .keyDecoder()
                  .singleValue()
                  .readString();
              final _$enumIdx1Key = _$EnumCollectionsAndAliasesModelSchema
                  ._$enum$UserRole
                  .indexOf(_$rawEnum1Key);
              if (_$enumIdx1Key < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$rawEnum1Key}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$rawEnum1Key,
                );
              }
              final _$key = UserRole.values[_$enumIdx1Key];
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readInt();
            }
            _$v$CountsByRole = _$m;
          }
        case _$EnumCollectionsAndAliasesModelSchema._$key$RoleTransitions:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <UserRole, UserRole>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$rawEnum1Key = _$mDecoder
                  .keyDecoder()
                  .singleValue()
                  .readString();
              final _$enumIdx1Key = _$EnumCollectionsAndAliasesModelSchema
                  ._$enum$UserRole
                  .indexOf(_$rawEnum1Key);
              if (_$enumIdx1Key < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$rawEnum1Key}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$rawEnum1Key,
                );
              }
              final _$key = UserRole.values[_$enumIdx1Key];
              final _$rawEnum1Val = _$mDecoder
                  .valueDecoder()
                  .singleValue()
                  .readString();
              final _$enumIdx1Val = _$EnumCollectionsAndAliasesModelSchema
                  ._$enum$UserRole
                  .indexOf(_$rawEnum1Val);
              if (_$enumIdx1Val < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$rawEnum1Val}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$rawEnum1Val,
                );
              }
              _$m[_$key] = UserRole.values[_$enumIdx1Val];
            }
            _$v$RoleTransitions = _$m;
          }
        case _$EnumCollectionsAndAliasesModelSchema
            ._$key$NullableRoleTransitions:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <UserRole, UserRole?>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$rawEnum1Key = _$mDecoder
                  .keyDecoder()
                  .singleValue()
                  .readString();
              final _$enumIdx1Key = _$EnumCollectionsAndAliasesModelSchema
                  ._$enum$UserRole
                  .indexOf(_$rawEnum1Key);
              if (_$enumIdx1Key < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$rawEnum1Key}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$rawEnum1Key,
                );
              }
              final _$key = UserRole.values[_$enumIdx1Key];
              final _$rawEnum1Val = _$mDecoder
                  .valueDecoder()
                  .singleValue()
                  .readNullableString();
              if (_$rawEnum1Val == null) {
                _$m[_$key] = null;
              } else {
                final _$enumIdx1Val = _$EnumCollectionsAndAliasesModelSchema
                    ._$enum$UserRole
                    .indexOf(_$rawEnum1Val);
                if (_$enumIdx1Val < 0) {
                  throw CodableException(
                    'Unknown UserRole value: "${_$rawEnum1Val}"',
                    kind: CodableErrorKind.invalidValue,
                    actualValue: _$rawEnum1Val,
                  );
                }
                _$m[_$key] = UserRole.values[_$enumIdx1Val];
              }
            }
            _$v$NullableRoleTransitions = _$m;
          }
        case _$EnumCollectionsAndAliasesModelSchema._$key$Slug:
        case _$EnumCollectionsAndAliasesModelSchema._$aliasKey$SlugFooBar:
        case _$EnumCollectionsAndAliasesModelSchema._$aliasKey$SlugFooBar$2:
          _$v$Slug = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    return EnumCollectionsAndAliasesModel(
      roles: _$v$Roles,
      nullableRoles: _$v$NullableRoles,
      roleSet: _$v$RoleSet,
      rolesByKey: _$v$RolesByKey,
      rolesById: _$v$RolesById,
      countsByRole: _$v$CountsByRole,
      roleTransitions: _$v$RoleTransitions,
      nullableRoleTransitions: _$v$NullableRoleTransitions,
      slug: _$v$Slug,
    );
  }

  @override
  int encodedFieldCount(EnumCollectionsAndAliasesModel _$instance) => 9;

  @override
  void encodeFields(
    EnumCollectionsAndAliasesModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeList(
      _$EnumCollectionsAndAliasesModelSchema._$name$Roles,
      _$instance.roles,
      Encodable.fromFunction((UserRole _$item, _$e) {
        _$e.singleValue().encodeString(_$item.name);
      }),
    );
    _$keyed.encodeList(
      _$EnumCollectionsAndAliasesModelSchema._$name$NullableRoles,
      _$instance.nullableRoles,
      Encodable.fromFunction((UserRole? _$item, _$e) {
        _$e.singleValue().encodeNullableString(_$item?.name);
      }),
    );
    _$keyed.encodeList(
      _$EnumCollectionsAndAliasesModelSchema._$name$RoleSet,
      _$instance.roleSet,
      Encodable.fromFunction((UserRole _$item, _$e) {
        _$e.singleValue().encodeString(_$item.name);
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(
            _$EnumCollectionsAndAliasesModelSchema._$name$RolesByKey,
          )
          .keyed(length: _$instance.rolesByKey.length);
      for (final _$entry in _$instance.rolesByKey.entries) {
        _$k.encodeString(_$entry.key, _$entry.value.name);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(
            _$EnumCollectionsAndAliasesModelSchema._$name$RolesById,
          )
          .map(length: _$instance.rolesById.length);
      for (final _$entry in _$instance.rolesById.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value.name);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(
            _$EnumCollectionsAndAliasesModelSchema._$name$CountsByRole,
          )
          .map(length: _$instance.countsByRole.length);
      for (final _$entry in _$instance.countsByRole.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeInt(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(
            _$EnumCollectionsAndAliasesModelSchema._$name$RoleTransitions,
          )
          .map(length: _$instance.roleTransitions.length);
      for (final _$entry in _$instance.roleTransitions.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value.name);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(
            _$EnumCollectionsAndAliasesModelSchema
                ._$name$NullableRoleTransitions,
          )
          .map(length: _$instance.nullableRoleTransitions.length);
      for (final _$entry in _$instance.nullableRoleTransitions.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeNullableString(
          _$entry.value?.name,
        );
      }
    }
    _$keyed.encodeString(
      _$EnumCollectionsAndAliasesModelSchema._$name$Slug,
      _$instance.slug,
    );
  }

  @override
  void encode(EnumCollectionsAndAliasesModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 9));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Envelope
// =============================================================================
extension type const _$EnvelopeSchema(int _value) {
  // String Name Constants
  static const String _$name$Status = 'status';
  static const String _$name$Data = 'data';
  static const String _$name$History = 'history';
  static const String _$name$Lookup = 'lookup';
  static const String _$name$Fallback = 'fallback';

  // Key Indices for selectKeyIndex()
  static const int _$key$Status = 0;
  static const int _$key$Data = 1;
  static const int _$key$History = 2;
  static const int _$key$Lookup = 3;
  static const int _$key$Fallback = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$EnvelopeSchema._$name$Status,
    _$EnvelopeSchema._$name$Data,
    _$EnvelopeSchema._$name$History,
    _$EnvelopeSchema._$name$Lookup,
    _$EnvelopeSchema._$name$Fallback,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Status = 1 << 0;
  static const int _$bit$Data = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Status | _$bit$Data;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Status) == 0) {
      _$missing.add(_$name$Status);
    }
    if ((_$seen0 & _$bit$Data) == 0) {
      _$missing.add(_$name$Data);
    }
    throw CodableException(
      'Missing required fields for Envelope: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for Envelope
// =============================================================================
final class EnvelopeCodable<T> implements KeyedCodable<Envelope<T>> {
  final Codable<T> _$t;

  const EnvelopeCodable(this._$t);

  @override
  Envelope<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$EnvelopeSchema._$keyOptions);

    int? _$v$Status;
    T? _$v$Data;
    List<T> _$v$History = const [];
    Map<String, T?> _$v$Lookup = const {};
    T? _$v$Fallback;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EnvelopeSchema._$keyOptions)) {
        case _$EnvelopeSchema._$key$Status:
          if ((_$seen0 & _$EnvelopeSchema._$bit$Status) != 0) {
            throw const CodableException(
              'Duplicate field "status"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Status = _$keyed.readInt();
          _$seen0 |= _$EnvelopeSchema._$bit$Status;
        case _$EnvelopeSchema._$key$Data:
          if ((_$seen0 & _$EnvelopeSchema._$bit$Data) != 0) {
            throw const CodableException(
              'Duplicate field "data"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Data = null as T;
          } else {
            _$v$Data = _$keyed.decodeValue(this._$t);
          }
          _$seen0 |= _$EnvelopeSchema._$bit$Data;
        case _$EnvelopeSchema._$key$History:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <T>[];
            while (_$u.moveNext()) {
              if (null is T && _$u.isNextNull()) {
                _$u.readNull();
                _$l.add(null as T);
              } else {
                _$l.add(this._$t.decode(_$u.nestedDecoder()));
              }
            }
            _$v$History = _$l;
          }
        case _$EnvelopeSchema._$key$Lookup:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, T?>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              if (_$k.isNextNull()) {
                _$k.readNull();
                _$m[_$key] = null;
              } else {
                _$m[_$key] = this._$t.decode(_$k.nestedDecoder());
              }
            }
            _$v$Lookup = _$m;
          }
        case _$EnvelopeSchema._$key$Fallback:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Fallback = null;
          } else {
            _$v$Fallback = _$keyed.decodeValue(this._$t);
          }
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen0 |= _$EnvelopeSchema._$bit$Data;
    }
    // Inlined fast-path check
    _$EnvelopeSchema._$validate(_$seen0);

    return Envelope<T>(
      status: _$v$Status!,
      data: _$v$Data as T,
      history: _$v$History,
      lookup: _$v$Lookup,
      fallback: _$v$Fallback,
    );
  }

  @override
  int encodedFieldCount(Envelope<T> _$instance) {
    var _$count = 3;
    if (_$instance.data != null) _$count++;
    if (_$instance.fallback != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(Envelope<T> _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$EnvelopeSchema._$name$Status, _$instance.status);
    final _$v$Data = _$instance.data;
    if (_$v$Data != null) {
      _$keyed.encodeValue(_$EnvelopeSchema._$name$Data, _$v$Data, this._$t);
    }
    _$keyed.encodeList(
      _$EnvelopeSchema._$name$History,
      _$instance.history,
      Encodable.fromFunction((T _$item, _$e) {
        if (_$item case final _$val0?) {
          this._$t.encode(_$val0, _$e);
        } else {
          _$e.singleValue().encodeNull();
        }
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$EnvelopeSchema._$name$Lookup)
          .keyed(length: _$instance.lookup.length);
      for (final _$entry in _$instance.lookup.entries) {
        if (_$entry.value case final _$val1?) {
          this._$t.encode(_$val1, _$k.nestedEncoder(_$entry.key));
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    final _$v$Fallback = _$instance.fallback;
    if (_$v$Fallback != null) {
      _$keyed.encodeValue(
        _$EnvelopeSchema._$name$Fallback,
        _$v$Fallback,
        this._$t,
      );
    }
  }

  @override
  void encode(Envelope<T> _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Pair
// =============================================================================
extension type const _$PairSchema(int _value) {
  // String Name Constants
  static const String _$name$First = 'first';
  static const String _$name$Second = 'second';

  // Key Indices for selectKeyIndex()
  static const int _$key$First = 0;
  static const int _$key$Second = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$PairSchema._$name$First,
    _$PairSchema._$name$Second,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$First = 1 << 0;
  static const int _$bit$Second = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$First | _$bit$Second;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$First) == 0) {
      _$missing.add(_$name$First);
    }
    if ((_$seen0 & _$bit$Second) == 0) {
      _$missing.add(_$name$Second);
    }
    throw CodableException(
      'Missing required fields for Pair: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for Pair
// =============================================================================
final class PairCodable<A, B extends num> implements KeyedCodable<Pair<A, B>> {
  final Codable<A> _$a;
  final Codable<B> _$b;

  const PairCodable(this._$a, this._$b);

  @override
  Pair<A, B> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$PairSchema._$keyOptions);

    A? _$v$First;
    B? _$v$Second;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PairSchema._$keyOptions)) {
        case _$PairSchema._$key$First:
          if ((_$seen0 & _$PairSchema._$bit$First) != 0) {
            throw const CodableException(
              'Duplicate field "first"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          if (_$keyed.isNextNull() && null is A) {
            _$keyed.readNull();
            _$v$First = null as A;
          } else {
            _$v$First = _$keyed.decodeValue(this._$a);
          }
          _$seen0 |= _$PairSchema._$bit$First;
        case _$PairSchema._$key$Second:
          if ((_$seen0 & _$PairSchema._$bit$Second) != 0) {
            throw const CodableException(
              'Duplicate field "second"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Second = _$keyed.decodeValue(this._$b);
          _$seen0 |= _$PairSchema._$bit$Second;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is A) {
      _$seen0 |= _$PairSchema._$bit$First;
    }
    // Inlined fast-path check
    _$PairSchema._$validate(_$seen0);

    return Pair<A, B>(_$v$First as A, _$v$Second!);
  }

  @override
  int encodedFieldCount(Pair<A, B> _$instance) {
    var _$count = 1;
    if (_$instance.first != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(Pair<A, B> _$instance, KeyedEncoder _$keyed) {
    final _$v$First = _$instance.first;
    if (_$v$First != null) {
      _$keyed.encodeValue(_$PairSchema._$name$First, _$v$First, this._$a);
    }
    _$keyed.encodeValue(
      _$PairSchema._$name$Second,
      _$instance.second,
      this._$b,
    );
  }

  @override
  void encode(Pair<A, B> _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for KeyedBucket
// =============================================================================
extension type const _$KeyedBucketSchema(int _value) {
  // String Name Constants
  static const String _$name$Entries = 'entries';
  static const String _$name$ActiveKeys = 'activeKeys';

  // Key Indices for selectKeyIndex()
  static const int _$key$Entries = 0;
  static const int _$key$ActiveKeys = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$KeyedBucketSchema._$name$Entries,
    _$KeyedBucketSchema._$name$ActiveKeys,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Entries = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Entries;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Entries) == 0) {
      _$missing.add(_$name$Entries);
    }
    throw CodableException(
      'Missing required fields for KeyedBucket: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for KeyedBucket
// =============================================================================
final class KeyedBucketCodable<K extends Object, V>
    implements KeyedCodable<KeyedBucket<K, V>> {
  final Codable<K> _$k;
  final Codable<V> _$v;

  const KeyedBucketCodable(this._$k, this._$v);

  @override
  KeyedBucket<K, V> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$KeyedBucketSchema._$keyOptions);

    Map<K, V>? _$v$Entries;
    Set<K> _$v$ActiveKeys = const {};
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$KeyedBucketSchema._$keyOptions)) {
        case _$KeyedBucketSchema._$key$Entries:
          if ((_$seen0 & _$KeyedBucketSchema._$bit$Entries) != 0) {
            throw const CodableException(
              'Duplicate field "entries"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <K, V>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = this._$k.decode(_$mDecoder.keyDecoder());
              final _$dec1Val = _$mDecoder.valueDecoder();
              if (null is V && _$dec1Val.peekKind() == ValueKind.nullValue) {
                _$dec1Val.singleValue().readNull();
                _$m[_$key] = null as V;
              } else {
                _$m[_$key] = this._$v.decode(_$dec1Val);
              }
            }
            _$v$Entries = _$m;
          }
          _$seen0 |= _$KeyedBucketSchema._$bit$Entries;
        case _$KeyedBucketSchema._$key$ActiveKeys:
          _$v$ActiveKeys = this._$k.decodeList(_$keyed.nestedDecoder()).toSet();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$KeyedBucketSchema._$validate(_$seen0);

    return KeyedBucket<K, V>(entries: _$v$Entries!, activeKeys: _$v$ActiveKeys);
  }

  @override
  int encodedFieldCount(KeyedBucket<K, V> _$instance) => 2;

  @override
  void encodeFields(KeyedBucket<K, V> _$instance, KeyedEncoder _$keyed) {
    {
      final _$m = _$keyed
          .nestedEncoder(_$KeyedBucketSchema._$name$Entries)
          .map(length: _$instance.entries.length);
      for (final _$entry in _$instance.entries.entries) {
        this._$k.encode(_$entry.key, _$m.keyEncoder());
        if (_$entry.value case final _$val1?) {
          this._$v.encode(_$val1, _$m.valueEncoder());
        } else {
          _$m.valueEncoder().singleValue().encodeNull();
        }
      }
    }
    _$keyed.encodeList(
      _$KeyedBucketSchema._$name$ActiveKeys,
      _$instance.activeKeys,
      this._$k,
    );
  }

  @override
  void encode(KeyedBucket<K, V> _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TreeNode
// =============================================================================
extension type const _$TreeNodeSchema(int _value) {
  // String Name Constants
  static const String _$name$Value = 'value';
  static const String _$name$Children = 'children';

  // Key Indices for selectKeyIndex()
  static const int _$key$Value = 0;
  static const int _$key$Children = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$TreeNodeSchema._$name$Value,
    _$TreeNodeSchema._$name$Children,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Value = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Value;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Value) == 0) {
      _$missing.add(_$name$Value);
    }
    throw CodableException(
      'Missing required fields for TreeNode: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for TreeNode
// =============================================================================
final class TreeNodeCodable<T> implements KeyedCodable<TreeNode<T>> {
  final Codable<T> _$t;

  const TreeNodeCodable(this._$t);

  @override
  TreeNode<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$TreeNodeSchema._$keyOptions);

    T? _$v$Value;
    List<TreeNode<T>> _$v$Children = const [];
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TreeNodeSchema._$keyOptions)) {
        case _$TreeNodeSchema._$key$Value:
          if ((_$seen0 & _$TreeNodeSchema._$bit$Value) != 0) {
            throw const CodableException(
              'Duplicate field "value"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Value = null as T;
          } else {
            _$v$Value = _$keyed.decodeValue(this._$t);
          }
          _$seen0 |= _$TreeNodeSchema._$bit$Value;
        case _$TreeNodeSchema._$key$Children:
          _$v$Children = TreeNodeCodable<T>(this._$t)
              .decodeList(_$keyed.nestedDecoder());
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen0 |= _$TreeNodeSchema._$bit$Value;
    }
    // Inlined fast-path check
    _$TreeNodeSchema._$validate(_$seen0);

    return TreeNode<T>(_$v$Value as T, children: _$v$Children);
  }

  @override
  int encodedFieldCount(TreeNode<T> _$instance) {
    var _$count = 1;
    if (_$instance.value != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(TreeNode<T> _$instance, KeyedEncoder _$keyed) {
    final _$v$Value = _$instance.value;
    if (_$v$Value != null) {
      _$keyed.encodeValue(_$TreeNodeSchema._$name$Value, _$v$Value, this._$t);
    }
    _$keyed.encodeList(
      _$TreeNodeSchema._$name$Children,
      _$instance.children,
      TreeNodeCodable<T>(this._$t),
    );
  }

  @override
  void encode(TreeNode<T> _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for DecodeOnlyBox
// =============================================================================
extension type const _$DecodeOnlyBoxSchema(int _value) {
  // String Name Constants
  static const String _$name$Item = 'item';
  static const String _$name$Wrapped = 'wrapped';

  // Key Indices for selectKeyIndex()
  static const int _$key$Item = 0;
  static const int _$key$Wrapped = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$DecodeOnlyBoxSchema._$name$Item,
    _$DecodeOnlyBoxSchema._$name$Wrapped,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Item = 1 << 0;
  static const int _$bit$Wrapped = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Item | _$bit$Wrapped;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Item) == 0) {
      _$missing.add(_$name$Item);
    }
    if ((_$seen0 & _$bit$Wrapped) == 0) {
      _$missing.add(_$name$Wrapped);
    }
    throw CodableException(
      'Missing required fields for DecodeOnlyBox: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for DecodeOnlyBox
// =============================================================================
final class DecodeOnlyBoxCodable<T> implements Decodable<DecodeOnlyBox<T>> {
  final Decodable<T> _$t;

  const DecodeOnlyBoxCodable(this._$t);

  @override
  DecodeOnlyBox<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$DecodeOnlyBoxSchema._$keyOptions,
    );

    T? _$v$Item;
    Envelope<T>? _$v$Wrapped;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DecodeOnlyBoxSchema._$keyOptions)) {
        case _$DecodeOnlyBoxSchema._$key$Item:
          if ((_$seen0 & _$DecodeOnlyBoxSchema._$bit$Item) != 0) {
            throw const CodableException(
              'Duplicate field "item"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Item = null as T;
          } else {
            _$v$Item = _$keyed.decodeValue(this._$t);
          }
          _$seen0 |= _$DecodeOnlyBoxSchema._$bit$Item;
        case _$DecodeOnlyBoxSchema._$key$Wrapped:
          if ((_$seen0 & _$DecodeOnlyBoxSchema._$bit$Wrapped) != 0) {
            throw const CodableException(
              'Duplicate field "wrapped"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Wrapped = EnvelopeCodable<T>(
            Codable<T>.fromFunctions(
              decode: this._$t.decode,
              encode: (_, _) => throw UnsupportedError('Decode-only codec'),
            ),
          ).decode(_$keyed.nestedDecoder());
          _$seen0 |= _$DecodeOnlyBoxSchema._$bit$Wrapped;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen0 |= _$DecodeOnlyBoxSchema._$bit$Item;
    }
    // Inlined fast-path check
    _$DecodeOnlyBoxSchema._$validate(_$seen0);

    return DecodeOnlyBox<T>(item: _$v$Item as T, wrapped: _$v$Wrapped!);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EncodeOnlyBox
// =============================================================================
extension type const _$EncodeOnlyBoxSchema(int _value) {
  // String Name Constants
  static const String _$name$Item = 'item';
  static const String _$name$Wrapped = 'wrapped';
}

// =============================================================================
// 2. Companion Codable for EncodeOnlyBox
// =============================================================================
final class EncodeOnlyBoxCodable<T>
    implements KeyedEncodable<EncodeOnlyBox<T>> {
  final Encodable<T> _$t;

  const EncodeOnlyBoxCodable(this._$t);

  @override
  int encodedFieldCount(EncodeOnlyBox<T> _$instance) {
    var _$count = 1;
    if (_$instance.item != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(EncodeOnlyBox<T> _$instance, KeyedEncoder _$keyed) {
    final _$v$Item = _$instance.item;
    if (_$v$Item != null) {
      _$keyed.encodeValue(
        _$EncodeOnlyBoxSchema._$name$Item,
        _$v$Item,
        this._$t,
      );
    }
    _$keyed.encodeValue(
      _$EncodeOnlyBoxSchema._$name$Wrapped,
      _$instance.wrapped,
      EnvelopeCodable<T>(
        Codable<T>.fromFunctions(
          decode: (_) => throw UnsupportedError('Encode-only codec'),
          encode: this._$t.encode,
        ),
      ),
    );
  }

  @override
  void encode(EncodeOnlyBox<T> _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for GenericDashboard
// =============================================================================
extension type const _$GenericDashboardSchema(int _value) {
  // String Name Constants
  static const String _$name$MainLocation = 'mainLocation';
  static const String _$name$FallbackLocation = 'fallbackLocation';
  static const String _$name$Route = 'route';
  static const String _$name$TotalCount = 'totalCount';
  static const String _$name$RoleMetric = 'roleMetric';
  static const String _$name$Notifications = 'notifications';

  // Key Indices for selectKeyIndex()
  static const int _$key$MainLocation = 0;
  static const int _$key$FallbackLocation = 1;
  static const int _$key$Route = 2;
  static const int _$key$TotalCount = 3;
  static const int _$key$RoleMetric = 4;
  static const int _$key$Notifications = 5;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$GenericDashboardSchema._$name$MainLocation,
    _$GenericDashboardSchema._$name$FallbackLocation,
    _$GenericDashboardSchema._$name$Route,
    _$GenericDashboardSchema._$name$TotalCount,
    _$GenericDashboardSchema._$name$RoleMetric,
    _$GenericDashboardSchema._$name$Notifications,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$MainLocation = 1 << 0;
  static const int _$bit$FallbackLocation = 1 << 1;
  static const int _$bit$Route = 1 << 2;
  static const int _$bit$TotalCount = 1 << 3;
  static const int _$bit$RoleMetric = 1 << 4;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$MainLocation |
      _$bit$FallbackLocation |
      _$bit$Route |
      _$bit$TotalCount |
      _$bit$RoleMetric;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$MainLocation) == 0) {
      _$missing.add(_$name$MainLocation);
    }
    if ((_$seen0 & _$bit$FallbackLocation) == 0) {
      _$missing.add(_$name$FallbackLocation);
    }
    if ((_$seen0 & _$bit$Route) == 0) {
      _$missing.add(_$name$Route);
    }
    if ((_$seen0 & _$bit$TotalCount) == 0) {
      _$missing.add(_$name$TotalCount);
    }
    if ((_$seen0 & _$bit$RoleMetric) == 0) {
      _$missing.add(_$name$RoleMetric);
    }
    throw CodableException(
      'Missing required fields for GenericDashboard: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);

  // Cached Closed Codecs
  static final EnvelopeCodable<Address?> _$codec$0 = EnvelopeCodable<Address?>(
    const AddressCodable().nullable,
  );
  static final EnvelopeCodable<List<Point>> _$codec$1 =
      EnvelopeCodable<List<Point>>(const PointCodable().list);
  static final EnvelopeCodable<int> _$codec$2 = EnvelopeCodable<int>(
    Codable<int>.fromFunctions(
      decode: (_$d) {
        final _$res = _$d.singleValue().readInt();
        return _$res;
      },
      encode: (int _$v, _$e) {
        _$e.singleValue().encodeInt(_$v);
      },
    ),
  );
  static final PairCodable<UserRole, double> _$codec$3 =
      PairCodable<UserRole, double>(
        Codable<UserRole>.fromFunctions(
          decode: (_$d) {
            final _$rawEnum0 = _$d.singleValue().readString();
            final _$enumIdx0 = _$GenericDashboardSchema._$enum$UserRole.indexOf(
              _$rawEnum0,
            );
            if (_$enumIdx0 < 0) {
              throw CodableException(
                'Unknown UserRole value: "${_$rawEnum0}"',
                kind: CodableErrorKind.invalidValue,
                actualValue: _$rawEnum0,
              );
            }
            final _$res = UserRole.values[_$enumIdx0];
            return _$res;
          },
          encode: (UserRole _$v, _$e) {
            _$e.singleValue().encodeString(_$v.name);
          },
        ),
        Codable<double>.fromFunctions(
          decode: (_$d) {
            final _$res = _$d.singleValue().readDouble();
            return _$res;
          },
          encode: (double _$v, _$e) {
            _$e.singleValue().encodeDouble(_$v);
          },
        ),
      );
  static final EnvelopeCodable<String> _$codec$4 = EnvelopeCodable<String>(
    Codable<String>.fromFunctions(
      decode: (_$d) {
        final _$res = _$d.singleValue().readString();
        return _$res;
      },
      encode: (String _$v, _$e) {
        _$e.singleValue().encodeString(_$v);
      },
    ),
  );
}

// =============================================================================
// 2. Companion Codable for GenericDashboard
// =============================================================================
final class GenericDashboardCodable implements KeyedCodable<GenericDashboard> {
  const GenericDashboardCodable();

  @override
  GenericDashboard decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$GenericDashboardSchema._$keyOptions,
    );

    Envelope<Address>? _$v$MainLocation;
    Envelope<Address?>? _$v$FallbackLocation;
    Envelope<List<Point>>? _$v$Route;
    Envelope<int>? _$v$TotalCount;
    Pair<UserRole, double>? _$v$RoleMetric;
    List<Envelope<String>> _$v$Notifications = const [];
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$GenericDashboardSchema._$keyOptions)) {
        case _$GenericDashboardSchema._$key$MainLocation:
          if ((_$seen0 & _$GenericDashboardSchema._$bit$MainLocation) != 0) {
            throw const CodableException(
              'Duplicate field "mainLocation"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$MainLocation = const EnvelopeCodable<Address>(AddressCodable())
              .decode(_$keyed.nestedDecoder());
          _$seen0 |= _$GenericDashboardSchema._$bit$MainLocation;
        case _$GenericDashboardSchema._$key$FallbackLocation:
          if ((_$seen0 & _$GenericDashboardSchema._$bit$FallbackLocation) !=
              0) {
            throw const CodableException(
              'Duplicate field "fallbackLocation"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$FallbackLocation = _$GenericDashboardSchema._$codec$0.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$GenericDashboardSchema._$bit$FallbackLocation;
        case _$GenericDashboardSchema._$key$Route:
          if ((_$seen0 & _$GenericDashboardSchema._$bit$Route) != 0) {
            throw const CodableException(
              'Duplicate field "route"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Route = _$GenericDashboardSchema._$codec$1.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$GenericDashboardSchema._$bit$Route;
        case _$GenericDashboardSchema._$key$TotalCount:
          if ((_$seen0 & _$GenericDashboardSchema._$bit$TotalCount) != 0) {
            throw const CodableException(
              'Duplicate field "totalCount"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$TotalCount = _$GenericDashboardSchema._$codec$2.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$GenericDashboardSchema._$bit$TotalCount;
        case _$GenericDashboardSchema._$key$RoleMetric:
          if ((_$seen0 & _$GenericDashboardSchema._$bit$RoleMetric) != 0) {
            throw const CodableException(
              'Duplicate field "roleMetric"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$RoleMetric = _$GenericDashboardSchema._$codec$3.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$GenericDashboardSchema._$bit$RoleMetric;
        case _$GenericDashboardSchema._$key$Notifications:
          _$v$Notifications = _$GenericDashboardSchema._$codec$4.decodeList(
            _$keyed.nestedDecoder(),
          );
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$GenericDashboardSchema._$validate(_$seen0);

    return GenericDashboard(
      mainLocation: _$v$MainLocation!,
      fallbackLocation: _$v$FallbackLocation!,
      route: _$v$Route!,
      totalCount: _$v$TotalCount!,
      roleMetric: _$v$RoleMetric!,
      notifications: _$v$Notifications,
    );
  }

  @override
  int encodedFieldCount(GenericDashboard _$instance) => 6;

  @override
  void encodeFields(GenericDashboard _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$GenericDashboardSchema._$name$MainLocation,
      _$instance.mainLocation,
      const EnvelopeCodable<Address>(AddressCodable()),
    );
    _$keyed.encodeValue(
      _$GenericDashboardSchema._$name$FallbackLocation,
      _$instance.fallbackLocation,
      _$GenericDashboardSchema._$codec$0,
    );
    _$keyed.encodeValue(
      _$GenericDashboardSchema._$name$Route,
      _$instance.route,
      _$GenericDashboardSchema._$codec$1,
    );
    _$keyed.encodeValue(
      _$GenericDashboardSchema._$name$TotalCount,
      _$instance.totalCount,
      _$GenericDashboardSchema._$codec$2,
    );
    _$keyed.encodeValue(
      _$GenericDashboardSchema._$name$RoleMetric,
      _$instance.roleMetric,
      _$GenericDashboardSchema._$codec$3,
    );
    _$keyed.encodeList(
      _$GenericDashboardSchema._$name$Notifications,
      _$instance.notifications,
      _$GenericDashboardSchema._$codec$4,
    );
  }

  @override
  void encode(GenericDashboard _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 6));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for OuterGenericWrapper
// =============================================================================
extension type const _$OuterGenericWrapperSchema(int _value) {
  // String Name Constants
  static const String _$name$Primary = 'primary';
  static const String _$name$Forest = 'forest';
  static const String _$name$TaggedCount = 'taggedCount';

  // Key Indices for selectKeyIndex()
  static const int _$key$Primary = 0;
  static const int _$key$Forest = 1;
  static const int _$key$TaggedCount = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$OuterGenericWrapperSchema._$name$Primary,
    _$OuterGenericWrapperSchema._$name$Forest,
    _$OuterGenericWrapperSchema._$name$TaggedCount,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Primary = 1 << 0;
  static const int _$bit$TaggedCount = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Primary | _$bit$TaggedCount;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Primary) == 0) {
      _$missing.add(_$name$Primary);
    }
    if ((_$seen0 & _$bit$TaggedCount) == 0) {
      _$missing.add(_$name$TaggedCount);
    }
    throw CodableException(
      'Missing required fields for OuterGenericWrapper: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for OuterGenericWrapper
// =============================================================================
final class OuterGenericWrapperCodable<U>
    implements KeyedCodable<OuterGenericWrapper<U>> {
  final Codable<U> _$u;

  const OuterGenericWrapperCodable(this._$u);

  @override
  OuterGenericWrapper<U> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$OuterGenericWrapperSchema._$keyOptions,
    );

    Envelope<U>? _$v$Primary;
    List<TreeNode<U>> _$v$Forest = const [];
    Pair<U, int>? _$v$TaggedCount;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$OuterGenericWrapperSchema._$keyOptions,
      )) {
        case _$OuterGenericWrapperSchema._$key$Primary:
          if ((_$seen0 & _$OuterGenericWrapperSchema._$bit$Primary) != 0) {
            throw const CodableException(
              'Duplicate field "primary"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Primary = EnvelopeCodable<U>(this._$u)
              .decode(_$keyed.nestedDecoder());
          _$seen0 |= _$OuterGenericWrapperSchema._$bit$Primary;
        case _$OuterGenericWrapperSchema._$key$Forest:
          _$v$Forest = TreeNodeCodable<U>(this._$u)
              .decodeList(_$keyed.nestedDecoder());
        case _$OuterGenericWrapperSchema._$key$TaggedCount:
          if ((_$seen0 & _$OuterGenericWrapperSchema._$bit$TaggedCount) != 0) {
            throw const CodableException(
              'Duplicate field "taggedCount"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$TaggedCount = PairCodable<U, int>(
            this._$u,
            Codable<int>.fromFunctions(
              decode: (_$d) {
                final _$res = _$d.singleValue().readInt();
                return _$res;
              },
              encode: (int _$v, _$e) {
                _$e.singleValue().encodeInt(_$v);
              },
            ),
          ).decode(_$keyed.nestedDecoder());
          _$seen0 |= _$OuterGenericWrapperSchema._$bit$TaggedCount;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$OuterGenericWrapperSchema._$validate(_$seen0);

    return OuterGenericWrapper<U>(
      primary: _$v$Primary!,
      forest: _$v$Forest,
      taggedCount: _$v$TaggedCount!,
    );
  }

  @override
  int encodedFieldCount(OuterGenericWrapper<U> _$instance) => 3;

  @override
  void encodeFields(OuterGenericWrapper<U> _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$OuterGenericWrapperSchema._$name$Primary,
      _$instance.primary,
      EnvelopeCodable<U>(this._$u),
    );
    _$keyed.encodeList(
      _$OuterGenericWrapperSchema._$name$Forest,
      _$instance.forest,
      TreeNodeCodable<U>(this._$u),
    );
    _$keyed.encodeValue(
      _$OuterGenericWrapperSchema._$name$TaggedCount,
      _$instance.taggedCount,
      PairCodable<U, int>(
        this._$u,
        Codable<int>.fromFunctions(
          decode: (_$d) {
            final _$res = _$d.singleValue().readInt();
            return _$res;
          },
          encode: (int _$v, _$e) {
            _$e.singleValue().encodeInt(_$v);
          },
        ),
      ),
    );
  }

  @override
  void encode(OuterGenericWrapper<U> _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Polymorphic Schema Descriptor for ShapeEvent
// =============================================================================
extension type const _$ShapeEventSchema(int _value) {
  static const String _$discriminatorKey = 'type';
  static const String _$subtype$CircleEvent = 'circleEvent';
  static const String _$subtype$RectEvent = 'rect_box';
}

// =============================================================================
// 2. Companion Codable for ShapeEvent
// =============================================================================
final class ShapeEventCodable implements KeyedCodable<ShapeEvent> {
  const ShapeEventCodable();

  @override
  ShapeEvent decode(Decoder _$decoder) {
    final _$mapped = _$decoder.mapped();
    if (!_$mapped.containsKey(_$ShapeEventSchema._$discriminatorKey) ||
        _$mapped.isNull(_$ShapeEventSchema._$discriminatorKey)) {
      throw CodableException.missingKey(_$ShapeEventSchema._$discriminatorKey);
    }
    final _$discriminator = _$mapped.readString(
      _$ShapeEventSchema._$discriminatorKey,
    );
    return switch (_$discriminator) {
      _$ShapeEventSchema._$subtype$CircleEvent =>
        const CircleEventCodable().decode(_$decoder),
      _$ShapeEventSchema._$subtype$RectEvent => const RectEventCodable().decode(
        _$decoder,
      ),
      _ => throw CodableException.unknownSubtype(
        discriminatorKey: _$ShapeEventSchema._$discriminatorKey,
        subtypeValue: _$discriminator,
      ),
    };
  }

  @override
  int encodedFieldCount(ShapeEvent _$instance) => switch (_$instance) {
    final CircleEvent _$sub =>
      1 + const CircleEventCodable().encodedFieldCount(_$sub),
    final RectEvent _$sub =>
      1 + const RectEventCodable().encodedFieldCount(_$sub),
  };

  @override
  void encodeFields(ShapeEvent _$instance, KeyedEncoder _$keyed) {
    switch (_$instance) {
      case final CircleEvent _$sub:
        _$keyed.encodeString(
          _$ShapeEventSchema._$discriminatorKey,
          _$ShapeEventSchema._$subtype$CircleEvent,
        );
        const CircleEventCodable().encodeFields(_$sub, _$keyed);
      case final RectEvent _$sub:
        _$keyed.encodeString(
          _$ShapeEventSchema._$discriminatorKey,
          _$ShapeEventSchema._$subtype$RectEvent,
        );
        const RectEventCodable().encodeFields(_$sub, _$keyed);
    }
  }

  @override
  void encode(ShapeEvent _$instance, Encoder _$encoder) {
    switch (_$instance) {
      case final CircleEvent _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const CircleEventCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$ShapeEventSchema._$discriminatorKey,
          _$ShapeEventSchema._$subtype$CircleEvent,
        );
        const CircleEventCodable().encodeFields(_$sub, _$keyed);
      case final RectEvent _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const RectEventCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$ShapeEventSchema._$discriminatorKey,
          _$ShapeEventSchema._$subtype$RectEvent,
        );
        const RectEventCodable().encodeFields(_$sub, _$keyed);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CircleEvent
// =============================================================================
extension type const _$CircleEventSchema(int _value) {
  // String Name Constants
  static const String _$name$Radius = 'radius';
  static const String _$name$Label = 'label';

  // Key Indices for selectKeyIndex()
  static const int _$key$Radius = 0;
  static const int _$key$Label = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CircleEventSchema._$name$Radius,
    _$CircleEventSchema._$name$Label,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Radius = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Radius;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Radius) == 0) {
      _$missing.add(_$name$Radius);
    }
    throw CodableException(
      'Missing required fields for CircleEvent: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for CircleEvent
// =============================================================================
final class CircleEventCodable implements KeyedCodable<CircleEvent> {
  const CircleEventCodable();

  @override
  CircleEvent decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CircleEventSchema._$keyOptions);

    double? _$v$Radius;
    String? _$v$Label;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CircleEventSchema._$keyOptions)) {
        case _$CircleEventSchema._$key$Radius:
          if ((_$seen0 & _$CircleEventSchema._$bit$Radius) != 0) {
            throw const CodableException(
              'Duplicate field "radius"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Radius = _$keyed.readDouble();
          _$seen0 |= _$CircleEventSchema._$bit$Radius;
        case _$CircleEventSchema._$key$Label:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Label = null;
          } else {
            _$v$Label = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CircleEventSchema._$validate(_$seen0);

    return CircleEvent(radius: _$v$Radius!, label: _$v$Label);
  }

  @override
  int encodedFieldCount(CircleEvent _$instance) {
    var _$count = 1;
    if (_$instance.label != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(CircleEvent _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeDouble(_$CircleEventSchema._$name$Radius, _$instance.radius);
    final _$v$Label = _$instance.label;
    if (_$v$Label != null) {
      _$keyed.encodeString(_$CircleEventSchema._$name$Label, _$v$Label);
    }
  }

  @override
  void encode(CircleEvent _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for RectEvent
// =============================================================================
extension type const _$RectEventSchema(int _value) {
  // String Name Constants
  static const String _$name$Width = 'width';
  static const String _$name$Height = 'height';

  // Key Indices for selectKeyIndex()
  static const int _$key$Width = 0;
  static const int _$key$Height = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$RectEventSchema._$name$Width,
    _$RectEventSchema._$name$Height,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Width = 1 << 0;
  static const int _$bit$Height = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Width | _$bit$Height;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Width) == 0) {
      _$missing.add(_$name$Width);
    }
    if ((_$seen0 & _$bit$Height) == 0) {
      _$missing.add(_$name$Height);
    }
    throw CodableException(
      'Missing required fields for RectEvent: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for RectEvent
// =============================================================================
final class RectEventCodable implements KeyedCodable<RectEvent> {
  const RectEventCodable();

  @override
  RectEvent decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$RectEventSchema._$keyOptions);

    int? _$v$Width;
    int? _$v$Height;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$RectEventSchema._$keyOptions)) {
        case _$RectEventSchema._$key$Width:
          if ((_$seen0 & _$RectEventSchema._$bit$Width) != 0) {
            throw const CodableException(
              'Duplicate field "width"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Width = _$keyed.readInt();
          _$seen0 |= _$RectEventSchema._$bit$Width;
        case _$RectEventSchema._$key$Height:
          if ((_$seen0 & _$RectEventSchema._$bit$Height) != 0) {
            throw const CodableException(
              'Duplicate field "height"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Height = _$keyed.readInt();
          _$seen0 |= _$RectEventSchema._$bit$Height;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$RectEventSchema._$validate(_$seen0);

    return RectEvent(width: _$v$Width!, height: _$v$Height!);
  }

  @override
  int encodedFieldCount(RectEvent _$instance) => 2;

  @override
  void encodeFields(RectEvent _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$RectEventSchema._$name$Width, _$instance.width);
    _$keyed.encodeInt(_$RectEventSchema._$name$Height, _$instance.height);
  }

  @override
  void encode(RectEvent _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Polymorphic Schema Descriptor for PaymentMethod
// =============================================================================
extension type const _$PaymentMethodSchema(int _value) {
  static const String _$discriminatorKey = 'kind';
  static const String _$subtype$CreditCardPayment = 'credit_card_payment';
  static const String _$subtype$DebitCardPayment = 'debit_card_payment';
  static const String _$subtype$WireTransferPayment = 'wire_transfer_payment';
}

// =============================================================================
// 2. Companion Codable for PaymentMethod
// =============================================================================
final class PaymentMethodCodable implements KeyedCodable<PaymentMethod> {
  const PaymentMethodCodable();

  @override
  PaymentMethod decode(Decoder _$decoder) {
    final _$mapped = _$decoder.mapped();
    if (!_$mapped.containsKey(_$PaymentMethodSchema._$discriminatorKey) ||
        _$mapped.isNull(_$PaymentMethodSchema._$discriminatorKey)) {
      throw CodableException.missingKey(
        _$PaymentMethodSchema._$discriminatorKey,
      );
    }
    final _$discriminator = _$mapped.readString(
      _$PaymentMethodSchema._$discriminatorKey,
    );
    return switch (_$discriminator) {
      _$PaymentMethodSchema._$subtype$CreditCardPayment =>
        const CreditCardPaymentCodable().decode(_$decoder),
      _$PaymentMethodSchema._$subtype$DebitCardPayment =>
        const DebitCardPaymentCodable().decode(_$decoder),
      _$PaymentMethodSchema._$subtype$WireTransferPayment =>
        const WireTransferPaymentCodable().decode(_$decoder),
      _ => throw CodableException.unknownSubtype(
        discriminatorKey: _$PaymentMethodSchema._$discriminatorKey,
        subtypeValue: _$discriminator,
      ),
    };
  }

  @override
  int encodedFieldCount(PaymentMethod _$instance) => switch (_$instance) {
    final CreditCardPayment _$sub =>
      1 + const CreditCardPaymentCodable().encodedFieldCount(_$sub),
    final DebitCardPayment _$sub =>
      1 + const DebitCardPaymentCodable().encodedFieldCount(_$sub),
    final WireTransferPayment _$sub =>
      1 + const WireTransferPaymentCodable().encodedFieldCount(_$sub),
  };

  @override
  void encodeFields(PaymentMethod _$instance, KeyedEncoder _$keyed) {
    switch (_$instance) {
      case final CreditCardPayment _$sub:
        _$keyed.encodeString(
          _$PaymentMethodSchema._$discriminatorKey,
          _$PaymentMethodSchema._$subtype$CreditCardPayment,
        );
        const CreditCardPaymentCodable().encodeFields(_$sub, _$keyed);
      case final DebitCardPayment _$sub:
        _$keyed.encodeString(
          _$PaymentMethodSchema._$discriminatorKey,
          _$PaymentMethodSchema._$subtype$DebitCardPayment,
        );
        const DebitCardPaymentCodable().encodeFields(_$sub, _$keyed);
      case final WireTransferPayment _$sub:
        _$keyed.encodeString(
          _$PaymentMethodSchema._$discriminatorKey,
          _$PaymentMethodSchema._$subtype$WireTransferPayment,
        );
        const WireTransferPaymentCodable().encodeFields(_$sub, _$keyed);
    }
  }

  @override
  void encode(PaymentMethod _$instance, Encoder _$encoder) {
    switch (_$instance) {
      case final CreditCardPayment _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const CreditCardPaymentCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$PaymentMethodSchema._$discriminatorKey,
          _$PaymentMethodSchema._$subtype$CreditCardPayment,
        );
        const CreditCardPaymentCodable().encodeFields(_$sub, _$keyed);
      case final DebitCardPayment _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const DebitCardPaymentCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$PaymentMethodSchema._$discriminatorKey,
          _$PaymentMethodSchema._$subtype$DebitCardPayment,
        );
        const DebitCardPaymentCodable().encodeFields(_$sub, _$keyed);
      case final WireTransferPayment _$sub:
        final _$keyed = _$encoder.keyed(
          length:
              1 + const WireTransferPaymentCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$PaymentMethodSchema._$discriminatorKey,
          _$PaymentMethodSchema._$subtype$WireTransferPayment,
        );
        const WireTransferPaymentCodable().encodeFields(_$sub, _$keyed);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CreditCardPayment
// =============================================================================
extension type const _$CreditCardPaymentSchema(int _value) {
  // String Name Constants
  static const String _$name$Last4 = 'last4';
  static const String _$name$ExpMonth = 'expMonth';

  // Key Indices for selectKeyIndex()
  static const int _$key$Last4 = 0;
  static const int _$key$ExpMonth = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CreditCardPaymentSchema._$name$Last4,
    _$CreditCardPaymentSchema._$name$ExpMonth,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Last4 = 1 << 0;
  static const int _$bit$ExpMonth = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Last4 | _$bit$ExpMonth;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Last4) == 0) {
      _$missing.add(_$name$Last4);
    }
    if ((_$seen0 & _$bit$ExpMonth) == 0) {
      _$missing.add(_$name$ExpMonth);
    }
    throw CodableException(
      'Missing required fields for CreditCardPayment: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for CreditCardPayment
// =============================================================================
final class CreditCardPaymentCodable
    implements KeyedCodable<CreditCardPayment> {
  const CreditCardPaymentCodable();

  @override
  CreditCardPayment decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CreditCardPaymentSchema._$keyOptions,
    );

    String? _$v$Last4;
    int? _$v$ExpMonth;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CreditCardPaymentSchema._$keyOptions)) {
        case _$CreditCardPaymentSchema._$key$Last4:
          if ((_$seen0 & _$CreditCardPaymentSchema._$bit$Last4) != 0) {
            throw const CodableException(
              'Duplicate field "last4"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Last4 = _$keyed.readString();
          _$seen0 |= _$CreditCardPaymentSchema._$bit$Last4;
        case _$CreditCardPaymentSchema._$key$ExpMonth:
          if ((_$seen0 & _$CreditCardPaymentSchema._$bit$ExpMonth) != 0) {
            throw const CodableException(
              'Duplicate field "expMonth"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$ExpMonth = _$keyed.readInt();
          _$seen0 |= _$CreditCardPaymentSchema._$bit$ExpMonth;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CreditCardPaymentSchema._$validate(_$seen0);

    return CreditCardPayment(last4: _$v$Last4!, expMonth: _$v$ExpMonth!);
  }

  @override
  int encodedFieldCount(CreditCardPayment _$instance) => 2;

  @override
  void encodeFields(CreditCardPayment _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$CreditCardPaymentSchema._$name$Last4,
      _$instance.last4,
    );
    _$keyed.encodeInt(
      _$CreditCardPaymentSchema._$name$ExpMonth,
      _$instance.expMonth,
    );
  }

  @override
  void encode(CreditCardPayment _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for DebitCardPayment
// =============================================================================
extension type const _$DebitCardPaymentSchema(int _value) {
  // String Name Constants
  static const String _$name$Last4 = 'last4';
  static const String _$name$PinVerified = 'pinVerified';

  // Key Indices for selectKeyIndex()
  static const int _$key$Last4 = 0;
  static const int _$key$PinVerified = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$DebitCardPaymentSchema._$name$Last4,
    _$DebitCardPaymentSchema._$name$PinVerified,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Last4 = 1 << 0;
  static const int _$bit$PinVerified = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Last4 | _$bit$PinVerified;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Last4) == 0) {
      _$missing.add(_$name$Last4);
    }
    if ((_$seen0 & _$bit$PinVerified) == 0) {
      _$missing.add(_$name$PinVerified);
    }
    throw CodableException(
      'Missing required fields for DebitCardPayment: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for DebitCardPayment
// =============================================================================
final class DebitCardPaymentCodable implements KeyedCodable<DebitCardPayment> {
  const DebitCardPaymentCodable();

  @override
  DebitCardPayment decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$DebitCardPaymentSchema._$keyOptions,
    );

    String? _$v$Last4;
    bool? _$v$PinVerified;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DebitCardPaymentSchema._$keyOptions)) {
        case _$DebitCardPaymentSchema._$key$Last4:
          if ((_$seen0 & _$DebitCardPaymentSchema._$bit$Last4) != 0) {
            throw const CodableException(
              'Duplicate field "last4"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Last4 = _$keyed.readString();
          _$seen0 |= _$DebitCardPaymentSchema._$bit$Last4;
        case _$DebitCardPaymentSchema._$key$PinVerified:
          if ((_$seen0 & _$DebitCardPaymentSchema._$bit$PinVerified) != 0) {
            throw const CodableException(
              'Duplicate field "pinVerified"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$PinVerified = _$keyed.readBool();
          _$seen0 |= _$DebitCardPaymentSchema._$bit$PinVerified;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$DebitCardPaymentSchema._$validate(_$seen0);

    return DebitCardPayment(last4: _$v$Last4!, pinVerified: _$v$PinVerified!);
  }

  @override
  int encodedFieldCount(DebitCardPayment _$instance) => 2;

  @override
  void encodeFields(DebitCardPayment _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$DebitCardPaymentSchema._$name$Last4,
      _$instance.last4,
    );
    _$keyed.encodeBool(
      _$DebitCardPaymentSchema._$name$PinVerified,
      _$instance.pinVerified,
    );
  }

  @override
  void encode(DebitCardPayment _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for WireTransferPayment
// =============================================================================
extension type const _$WireTransferPaymentSchema(int _value) {
  // String Name Constants
  static const String _$name$RoutingCode = 'routingCode';

  // Key Indices for selectKeyIndex()
  static const int _$key$RoutingCode = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$WireTransferPaymentSchema._$name$RoutingCode,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$RoutingCode = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$RoutingCode;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$RoutingCode) == 0) {
      _$missing.add(_$name$RoutingCode);
    }
    throw CodableException(
      'Missing required fields for WireTransferPayment: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for WireTransferPayment
// =============================================================================
final class WireTransferPaymentCodable
    implements KeyedCodable<WireTransferPayment> {
  const WireTransferPaymentCodable();

  @override
  WireTransferPayment decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$WireTransferPaymentSchema._$keyOptions,
    );

    String? _$v$RoutingCode;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$WireTransferPaymentSchema._$keyOptions,
      )) {
        case _$WireTransferPaymentSchema._$key$RoutingCode:
          if ((_$seen0 & _$WireTransferPaymentSchema._$bit$RoutingCode) != 0) {
            throw const CodableException(
              'Duplicate field "routingCode"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$RoutingCode = _$keyed.readString();
          _$seen0 |= _$WireTransferPaymentSchema._$bit$RoutingCode;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$WireTransferPaymentSchema._$validate(_$seen0);

    return WireTransferPayment(routingCode: _$v$RoutingCode!);
  }

  @override
  int encodedFieldCount(WireTransferPayment _$instance) => 1;

  @override
  void encodeFields(WireTransferPayment _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$WireTransferPaymentSchema._$name$RoutingCode,
      _$instance.routingCode,
    );
  }

  @override
  void encode(WireTransferPayment _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CheckoutSession
// =============================================================================
extension type const _$CheckoutSessionSchema(int _value) {
  // String Name Constants
  static const String _$name$Primary = 'primary';
  static const String _$name$Backup = 'backup';
  static const String _$name$SavedMethods = 'savedMethods';
  static const String _$name$MethodsByAlias = 'methodsByAlias';

  // Key Indices for selectKeyIndex()
  static const int _$key$Primary = 0;
  static const int _$key$Backup = 1;
  static const int _$key$SavedMethods = 2;
  static const int _$key$MethodsByAlias = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CheckoutSessionSchema._$name$Primary,
    _$CheckoutSessionSchema._$name$Backup,
    _$CheckoutSessionSchema._$name$SavedMethods,
    _$CheckoutSessionSchema._$name$MethodsByAlias,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Primary = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Primary;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Primary) == 0) {
      _$missing.add(_$name$Primary);
    }
    throw CodableException(
      'Missing required fields for CheckoutSession: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for CheckoutSession
// =============================================================================
final class CheckoutSessionCodable implements KeyedCodable<CheckoutSession> {
  const CheckoutSessionCodable();

  @override
  CheckoutSession decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CheckoutSessionSchema._$keyOptions,
    );

    PaymentMethod? _$v$Primary;
    PaymentMethod? _$v$Backup;
    List<PaymentMethod> _$v$SavedMethods = const [];
    Map<String, PaymentMethod> _$v$MethodsByAlias = const {};
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CheckoutSessionSchema._$keyOptions)) {
        case _$CheckoutSessionSchema._$key$Primary:
          if ((_$seen0 & _$CheckoutSessionSchema._$bit$Primary) != 0) {
            throw const CodableException(
              'Duplicate field "primary"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Primary = const PaymentMethodCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$CheckoutSessionSchema._$bit$Primary;
        case _$CheckoutSessionSchema._$key$Backup:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Backup = null;
          } else {
            _$v$Backup = const PaymentMethodCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        case _$CheckoutSessionSchema._$key$SavedMethods:
          _$v$SavedMethods = const PaymentMethodCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$CheckoutSessionSchema._$key$MethodsByAlias:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, PaymentMethod>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = const PaymentMethodCodable().decode(
                _$k.nestedDecoder(),
              );
            }
            _$v$MethodsByAlias = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CheckoutSessionSchema._$validate(_$seen0);

    return CheckoutSession(
      primary: _$v$Primary!,
      backup: _$v$Backup,
      savedMethods: _$v$SavedMethods,
      methodsByAlias: _$v$MethodsByAlias,
    );
  }

  @override
  int encodedFieldCount(CheckoutSession _$instance) {
    var _$count = 3;
    if (_$instance.backup != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(CheckoutSession _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$CheckoutSessionSchema._$name$Primary,
      _$instance.primary,
      const PaymentMethodCodable(),
    );
    final _$v$Backup = _$instance.backup;
    if (_$v$Backup != null) {
      _$keyed.encodeValue(
        _$CheckoutSessionSchema._$name$Backup,
        _$v$Backup,
        const PaymentMethodCodable(),
      );
    }
    _$keyed.encodeList(
      _$CheckoutSessionSchema._$name$SavedMethods,
      _$instance.savedMethods,
      const PaymentMethodCodable(),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$CheckoutSessionSchema._$name$MethodsByAlias)
          .keyed(length: _$instance.methodsByAlias.length);
      for (final _$entry in _$instance.methodsByAlias.entries) {
        const PaymentMethodCodable().encode(
          _$entry.value,
          _$k.nestedEncoder(_$entry.key),
        );
      }
    }
  }

  @override
  void encode(CheckoutSession _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Polymorphic Schema Descriptor for ApiOutcome
// =============================================================================
extension type const _$ApiOutcomeSchema(int _value) {
  static const String _$discriminatorKey = 'status';
  static const String _$subtype$ApiSuccess = 'ok';
  static const String _$subtype$ApiFailure = 'error';
}

// =============================================================================
// 2. Companion Codable for ApiOutcome
// =============================================================================
final class ApiOutcomeCodable<T> implements KeyedCodable<ApiOutcome<T>> {
  final Codable<T> _$t;

  const ApiOutcomeCodable(this._$t);

  @override
  ApiOutcome<T> decode(Decoder _$decoder) {
    final _$mapped = _$decoder.mapped();
    if (!_$mapped.containsKey(_$ApiOutcomeSchema._$discriminatorKey) ||
        _$mapped.isNull(_$ApiOutcomeSchema._$discriminatorKey)) {
      throw CodableException.missingKey(_$ApiOutcomeSchema._$discriminatorKey);
    }
    final _$discriminator = _$mapped.readString(
      _$ApiOutcomeSchema._$discriminatorKey,
    );
    return switch (_$discriminator) {
      _$ApiOutcomeSchema._$subtype$ApiSuccess => ApiSuccessCodable<T>(
        this._$t,
      ).decode(_$decoder),
      _$ApiOutcomeSchema._$subtype$ApiFailure =>
        const ApiFailureCodable().decode(_$decoder),
      _ => throw CodableException.unknownSubtype(
        discriminatorKey: _$ApiOutcomeSchema._$discriminatorKey,
        subtypeValue: _$discriminator,
      ),
    };
  }

  @override
  int encodedFieldCount(ApiOutcome<T> _$instance) => switch (_$instance) {
    final ApiSuccess<T> _$sub =>
      1 + ApiSuccessCodable<T>(this._$t).encodedFieldCount(_$sub),
    final ApiFailure _$sub =>
      1 + const ApiFailureCodable().encodedFieldCount(_$sub),
  };

  @override
  void encodeFields(ApiOutcome<T> _$instance, KeyedEncoder _$keyed) {
    switch (_$instance) {
      case final ApiSuccess<T> _$sub:
        _$keyed.encodeString(
          _$ApiOutcomeSchema._$discriminatorKey,
          _$ApiOutcomeSchema._$subtype$ApiSuccess,
        );
        ApiSuccessCodable<T>(this._$t).encodeFields(_$sub, _$keyed);
      case final ApiFailure _$sub:
        _$keyed.encodeString(
          _$ApiOutcomeSchema._$discriminatorKey,
          _$ApiOutcomeSchema._$subtype$ApiFailure,
        );
        const ApiFailureCodable().encodeFields(_$sub, _$keyed);
    }
  }

  @override
  void encode(ApiOutcome<T> _$instance, Encoder _$encoder) {
    switch (_$instance) {
      case final ApiSuccess<T> _$sub:
        final _$subCodec = ApiSuccessCodable<T>(this._$t);
        final _$keyed = _$encoder.keyed(
          length: 1 + _$subCodec.encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$ApiOutcomeSchema._$discriminatorKey,
          _$ApiOutcomeSchema._$subtype$ApiSuccess,
        );
        _$subCodec.encodeFields(_$sub, _$keyed);
      case final ApiFailure _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const ApiFailureCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$ApiOutcomeSchema._$discriminatorKey,
          _$ApiOutcomeSchema._$subtype$ApiFailure,
        );
        const ApiFailureCodable().encodeFields(_$sub, _$keyed);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ApiSuccess
// =============================================================================
extension type const _$ApiSuccessSchema(int _value) {
  // String Name Constants
  static const String _$name$Payload = 'payload';
  static const String _$name$RequestId = 'requestId';

  // Key Indices for selectKeyIndex()
  static const int _$key$Payload = 0;
  static const int _$key$RequestId = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$ApiSuccessSchema._$name$Payload,
    _$ApiSuccessSchema._$name$RequestId,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Payload = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Payload;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Payload) == 0) {
      _$missing.add(_$name$Payload);
    }
    throw CodableException(
      'Missing required fields for ApiSuccess: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for ApiSuccess
// =============================================================================
final class ApiSuccessCodable<T> implements KeyedCodable<ApiSuccess<T>> {
  final Codable<T> _$t;

  const ApiSuccessCodable(this._$t);

  @override
  ApiSuccess<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$ApiSuccessSchema._$keyOptions);

    T? _$v$Payload;
    String? _$v$RequestId;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ApiSuccessSchema._$keyOptions)) {
        case _$ApiSuccessSchema._$key$Payload:
          if ((_$seen0 & _$ApiSuccessSchema._$bit$Payload) != 0) {
            throw const CodableException(
              'Duplicate field "payload"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Payload = null as T;
          } else {
            _$v$Payload = _$keyed.decodeValue(this._$t);
          }
          _$seen0 |= _$ApiSuccessSchema._$bit$Payload;
        case _$ApiSuccessSchema._$key$RequestId:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$RequestId = null;
          } else {
            _$v$RequestId = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen0 |= _$ApiSuccessSchema._$bit$Payload;
    }
    // Inlined fast-path check
    _$ApiSuccessSchema._$validate(_$seen0);

    return ApiSuccess<T>(_$v$Payload as T, requestId: _$v$RequestId);
  }

  @override
  int encodedFieldCount(ApiSuccess<T> _$instance) {
    var _$count = 0;
    if (_$instance.payload != null) _$count++;
    if (_$instance.requestId != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(ApiSuccess<T> _$instance, KeyedEncoder _$keyed) {
    final _$v$Payload = _$instance.payload;
    if (_$v$Payload != null) {
      _$keyed.encodeValue(
        _$ApiSuccessSchema._$name$Payload,
        _$v$Payload,
        this._$t,
      );
    }
    final _$v$RequestId = _$instance.requestId;
    if (_$v$RequestId != null) {
      _$keyed.encodeString(_$ApiSuccessSchema._$name$RequestId, _$v$RequestId);
    }
  }

  @override
  void encode(ApiSuccess<T> _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ApiFailure
// =============================================================================
extension type const _$ApiFailureSchema(int _value) {
  // String Name Constants
  static const String _$name$Code = 'code';
  static const String _$name$Reason = 'reason';

  // Key Indices for selectKeyIndex()
  static const int _$key$Code = 0;
  static const int _$key$Reason = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$ApiFailureSchema._$name$Code,
    _$ApiFailureSchema._$name$Reason,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Code = 1 << 0;
  static const int _$bit$Reason = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Code | _$bit$Reason;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Code) == 0) {
      _$missing.add(_$name$Code);
    }
    if ((_$seen0 & _$bit$Reason) == 0) {
      _$missing.add(_$name$Reason);
    }
    throw CodableException(
      'Missing required fields for ApiFailure: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for ApiFailure
// =============================================================================
final class ApiFailureCodable implements KeyedCodable<ApiFailure> {
  const ApiFailureCodable();

  @override
  ApiFailure decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$ApiFailureSchema._$keyOptions);

    int? _$v$Code;
    String? _$v$Reason;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ApiFailureSchema._$keyOptions)) {
        case _$ApiFailureSchema._$key$Code:
          if ((_$seen0 & _$ApiFailureSchema._$bit$Code) != 0) {
            throw const CodableException(
              'Duplicate field "code"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Code = _$keyed.readInt();
          _$seen0 |= _$ApiFailureSchema._$bit$Code;
        case _$ApiFailureSchema._$key$Reason:
          if ((_$seen0 & _$ApiFailureSchema._$bit$Reason) != 0) {
            throw const CodableException(
              'Duplicate field "reason"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Reason = _$keyed.readString();
          _$seen0 |= _$ApiFailureSchema._$bit$Reason;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$ApiFailureSchema._$validate(_$seen0);

    return ApiFailure(code: _$v$Code!, reason: _$v$Reason!);
  }

  @override
  int encodedFieldCount(ApiFailure _$instance) => 2;

  @override
  void encodeFields(ApiFailure _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$ApiFailureSchema._$name$Code, _$instance.code);
    _$keyed.encodeString(_$ApiFailureSchema._$name$Reason, _$instance.reason);
  }

  @override
  void encode(ApiFailure _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for OutcomeBundle
// =============================================================================
extension type const _$OutcomeBundleSchema(int _value) {
  // String Name Constants
  static const String _$name$LocationOutcome = 'locationOutcome';
  static const String _$name$CountOutcome = 'countOutcome';

  // Key Indices for selectKeyIndex()
  static const int _$key$LocationOutcome = 0;
  static const int _$key$CountOutcome = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$OutcomeBundleSchema._$name$LocationOutcome,
    _$OutcomeBundleSchema._$name$CountOutcome,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$LocationOutcome = 1 << 0;
  static const int _$bit$CountOutcome = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$LocationOutcome | _$bit$CountOutcome;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$LocationOutcome) == 0) {
      _$missing.add(_$name$LocationOutcome);
    }
    if ((_$seen0 & _$bit$CountOutcome) == 0) {
      _$missing.add(_$name$CountOutcome);
    }
    throw CodableException(
      'Missing required fields for OutcomeBundle: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }

  // Cached Closed Codecs
  static final ApiOutcomeCodable<int> _$codec$0 = ApiOutcomeCodable<int>(
    Codable<int>.fromFunctions(
      decode: (_$d) {
        final _$res = _$d.singleValue().readInt();
        return _$res;
      },
      encode: (int _$v, _$e) {
        _$e.singleValue().encodeInt(_$v);
      },
    ),
  );
}

// =============================================================================
// 2. Companion Codable for OutcomeBundle
// =============================================================================
final class OutcomeBundleCodable implements KeyedCodable<OutcomeBundle> {
  const OutcomeBundleCodable();

  @override
  OutcomeBundle decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$OutcomeBundleSchema._$keyOptions,
    );

    ApiOutcome<Address>? _$v$LocationOutcome;
    ApiOutcome<int>? _$v$CountOutcome;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$OutcomeBundleSchema._$keyOptions)) {
        case _$OutcomeBundleSchema._$key$LocationOutcome:
          if ((_$seen0 & _$OutcomeBundleSchema._$bit$LocationOutcome) != 0) {
            throw const CodableException(
              'Duplicate field "locationOutcome"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$LocationOutcome = const ApiOutcomeCodable<Address>(
            AddressCodable(),
          ).decode(_$keyed.nestedDecoder());
          _$seen0 |= _$OutcomeBundleSchema._$bit$LocationOutcome;
        case _$OutcomeBundleSchema._$key$CountOutcome:
          if ((_$seen0 & _$OutcomeBundleSchema._$bit$CountOutcome) != 0) {
            throw const CodableException(
              'Duplicate field "countOutcome"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$CountOutcome = _$OutcomeBundleSchema._$codec$0.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$OutcomeBundleSchema._$bit$CountOutcome;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$OutcomeBundleSchema._$validate(_$seen0);

    return OutcomeBundle(
      locationOutcome: _$v$LocationOutcome!,
      countOutcome: _$v$CountOutcome!,
    );
  }

  @override
  int encodedFieldCount(OutcomeBundle _$instance) => 2;

  @override
  void encodeFields(OutcomeBundle _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$OutcomeBundleSchema._$name$LocationOutcome,
      _$instance.locationOutcome,
      const ApiOutcomeCodable<Address>(AddressCodable()),
    );
    _$keyed.encodeValue(
      _$OutcomeBundleSchema._$name$CountOutcome,
      _$instance.countOutcome,
      _$OutcomeBundleSchema._$codec$0,
    );
  }

  @override
  void encode(OutcomeBundle _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Polymorphic Schema Descriptor for PluginAction
// =============================================================================
extension type const _$PluginActionSchema(int _value) {
  static const String _$discriminatorKey = 'action';
  static const String _$subtype$PingAction = 'ping';
  static const String _$subtype$EchoAction = 'echo';
}

// =============================================================================
// 2. Companion Codable for PluginAction
// =============================================================================
final class PluginActionCodable implements KeyedCodable<PluginAction> {
  const PluginActionCodable();

  @override
  PluginAction decode(Decoder _$decoder) {
    final _$mapped = _$decoder.mapped();
    if (!_$mapped.containsKey(_$PluginActionSchema._$discriminatorKey) ||
        _$mapped.isNull(_$PluginActionSchema._$discriminatorKey)) {
      throw CodableException.missingKey(
        _$PluginActionSchema._$discriminatorKey,
      );
    }
    final _$discriminator = _$mapped.readString(
      _$PluginActionSchema._$discriminatorKey,
    );
    return switch (_$discriminator) {
      _$PluginActionSchema._$subtype$PingAction =>
        const PingActionCodable().decode(_$decoder),
      _$PluginActionSchema._$subtype$EchoAction =>
        const EchoActionCodable().decode(_$decoder),
      _ => throw CodableException.unknownSubtype(
        discriminatorKey: _$PluginActionSchema._$discriminatorKey,
        subtypeValue: _$discriminator,
      ),
    };
  }

  @override
  int encodedFieldCount(PluginAction _$instance) => switch (_$instance) {
    final PingAction _$sub =>
      1 + const PingActionCodable().encodedFieldCount(_$sub),
    final EchoAction _$sub =>
      1 + const EchoActionCodable().encodedFieldCount(_$sub),
    _ => throw CodableException(
      'No registered subtype for ${_$instance.runtimeType} on discriminator "action"',
      kind: CodableErrorKind.unknownSubtype,
      actualValue: _$instance,
    ),
  };

  @override
  void encodeFields(PluginAction _$instance, KeyedEncoder _$keyed) {
    switch (_$instance) {
      case final PingAction _$sub:
        _$keyed.encodeString(
          _$PluginActionSchema._$discriminatorKey,
          _$PluginActionSchema._$subtype$PingAction,
        );
        const PingActionCodable().encodeFields(_$sub, _$keyed);
      case final EchoAction _$sub:
        _$keyed.encodeString(
          _$PluginActionSchema._$discriminatorKey,
          _$PluginActionSchema._$subtype$EchoAction,
        );
        const EchoActionCodable().encodeFields(_$sub, _$keyed);
      default:
        throw CodableException(
          'No registered subtype for ${_$instance.runtimeType} on discriminator "action"',
          kind: CodableErrorKind.unknownSubtype,
          actualValue: _$instance,
        );
    }
  }

  @override
  void encode(PluginAction _$instance, Encoder _$encoder) {
    switch (_$instance) {
      case final PingAction _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const PingActionCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$PluginActionSchema._$discriminatorKey,
          _$PluginActionSchema._$subtype$PingAction,
        );
        const PingActionCodable().encodeFields(_$sub, _$keyed);
      case final EchoAction _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const EchoActionCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$PluginActionSchema._$discriminatorKey,
          _$PluginActionSchema._$subtype$EchoAction,
        );
        const EchoActionCodable().encodeFields(_$sub, _$keyed);
      default:
        throw CodableException(
          'No registered subtype for ${_$instance.runtimeType} on discriminator "action"',
          kind: CodableErrorKind.unknownSubtype,
          actualValue: _$instance,
        );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for PingAction
// =============================================================================
extension type const _$PingActionSchema(int _value) {
  // String Name Constants
  static const String _$name$Seq = 'seq';

  // Key Indices for selectKeyIndex()
  static const int _$key$Seq = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$PingActionSchema._$name$Seq,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Seq = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Seq;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Seq) == 0) {
      _$missing.add(_$name$Seq);
    }
    throw CodableException(
      'Missing required fields for PingAction: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for PingAction
// =============================================================================
final class PingActionCodable implements KeyedCodable<PingAction> {
  const PingActionCodable();

  @override
  PingAction decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$PingActionSchema._$keyOptions);

    int? _$v$Seq;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PingActionSchema._$keyOptions)) {
        case _$PingActionSchema._$key$Seq:
          if ((_$seen0 & _$PingActionSchema._$bit$Seq) != 0) {
            throw const CodableException(
              'Duplicate field "seq"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Seq = _$keyed.readInt();
          _$seen0 |= _$PingActionSchema._$bit$Seq;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$PingActionSchema._$validate(_$seen0);

    return PingAction(_$v$Seq!);
  }

  @override
  int encodedFieldCount(PingAction _$instance) => 1;

  @override
  void encodeFields(PingAction _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$PingActionSchema._$name$Seq, _$instance.seq);
  }

  @override
  void encode(PingAction _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EchoAction
// =============================================================================
extension type const _$EchoActionSchema(int _value) {
  // String Name Constants
  static const String _$name$Text = 'text';

  // Key Indices for selectKeyIndex()
  static const int _$key$Text = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$EchoActionSchema._$name$Text,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Text = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Text;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Text) == 0) {
      _$missing.add(_$name$Text);
    }
    throw CodableException(
      'Missing required fields for EchoAction: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for EchoAction
// =============================================================================
final class EchoActionCodable implements KeyedCodable<EchoAction> {
  const EchoActionCodable();

  @override
  EchoAction decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$EchoActionSchema._$keyOptions);

    String? _$v$Text;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EchoActionSchema._$keyOptions)) {
        case _$EchoActionSchema._$key$Text:
          if ((_$seen0 & _$EchoActionSchema._$bit$Text) != 0) {
            throw const CodableException(
              'Duplicate field "text"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Text = _$keyed.readString();
          _$seen0 |= _$EchoActionSchema._$bit$Text;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$EchoActionSchema._$validate(_$seen0);

    return EchoAction(_$v$Text!);
  }

  @override
  int encodedFieldCount(EchoAction _$instance) => 1;

  @override
  void encodeFields(EchoAction _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$EchoActionSchema._$name$Text, _$instance.text);
  }

  @override
  void encode(EchoAction _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for DupSubA
// =============================================================================
extension type const _$DupSubASchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const []);
}

// =============================================================================
// 2. Companion Codable for DupSubA
// =============================================================================
final class DupSubACodable implements KeyedCodable<DupSubA> {
  const DupSubACodable();

  @override
  DupSubA decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$DupSubASchema._$keyOptions);

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DupSubASchema._$keyOptions)) {
        default:
          _$keyed.skipValue();
      }
    }

    return const DupSubA();
  }

  @override
  int encodedFieldCount(DupSubA _$instance) => 0;

  @override
  void encodeFields(DupSubA _$instance, KeyedEncoder _$keyed) {}

  @override
  void encode(DupSubA _$instance, Encoder _$encoder) {
    _$encoder.keyed(length: 0);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for DupSubB
// =============================================================================
extension type const _$DupSubBSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const []);
}

// =============================================================================
// 2. Companion Codable for DupSubB
// =============================================================================
final class DupSubBCodable implements KeyedCodable<DupSubB> {
  const DupSubBCodable();

  @override
  DupSubB decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$DupSubBSchema._$keyOptions);

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DupSubBSchema._$keyOptions)) {
        default:
          _$keyed.skipValue();
      }
    }

    return const DupSubB();
  }

  @override
  int encodedFieldCount(DupSubB _$instance) => 0;

  @override
  void encodeFields(DupSubB _$instance, KeyedEncoder _$keyed) {}

  @override
  void encode(DupSubB _$instance, Encoder _$encoder) {
    _$encoder.keyed(length: 0);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CollidingFieldSub
// =============================================================================
extension type const _$CollidingFieldSubSchema(int _value) {
  // String Name Constants
  static const String _$name$Type = 'type';

  // Key Indices for selectKeyIndex()
  static const int _$key$Type = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CollidingFieldSubSchema._$name$Type,
  ]);
}

// =============================================================================
// 2. Companion Codable for CollidingFieldSub
// =============================================================================
final class CollidingFieldSubCodable
    implements KeyedCodable<CollidingFieldSub> {
  const CollidingFieldSubCodable();

  @override
  CollidingFieldSub decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CollidingFieldSubSchema._$keyOptions,
    );

    String _$v$Type = 'colliding';
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CollidingFieldSubSchema._$keyOptions)) {
        case _$CollidingFieldSubSchema._$key$Type:
          _$v$Type = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    return CollidingFieldSub(type: _$v$Type);
  }

  @override
  int encodedFieldCount(CollidingFieldSub _$instance) => 1;

  @override
  void encodeFields(CollidingFieldSub _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$CollidingFieldSubSchema._$name$Type,
      _$instance.type,
    );
  }

  @override
  void encode(CollidingFieldSub _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ConcreteIntOnlySub
// =============================================================================
extension type const _$ConcreteIntOnlySubSchema(int _value) {
  // String Name Constants
  static const String _$name$Value = 'value';

  // Key Indices for selectKeyIndex()
  static const int _$key$Value = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$ConcreteIntOnlySubSchema._$name$Value,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Value = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Value;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Value) == 0) {
      _$missing.add(_$name$Value);
    }
    throw CodableException(
      'Missing required fields for ConcreteIntOnlySub: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for ConcreteIntOnlySub
// =============================================================================
final class ConcreteIntOnlySubCodable
    implements KeyedCodable<ConcreteIntOnlySub> {
  const ConcreteIntOnlySubCodable();

  @override
  ConcreteIntOnlySub decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$ConcreteIntOnlySubSchema._$keyOptions,
    );

    int? _$v$Value;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ConcreteIntOnlySubSchema._$keyOptions)) {
        case _$ConcreteIntOnlySubSchema._$key$Value:
          if ((_$seen0 & _$ConcreteIntOnlySubSchema._$bit$Value) != 0) {
            throw const CodableException(
              'Duplicate field "value"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Value = _$keyed.readInt();
          _$seen0 |= _$ConcreteIntOnlySubSchema._$bit$Value;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$ConcreteIntOnlySubSchema._$validate(_$seen0);

    return ConcreteIntOnlySub(_$v$Value!);
  }

  @override
  int encodedFieldCount(ConcreteIntOnlySub _$instance) => 1;

  @override
  void encodeFields(ConcreteIntOnlySub _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(
      _$ConcreteIntOnlySubSchema._$name$Value,
      _$instance.value,
    );
  }

  @override
  void encode(ConcreteIntOnlySub _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ExtraTypeParamSub
// =============================================================================
extension type const _$ExtraTypeParamSubSchema(int _value) {
  // String Name Constants
  static const String _$name$First = 'first';
  static const String _$name$Extra = 'extra';

  // Key Indices for selectKeyIndex()
  static const int _$key$First = 0;
  static const int _$key$Extra = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$ExtraTypeParamSubSchema._$name$First,
    _$ExtraTypeParamSubSchema._$name$Extra,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$First = 1 << 0;
  static const int _$bit$Extra = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$First | _$bit$Extra;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$First) == 0) {
      _$missing.add(_$name$First);
    }
    if ((_$seen0 & _$bit$Extra) == 0) {
      _$missing.add(_$name$Extra);
    }
    throw CodableException(
      'Missing required fields for ExtraTypeParamSub: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for ExtraTypeParamSub
// =============================================================================
final class ExtraTypeParamSubCodable<T, U>
    implements KeyedCodable<ExtraTypeParamSub<T, U>> {
  final Codable<T> _$t;
  final Codable<U> _$u;

  const ExtraTypeParamSubCodable(this._$t, this._$u);

  @override
  ExtraTypeParamSub<T, U> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$ExtraTypeParamSubSchema._$keyOptions,
    );

    T? _$v$First;
    U? _$v$Extra;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ExtraTypeParamSubSchema._$keyOptions)) {
        case _$ExtraTypeParamSubSchema._$key$First:
          if ((_$seen0 & _$ExtraTypeParamSubSchema._$bit$First) != 0) {
            throw const CodableException(
              'Duplicate field "first"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$First = null as T;
          } else {
            _$v$First = _$keyed.decodeValue(this._$t);
          }
          _$seen0 |= _$ExtraTypeParamSubSchema._$bit$First;
        case _$ExtraTypeParamSubSchema._$key$Extra:
          if ((_$seen0 & _$ExtraTypeParamSubSchema._$bit$Extra) != 0) {
            throw const CodableException(
              'Duplicate field "extra"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          if (_$keyed.isNextNull() && null is U) {
            _$keyed.readNull();
            _$v$Extra = null as U;
          } else {
            _$v$Extra = _$keyed.decodeValue(this._$u);
          }
          _$seen0 |= _$ExtraTypeParamSubSchema._$bit$Extra;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen0 |= _$ExtraTypeParamSubSchema._$bit$First;
    }
    if (null is U) {
      _$seen0 |= _$ExtraTypeParamSubSchema._$bit$Extra;
    }
    // Inlined fast-path check
    _$ExtraTypeParamSubSchema._$validate(_$seen0);

    return ExtraTypeParamSub<T, U>(_$v$First as T, _$v$Extra as U);
  }

  @override
  int encodedFieldCount(ExtraTypeParamSub<T, U> _$instance) {
    var _$count = 0;
    if (_$instance.first != null) _$count++;
    if (_$instance.extra != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(ExtraTypeParamSub<T, U> _$instance, KeyedEncoder _$keyed) {
    final _$v$First = _$instance.first;
    if (_$v$First != null) {
      _$keyed.encodeValue(
        _$ExtraTypeParamSubSchema._$name$First,
        _$v$First,
        this._$t,
      );
    }
    final _$v$Extra = _$instance.extra;
    if (_$v$Extra != null) {
      _$keyed.encodeValue(
        _$ExtraTypeParamSubSchema._$name$Extra,
        _$v$Extra,
        this._$u,
      );
    }
  }

  @override
  void encode(ExtraTypeParamSub<T, U> _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Polymorphic Schema Descriptor for TieredVehicle
// =============================================================================
extension type const _$TieredVehicleSchema(int _value) {
  static const String _$discriminatorKey = 'tier';
  static const String _$subtype$LuxurySedanVehicle = 'luxury_sedan';
  static const String _$subtype$SedanVehicle = 'sedanVehicle';
}

// =============================================================================
// 2. Companion Codable for TieredVehicle
// =============================================================================
final class TieredVehicleCodable implements KeyedCodable<TieredVehicle> {
  const TieredVehicleCodable();

  @override
  TieredVehicle decode(Decoder _$decoder) {
    final _$mapped = _$decoder.mapped();
    if (!_$mapped.containsKey(_$TieredVehicleSchema._$discriminatorKey) ||
        _$mapped.isNull(_$TieredVehicleSchema._$discriminatorKey)) {
      throw CodableException.missingKey(
        _$TieredVehicleSchema._$discriminatorKey,
      );
    }
    final _$discriminator = _$mapped.readString(
      _$TieredVehicleSchema._$discriminatorKey,
    );
    return switch (_$discriminator) {
      _$TieredVehicleSchema._$subtype$LuxurySedanVehicle =>
        const LuxurySedanVehicleCodable().decode(_$decoder),
      _$TieredVehicleSchema._$subtype$SedanVehicle =>
        const SedanVehicleCodable().decode(_$decoder),
      _ => throw CodableException.unknownSubtype(
        discriminatorKey: _$TieredVehicleSchema._$discriminatorKey,
        subtypeValue: _$discriminator,
      ),
    };
  }

  @override
  int encodedFieldCount(TieredVehicle _$instance) => switch (_$instance) {
    final LuxurySedanVehicle _$sub =>
      1 + const LuxurySedanVehicleCodable().encodedFieldCount(_$sub),
    final SedanVehicle _$sub =>
      1 + const SedanVehicleCodable().encodedFieldCount(_$sub),
  };

  @override
  void encodeFields(TieredVehicle _$instance, KeyedEncoder _$keyed) {
    switch (_$instance) {
      case final LuxurySedanVehicle _$sub:
        _$keyed.encodeString(
          _$TieredVehicleSchema._$discriminatorKey,
          _$TieredVehicleSchema._$subtype$LuxurySedanVehicle,
        );
        const LuxurySedanVehicleCodable().encodeFields(_$sub, _$keyed);
      case final SedanVehicle _$sub:
        _$keyed.encodeString(
          _$TieredVehicleSchema._$discriminatorKey,
          _$TieredVehicleSchema._$subtype$SedanVehicle,
        );
        const SedanVehicleCodable().encodeFields(_$sub, _$keyed);
    }
  }

  @override
  void encode(TieredVehicle _$instance, Encoder _$encoder) {
    switch (_$instance) {
      case final LuxurySedanVehicle _$sub:
        final _$keyed = _$encoder.keyed(
          length:
              1 + const LuxurySedanVehicleCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$TieredVehicleSchema._$discriminatorKey,
          _$TieredVehicleSchema._$subtype$LuxurySedanVehicle,
        );
        const LuxurySedanVehicleCodable().encodeFields(_$sub, _$keyed);
      case final SedanVehicle _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const SedanVehicleCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$TieredVehicleSchema._$discriminatorKey,
          _$TieredVehicleSchema._$subtype$SedanVehicle,
        );
        const SedanVehicleCodable().encodeFields(_$sub, _$keyed);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for SedanVehicle
// =============================================================================
extension type const _$SedanVehicleSchema(int _value) {
  // String Name Constants
  static const String _$name$Seats = 'seats';

  // Key Indices for selectKeyIndex()
  static const int _$key$Seats = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$SedanVehicleSchema._$name$Seats,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Seats = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Seats;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Seats) == 0) {
      _$missing.add(_$name$Seats);
    }
    throw CodableException(
      'Missing required fields for SedanVehicle: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for SedanVehicle
// =============================================================================
final class SedanVehicleCodable implements KeyedCodable<SedanVehicle> {
  const SedanVehicleCodable();

  @override
  SedanVehicle decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$SedanVehicleSchema._$keyOptions);

    int? _$v$Seats;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SedanVehicleSchema._$keyOptions)) {
        case _$SedanVehicleSchema._$key$Seats:
          if ((_$seen0 & _$SedanVehicleSchema._$bit$Seats) != 0) {
            throw const CodableException(
              'Duplicate field "seats"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Seats = _$keyed.readInt();
          _$seen0 |= _$SedanVehicleSchema._$bit$Seats;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$SedanVehicleSchema._$validate(_$seen0);

    return SedanVehicle(seats: _$v$Seats!);
  }

  @override
  int encodedFieldCount(SedanVehicle _$instance) => 1;

  @override
  void encodeFields(SedanVehicle _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$SedanVehicleSchema._$name$Seats, _$instance.seats);
  }

  @override
  void encode(SedanVehicle _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for LuxurySedanVehicle
// =============================================================================
extension type const _$LuxurySedanVehicleSchema(int _value) {
  // String Name Constants
  static const String _$name$Seats = 'seats';
  static const String _$name$MassageSeats = 'massageSeats';

  // Key Indices for selectKeyIndex()
  static const int _$key$Seats = 0;
  static const int _$key$MassageSeats = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$LuxurySedanVehicleSchema._$name$Seats,
    _$LuxurySedanVehicleSchema._$name$MassageSeats,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Seats = 1 << 0;
  static const int _$bit$MassageSeats = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Seats | _$bit$MassageSeats;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Seats) == 0) {
      _$missing.add(_$name$Seats);
    }
    if ((_$seen0 & _$bit$MassageSeats) == 0) {
      _$missing.add(_$name$MassageSeats);
    }
    throw CodableException(
      'Missing required fields for LuxurySedanVehicle: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for LuxurySedanVehicle
// =============================================================================
final class LuxurySedanVehicleCodable
    implements KeyedCodable<LuxurySedanVehicle> {
  const LuxurySedanVehicleCodable();

  @override
  LuxurySedanVehicle decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$LuxurySedanVehicleSchema._$keyOptions,
    );

    int? _$v$Seats;
    bool? _$v$MassageSeats;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$LuxurySedanVehicleSchema._$keyOptions)) {
        case _$LuxurySedanVehicleSchema._$key$Seats:
          if ((_$seen0 & _$LuxurySedanVehicleSchema._$bit$Seats) != 0) {
            throw const CodableException(
              'Duplicate field "seats"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Seats = _$keyed.readInt();
          _$seen0 |= _$LuxurySedanVehicleSchema._$bit$Seats;
        case _$LuxurySedanVehicleSchema._$key$MassageSeats:
          if ((_$seen0 & _$LuxurySedanVehicleSchema._$bit$MassageSeats) != 0) {
            throw const CodableException(
              'Duplicate field "massageSeats"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$MassageSeats = _$keyed.readBool();
          _$seen0 |= _$LuxurySedanVehicleSchema._$bit$MassageSeats;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$LuxurySedanVehicleSchema._$validate(_$seen0);

    return LuxurySedanVehicle(
      seats: _$v$Seats!,
      massageSeats: _$v$MassageSeats!,
    );
  }

  @override
  int encodedFieldCount(LuxurySedanVehicle _$instance) => 2;

  @override
  void encodeFields(LuxurySedanVehicle _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(
      _$LuxurySedanVehicleSchema._$name$Seats,
      _$instance.seats,
    );
    _$keyed.encodeBool(
      _$LuxurySedanVehicleSchema._$name$MassageSeats,
      _$instance.massageSeats,
    );
  }

  @override
  void encode(LuxurySedanVehicle _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Polymorphic Schema Descriptor for SealedWithEnumBranch
// =============================================================================
extension type const _$SealedWithEnumBranchSchema(int _value) {
  static const String _$discriminatorKey = 'branch';
  static const String _$subtype$ClassSealedBranch = 'classSealedBranch';
}

// =============================================================================
// 2. Companion Codable for SealedWithEnumBranch
// =============================================================================
final class SealedWithEnumBranchCodable
    implements KeyedCodable<SealedWithEnumBranch> {
  const SealedWithEnumBranchCodable();

  @override
  SealedWithEnumBranch decode(Decoder _$decoder) {
    final _$mapped = _$decoder.mapped();
    if (!_$mapped.containsKey(
          _$SealedWithEnumBranchSchema._$discriminatorKey,
        ) ||
        _$mapped.isNull(_$SealedWithEnumBranchSchema._$discriminatorKey)) {
      throw CodableException.missingKey(
        _$SealedWithEnumBranchSchema._$discriminatorKey,
      );
    }
    final _$discriminator = _$mapped.readString(
      _$SealedWithEnumBranchSchema._$discriminatorKey,
    );
    return switch (_$discriminator) {
      _$SealedWithEnumBranchSchema._$subtype$ClassSealedBranch =>
        const ClassSealedBranchCodable().decode(_$decoder),
      _ => throw CodableException.unknownSubtype(
        discriminatorKey: _$SealedWithEnumBranchSchema._$discriminatorKey,
        subtypeValue: _$discriminator,
      ),
    };
  }

  @override
  int encodedFieldCount(
    SealedWithEnumBranch _$instance,
  ) => switch (_$instance) {
    final ClassSealedBranch _$sub =>
      1 + const ClassSealedBranchCodable().encodedFieldCount(_$sub),
    _ => throw CodableException(
      'No registered subtype for ${_$instance.runtimeType} on discriminator "branch"',
      kind: CodableErrorKind.unknownSubtype,
      actualValue: _$instance,
    ),
  };

  @override
  void encodeFields(SealedWithEnumBranch _$instance, KeyedEncoder _$keyed) {
    switch (_$instance) {
      case final ClassSealedBranch _$sub:
        _$keyed.encodeString(
          _$SealedWithEnumBranchSchema._$discriminatorKey,
          _$SealedWithEnumBranchSchema._$subtype$ClassSealedBranch,
        );
        const ClassSealedBranchCodable().encodeFields(_$sub, _$keyed);
      default:
        throw CodableException(
          'No registered subtype for ${_$instance.runtimeType} on discriminator "branch"',
          kind: CodableErrorKind.unknownSubtype,
          actualValue: _$instance,
        );
    }
  }

  @override
  void encode(SealedWithEnumBranch _$instance, Encoder _$encoder) {
    switch (_$instance) {
      case final ClassSealedBranch _$sub:
        final _$keyed = _$encoder.keyed(
          length: 1 + const ClassSealedBranchCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$SealedWithEnumBranchSchema._$discriminatorKey,
          _$SealedWithEnumBranchSchema._$subtype$ClassSealedBranch,
        );
        const ClassSealedBranchCodable().encodeFields(_$sub, _$keyed);
      default:
        throw CodableException(
          'No registered subtype for ${_$instance.runtimeType} on discriminator "branch"',
          kind: CodableErrorKind.unknownSubtype,
          actualValue: _$instance,
        );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ClassSealedBranch
// =============================================================================
extension type const _$ClassSealedBranchSchema(int _value) {
  // String Name Constants
  static const String _$name$Label = 'label';

  // Key Indices for selectKeyIndex()
  static const int _$key$Label = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$ClassSealedBranchSchema._$name$Label,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Label = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Label;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Label) == 0) {
      _$missing.add(_$name$Label);
    }
    throw CodableException(
      'Missing required fields for ClassSealedBranch: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for ClassSealedBranch
// =============================================================================
final class ClassSealedBranchCodable
    implements KeyedCodable<ClassSealedBranch> {
  const ClassSealedBranchCodable();

  @override
  ClassSealedBranch decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$ClassSealedBranchSchema._$keyOptions,
    );

    String? _$v$Label;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ClassSealedBranchSchema._$keyOptions)) {
        case _$ClassSealedBranchSchema._$key$Label:
          if ((_$seen0 & _$ClassSealedBranchSchema._$bit$Label) != 0) {
            throw const CodableException(
              'Duplicate field "label"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Label = _$keyed.readString();
          _$seen0 |= _$ClassSealedBranchSchema._$bit$Label;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$ClassSealedBranchSchema._$validate(_$seen0);

    return ClassSealedBranch(_$v$Label!);
  }

  @override
  int encodedFieldCount(ClassSealedBranch _$instance) => 1;

  @override
  void encodeFields(ClassSealedBranch _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$ClassSealedBranchSchema._$name$Label,
      _$instance.label,
    );
  }

  @override
  void encode(ClassSealedBranch _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EncodeOnlyLeaf
// =============================================================================
extension type const _$EncodeOnlyLeafSchema(int _value) {
  // String Name Constants
  static const String _$name$Code = 'code';
}

// =============================================================================
// 2. Companion Codable for EncodeOnlyLeaf
// =============================================================================
final class EncodeOnlyLeafCodable implements KeyedEncodable<EncodeOnlyLeaf> {
  const EncodeOnlyLeafCodable();

  @override
  int encodedFieldCount(EncodeOnlyLeaf _$instance) => 1;

  @override
  void encodeFields(EncodeOnlyLeaf _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$EncodeOnlyLeafSchema._$name$Code, _$instance.code);
  }

  @override
  void encode(EncodeOnlyLeaf _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TightenedNumericSub
// =============================================================================
extension type const _$TightenedNumericSubSchema(int _value) {
  // String Name Constants
  static const String _$name$Number = 'number';

  // Key Indices for selectKeyIndex()
  static const int _$key$Number = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$TightenedNumericSubSchema._$name$Number,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Number = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Number;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Number) == 0) {
      _$missing.add(_$name$Number);
    }
    throw CodableException(
      'Missing required fields for TightenedNumericSub: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for TightenedNumericSub
// =============================================================================
final class TightenedNumericSubCodable<T extends num>
    implements KeyedCodable<TightenedNumericSub<T>> {
  final Codable<T> _$t;

  const TightenedNumericSubCodable(this._$t);

  @override
  TightenedNumericSub<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TightenedNumericSubSchema._$keyOptions,
    );

    T? _$v$Number;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$TightenedNumericSubSchema._$keyOptions,
      )) {
        case _$TightenedNumericSubSchema._$key$Number:
          if ((_$seen0 & _$TightenedNumericSubSchema._$bit$Number) != 0) {
            throw const CodableException(
              'Duplicate field "number"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Number = _$keyed.decodeValue(this._$t);
          _$seen0 |= _$TightenedNumericSubSchema._$bit$Number;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$TightenedNumericSubSchema._$validate(_$seen0);

    return TightenedNumericSub<T>(_$v$Number!);
  }

  @override
  int encodedFieldCount(TightenedNumericSub<T> _$instance) => 1;

  @override
  void encodeFields(TightenedNumericSub<T> _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$TightenedNumericSubSchema._$name$Number,
      _$instance.number,
      this._$t,
    );
  }

  @override
  void encode(TightenedNumericSub<T> _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for WideModel35
// =============================================================================
extension type const _$WideModel35Schema(int _value) {
  // String Name Constants
  static const String _$name$F00 = 'f00';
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
  static const String _$name$F21 = 'f21';
  static const String _$name$F22 = 'f22';
  static const String _$name$F23 = 'f23';
  static const String _$name$F24 = 'f24';
  static const String _$name$F25 = 'f25';
  static const String _$name$F26 = 'f26';
  static const String _$name$F27 = 'f27';
  static const String _$name$F28 = 'f28';
  static const String _$name$F29 = 'f29';
  static const String _$name$F30 = 'f30';
  static const String _$name$F31 = 'f31';
  static const String _$name$F32 = 'f32';
  static const String _$name$F33 = 'f33';
  static const String _$name$F34 = 'f34';

  // Key Indices for selectKeyIndex()
  static const int _$key$F00 = 0;
  static const int _$key$F01 = 1;
  static const int _$key$F02 = 2;
  static const int _$key$F03 = 3;
  static const int _$key$F04 = 4;
  static const int _$key$F05 = 5;
  static const int _$key$F06 = 6;
  static const int _$key$F07 = 7;
  static const int _$key$F08 = 8;
  static const int _$key$F09 = 9;
  static const int _$key$F10 = 10;
  static const int _$key$F11 = 11;
  static const int _$key$F12 = 12;
  static const int _$key$F13 = 13;
  static const int _$key$F14 = 14;
  static const int _$key$F15 = 15;
  static const int _$key$F16 = 16;
  static const int _$key$F17 = 17;
  static const int _$key$F18 = 18;
  static const int _$key$F19 = 19;
  static const int _$key$F20 = 20;
  static const int _$key$F21 = 21;
  static const int _$key$F22 = 22;
  static const int _$key$F23 = 23;
  static const int _$key$F24 = 24;
  static const int _$key$F25 = 25;
  static const int _$key$F26 = 26;
  static const int _$key$F27 = 27;
  static const int _$key$F28 = 28;
  static const int _$key$F29 = 29;
  static const int _$key$F30 = 30;
  static const int _$key$F31 = 31;
  static const int _$key$F32 = 32;
  static const int _$key$F33 = 33;
  static const int _$key$F34 = 34;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$WideModel35Schema._$name$F00,
    _$WideModel35Schema._$name$F01,
    _$WideModel35Schema._$name$F02,
    _$WideModel35Schema._$name$F03,
    _$WideModel35Schema._$name$F04,
    _$WideModel35Schema._$name$F05,
    _$WideModel35Schema._$name$F06,
    _$WideModel35Schema._$name$F07,
    _$WideModel35Schema._$name$F08,
    _$WideModel35Schema._$name$F09,
    _$WideModel35Schema._$name$F10,
    _$WideModel35Schema._$name$F11,
    _$WideModel35Schema._$name$F12,
    _$WideModel35Schema._$name$F13,
    _$WideModel35Schema._$name$F14,
    _$WideModel35Schema._$name$F15,
    _$WideModel35Schema._$name$F16,
    _$WideModel35Schema._$name$F17,
    _$WideModel35Schema._$name$F18,
    _$WideModel35Schema._$name$F19,
    _$WideModel35Schema._$name$F20,
    _$WideModel35Schema._$name$F21,
    _$WideModel35Schema._$name$F22,
    _$WideModel35Schema._$name$F23,
    _$WideModel35Schema._$name$F24,
    _$WideModel35Schema._$name$F25,
    _$WideModel35Schema._$name$F26,
    _$WideModel35Schema._$name$F27,
    _$WideModel35Schema._$name$F28,
    _$WideModel35Schema._$name$F29,
    _$WideModel35Schema._$name$F30,
    _$WideModel35Schema._$name$F31,
    _$WideModel35Schema._$name$F32,
    _$WideModel35Schema._$name$F33,
    _$WideModel35Schema._$name$F34,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$F00 = 1 << 0;
  static const int _$bit$F01 = 1 << 1;
  static const int _$bit$F02 = 1 << 2;
  static const int _$bit$F03 = 1 << 3;
  static const int _$bit$F04 = 1 << 4;
  static const int _$bit$F05 = 1 << 5;
  static const int _$bit$F06 = 1 << 6;
  static const int _$bit$F07 = 1 << 7;
  static const int _$bit$F08 = 1 << 8;
  static const int _$bit$F09 = 1 << 9;
  static const int _$bit$F10 = 1 << 10;
  static const int _$bit$F11 = 1 << 11;
  static const int _$bit$F12 = 1 << 12;
  static const int _$bit$F13 = 1 << 13;
  static const int _$bit$F14 = 1 << 14;
  static const int _$bit$F15 = 1 << 15;
  static const int _$bit$F16 = 1 << 16;
  static const int _$bit$F17 = 1 << 17;
  static const int _$bit$F18 = 1 << 18;
  static const int _$bit$F19 = 1 << 19;
  static const int _$bit$F20 = 1 << 20;
  static const int _$bit$F21 = 1 << 21;
  static const int _$bit$F22 = 1 << 22;
  static const int _$bit$F23 = 1 << 23;
  static const int _$bit$F24 = 1 << 24;
  static const int _$bit$F25 = 1 << 25;
  static const int _$bit$F26 = 1 << 26;
  static const int _$bit$F27 = 1 << 27;
  static const int _$bit$F28 = 1 << 28;
  static const int _$bit$F29 = 1 << 29;
  static const int _$bit$F30 = 1 << 0;
  static const int _$bit$F31 = 1 << 1;
  static const int _$bit$F32 = 1 << 2;
  static const int _$bit$F33 = 1 << 3;
  static const int _$bit$F34 = 1 << 4;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$F00 |
      _$bit$F01 |
      _$bit$F02 |
      _$bit$F03 |
      _$bit$F04 |
      _$bit$F05 |
      _$bit$F06 |
      _$bit$F07 |
      _$bit$F08 |
      _$bit$F09 |
      _$bit$F10 |
      _$bit$F11 |
      _$bit$F12 |
      _$bit$F13 |
      _$bit$F14 |
      _$bit$F15 |
      _$bit$F16 |
      _$bit$F17 |
      _$bit$F18 |
      _$bit$F19 |
      _$bit$F20 |
      _$bit$F21 |
      _$bit$F22 |
      _$bit$F23 |
      _$bit$F24 |
      _$bit$F25 |
      _$bit$F26 |
      _$bit$F27 |
      _$bit$F28 |
      _$bit$F29;
  static const int _$golden1 =
      _$bit$F30 | _$bit$F31 | _$bit$F32 | _$bit$F33 | _$bit$F34;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0, int _$seen1) {
    if ((_$seen0 & _$golden0) != _$golden0 ||
        (_$seen1 & _$golden1) != _$golden1) {
      _$throwMissingFields(_$seen0, _$seen1);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0, int _$seen1) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$F00) == 0) {
      _$missing.add(_$name$F00);
    }
    if ((_$seen0 & _$bit$F01) == 0) {
      _$missing.add(_$name$F01);
    }
    if ((_$seen0 & _$bit$F02) == 0) {
      _$missing.add(_$name$F02);
    }
    if ((_$seen0 & _$bit$F03) == 0) {
      _$missing.add(_$name$F03);
    }
    if ((_$seen0 & _$bit$F04) == 0) {
      _$missing.add(_$name$F04);
    }
    if ((_$seen0 & _$bit$F05) == 0) {
      _$missing.add(_$name$F05);
    }
    if ((_$seen0 & _$bit$F06) == 0) {
      _$missing.add(_$name$F06);
    }
    if ((_$seen0 & _$bit$F07) == 0) {
      _$missing.add(_$name$F07);
    }
    if ((_$seen0 & _$bit$F08) == 0) {
      _$missing.add(_$name$F08);
    }
    if ((_$seen0 & _$bit$F09) == 0) {
      _$missing.add(_$name$F09);
    }
    if ((_$seen0 & _$bit$F10) == 0) {
      _$missing.add(_$name$F10);
    }
    if ((_$seen0 & _$bit$F11) == 0) {
      _$missing.add(_$name$F11);
    }
    if ((_$seen0 & _$bit$F12) == 0) {
      _$missing.add(_$name$F12);
    }
    if ((_$seen0 & _$bit$F13) == 0) {
      _$missing.add(_$name$F13);
    }
    if ((_$seen0 & _$bit$F14) == 0) {
      _$missing.add(_$name$F14);
    }
    if ((_$seen0 & _$bit$F15) == 0) {
      _$missing.add(_$name$F15);
    }
    if ((_$seen0 & _$bit$F16) == 0) {
      _$missing.add(_$name$F16);
    }
    if ((_$seen0 & _$bit$F17) == 0) {
      _$missing.add(_$name$F17);
    }
    if ((_$seen0 & _$bit$F18) == 0) {
      _$missing.add(_$name$F18);
    }
    if ((_$seen0 & _$bit$F19) == 0) {
      _$missing.add(_$name$F19);
    }
    if ((_$seen0 & _$bit$F20) == 0) {
      _$missing.add(_$name$F20);
    }
    if ((_$seen0 & _$bit$F21) == 0) {
      _$missing.add(_$name$F21);
    }
    if ((_$seen0 & _$bit$F22) == 0) {
      _$missing.add(_$name$F22);
    }
    if ((_$seen0 & _$bit$F23) == 0) {
      _$missing.add(_$name$F23);
    }
    if ((_$seen0 & _$bit$F24) == 0) {
      _$missing.add(_$name$F24);
    }
    if ((_$seen0 & _$bit$F25) == 0) {
      _$missing.add(_$name$F25);
    }
    if ((_$seen0 & _$bit$F26) == 0) {
      _$missing.add(_$name$F26);
    }
    if ((_$seen0 & _$bit$F27) == 0) {
      _$missing.add(_$name$F27);
    }
    if ((_$seen0 & _$bit$F28) == 0) {
      _$missing.add(_$name$F28);
    }
    if ((_$seen0 & _$bit$F29) == 0) {
      _$missing.add(_$name$F29);
    }
    if ((_$seen1 & _$bit$F30) == 0) {
      _$missing.add(_$name$F30);
    }
    if ((_$seen1 & _$bit$F31) == 0) {
      _$missing.add(_$name$F31);
    }
    if ((_$seen1 & _$bit$F32) == 0) {
      _$missing.add(_$name$F32);
    }
    if ((_$seen1 & _$bit$F33) == 0) {
      _$missing.add(_$name$F33);
    }
    if ((_$seen1 & _$bit$F34) == 0) {
      _$missing.add(_$name$F34);
    }
    throw CodableException(
      'Missing required fields for WideModel35: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for WideModel35
// =============================================================================
final class WideModel35Codable implements KeyedCodable<WideModel35> {
  const WideModel35Codable();

  @override
  WideModel35 decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$WideModel35Schema._$keyOptions);

    int? _$v$F00;
    int? _$v$F01;
    int? _$v$F02;
    int? _$v$F03;
    int? _$v$F04;
    int? _$v$F05;
    int? _$v$F06;
    int? _$v$F07;
    int? _$v$F08;
    int? _$v$F09;
    int? _$v$F10;
    int? _$v$F11;
    int? _$v$F12;
    int? _$v$F13;
    int? _$v$F14;
    int? _$v$F15;
    int? _$v$F16;
    int? _$v$F17;
    int? _$v$F18;
    int? _$v$F19;
    int? _$v$F20;
    int? _$v$F21;
    int? _$v$F22;
    int? _$v$F23;
    int? _$v$F24;
    int? _$v$F25;
    int? _$v$F26;
    int? _$v$F27;
    int? _$v$F28;
    int? _$v$F29;
    int? _$v$F30;
    int? _$v$F31;
    int? _$v$F32;
    int? _$v$F33;
    int? _$v$F34;
    var _$seen0 = 0;
    var _$seen1 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$WideModel35Schema._$keyOptions)) {
        case _$WideModel35Schema._$key$F00:
          if ((_$seen0 & _$WideModel35Schema._$bit$F00) != 0) {
            throw const CodableException(
              'Duplicate field "f00"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F00 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F00;
        case _$WideModel35Schema._$key$F01:
          if ((_$seen0 & _$WideModel35Schema._$bit$F01) != 0) {
            throw const CodableException(
              'Duplicate field "f01"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F01 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F01;
        case _$WideModel35Schema._$key$F02:
          if ((_$seen0 & _$WideModel35Schema._$bit$F02) != 0) {
            throw const CodableException(
              'Duplicate field "f02"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F02 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F02;
        case _$WideModel35Schema._$key$F03:
          if ((_$seen0 & _$WideModel35Schema._$bit$F03) != 0) {
            throw const CodableException(
              'Duplicate field "f03"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F03 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F03;
        case _$WideModel35Schema._$key$F04:
          if ((_$seen0 & _$WideModel35Schema._$bit$F04) != 0) {
            throw const CodableException(
              'Duplicate field "f04"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F04 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F04;
        case _$WideModel35Schema._$key$F05:
          if ((_$seen0 & _$WideModel35Schema._$bit$F05) != 0) {
            throw const CodableException(
              'Duplicate field "f05"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F05 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F05;
        case _$WideModel35Schema._$key$F06:
          if ((_$seen0 & _$WideModel35Schema._$bit$F06) != 0) {
            throw const CodableException(
              'Duplicate field "f06"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F06 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F06;
        case _$WideModel35Schema._$key$F07:
          if ((_$seen0 & _$WideModel35Schema._$bit$F07) != 0) {
            throw const CodableException(
              'Duplicate field "f07"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F07 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F07;
        case _$WideModel35Schema._$key$F08:
          if ((_$seen0 & _$WideModel35Schema._$bit$F08) != 0) {
            throw const CodableException(
              'Duplicate field "f08"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F08 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F08;
        case _$WideModel35Schema._$key$F09:
          if ((_$seen0 & _$WideModel35Schema._$bit$F09) != 0) {
            throw const CodableException(
              'Duplicate field "f09"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F09 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F09;
        case _$WideModel35Schema._$key$F10:
          if ((_$seen0 & _$WideModel35Schema._$bit$F10) != 0) {
            throw const CodableException(
              'Duplicate field "f10"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F10 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F10;
        case _$WideModel35Schema._$key$F11:
          if ((_$seen0 & _$WideModel35Schema._$bit$F11) != 0) {
            throw const CodableException(
              'Duplicate field "f11"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F11 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F11;
        case _$WideModel35Schema._$key$F12:
          if ((_$seen0 & _$WideModel35Schema._$bit$F12) != 0) {
            throw const CodableException(
              'Duplicate field "f12"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F12 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F12;
        case _$WideModel35Schema._$key$F13:
          if ((_$seen0 & _$WideModel35Schema._$bit$F13) != 0) {
            throw const CodableException(
              'Duplicate field "f13"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F13 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F13;
        case _$WideModel35Schema._$key$F14:
          if ((_$seen0 & _$WideModel35Schema._$bit$F14) != 0) {
            throw const CodableException(
              'Duplicate field "f14"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F14 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F14;
        case _$WideModel35Schema._$key$F15:
          if ((_$seen0 & _$WideModel35Schema._$bit$F15) != 0) {
            throw const CodableException(
              'Duplicate field "f15"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F15 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F15;
        case _$WideModel35Schema._$key$F16:
          if ((_$seen0 & _$WideModel35Schema._$bit$F16) != 0) {
            throw const CodableException(
              'Duplicate field "f16"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F16 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F16;
        case _$WideModel35Schema._$key$F17:
          if ((_$seen0 & _$WideModel35Schema._$bit$F17) != 0) {
            throw const CodableException(
              'Duplicate field "f17"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F17 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F17;
        case _$WideModel35Schema._$key$F18:
          if ((_$seen0 & _$WideModel35Schema._$bit$F18) != 0) {
            throw const CodableException(
              'Duplicate field "f18"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F18 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F18;
        case _$WideModel35Schema._$key$F19:
          if ((_$seen0 & _$WideModel35Schema._$bit$F19) != 0) {
            throw const CodableException(
              'Duplicate field "f19"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F19 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F19;
        case _$WideModel35Schema._$key$F20:
          if ((_$seen0 & _$WideModel35Schema._$bit$F20) != 0) {
            throw const CodableException(
              'Duplicate field "f20"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F20 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F20;
        case _$WideModel35Schema._$key$F21:
          if ((_$seen0 & _$WideModel35Schema._$bit$F21) != 0) {
            throw const CodableException(
              'Duplicate field "f21"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F21 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F21;
        case _$WideModel35Schema._$key$F22:
          if ((_$seen0 & _$WideModel35Schema._$bit$F22) != 0) {
            throw const CodableException(
              'Duplicate field "f22"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F22 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F22;
        case _$WideModel35Schema._$key$F23:
          if ((_$seen0 & _$WideModel35Schema._$bit$F23) != 0) {
            throw const CodableException(
              'Duplicate field "f23"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F23 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F23;
        case _$WideModel35Schema._$key$F24:
          if ((_$seen0 & _$WideModel35Schema._$bit$F24) != 0) {
            throw const CodableException(
              'Duplicate field "f24"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F24 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F24;
        case _$WideModel35Schema._$key$F25:
          if ((_$seen0 & _$WideModel35Schema._$bit$F25) != 0) {
            throw const CodableException(
              'Duplicate field "f25"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F25 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F25;
        case _$WideModel35Schema._$key$F26:
          if ((_$seen0 & _$WideModel35Schema._$bit$F26) != 0) {
            throw const CodableException(
              'Duplicate field "f26"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F26 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F26;
        case _$WideModel35Schema._$key$F27:
          if ((_$seen0 & _$WideModel35Schema._$bit$F27) != 0) {
            throw const CodableException(
              'Duplicate field "f27"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F27 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F27;
        case _$WideModel35Schema._$key$F28:
          if ((_$seen0 & _$WideModel35Schema._$bit$F28) != 0) {
            throw const CodableException(
              'Duplicate field "f28"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F28 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F28;
        case _$WideModel35Schema._$key$F29:
          if ((_$seen0 & _$WideModel35Schema._$bit$F29) != 0) {
            throw const CodableException(
              'Duplicate field "f29"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F29 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F29;
        case _$WideModel35Schema._$key$F30:
          if ((_$seen1 & _$WideModel35Schema._$bit$F30) != 0) {
            throw const CodableException(
              'Duplicate field "f30"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F30 = _$keyed.readInt();
          _$seen1 |= _$WideModel35Schema._$bit$F30;
        case _$WideModel35Schema._$key$F31:
          if ((_$seen1 & _$WideModel35Schema._$bit$F31) != 0) {
            throw const CodableException(
              'Duplicate field "f31"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F31 = _$keyed.readInt();
          _$seen1 |= _$WideModel35Schema._$bit$F31;
        case _$WideModel35Schema._$key$F32:
          if ((_$seen1 & _$WideModel35Schema._$bit$F32) != 0) {
            throw const CodableException(
              'Duplicate field "f32"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F32 = _$keyed.readInt();
          _$seen1 |= _$WideModel35Schema._$bit$F32;
        case _$WideModel35Schema._$key$F33:
          if ((_$seen1 & _$WideModel35Schema._$bit$F33) != 0) {
            throw const CodableException(
              'Duplicate field "f33"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F33 = _$keyed.readInt();
          _$seen1 |= _$WideModel35Schema._$bit$F33;
        case _$WideModel35Schema._$key$F34:
          if ((_$seen1 & _$WideModel35Schema._$bit$F34) != 0) {
            throw const CodableException(
              'Duplicate field "f34"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$F34 = _$keyed.readInt();
          _$seen1 |= _$WideModel35Schema._$bit$F34;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$WideModel35Schema._$validate(_$seen0, _$seen1);

    return WideModel35(
      f00: _$v$F00!,
      f01: _$v$F01!,
      f02: _$v$F02!,
      f03: _$v$F03!,
      f04: _$v$F04!,
      f05: _$v$F05!,
      f06: _$v$F06!,
      f07: _$v$F07!,
      f08: _$v$F08!,
      f09: _$v$F09!,
      f10: _$v$F10!,
      f11: _$v$F11!,
      f12: _$v$F12!,
      f13: _$v$F13!,
      f14: _$v$F14!,
      f15: _$v$F15!,
      f16: _$v$F16!,
      f17: _$v$F17!,
      f18: _$v$F18!,
      f19: _$v$F19!,
      f20: _$v$F20!,
      f21: _$v$F21!,
      f22: _$v$F22!,
      f23: _$v$F23!,
      f24: _$v$F24!,
      f25: _$v$F25!,
      f26: _$v$F26!,
      f27: _$v$F27!,
      f28: _$v$F28!,
      f29: _$v$F29!,
      f30: _$v$F30!,
      f31: _$v$F31!,
      f32: _$v$F32!,
      f33: _$v$F33!,
      f34: _$v$F34!,
    );
  }

  @override
  int encodedFieldCount(WideModel35 _$instance) => 35;

  @override
  void encodeFields(WideModel35 _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$WideModel35Schema._$name$F00, _$instance.f00);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F01, _$instance.f01);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F02, _$instance.f02);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F03, _$instance.f03);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F04, _$instance.f04);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F05, _$instance.f05);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F06, _$instance.f06);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F07, _$instance.f07);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F08, _$instance.f08);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F09, _$instance.f09);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F10, _$instance.f10);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F11, _$instance.f11);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F12, _$instance.f12);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F13, _$instance.f13);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F14, _$instance.f14);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F15, _$instance.f15);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F16, _$instance.f16);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F17, _$instance.f17);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F18, _$instance.f18);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F19, _$instance.f19);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F20, _$instance.f20);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F21, _$instance.f21);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F22, _$instance.f22);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F23, _$instance.f23);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F24, _$instance.f24);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F25, _$instance.f25);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F26, _$instance.f26);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F27, _$instance.f27);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F28, _$instance.f28);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F29, _$instance.f29);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F30, _$instance.f30);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F31, _$instance.f31);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F32, _$instance.f32);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F33, _$instance.f33);
    _$keyed.encodeInt(_$WideModel35Schema._$name$F34, _$instance.f34);
  }

  @override
  void encode(WideModel35 _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 35));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ParameterizedCodecModel
// =============================================================================
extension type const _$ParameterizedCodecModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Score = 'score';
  static const String _$name$Level = 'level';

  // Key Indices for selectKeyIndex()
  static const int _$key$Score = 0;
  static const int _$key$Level = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$ParameterizedCodecModelSchema._$name$Score,
    _$ParameterizedCodecModelSchema._$name$Level,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Score = 1 << 0;
  static const int _$bit$Level = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Score | _$bit$Level;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Score) == 0) {
      _$missing.add(_$name$Score);
    }
    if ((_$seen0 & _$bit$Level) == 0) {
      _$missing.add(_$name$Level);
    }
    throw CodableException(
      'Missing required fields for ParameterizedCodecModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for ParameterizedCodecModel
// =============================================================================
final class ParameterizedCodecModelCodable
    implements KeyedCodable<ParameterizedCodecModel> {
  const ParameterizedCodecModelCodable();

  @override
  ParameterizedCodecModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$ParameterizedCodecModelSchema._$keyOptions,
    );

    int? _$v$Score;
    int? _$v$Level;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$ParameterizedCodecModelSchema._$keyOptions,
      )) {
        case _$ParameterizedCodecModelSchema._$key$Score:
          if ((_$seen0 & _$ParameterizedCodecModelSchema._$bit$Score) != 0) {
            throw const CodableException(
              'Duplicate field "score"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Score = _$keyed.decodeValue(
            const ClampedIntCodec(1, 100, offset: 5),
          );
          _$seen0 |= _$ParameterizedCodecModelSchema._$bit$Score;
        case _$ParameterizedCodecModelSchema._$key$Level:
          if ((_$seen0 & _$ParameterizedCodecModelSchema._$bit$Level) != 0) {
            throw const CodableException(
              'Duplicate field "level"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Level = _$keyed.decodeValue(alt.kAltClampedIntCodec);
          _$seen0 |= _$ParameterizedCodecModelSchema._$bit$Level;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$ParameterizedCodecModelSchema._$validate(_$seen0);

    return ParameterizedCodecModel(score: _$v$Score!, level: _$v$Level!);
  }

  @override
  int encodedFieldCount(ParameterizedCodecModel _$instance) => 2;

  @override
  void encodeFields(ParameterizedCodecModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$ParameterizedCodecModelSchema._$name$Score,
      _$instance.score,
      const ClampedIntCodec(1, 100, offset: 5),
    );
    _$keyed.encodeValue(
      _$ParameterizedCodecModelSchema._$name$Level,
      _$instance.level,
      alt.kAltClampedIntCodec,
    );
  }

  @override
  void encode(ParameterizedCodecModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CollidingIdentifiersModel
// =============================================================================
extension type const _$CollidingIdentifiersModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Seen = 'seen';
  static const String _$name$Keyed = 'keyed';
  static const String _$name$Decoder = 'decoder';
  static const String _$name$Encoder = 'encoder';
  static const String _$name$Instance = 'instance';
  static const String _$name$Options = 'options';
  static const String _$name$KeyOptions = 'keyOptions';
  static const String _$name$None = 'none';
  static const String _$name$Golden = 'golden';
  static const String _$name$Validate = 'validate';
  static const String _$name$M = 'm';
  static const String _$name$K = 'k';
  static const String _$name$Key = 'key';
  static const String _$name$L = 'l';
  static const String _$name$U = 'u';
  static const String _$name$S = 's';
  static const String _$name$EnumIndex = 'enumIndex';
  static const String _$name$Count = 'count';

  // Key Indices for selectKeyIndex()
  static const int _$key$Seen = 0;
  static const int _$key$Keyed = 1;
  static const int _$key$Decoder = 2;
  static const int _$key$Encoder = 3;
  static const int _$key$Instance = 4;
  static const int _$key$Options = 5;
  static const int _$key$KeyOptions = 6;
  static const int _$key$None = 7;
  static const int _$key$Golden = 8;
  static const int _$key$Validate = 9;
  static const int _$key$M = 10;
  static const int _$key$K = 11;
  static const int _$key$Key = 12;
  static const int _$key$L = 13;
  static const int _$key$U = 14;
  static const int _$key$S = 15;
  static const int _$key$EnumIndex = 16;
  static const int _$key$Count = 17;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CollidingIdentifiersModelSchema._$name$Seen,
    _$CollidingIdentifiersModelSchema._$name$Keyed,
    _$CollidingIdentifiersModelSchema._$name$Decoder,
    _$CollidingIdentifiersModelSchema._$name$Encoder,
    _$CollidingIdentifiersModelSchema._$name$Instance,
    _$CollidingIdentifiersModelSchema._$name$Options,
    _$CollidingIdentifiersModelSchema._$name$KeyOptions,
    _$CollidingIdentifiersModelSchema._$name$None,
    _$CollidingIdentifiersModelSchema._$name$Golden,
    _$CollidingIdentifiersModelSchema._$name$Validate,
    _$CollidingIdentifiersModelSchema._$name$M,
    _$CollidingIdentifiersModelSchema._$name$K,
    _$CollidingIdentifiersModelSchema._$name$Key,
    _$CollidingIdentifiersModelSchema._$name$L,
    _$CollidingIdentifiersModelSchema._$name$U,
    _$CollidingIdentifiersModelSchema._$name$S,
    _$CollidingIdentifiersModelSchema._$name$EnumIndex,
    _$CollidingIdentifiersModelSchema._$name$Count,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Seen = 1 << 0;
  static const int _$bit$Keyed = 1 << 1;
  static const int _$bit$Decoder = 1 << 2;
  static const int _$bit$Encoder = 1 << 3;
  static const int _$bit$Instance = 1 << 4;
  static const int _$bit$Options = 1 << 5;
  static const int _$bit$KeyOptions = 1 << 6;
  static const int _$bit$None = 1 << 7;
  static const int _$bit$Golden = 1 << 8;
  static const int _$bit$Validate = 1 << 9;
  static const int _$bit$M = 1 << 10;
  static const int _$bit$K = 1 << 11;
  static const int _$bit$Key = 1 << 12;
  static const int _$bit$L = 1 << 13;
  static const int _$bit$U = 1 << 14;
  static const int _$bit$S = 1 << 15;
  static const int _$bit$EnumIndex = 1 << 16;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$Seen |
      _$bit$Keyed |
      _$bit$Decoder |
      _$bit$Encoder |
      _$bit$Instance |
      _$bit$Options |
      _$bit$KeyOptions |
      _$bit$None |
      _$bit$Golden |
      _$bit$Validate |
      _$bit$M |
      _$bit$K |
      _$bit$Key |
      _$bit$L |
      _$bit$U |
      _$bit$S |
      _$bit$EnumIndex;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Seen) == 0) {
      _$missing.add(_$name$Seen);
    }
    if ((_$seen0 & _$bit$Keyed) == 0) {
      _$missing.add(_$name$Keyed);
    }
    if ((_$seen0 & _$bit$Decoder) == 0) {
      _$missing.add(_$name$Decoder);
    }
    if ((_$seen0 & _$bit$Encoder) == 0) {
      _$missing.add(_$name$Encoder);
    }
    if ((_$seen0 & _$bit$Instance) == 0) {
      _$missing.add(_$name$Instance);
    }
    if ((_$seen0 & _$bit$Options) == 0) {
      _$missing.add(_$name$Options);
    }
    if ((_$seen0 & _$bit$KeyOptions) == 0) {
      _$missing.add(_$name$KeyOptions);
    }
    if ((_$seen0 & _$bit$None) == 0) {
      _$missing.add(_$name$None);
    }
    if ((_$seen0 & _$bit$Golden) == 0) {
      _$missing.add(_$name$Golden);
    }
    if ((_$seen0 & _$bit$Validate) == 0) {
      _$missing.add(_$name$Validate);
    }
    if ((_$seen0 & _$bit$M) == 0) {
      _$missing.add(_$name$M);
    }
    if ((_$seen0 & _$bit$K) == 0) {
      _$missing.add(_$name$K);
    }
    if ((_$seen0 & _$bit$Key) == 0) {
      _$missing.add(_$name$Key);
    }
    if ((_$seen0 & _$bit$L) == 0) {
      _$missing.add(_$name$L);
    }
    if ((_$seen0 & _$bit$U) == 0) {
      _$missing.add(_$name$U);
    }
    if ((_$seen0 & _$bit$S) == 0) {
      _$missing.add(_$name$S);
    }
    if ((_$seen0 & _$bit$EnumIndex) == 0) {
      _$missing.add(_$name$EnumIndex);
    }
    throw CodableException(
      'Missing required fields for CollidingIdentifiersModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);
}

// =============================================================================
// 2. Companion Codable for CollidingIdentifiersModel
// =============================================================================
final class CollidingIdentifiersModelCodable
    implements KeyedCodable<CollidingIdentifiersModel> {
  const CollidingIdentifiersModelCodable();

  @override
  CollidingIdentifiersModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CollidingIdentifiersModelSchema._$keyOptions,
    );

    int? _$v$Seen;
    String? _$v$Keyed;
    String? _$v$Decoder;
    String? _$v$Encoder;
    String? _$v$Instance;
    String? _$v$Options;
    String? _$v$KeyOptions;
    String? _$v$None;
    String? _$v$Golden;
    String? _$v$Validate;
    Map<String, int>? _$v$M;
    Map<String, String>? _$v$K;
    String? _$v$Key;
    List<List<int>>? _$v$L;
    List<int>? _$v$U;
    Set<String>? _$v$S;
    UserRole? _$v$EnumIndex;
    int? _$v$Count;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$CollidingIdentifiersModelSchema._$keyOptions,
      )) {
        case _$CollidingIdentifiersModelSchema._$key$Seen:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$Seen) != 0) {
            throw const CodableException(
              'Duplicate field "seen"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Seen = _$keyed.readInt();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$Seen;
        case _$CollidingIdentifiersModelSchema._$key$Keyed:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$Keyed) != 0) {
            throw const CodableException(
              'Duplicate field "keyed"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Keyed = _$keyed.readString();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$Keyed;
        case _$CollidingIdentifiersModelSchema._$key$Decoder:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$Decoder) !=
              0) {
            throw const CodableException(
              'Duplicate field "decoder"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Decoder = _$keyed.readString();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$Decoder;
        case _$CollidingIdentifiersModelSchema._$key$Encoder:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$Encoder) !=
              0) {
            throw const CodableException(
              'Duplicate field "encoder"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Encoder = _$keyed.readString();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$Encoder;
        case _$CollidingIdentifiersModelSchema._$key$Instance:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$Instance) !=
              0) {
            throw const CodableException(
              'Duplicate field "instance"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Instance = _$keyed.readString();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$Instance;
        case _$CollidingIdentifiersModelSchema._$key$Options:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$Options) !=
              0) {
            throw const CodableException(
              'Duplicate field "options"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Options = _$keyed.readString();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$Options;
        case _$CollidingIdentifiersModelSchema._$key$KeyOptions:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$KeyOptions) !=
              0) {
            throw const CodableException(
              'Duplicate field "keyOptions"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$KeyOptions = _$keyed.readString();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$KeyOptions;
        case _$CollidingIdentifiersModelSchema._$key$None:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$None) != 0) {
            throw const CodableException(
              'Duplicate field "none"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$None = _$keyed.readString();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$None;
        case _$CollidingIdentifiersModelSchema._$key$Golden:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$Golden) != 0) {
            throw const CodableException(
              'Duplicate field "golden"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Golden = _$keyed.readString();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$Golden;
        case _$CollidingIdentifiersModelSchema._$key$Validate:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$Validate) !=
              0) {
            throw const CodableException(
              'Duplicate field "validate"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Validate = _$keyed.readString();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$Validate;
        case _$CollidingIdentifiersModelSchema._$key$M:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$M) != 0) {
            throw const CodableException(
              'Duplicate field "m"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, int>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readInt();
            }
            _$v$M = _$m;
          }
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$M;
        case _$CollidingIdentifiersModelSchema._$key$K:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$K) != 0) {
            throw const CodableException(
              'Duplicate field "k"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, String>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readString();
            }
            _$v$K = _$m;
          }
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$K;
        case _$CollidingIdentifiersModelSchema._$key$Key:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$Key) != 0) {
            throw const CodableException(
              'Duplicate field "key"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Key = _$keyed.readString();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$Key;
        case _$CollidingIdentifiersModelSchema._$key$L:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$L) != 0) {
            throw const CodableException(
              'Duplicate field "l"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<int>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeIntList());
            }
            _$v$L = _$l;
          }
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$L;
        case _$CollidingIdentifiersModelSchema._$key$U:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$U) != 0) {
            throw const CodableException(
              'Duplicate field "u"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$U = _$keyed.decodeIntList();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$U;
        case _$CollidingIdentifiersModelSchema._$key$S:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$S) != 0) {
            throw const CodableException(
              'Duplicate field "s"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$S = _$keyed.decodeStringList().toSet();
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$S;
        case _$CollidingIdentifiersModelSchema._$key$EnumIndex:
          if ((_$seen0 & _$CollidingIdentifiersModelSchema._$bit$EnumIndex) !=
              0) {
            throw const CodableException(
              'Duplicate field "enumIndex"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          final _$enumIndex = _$keyed.selectStringIndex(
            _$CollidingIdentifiersModelSchema._$enum$UserRole,
          );
          if (_$enumIndex >= 0 && _$enumIndex < UserRole.values.length) {
            _$v$EnumIndex = UserRole.values[_$enumIndex];
          } else {
            throw const CodableException(
              'Unknown UserRole value',
              kind: CodableErrorKind.invalidValue,
            );
          }
          _$seen0 |= _$CollidingIdentifiersModelSchema._$bit$EnumIndex;
        case _$CollidingIdentifiersModelSchema._$key$Count:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Count = null;
          } else {
            _$v$Count = _$keyed.readInt();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CollidingIdentifiersModelSchema._$validate(_$seen0);

    return CollidingIdentifiersModel(
      seen: _$v$Seen!,
      keyed: _$v$Keyed!,
      decoder: _$v$Decoder!,
      encoder: _$v$Encoder!,
      instance: _$v$Instance!,
      options: _$v$Options!,
      keyOptions: _$v$KeyOptions!,
      none: _$v$None!,
      golden: _$v$Golden!,
      validate: _$v$Validate!,
      m: _$v$M!,
      k: _$v$K!,
      key: _$v$Key!,
      l: _$v$L!,
      u: _$v$U!,
      s: _$v$S!,
      enumIndex: _$v$EnumIndex!,
      count: _$v$Count,
    );
  }

  @override
  int encodedFieldCount(CollidingIdentifiersModel _$instance) {
    var _$count = 17;
    if (_$instance.count != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(
    CollidingIdentifiersModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeInt(
      _$CollidingIdentifiersModelSchema._$name$Seen,
      _$instance.seen,
    );
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$Keyed,
      _$instance.keyed,
    );
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$Decoder,
      _$instance.decoder,
    );
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$Encoder,
      _$instance.encoder,
    );
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$Instance,
      _$instance.instance,
    );
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$Options,
      _$instance.options,
    );
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$KeyOptions,
      _$instance.keyOptions,
    );
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$None,
      _$instance.none,
    );
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$Golden,
      _$instance.golden,
    );
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$Validate,
      _$instance.validate,
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$CollidingIdentifiersModelSchema._$name$M)
          .keyed(length: _$instance.m.length);
      for (final _$entry in _$instance.m.entries) {
        _$k.encodeInt(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$CollidingIdentifiersModelSchema._$name$K)
          .keyed(length: _$instance.k.length);
      for (final _$entry in _$instance.k.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$Key,
      _$instance.key,
    );
    _$keyed.encodeList(
      _$CollidingIdentifiersModelSchema._$name$L,
      _$instance.l,
      Encodable.fromFunction((List<int> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeInt(_$elem);
          }
        }
      }),
    );
    _$keyed.encodeIntList(
      _$CollidingIdentifiersModelSchema._$name$U,
      _$instance.u,
    );
    _$keyed.encodeStringList(
      _$CollidingIdentifiersModelSchema._$name$S,
      _$instance.s.toList(),
    );
    _$keyed.encodeString(
      _$CollidingIdentifiersModelSchema._$name$EnumIndex,
      _$instance.enumIndex.name,
    );
    final _$v$Count = _$instance.count;
    if (_$v$Count != null) {
      _$keyed.encodeInt(
        _$CollidingIdentifiersModelSchema._$name$Count,
        _$v$Count,
      );
    }
  }

  @override
  void encode(CollidingIdentifiersModel _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for DualEnumCollisionModel
// =============================================================================
extension type const _$DualEnumCollisionModelSchema(int _value) {
  // String Name Constants
  static const String _$name$LocalStatus = 'localStatus';
  static const String _$name$AltStatus = 'altStatus';
  static const String _$name$LocalList = 'localList';
  static const String _$name$AltList = 'altList';
  static const String _$name$AltMap = 'altMap';

  // Key Indices for selectKeyIndex()
  static const int _$key$LocalStatus = 0;
  static const int _$key$AltStatus = 1;
  static const int _$key$LocalList = 2;
  static const int _$key$AltList = 3;
  static const int _$key$AltMap = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$DualEnumCollisionModelSchema._$name$LocalStatus,
    _$DualEnumCollisionModelSchema._$name$AltStatus,
    _$DualEnumCollisionModelSchema._$name$LocalList,
    _$DualEnumCollisionModelSchema._$name$AltList,
    _$DualEnumCollisionModelSchema._$name$AltMap,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$LocalStatus = 1 << 0;
  static const int _$bit$AltStatus = 1 << 1;
  static const int _$bit$LocalList = 1 << 2;
  static const int _$bit$AltList = 1 << 3;
  static const int _$bit$AltMap = 1 << 4;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$LocalStatus |
      _$bit$AltStatus |
      _$bit$LocalList |
      _$bit$AltList |
      _$bit$AltMap;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$LocalStatus) == 0) {
      _$missing.add(_$name$LocalStatus);
    }
    if ((_$seen0 & _$bit$AltStatus) == 0) {
      _$missing.add(_$name$AltStatus);
    }
    if ((_$seen0 & _$bit$LocalList) == 0) {
      _$missing.add(_$name$LocalList);
    }
    if ((_$seen0 & _$bit$AltList) == 0) {
      _$missing.add(_$name$AltList);
    }
    if ((_$seen0 & _$bit$AltMap) == 0) {
      _$missing.add(_$name$AltMap);
    }
    throw CodableException(
      'Missing required fields for DualEnumCollisionModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }

  // Enum Options for Status
  static final KeyOptions _$enum$Status = KeyOptions(const ['open', 'closed']);

  // Enum Options for Status
  static final KeyOptions _$enum$Status$2 = KeyOptions(const [
    'pending',
    'done',
  ]);
}

// =============================================================================
// 2. Companion Codable for DualEnumCollisionModel
// =============================================================================
final class DualEnumCollisionModelCodable
    implements KeyedCodable<DualEnumCollisionModel> {
  const DualEnumCollisionModelCodable();

  @override
  DualEnumCollisionModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$DualEnumCollisionModelSchema._$keyOptions,
    );

    Status? _$v$LocalStatus;
    alt.Status? _$v$AltStatus;
    List<Status>? _$v$LocalList;
    List<alt.Status>? _$v$AltList;
    Map<String, alt.Status>? _$v$AltMap;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$DualEnumCollisionModelSchema._$keyOptions,
      )) {
        case _$DualEnumCollisionModelSchema._$key$LocalStatus:
          if ((_$seen0 & _$DualEnumCollisionModelSchema._$bit$LocalStatus) !=
              0) {
            throw const CodableException(
              'Duplicate field "localStatus"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          final _$enumIndex = _$keyed.selectStringIndex(
            _$DualEnumCollisionModelSchema._$enum$Status,
          );
          if (_$enumIndex >= 0 && _$enumIndex < Status.values.length) {
            _$v$LocalStatus = Status.values[_$enumIndex];
          } else {
            throw const CodableException(
              'Unknown Status value',
              kind: CodableErrorKind.invalidValue,
            );
          }
          _$seen0 |= _$DualEnumCollisionModelSchema._$bit$LocalStatus;
        case _$DualEnumCollisionModelSchema._$key$AltStatus:
          if ((_$seen0 & _$DualEnumCollisionModelSchema._$bit$AltStatus) != 0) {
            throw const CodableException(
              'Duplicate field "altStatus"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          final _$enumIndex = _$keyed.selectStringIndex(
            _$DualEnumCollisionModelSchema._$enum$Status$2,
          );
          if (_$enumIndex >= 0 && _$enumIndex < alt.Status.values.length) {
            _$v$AltStatus = alt.Status.values[_$enumIndex];
          } else {
            throw const CodableException(
              'Unknown alt.Status value',
              kind: CodableErrorKind.invalidValue,
            );
          }
          _$seen0 |= _$DualEnumCollisionModelSchema._$bit$AltStatus;
        case _$DualEnumCollisionModelSchema._$key$LocalList:
          if ((_$seen0 & _$DualEnumCollisionModelSchema._$bit$LocalList) != 0) {
            throw const CodableException(
              'Duplicate field "localList"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$LocalList = _$keyed.decodeList(
            Decodable.fromFunction((_$d) {
              final _$raw = _$d.singleValue().readString();
              final _$idx = _$DualEnumCollisionModelSchema._$enum$Status
                  .indexOf(_$raw);
              if (_$idx < 0) {
                throw CodableException(
                  'Unknown Status value: "${_$raw}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$raw,
                );
              }
              return Status.values[_$idx];
            }),
          );
          _$seen0 |= _$DualEnumCollisionModelSchema._$bit$LocalList;
        case _$DualEnumCollisionModelSchema._$key$AltList:
          if ((_$seen0 & _$DualEnumCollisionModelSchema._$bit$AltList) != 0) {
            throw const CodableException(
              'Duplicate field "altList"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$AltList = _$keyed.decodeList(
            Decodable.fromFunction((_$d) {
              final _$raw = _$d.singleValue().readString();
              final _$idx = _$DualEnumCollisionModelSchema._$enum$Status$2
                  .indexOf(_$raw);
              if (_$idx < 0) {
                throw CodableException(
                  'Unknown alt.Status value: "${_$raw}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$raw,
                );
              }
              return alt.Status.values[_$idx];
            }),
          );
          _$seen0 |= _$DualEnumCollisionModelSchema._$bit$AltList;
        case _$DualEnumCollisionModelSchema._$key$AltMap:
          if ((_$seen0 & _$DualEnumCollisionModelSchema._$bit$AltMap) != 0) {
            throw const CodableException(
              'Duplicate field "altMap"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, alt.Status>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              final _$rawEnum1 = _$k.readString();
              final _$enumIdx1 = _$DualEnumCollisionModelSchema._$enum$Status$2
                  .indexOf(_$rawEnum1);
              if (_$enumIdx1 < 0) {
                throw CodableException(
                  'Unknown alt.Status value: "${_$rawEnum1}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$rawEnum1,
                );
              }
              _$m[_$key] = alt.Status.values[_$enumIdx1];
            }
            _$v$AltMap = _$m;
          }
          _$seen0 |= _$DualEnumCollisionModelSchema._$bit$AltMap;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$DualEnumCollisionModelSchema._$validate(_$seen0);

    return DualEnumCollisionModel(
      localStatus: _$v$LocalStatus!,
      altStatus: _$v$AltStatus!,
      localList: _$v$LocalList!,
      altList: _$v$AltList!,
      altMap: _$v$AltMap!,
    );
  }

  @override
  int encodedFieldCount(DualEnumCollisionModel _$instance) => 5;

  @override
  void encodeFields(DualEnumCollisionModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$DualEnumCollisionModelSchema._$name$LocalStatus,
      _$instance.localStatus.name,
    );
    _$keyed.encodeString(
      _$DualEnumCollisionModelSchema._$name$AltStatus,
      _$instance.altStatus.name,
    );
    _$keyed.encodeList(
      _$DualEnumCollisionModelSchema._$name$LocalList,
      _$instance.localList,
      Encodable.fromFunction((Status _$item, _$e) {
        _$e.singleValue().encodeString(_$item.name);
      }),
    );
    _$keyed.encodeList(
      _$DualEnumCollisionModelSchema._$name$AltList,
      _$instance.altList,
      Encodable.fromFunction((alt.Status _$item, _$e) {
        _$e.singleValue().encodeString(_$item.name);
      }),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$DualEnumCollisionModelSchema._$name$AltMap)
          .keyed(length: _$instance.altMap.length);
      for (final _$entry in _$instance.altMap.entries) {
        _$k.encodeString(_$entry.key, _$entry.value.name);
      }
    }
  }

  @override
  void encode(DualEnumCollisionModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 5));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for GenericShadowingBox
// =============================================================================
extension type const _$GenericShadowingBoxSchema(int _value) {
  // String Name Constants
  static const String _$name$ByName = 'byName';
  static const String _$name$ByKey = 'byKey';

  // Key Indices for selectKeyIndex()
  static const int _$key$ByName = 0;
  static const int _$key$ByKey = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$GenericShadowingBoxSchema._$name$ByName,
    _$GenericShadowingBoxSchema._$name$ByKey,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$ByName = 1 << 0;
  static const int _$bit$ByKey = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$ByName | _$bit$ByKey;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$ByName) == 0) {
      _$missing.add(_$name$ByName);
    }
    if ((_$seen0 & _$bit$ByKey) == 0) {
      _$missing.add(_$name$ByKey);
    }
    throw CodableException(
      'Missing required fields for GenericShadowingBox: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for GenericShadowingBox
// =============================================================================
final class GenericShadowingBoxCodable<K extends Object, V>
    implements KeyedCodable<GenericShadowingBox<K, V>> {
  final Codable<K> _$k;
  final Codable<V> _$v;

  const GenericShadowingBoxCodable(this._$k, this._$v);

  @override
  GenericShadowingBox<K, V> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$GenericShadowingBoxSchema._$keyOptions,
    );

    Map<String, V>? _$v$ByName;
    Map<K, V>? _$v$ByKey;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$GenericShadowingBoxSchema._$keyOptions,
      )) {
        case _$GenericShadowingBoxSchema._$key$ByName:
          if ((_$seen0 & _$GenericShadowingBoxSchema._$bit$ByName) != 0) {
            throw const CodableException(
              'Duplicate field "byName"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, V>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              if (null is V && _$k.isNextNull()) {
                _$k.readNull();
                _$m[_$key] = null as V;
              } else {
                _$m[_$key] = this._$v.decode(_$k.nestedDecoder());
              }
            }
            _$v$ByName = _$m;
          }
          _$seen0 |= _$GenericShadowingBoxSchema._$bit$ByName;
        case _$GenericShadowingBoxSchema._$key$ByKey:
          if ((_$seen0 & _$GenericShadowingBoxSchema._$bit$ByKey) != 0) {
            throw const CodableException(
              'Duplicate field "byKey"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <K, V>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = this._$k.decode(_$mDecoder.keyDecoder());
              final _$dec1Val = _$mDecoder.valueDecoder();
              if (null is V && _$dec1Val.peekKind() == ValueKind.nullValue) {
                _$dec1Val.singleValue().readNull();
                _$m[_$key] = null as V;
              } else {
                _$m[_$key] = this._$v.decode(_$dec1Val);
              }
            }
            _$v$ByKey = _$m;
          }
          _$seen0 |= _$GenericShadowingBoxSchema._$bit$ByKey;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$GenericShadowingBoxSchema._$validate(_$seen0);

    return GenericShadowingBox<K, V>(byName: _$v$ByName!, byKey: _$v$ByKey!);
  }

  @override
  int encodedFieldCount(GenericShadowingBox<K, V> _$instance) => 2;

  @override
  void encodeFields(
    GenericShadowingBox<K, V> _$instance,
    KeyedEncoder _$keyed,
  ) {
    {
      final _$k = _$keyed
          .nestedEncoder(_$GenericShadowingBoxSchema._$name$ByName)
          .keyed(length: _$instance.byName.length);
      for (final _$entry in _$instance.byName.entries) {
        if (_$entry.value case final _$val1?) {
          this._$v.encode(_$val1, _$k.nestedEncoder(_$entry.key));
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$GenericShadowingBoxSchema._$name$ByKey)
          .map(length: _$instance.byKey.length);
      for (final _$entry in _$instance.byKey.entries) {
        this._$k.encode(_$entry.key, _$m.keyEncoder());
        if (_$entry.value case final _$val1?) {
          this._$v.encode(_$val1, _$m.valueEncoder());
        } else {
          _$m.valueEncoder().singleValue().encodeNull();
        }
      }
    }
  }

  @override
  void encode(GenericShadowingBox<K, V> _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NamedCtorModel
// =============================================================================
extension type const _$NamedCtorModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Label = 'label';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Label = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$NamedCtorModelSchema._$name$Id,
    _$NamedCtorModelSchema._$name$Label,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Id = 1 << 0;
  static const int _$bit$Label = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Id | _$bit$Label;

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
    if ((_$seen0 & _$bit$Label) == 0) {
      _$missing.add(_$name$Label);
    }
    throw CodableException(
      'Missing required fields for NamedCtorModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for NamedCtorModel
// =============================================================================
final class NamedCtorModelCodable implements KeyedCodable<NamedCtorModel> {
  const NamedCtorModelCodable();

  @override
  NamedCtorModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NamedCtorModelSchema._$keyOptions,
    );

    int? _$v$Id;
    String? _$v$Label;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NamedCtorModelSchema._$keyOptions)) {
        case _$NamedCtorModelSchema._$key$Id:
          if ((_$seen0 & _$NamedCtorModelSchema._$bit$Id) != 0) {
            throw const CodableException(
              'Duplicate field "id"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Id = _$keyed.readInt();
          _$seen0 |= _$NamedCtorModelSchema._$bit$Id;
        case _$NamedCtorModelSchema._$key$Label:
          if ((_$seen0 & _$NamedCtorModelSchema._$bit$Label) != 0) {
            throw const CodableException(
              'Duplicate field "label"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Label = _$keyed.readString();
          _$seen0 |= _$NamedCtorModelSchema._$bit$Label;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$NamedCtorModelSchema._$validate(_$seen0);

    return NamedCtorModel.create(id: _$v$Id!, label: _$v$Label!);
  }

  @override
  int encodedFieldCount(NamedCtorModel _$instance) => 2;

  @override
  void encodeFields(NamedCtorModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$NamedCtorModelSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(_$NamedCtorModelSchema._$name$Label, _$instance.label);
  }

  @override
  void encode(NamedCtorModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NamedCtorPoint
// =============================================================================
extension type const _$NamedCtorPointSchema(int _value) {
  // String Name Constants
  static const String _$name$X = 'x';
  static const String _$name$Y = 'y';

  // Key Indices for selectKeyIndex()
  static const int _$key$X = 0;
  static const int _$key$Y = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$NamedCtorPointSchema._$name$X,
    _$NamedCtorPointSchema._$name$Y,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$X = 1 << 0;
  static const int _$bit$Y = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$X | _$bit$Y;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$X) == 0) {
      _$missing.add(_$name$X);
    }
    if ((_$seen0 & _$bit$Y) == 0) {
      _$missing.add(_$name$Y);
    }
    throw CodableException(
      'Missing required fields for NamedCtorPoint: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for NamedCtorPoint
// =============================================================================
final class NamedCtorPointCodable implements KeyedCodable<NamedCtorPoint> {
  const NamedCtorPointCodable();

  @override
  NamedCtorPoint decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NamedCtorPointSchema._$keyOptions,
    );

    double? _$v$X;
    double? _$v$Y;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NamedCtorPointSchema._$keyOptions)) {
        case _$NamedCtorPointSchema._$key$X:
          if ((_$seen0 & _$NamedCtorPointSchema._$bit$X) != 0) {
            throw const CodableException(
              'Duplicate field "x"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$X = _$keyed.readDouble();
          _$seen0 |= _$NamedCtorPointSchema._$bit$X;
        case _$NamedCtorPointSchema._$key$Y:
          if ((_$seen0 & _$NamedCtorPointSchema._$bit$Y) != 0) {
            throw const CodableException(
              'Duplicate field "y"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Y = _$keyed.readDouble();
          _$seen0 |= _$NamedCtorPointSchema._$bit$Y;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$NamedCtorPointSchema._$validate(_$seen0);

    return NamedCtorPoint.xy(_$v$X!, _$v$Y!);
  }

  @override
  int encodedFieldCount(NamedCtorPoint _$instance) => 2;

  @override
  void encodeFields(NamedCtorPoint _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeDouble(_$NamedCtorPointSchema._$name$X, _$instance.x);
    _$keyed.encodeDouble(_$NamedCtorPointSchema._$name$Y, _$instance.y);
  }

  @override
  void encode(NamedCtorPoint _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NamedCtorGeneric
// =============================================================================
extension type const _$NamedCtorGenericSchema(int _value) {
  // String Name Constants
  static const String _$name$Value = 'value';

  // Key Indices for selectKeyIndex()
  static const int _$key$Value = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$NamedCtorGenericSchema._$name$Value,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Value = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Value;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Value) == 0) {
      _$missing.add(_$name$Value);
    }
    throw CodableException(
      'Missing required fields for NamedCtorGeneric: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for NamedCtorGeneric
// =============================================================================
final class NamedCtorGenericCodable<T>
    implements KeyedCodable<NamedCtorGeneric<T>> {
  final Codable<T> _$t;

  const NamedCtorGenericCodable(this._$t);

  @override
  NamedCtorGeneric<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NamedCtorGenericSchema._$keyOptions,
    );

    T? _$v$Value;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NamedCtorGenericSchema._$keyOptions)) {
        case _$NamedCtorGenericSchema._$key$Value:
          if ((_$seen0 & _$NamedCtorGenericSchema._$bit$Value) != 0) {
            throw const CodableException(
              'Duplicate field "value"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Value = null as T;
          } else {
            _$v$Value = _$keyed.decodeValue(this._$t);
          }
          _$seen0 |= _$NamedCtorGenericSchema._$bit$Value;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen0 |= _$NamedCtorGenericSchema._$bit$Value;
    }
    // Inlined fast-path check
    _$NamedCtorGenericSchema._$validate(_$seen0);

    return NamedCtorGeneric<T>.wrap(_$v$Value as T);
  }

  @override
  int encodedFieldCount(NamedCtorGeneric<T> _$instance) {
    var _$count = 0;
    if (_$instance.value != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(NamedCtorGeneric<T> _$instance, KeyedEncoder _$keyed) {
    final _$v$Value = _$instance.value;
    if (_$v$Value != null) {
      _$keyed.encodeValue(
        _$NamedCtorGenericSchema._$name$Value,
        _$v$Value,
        this._$t,
      );
    }
  }

  @override
  void encode(NamedCtorGeneric<T> _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EmptyWithComputedGetter
// =============================================================================
extension type const _$EmptyWithComputedGetterSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const []);
}

// =============================================================================
// 2. Companion Codable for EmptyWithComputedGetter
// =============================================================================
final class EmptyWithComputedGetterCodable
    implements KeyedCodable<EmptyWithComputedGetter> {
  const EmptyWithComputedGetterCodable();

  @override
  EmptyWithComputedGetter decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$EmptyWithComputedGetterSchema._$keyOptions,
    );

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$EmptyWithComputedGetterSchema._$keyOptions,
      )) {
        default:
          _$keyed.skipValue();
      }
    }

    return const EmptyWithComputedGetter();
  }

  @override
  int encodedFieldCount(EmptyWithComputedGetter _$instance) => 0;

  @override
  void encodeFields(EmptyWithComputedGetter _$instance, KeyedEncoder _$keyed) {}

  @override
  void encode(EmptyWithComputedGetter _$instance, Encoder _$encoder) {
    _$encoder.keyed(length: 0);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EmptyWithIgnoredField
// =============================================================================
extension type const _$EmptyWithIgnoredFieldSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const []);
}

// =============================================================================
// 2. Companion Codable for EmptyWithIgnoredField
// =============================================================================
final class EmptyWithIgnoredFieldCodable
    implements KeyedCodable<EmptyWithIgnoredField> {
  const EmptyWithIgnoredFieldCodable();

  @override
  EmptyWithIgnoredField decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$EmptyWithIgnoredFieldSchema._$keyOptions,
    );

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$EmptyWithIgnoredFieldSchema._$keyOptions,
      )) {
        default:
          _$keyed.skipValue();
      }
    }

    return EmptyWithIgnoredField();
  }

  @override
  int encodedFieldCount(EmptyWithIgnoredField _$instance) => 0;

  @override
  void encodeFields(EmptyWithIgnoredField _$instance, KeyedEncoder _$keyed) {}

  @override
  void encode(EmptyWithIgnoredField _$instance, Encoder _$encoder) {
    _$encoder.keyed(length: 0);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for DecodeOnlyComputedModel
// =============================================================================
extension type const _$DecodeOnlyComputedModelSchema(int _value) {
  // String Name Constants
  static const String _$name$RawValue = 'rawValue';

  // Key Indices for selectKeyIndex()
  static const int _$key$RawValue = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$DecodeOnlyComputedModelSchema._$name$RawValue,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$RawValue = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$RawValue;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$RawValue) == 0) {
      _$missing.add(_$name$RawValue);
    }
    throw CodableException(
      'Missing required fields for DecodeOnlyComputedModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for DecodeOnlyComputedModel
// =============================================================================
final class DecodeOnlyComputedModelCodable
    implements Decodable<DecodeOnlyComputedModel> {
  const DecodeOnlyComputedModelCodable();

  @override
  DecodeOnlyComputedModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$DecodeOnlyComputedModelSchema._$keyOptions,
    );

    int? _$v$RawValue;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$DecodeOnlyComputedModelSchema._$keyOptions,
      )) {
        case _$DecodeOnlyComputedModelSchema._$key$RawValue:
          if ((_$seen0 & _$DecodeOnlyComputedModelSchema._$bit$RawValue) != 0) {
            throw const CodableException(
              'Duplicate field "rawValue"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$RawValue = _$keyed.readInt();
          _$seen0 |= _$DecodeOnlyComputedModelSchema._$bit$RawValue;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$DecodeOnlyComputedModelSchema._$validate(_$seen0);

    return DecodeOnlyComputedModel(_$v$RawValue!);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EncodeOnlyEnumEnvelopeModel
// =============================================================================
extension type const _$EncodeOnlyEnumEnvelopeModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Wrapped = 'wrapped';

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);

  // Cached Closed Codecs
  static final EnvelopeCodable<UserRole> _$codec$0 = EnvelopeCodable<UserRole>(
    Codable<UserRole>.fromFunctions(
      decode: (_$d) {
        final _$rawEnum0 = _$d.singleValue().readString();
        final _$enumIdx0 = _$EncodeOnlyEnumEnvelopeModelSchema._$enum$UserRole
            .indexOf(_$rawEnum0);
        if (_$enumIdx0 < 0) {
          throw CodableException(
            'Unknown UserRole value: "${_$rawEnum0}"',
            kind: CodableErrorKind.invalidValue,
            actualValue: _$rawEnum0,
          );
        }
        final _$res = UserRole.values[_$enumIdx0];
        return _$res;
      },
      encode: (UserRole _$v, _$e) {
        _$e.singleValue().encodeString(_$v.name);
      },
    ),
  );
}

// =============================================================================
// 2. Companion Codable for EncodeOnlyEnumEnvelopeModel
// =============================================================================
final class EncodeOnlyEnumEnvelopeModelCodable
    implements KeyedEncodable<EncodeOnlyEnumEnvelopeModel> {
  const EncodeOnlyEnumEnvelopeModelCodable();

  @override
  int encodedFieldCount(EncodeOnlyEnumEnvelopeModel _$instance) => 1;

  @override
  void encodeFields(
    EncodeOnlyEnumEnvelopeModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeValue(
      _$EncodeOnlyEnumEnvelopeModelSchema._$name$Wrapped,
      _$instance.wrapped,
      _$EncodeOnlyEnumEnvelopeModelSchema._$codec$0,
    );
  }

  @override
  void encode(EncodeOnlyEnumEnvelopeModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CustomDecodedEnumEnvelopeModel
// =============================================================================
extension type const _$CustomDecodedEnumEnvelopeModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Wrapped = 'wrapped';

  // Key Indices for selectKeyIndex()
  static const int _$key$Wrapped = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CustomDecodedEnumEnvelopeModelSchema._$name$Wrapped,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Wrapped = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Wrapped;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Wrapped) == 0) {
      _$missing.add(_$name$Wrapped);
    }
    throw CodableException(
      'Missing required fields for CustomDecodedEnumEnvelopeModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions(const [
    'admin',
    'member',
    'guest',
  ]);

  // Cached Closed Codecs
  static final EnvelopeCodable<UserRole> _$codec$0 = EnvelopeCodable<UserRole>(
    Codable<UserRole>.fromFunctions(
      decode: (_$d) {
        final _$rawEnum0 = _$d.singleValue().readString();
        final _$enumIdx0 = _$CustomDecodedEnumEnvelopeModelSchema
            ._$enum$UserRole
            .indexOf(_$rawEnum0);
        if (_$enumIdx0 < 0) {
          throw CodableException(
            'Unknown UserRole value: "${_$rawEnum0}"',
            kind: CodableErrorKind.invalidValue,
            actualValue: _$rawEnum0,
          );
        }
        final _$res = UserRole.values[_$enumIdx0];
        return _$res;
      },
      encode: (UserRole _$v, _$e) {
        _$e.singleValue().encodeString(_$v.name);
      },
    ),
  );
}

// =============================================================================
// 2. Companion Codable for CustomDecodedEnumEnvelopeModel
// =============================================================================
final class CustomDecodedEnumEnvelopeModelCodable
    implements KeyedCodable<CustomDecodedEnumEnvelopeModel> {
  const CustomDecodedEnumEnvelopeModelCodable();

  @override
  CustomDecodedEnumEnvelopeModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CustomDecodedEnumEnvelopeModelSchema._$keyOptions,
    );

    Envelope<UserRole>? _$v$Wrapped;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$CustomDecodedEnumEnvelopeModelSchema._$keyOptions,
      )) {
        case _$CustomDecodedEnumEnvelopeModelSchema._$key$Wrapped:
          if ((_$seen0 &
                  _$CustomDecodedEnumEnvelopeModelSchema._$bit$Wrapped) !=
              0) {
            throw const CodableException(
              'Duplicate field "wrapped"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Wrapped = _$keyed.decodeValue(const EnvelopeRoleDecoder());
          _$seen0 |= _$CustomDecodedEnumEnvelopeModelSchema._$bit$Wrapped;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CustomDecodedEnumEnvelopeModelSchema._$validate(_$seen0);

    return CustomDecodedEnumEnvelopeModel(wrapped: _$v$Wrapped!);
  }

  @override
  int encodedFieldCount(CustomDecodedEnumEnvelopeModel _$instance) => 1;

  @override
  void encodeFields(
    CustomDecodedEnumEnvelopeModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeValue(
      _$CustomDecodedEnumEnvelopeModelSchema._$name$Wrapped,
      _$instance.wrapped,
      _$CustomDecodedEnumEnvelopeModelSchema._$codec$0,
    );
  }

  @override
  void encode(CustomDecodedEnumEnvelopeModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for SelfPolySub
// =============================================================================
extension type const _$SelfPolySubSchema(int _value) {
  // String Name Constants
  static const String _$name$Name = 'name';

  // Key Indices for selectKeyIndex()
  static const int _$key$Name = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$SelfPolySubSchema._$name$Name,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Name = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Name;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    throw CodableException(
      'Missing required fields for SelfPolySub: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for SelfPolySub
// =============================================================================
final class SelfPolySubCodable implements KeyedCodable<SelfPolySub> {
  const SelfPolySubCodable();

  @override
  SelfPolySub decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$SelfPolySubSchema._$keyOptions);

    String? _$v$Name;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SelfPolySubSchema._$keyOptions)) {
        case _$SelfPolySubSchema._$key$Name:
          if ((_$seen0 & _$SelfPolySubSchema._$bit$Name) != 0) {
            throw const CodableException(
              'Duplicate field "name"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Name = _$keyed.readString();
          _$seen0 |= _$SelfPolySubSchema._$bit$Name;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$SelfPolySubSchema._$validate(_$seen0);

    return SelfPolySub(name: _$v$Name!);
  }

  @override
  int encodedFieldCount(SelfPolySub _$instance) => 1;

  @override
  void encodeFields(SelfPolySub _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$SelfPolySubSchema._$name$Name, _$instance.name);
  }

  @override
  void encode(SelfPolySub _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ShadowedCollectionNamesModel
// =============================================================================
extension type const _$ShadowedCollectionNamesModelSchema(int _value) {
  // String Name Constants
  static const String _$name$CustomMap = 'customMap';
  static const String _$name$CustomSet = 'customSet';
  static const String _$name$CustomList = 'customList';
  static const String _$name$CustomMapList = 'customMapList';
  static const String _$name$MapOfCustomSet = 'mapOfCustomSet';

  // Key Indices for selectKeyIndex()
  static const int _$key$CustomMap = 0;
  static const int _$key$CustomSet = 1;
  static const int _$key$CustomList = 2;
  static const int _$key$CustomMapList = 3;
  static const int _$key$MapOfCustomSet = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$ShadowedCollectionNamesModelSchema._$name$CustomMap,
    _$ShadowedCollectionNamesModelSchema._$name$CustomSet,
    _$ShadowedCollectionNamesModelSchema._$name$CustomList,
    _$ShadowedCollectionNamesModelSchema._$name$CustomMapList,
    _$ShadowedCollectionNamesModelSchema._$name$MapOfCustomSet,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$CustomMap = 1 << 0;
  static const int _$bit$CustomSet = 1 << 1;
  static const int _$bit$CustomList = 1 << 2;
  static const int _$bit$CustomMapList = 1 << 3;
  static const int _$bit$MapOfCustomSet = 1 << 4;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$CustomMap |
      _$bit$CustomSet |
      _$bit$CustomList |
      _$bit$CustomMapList |
      _$bit$MapOfCustomSet;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$CustomMap) == 0) {
      _$missing.add(_$name$CustomMap);
    }
    if ((_$seen0 & _$bit$CustomSet) == 0) {
      _$missing.add(_$name$CustomSet);
    }
    if ((_$seen0 & _$bit$CustomList) == 0) {
      _$missing.add(_$name$CustomList);
    }
    if ((_$seen0 & _$bit$CustomMapList) == 0) {
      _$missing.add(_$name$CustomMapList);
    }
    if ((_$seen0 & _$bit$MapOfCustomSet) == 0) {
      _$missing.add(_$name$MapOfCustomSet);
    }
    throw CodableException(
      'Missing required fields for ShadowedCollectionNamesModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for ShadowedCollectionNamesModel
// =============================================================================
final class ShadowedCollectionNamesModelCodable
    implements KeyedCodable<ShadowedCollectionNamesModel> {
  const ShadowedCollectionNamesModelCodable();

  @override
  ShadowedCollectionNamesModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$ShadowedCollectionNamesModelSchema._$keyOptions,
    );

    alt.Map? _$v$CustomMap;
    alt.Set? _$v$CustomSet;
    alt.List? _$v$CustomList;
    List<alt.Map>? _$v$CustomMapList;
    Map<String, alt.Set>? _$v$MapOfCustomSet;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$ShadowedCollectionNamesModelSchema._$keyOptions,
      )) {
        case _$ShadowedCollectionNamesModelSchema._$key$CustomMap:
          if ((_$seen0 &
                  _$ShadowedCollectionNamesModelSchema._$bit$CustomMap) !=
              0) {
            throw const CodableException(
              'Duplicate field "customMap"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$CustomMap = const alt.MapCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$ShadowedCollectionNamesModelSchema._$bit$CustomMap;
        case _$ShadowedCollectionNamesModelSchema._$key$CustomSet:
          if ((_$seen0 &
                  _$ShadowedCollectionNamesModelSchema._$bit$CustomSet) !=
              0) {
            throw const CodableException(
              'Duplicate field "customSet"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$CustomSet = const alt.SetCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$ShadowedCollectionNamesModelSchema._$bit$CustomSet;
        case _$ShadowedCollectionNamesModelSchema._$key$CustomList:
          if ((_$seen0 &
                  _$ShadowedCollectionNamesModelSchema._$bit$CustomList) !=
              0) {
            throw const CodableException(
              'Duplicate field "customList"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$CustomList = const alt.ListCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$ShadowedCollectionNamesModelSchema._$bit$CustomList;
        case _$ShadowedCollectionNamesModelSchema._$key$CustomMapList:
          if ((_$seen0 &
                  _$ShadowedCollectionNamesModelSchema._$bit$CustomMapList) !=
              0) {
            throw const CodableException(
              'Duplicate field "customMapList"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$CustomMapList = const alt.MapCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$ShadowedCollectionNamesModelSchema._$bit$CustomMapList;
        case _$ShadowedCollectionNamesModelSchema._$key$MapOfCustomSet:
          if ((_$seen0 &
                  _$ShadowedCollectionNamesModelSchema._$bit$MapOfCustomSet) !=
              0) {
            throw const CodableException(
              'Duplicate field "mapOfCustomSet"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, alt.Set>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = const alt.SetCodable().decode(_$k.nestedDecoder());
            }
            _$v$MapOfCustomSet = _$m;
          }
          _$seen0 |= _$ShadowedCollectionNamesModelSchema._$bit$MapOfCustomSet;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$ShadowedCollectionNamesModelSchema._$validate(_$seen0);

    return ShadowedCollectionNamesModel(
      customMap: _$v$CustomMap!,
      customSet: _$v$CustomSet!,
      customList: _$v$CustomList!,
      customMapList: _$v$CustomMapList!,
      mapOfCustomSet: _$v$MapOfCustomSet!,
    );
  }

  @override
  int encodedFieldCount(ShadowedCollectionNamesModel _$instance) => 5;

  @override
  void encodeFields(
    ShadowedCollectionNamesModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeValue(
      _$ShadowedCollectionNamesModelSchema._$name$CustomMap,
      _$instance.customMap,
      const alt.MapCodable(),
    );
    _$keyed.encodeValue(
      _$ShadowedCollectionNamesModelSchema._$name$CustomSet,
      _$instance.customSet,
      const alt.SetCodable(),
    );
    _$keyed.encodeValue(
      _$ShadowedCollectionNamesModelSchema._$name$CustomList,
      _$instance.customList,
      const alt.ListCodable(),
    );
    _$keyed.encodeList(
      _$ShadowedCollectionNamesModelSchema._$name$CustomMapList,
      _$instance.customMapList,
      const alt.MapCodable(),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(
            _$ShadowedCollectionNamesModelSchema._$name$MapOfCustomSet,
          )
          .keyed(length: _$instance.mapOfCustomSet.length);
      for (final _$entry in _$instance.mapOfCustomSet.entries) {
        const alt.SetCodable().encode(
          _$entry.value,
          _$k.nestedEncoder(_$entry.key),
        );
      }
    }
  }

  @override
  void encode(ShadowedCollectionNamesModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 5));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for FromFunctionsCodecModel
// =============================================================================
extension type const _$FromFunctionsCodecModelSchema(int _value) {
  // String Name Constants
  static const String _$name$LocalVal = 'localVal';
  static const String _$name$AltVal = 'altVal';

  // Key Indices for selectKeyIndex()
  static const int _$key$LocalVal = 0;
  static const int _$key$AltVal = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$FromFunctionsCodecModelSchema._$name$LocalVal,
    _$FromFunctionsCodecModelSchema._$name$AltVal,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$LocalVal = 1 << 0;
  static const int _$bit$AltVal = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$LocalVal | _$bit$AltVal;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$LocalVal) == 0) {
      _$missing.add(_$name$LocalVal);
    }
    if ((_$seen0 & _$bit$AltVal) == 0) {
      _$missing.add(_$name$AltVal);
    }
    throw CodableException(
      'Missing required fields for FromFunctionsCodecModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for FromFunctionsCodecModel
// =============================================================================
final class FromFunctionsCodecModelCodable
    implements KeyedCodable<FromFunctionsCodecModel> {
  const FromFunctionsCodecModelCodable();

  @override
  FromFunctionsCodecModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$FromFunctionsCodecModelSchema._$keyOptions,
    );

    int? _$v$LocalVal;
    int? _$v$AltVal;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$FromFunctionsCodecModelSchema._$keyOptions,
      )) {
        case _$FromFunctionsCodecModelSchema._$key$LocalVal:
          if ((_$seen0 & _$FromFunctionsCodecModelSchema._$bit$LocalVal) != 0) {
            throw const CodableException(
              'Duplicate field "localVal"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$LocalVal = _$keyed.decodeValue(kLocalFromFunctionsCodec);
          _$seen0 |= _$FromFunctionsCodecModelSchema._$bit$LocalVal;
        case _$FromFunctionsCodecModelSchema._$key$AltVal:
          if ((_$seen0 & _$FromFunctionsCodecModelSchema._$bit$AltVal) != 0) {
            throw const CodableException(
              'Duplicate field "altVal"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$AltVal = _$keyed.decodeValue(alt.kFromFunctionsIntCodec);
          _$seen0 |= _$FromFunctionsCodecModelSchema._$bit$AltVal;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$FromFunctionsCodecModelSchema._$validate(_$seen0);

    return FromFunctionsCodecModel(
      localVal: _$v$LocalVal!,
      altVal: _$v$AltVal!,
    );
  }

  @override
  int encodedFieldCount(FromFunctionsCodecModel _$instance) => 2;

  @override
  void encodeFields(FromFunctionsCodecModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$FromFunctionsCodecModelSchema._$name$LocalVal,
      _$instance.localVal,
      kLocalFromFunctionsCodec,
    );
    _$keyed.encodeValue(
      _$FromFunctionsCodecModelSchema._$name$AltVal,
      _$instance.altVal,
      alt.kFromFunctionsIntCodec,
    );
  }

  @override
  void encode(FromFunctionsCodecModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ZeroArgSubclassWithMixin
// =============================================================================
extension type const _$ZeroArgSubclassWithMixinSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const []);
}

// =============================================================================
// 2. Companion Codable for ZeroArgSubclassWithMixin
// =============================================================================
final class ZeroArgSubclassWithMixinCodable
    implements KeyedCodable<ZeroArgSubclassWithMixin> {
  const ZeroArgSubclassWithMixinCodable();

  @override
  ZeroArgSubclassWithMixin decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$ZeroArgSubclassWithMixinSchema._$keyOptions,
    );

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$ZeroArgSubclassWithMixinSchema._$keyOptions,
      )) {
        default:
          _$keyed.skipValue();
      }
    }

    return ZeroArgSubclassWithMixin();
  }

  @override
  int encodedFieldCount(ZeroArgSubclassWithMixin _$instance) => 0;

  @override
  void encodeFields(
    ZeroArgSubclassWithMixin _$instance,
    KeyedEncoder _$keyed,
  ) {}

  @override
  void encode(ZeroArgSubclassWithMixin _$instance, Encoder _$encoder) {
    _$encoder.keyed(length: 0);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EmptyGeneric
// =============================================================================
extension type const _$EmptyGenericSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const []);
}

// =============================================================================
// 2. Companion Codable for EmptyGeneric
// =============================================================================
final class EmptyGenericCodable<T> implements KeyedCodable<EmptyGeneric<T>> {
  // ignore: unused_field
  final Codable<T> _$t;

  const EmptyGenericCodable(this._$t);

  @override
  EmptyGeneric<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$EmptyGenericSchema._$keyOptions);

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EmptyGenericSchema._$keyOptions)) {
        default:
          _$keyed.skipValue();
      }
    }

    return EmptyGeneric<T>();
  }

  @override
  int encodedFieldCount(EmptyGeneric<T> _$instance) => 0;

  @override
  void encodeFields(EmptyGeneric<T> _$instance, KeyedEncoder _$keyed) {}

  @override
  void encode(EmptyGeneric<T> _$instance, Encoder _$encoder) {
    _$encoder.keyed(length: 0);
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TearOffAndStaticConstCodecModel
// =============================================================================
extension type const _$TearOffAndStaticConstCodecModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Doubled = 'doubled';
  static const String _$name$Tripled = 'tripled';

  // Key Indices for selectKeyIndex()
  static const int _$key$Doubled = 0;
  static const int _$key$Tripled = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$TearOffAndStaticConstCodecModelSchema._$name$Doubled,
    _$TearOffAndStaticConstCodecModelSchema._$name$Tripled,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Doubled = 1 << 0;
  static const int _$bit$Tripled = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Doubled | _$bit$Tripled;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Doubled) == 0) {
      _$missing.add(_$name$Doubled);
    }
    if ((_$seen0 & _$bit$Tripled) == 0) {
      _$missing.add(_$name$Tripled);
    }
    throw CodableException(
      'Missing required fields for TearOffAndStaticConstCodecModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for TearOffAndStaticConstCodecModel
// =============================================================================
final class TearOffAndStaticConstCodecModelCodable
    implements KeyedCodable<TearOffAndStaticConstCodecModel> {
  const TearOffAndStaticConstCodecModelCodable();

  @override
  TearOffAndStaticConstCodecModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TearOffAndStaticConstCodecModelSchema._$keyOptions,
    );

    int? _$v$Doubled;
    int? _$v$Tripled;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$TearOffAndStaticConstCodecModelSchema._$keyOptions,
      )) {
        case _$TearOffAndStaticConstCodecModelSchema._$key$Doubled:
          if ((_$seen0 &
                  _$TearOffAndStaticConstCodecModelSchema._$bit$Doubled) !=
              0) {
            throw const CodableException(
              'Duplicate field "doubled"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Doubled = _$keyed.decodeValue(
            const TransformIntCodec(alt.doubleInt, range: alt.AltRange.zero),
          );
          _$seen0 |= _$TearOffAndStaticConstCodecModelSchema._$bit$Doubled;
        case _$TearOffAndStaticConstCodecModelSchema._$key$Tripled:
          if ((_$seen0 &
                  _$TearOffAndStaticConstCodecModelSchema._$bit$Tripled) !=
              0) {
            throw const CodableException(
              'Duplicate field "tripled"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Tripled = _$keyed.decodeValue(
            const TransformIntCodec(alt.AltIntOps.triple),
          );
          _$seen0 |= _$TearOffAndStaticConstCodecModelSchema._$bit$Tripled;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$TearOffAndStaticConstCodecModelSchema._$validate(_$seen0);

    return TearOffAndStaticConstCodecModel(
      doubled: _$v$Doubled!,
      tripled: _$v$Tripled!,
    );
  }

  @override
  int encodedFieldCount(TearOffAndStaticConstCodecModel _$instance) => 2;

  @override
  void encodeFields(
    TearOffAndStaticConstCodecModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeValue(
      _$TearOffAndStaticConstCodecModelSchema._$name$Doubled,
      _$instance.doubled,
      const TransformIntCodec(alt.doubleInt, range: alt.AltRange.zero),
    );
    _$keyed.encodeValue(
      _$TearOffAndStaticConstCodecModelSchema._$name$Tripled,
      _$instance.tripled,
      const TransformIntCodec(alt.AltIntOps.triple),
    );
  }

  @override
  void encode(TearOffAndStaticConstCodecModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for ValidTypeLiteralCodecModel
// =============================================================================
extension type const _$ValidTypeLiteralCodecModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Zip = 'zip';

  // Key Indices for selectKeyIndex()
  static const int _$key$Zip = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$ValidTypeLiteralCodecModelSchema._$name$Zip,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Zip = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Zip;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Zip) == 0) {
      _$missing.add(_$name$Zip);
    }
    throw CodableException(
      'Missing required fields for ValidTypeLiteralCodecModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for ValidTypeLiteralCodecModel
// =============================================================================
final class ValidTypeLiteralCodecModelCodable
    implements KeyedCodable<ValidTypeLiteralCodecModel> {
  const ValidTypeLiteralCodecModelCodable();

  @override
  ValidTypeLiteralCodecModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$ValidTypeLiteralCodecModelSchema._$keyOptions,
    );

    String? _$v$Zip;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$ValidTypeLiteralCodecModelSchema._$keyOptions,
      )) {
        case _$ValidTypeLiteralCodecModelSchema._$key$Zip:
          if ((_$seen0 & _$ValidTypeLiteralCodecModelSchema._$bit$Zip) != 0) {
            throw const CodableException(
              'Duplicate field "zip"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Zip = _$keyed.decodeValue(const ZipCodeDecoder());
          _$seen0 |= _$ValidTypeLiteralCodecModelSchema._$bit$Zip;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$ValidTypeLiteralCodecModelSchema._$validate(_$seen0);

    return ValidTypeLiteralCodecModel(zip: _$v$Zip!);
  }

  @override
  int encodedFieldCount(ValidTypeLiteralCodecModel _$instance) => 1;

  @override
  void encodeFields(
    ValidTypeLiteralCodecModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeValue(
      _$ValidTypeLiteralCodecModelSchema._$name$Zip,
      _$instance.zip,
      const ZipCodeDecoder(),
    );
  }

  @override
  void encode(ValidTypeLiteralCodecModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for StdlibNativeModel
// =============================================================================
extension type const _$StdlibNativeModelSchema(int _value) {
  // String Name Constants
  static const String _$name$CreatedAt = 'createdAt';
  static const String _$name$UpdatedAt = 'updatedAt';
  static const String _$name$Homepage = 'homepage';
  static const String _$name$Callback = 'callback';
  static const String _$name$RequiredValue = 'requiredValue';
  static const String _$name$OptionalValue = 'optionalValue';
  static const String _$name$RawDynamic = 'rawDynamic';
  static const String _$name$Milestones = 'milestones';
  static const String _$name$Links = 'links';
  static const String _$name$UniqueDates = 'uniqueDates';
  static const String _$name$DynamicList = 'dynamicList';
  static const String _$name$NonNullObjectList = 'nonNullObjectList';
  static const String _$name$UntypedList = 'untypedList';
  static const String _$name$JsonMeta = 'jsonMeta';
  static const String _$name$RawMap = 'rawMap';
  static const String _$name$NonNullObjectMap = 'nonNullObjectMap';
  static const String _$name$EventTimes = 'eventTimes';
  static const String _$name$IndexedLinks = 'indexedLinks';
  static const String _$name$WrappedTime = 'wrappedTime';
  static const String _$name$WrappedAny = 'wrappedAny';
  static const String _$name$WrappedNonNull = 'wrappedNonNull';
  static const String _$name$Timeout = 'timeout';
  static const String _$name$RetryDelay = 'retryDelay';
  static const String _$name$TotalSupply = 'totalSupply';
  static const String _$name$MaxSupply = 'maxSupply';

  // Key Indices for selectKeyIndex()
  static const int _$key$CreatedAt = 0;
  static const int _$key$UpdatedAt = 1;
  static const int _$key$Homepage = 2;
  static const int _$key$Callback = 3;
  static const int _$key$RequiredValue = 4;
  static const int _$key$OptionalValue = 5;
  static const int _$key$RawDynamic = 6;
  static const int _$key$Milestones = 7;
  static const int _$key$Links = 8;
  static const int _$key$UniqueDates = 9;
  static const int _$key$DynamicList = 10;
  static const int _$key$NonNullObjectList = 11;
  static const int _$key$UntypedList = 12;
  static const int _$key$JsonMeta = 13;
  static const int _$key$RawMap = 14;
  static const int _$key$NonNullObjectMap = 15;
  static const int _$key$EventTimes = 16;
  static const int _$key$IndexedLinks = 17;
  static const int _$key$WrappedTime = 18;
  static const int _$key$WrappedAny = 19;
  static const int _$key$WrappedNonNull = 20;
  static const int _$key$Timeout = 21;
  static const int _$key$RetryDelay = 22;
  static const int _$key$TotalSupply = 23;
  static const int _$key$MaxSupply = 24;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$StdlibNativeModelSchema._$name$CreatedAt,
    _$StdlibNativeModelSchema._$name$UpdatedAt,
    _$StdlibNativeModelSchema._$name$Homepage,
    _$StdlibNativeModelSchema._$name$Callback,
    _$StdlibNativeModelSchema._$name$RequiredValue,
    _$StdlibNativeModelSchema._$name$OptionalValue,
    _$StdlibNativeModelSchema._$name$RawDynamic,
    _$StdlibNativeModelSchema._$name$Milestones,
    _$StdlibNativeModelSchema._$name$Links,
    _$StdlibNativeModelSchema._$name$UniqueDates,
    _$StdlibNativeModelSchema._$name$DynamicList,
    _$StdlibNativeModelSchema._$name$NonNullObjectList,
    _$StdlibNativeModelSchema._$name$UntypedList,
    _$StdlibNativeModelSchema._$name$JsonMeta,
    _$StdlibNativeModelSchema._$name$RawMap,
    _$StdlibNativeModelSchema._$name$NonNullObjectMap,
    _$StdlibNativeModelSchema._$name$EventTimes,
    _$StdlibNativeModelSchema._$name$IndexedLinks,
    _$StdlibNativeModelSchema._$name$WrappedTime,
    _$StdlibNativeModelSchema._$name$WrappedAny,
    _$StdlibNativeModelSchema._$name$WrappedNonNull,
    _$StdlibNativeModelSchema._$name$Timeout,
    _$StdlibNativeModelSchema._$name$RetryDelay,
    _$StdlibNativeModelSchema._$name$TotalSupply,
    _$StdlibNativeModelSchema._$name$MaxSupply,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$CreatedAt = 1 << 0;
  static const int _$bit$Homepage = 1 << 1;
  static const int _$bit$RequiredValue = 1 << 2;
  static const int _$bit$WrappedTime = 1 << 3;
  static const int _$bit$WrappedAny = 1 << 4;
  static const int _$bit$WrappedNonNull = 1 << 5;
  static const int _$bit$Timeout = 1 << 6;
  static const int _$bit$TotalSupply = 1 << 7;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$CreatedAt |
      _$bit$Homepage |
      _$bit$RequiredValue |
      _$bit$WrappedTime |
      _$bit$WrappedAny |
      _$bit$WrappedNonNull |
      _$bit$Timeout |
      _$bit$TotalSupply;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$CreatedAt) == 0) {
      _$missing.add(_$name$CreatedAt);
    }
    if ((_$seen0 & _$bit$Homepage) == 0) {
      _$missing.add(_$name$Homepage);
    }
    if ((_$seen0 & _$bit$RequiredValue) == 0) {
      _$missing.add(_$name$RequiredValue);
    }
    if ((_$seen0 & _$bit$WrappedTime) == 0) {
      _$missing.add(_$name$WrappedTime);
    }
    if ((_$seen0 & _$bit$WrappedAny) == 0) {
      _$missing.add(_$name$WrappedAny);
    }
    if ((_$seen0 & _$bit$WrappedNonNull) == 0) {
      _$missing.add(_$name$WrappedNonNull);
    }
    if ((_$seen0 & _$bit$Timeout) == 0) {
      _$missing.add(_$name$Timeout);
    }
    if ((_$seen0 & _$bit$TotalSupply) == 0) {
      _$missing.add(_$name$TotalSupply);
    }
    throw CodableException(
      'Missing required fields for StdlibNativeModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }

  // Cached Closed Codecs
  static final Decodable<Object> _$codec$0 = Decodable<Object>.fromFunction((
    _$d,
  ) {
    final _$rawObj0 = jsonValueCodable.decode(_$d);
    if (_$rawObj0 == null) {
      throw CodableException.typeMismatch(
        expectedType: Object,
        actualValue: null,
      );
    }
    final _$res = _$rawObj0;
    return _$res;
  });
  static final EnvelopeCodable<Object> _$codec$1 = EnvelopeCodable<Object>(
    Codable<Object>.fromFunctions(
      decode: (_$d) {
        final _$rawObj0 = jsonValueCodable.decode(_$d);
        if (_$rawObj0 == null) {
          throw CodableException.typeMismatch(
            expectedType: Object,
            actualValue: null,
          );
        }
        final _$res = _$rawObj0;
        return _$res;
      },
      encode: (Object _$v, _$e) {
        jsonValueCodable.encode(_$v, _$e);
      },
    ),
  );
}

// =============================================================================
// 2. Companion Codable for StdlibNativeModel
// =============================================================================
final class StdlibNativeModelCodable
    implements KeyedCodable<StdlibNativeModel> {
  const StdlibNativeModelCodable();

  @override
  StdlibNativeModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$StdlibNativeModelSchema._$keyOptions,
    );

    DateTime? _$v$CreatedAt;
    DateTime? _$v$UpdatedAt;
    Uri? _$v$Homepage;
    Uri? _$v$Callback;
    Object? _$v$RequiredValue;
    Object? _$v$OptionalValue;
    dynamic _$v$RawDynamic;
    List<DateTime> _$v$Milestones = const [];
    List<Uri?> _$v$Links = const [];
    Set<DateTime> _$v$UniqueDates = const {};
    List<Object?> _$v$DynamicList = const [];
    List<Object> _$v$NonNullObjectList = const [];
    List<dynamic> _$v$UntypedList = const [];
    Map<String, Object?> _$v$JsonMeta = const {};
    Map<String, dynamic> _$v$RawMap = const {};
    Map<String, Object> _$v$NonNullObjectMap = const {};
    Map<String, DateTime?> _$v$EventTimes = const {};
    Map<int, Uri> _$v$IndexedLinks = const {};
    Envelope<DateTime>? _$v$WrappedTime;
    Envelope<Object?>? _$v$WrappedAny;
    Envelope<Object>? _$v$WrappedNonNull;
    Duration? _$v$Timeout;
    Duration? _$v$RetryDelay;
    BigInt? _$v$TotalSupply;
    BigInt? _$v$MaxSupply;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$StdlibNativeModelSchema._$keyOptions)) {
        case _$StdlibNativeModelSchema._$key$CreatedAt:
          if ((_$seen0 & _$StdlibNativeModelSchema._$bit$CreatedAt) != 0) {
            throw const CodableException(
              'Duplicate field "createdAt"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$CreatedAt = _$keyed.decodeValue(dateTimeCodable);
          _$seen0 |= _$StdlibNativeModelSchema._$bit$CreatedAt;
        case _$StdlibNativeModelSchema._$key$UpdatedAt:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$UpdatedAt = null;
          } else {
            _$v$UpdatedAt = _$keyed.decodeValue(dateTimeCodable);
          }
        case _$StdlibNativeModelSchema._$key$Homepage:
          if ((_$seen0 & _$StdlibNativeModelSchema._$bit$Homepage) != 0) {
            throw const CodableException(
              'Duplicate field "homepage"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Homepage = _$keyed.decodeValue(uriCodable);
          _$seen0 |= _$StdlibNativeModelSchema._$bit$Homepage;
        case _$StdlibNativeModelSchema._$key$Callback:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Callback = null;
          } else {
            _$v$Callback = _$keyed.decodeValue(uriCodable);
          }
        case _$StdlibNativeModelSchema._$key$RequiredValue:
          if ((_$seen0 & _$StdlibNativeModelSchema._$bit$RequiredValue) != 0) {
            throw const CodableException(
              'Duplicate field "requiredValue"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          final _$raw$RequiredValue = _$keyed.decodeValue(jsonValueCodable);
          if (_$raw$RequiredValue == null) {
            throw CodableException.typeMismatch(
              expectedType: Object,
              actualValue: null,
            );
          }
          _$v$RequiredValue = _$raw$RequiredValue;
          _$seen0 |= _$StdlibNativeModelSchema._$bit$RequiredValue;
        case _$StdlibNativeModelSchema._$key$OptionalValue:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptionalValue = null;
          } else {
            _$v$OptionalValue = _$keyed.decodeValue(jsonValueCodable);
          }
        case _$StdlibNativeModelSchema._$key$RawDynamic:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$RawDynamic = null;
          } else {
            _$v$RawDynamic = _$keyed.decodeValue(jsonValueCodable);
          }
        case _$StdlibNativeModelSchema._$key$Milestones:
          _$v$Milestones = dateTimeCodable.decodeList(_$keyed.nestedDecoder());
        case _$StdlibNativeModelSchema._$key$Links:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <Uri?>[];
            while (_$u.moveNext()) {
              if (_$u.isNextNull()) {
                _$u.readNull();
                _$l.add(null);
              } else {
                _$l.add(uriCodable.decode(_$u.nestedDecoder()));
              }
            }
            _$v$Links = _$l;
          }
        case _$StdlibNativeModelSchema._$key$UniqueDates:
          _$v$UniqueDates = dateTimeCodable
              .decodeList(_$keyed.nestedDecoder())
              .toSet();
        case _$StdlibNativeModelSchema._$key$DynamicList:
          _$v$DynamicList = jsonValueCodable.decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$StdlibNativeModelSchema._$key$NonNullObjectList:
          _$v$NonNullObjectList = _$StdlibNativeModelSchema._$codec$0
              .decodeList(_$keyed.nestedDecoder());
        case _$StdlibNativeModelSchema._$key$UntypedList:
          _$v$UntypedList = _$keyed.decodeList<dynamic>(jsonValueCodable);
        case _$StdlibNativeModelSchema._$key$JsonMeta:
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
            _$v$JsonMeta = _$m;
          }
        case _$StdlibNativeModelSchema._$key$RawMap:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, dynamic>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              if (_$k.isNextNull()) {
                _$k.readNull();
                _$m[_$key] = null;
              } else {
                _$m[_$key] = jsonValueCodable.decode(_$k.nestedDecoder());
              }
            }
            _$v$RawMap = _$m;
          }
        case _$StdlibNativeModelSchema._$key$NonNullObjectMap:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, Object>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              final _$rawObj1 = jsonValueCodable.decode(_$k.nestedDecoder());
              if (_$rawObj1 == null) {
                throw CodableException.typeMismatch(
                  expectedType: Object,
                  actualValue: null,
                );
              }
              _$m[_$key] = _$rawObj1;
            }
            _$v$NonNullObjectMap = _$m;
          }
        case _$StdlibNativeModelSchema._$key$EventTimes:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, DateTime?>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              if (_$k.isNextNull()) {
                _$k.readNull();
                _$m[_$key] = null;
              } else {
                _$m[_$key] = dateTimeCodable.decode(_$k.nestedDecoder());
              }
            }
            _$v$EventTimes = _$m;
          }
        case _$StdlibNativeModelSchema._$key$IndexedLinks:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, Uri>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              _$m[_$key] = uriCodable.decode(_$mDecoder.valueDecoder());
            }
            _$v$IndexedLinks = _$m;
          }
        case _$StdlibNativeModelSchema._$key$WrappedTime:
          if ((_$seen0 & _$StdlibNativeModelSchema._$bit$WrappedTime) != 0) {
            throw const CodableException(
              'Duplicate field "wrappedTime"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$WrappedTime = const EnvelopeCodable<DateTime>(dateTimeCodable)
              .decode(_$keyed.nestedDecoder());
          _$seen0 |= _$StdlibNativeModelSchema._$bit$WrappedTime;
        case _$StdlibNativeModelSchema._$key$WrappedAny:
          if ((_$seen0 & _$StdlibNativeModelSchema._$bit$WrappedAny) != 0) {
            throw const CodableException(
              'Duplicate field "wrappedAny"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$WrappedAny = const EnvelopeCodable<Object?>(jsonValueCodable)
              .decode(_$keyed.nestedDecoder());
          _$seen0 |= _$StdlibNativeModelSchema._$bit$WrappedAny;
        case _$StdlibNativeModelSchema._$key$WrappedNonNull:
          if ((_$seen0 & _$StdlibNativeModelSchema._$bit$WrappedNonNull) != 0) {
            throw const CodableException(
              'Duplicate field "wrappedNonNull"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$WrappedNonNull = _$StdlibNativeModelSchema._$codec$1.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen0 |= _$StdlibNativeModelSchema._$bit$WrappedNonNull;
        case _$StdlibNativeModelSchema._$key$Timeout:
          if ((_$seen0 & _$StdlibNativeModelSchema._$bit$Timeout) != 0) {
            throw const CodableException(
              'Duplicate field "timeout"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Timeout = _$keyed.decodeValue(durationCodable);
          _$seen0 |= _$StdlibNativeModelSchema._$bit$Timeout;
        case _$StdlibNativeModelSchema._$key$RetryDelay:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$RetryDelay = null;
          } else {
            _$v$RetryDelay = _$keyed.decodeValue(const DurationCodable());
          }
        case _$StdlibNativeModelSchema._$key$TotalSupply:
          if ((_$seen0 & _$StdlibNativeModelSchema._$bit$TotalSupply) != 0) {
            throw const CodableException(
              'Duplicate field "totalSupply"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$TotalSupply = _$keyed.decodeValue(bigIntCodable);
          _$seen0 |= _$StdlibNativeModelSchema._$bit$TotalSupply;
        case _$StdlibNativeModelSchema._$key$MaxSupply:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$MaxSupply = null;
          } else {
            _$v$MaxSupply = _$keyed.decodeValue(const BigIntCodable());
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$StdlibNativeModelSchema._$validate(_$seen0);

    return StdlibNativeModel(
      createdAt: _$v$CreatedAt!,
      updatedAt: _$v$UpdatedAt,
      homepage: _$v$Homepage!,
      callback: _$v$Callback,
      requiredValue: _$v$RequiredValue!,
      optionalValue: _$v$OptionalValue,
      rawDynamic: _$v$RawDynamic,
      milestones: _$v$Milestones,
      links: _$v$Links,
      uniqueDates: _$v$UniqueDates,
      dynamicList: _$v$DynamicList,
      nonNullObjectList: _$v$NonNullObjectList,
      untypedList: _$v$UntypedList,
      jsonMeta: _$v$JsonMeta,
      rawMap: _$v$RawMap,
      nonNullObjectMap: _$v$NonNullObjectMap,
      eventTimes: _$v$EventTimes,
      indexedLinks: _$v$IndexedLinks,
      wrappedTime: _$v$WrappedTime!,
      wrappedAny: _$v$WrappedAny!,
      wrappedNonNull: _$v$WrappedNonNull!,
      timeout: _$v$Timeout!,
      retryDelay: _$v$RetryDelay,
      totalSupply: _$v$TotalSupply!,
      maxSupply: _$v$MaxSupply,
    );
  }

  @override
  int encodedFieldCount(StdlibNativeModel _$instance) {
    var _$count = 19;
    if (_$instance.updatedAt != null) _$count++;
    if (_$instance.callback != null) _$count++;
    if (_$instance.optionalValue != null) _$count++;
    if (_$instance.rawDynamic != null) _$count++;
    if (_$instance.retryDelay != null) _$count++;
    if (_$instance.maxSupply != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(StdlibNativeModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$StdlibNativeModelSchema._$name$CreatedAt,
      _$instance.createdAt,
      dateTimeCodable,
    );
    final _$v$UpdatedAt = _$instance.updatedAt;
    if (_$v$UpdatedAt != null) {
      _$keyed.encodeValue(
        _$StdlibNativeModelSchema._$name$UpdatedAt,
        _$v$UpdatedAt,
        dateTimeCodable,
      );
    }
    _$keyed.encodeValue(
      _$StdlibNativeModelSchema._$name$Homepage,
      _$instance.homepage,
      uriCodable,
    );
    final _$v$Callback = _$instance.callback;
    if (_$v$Callback != null) {
      _$keyed.encodeValue(
        _$StdlibNativeModelSchema._$name$Callback,
        _$v$Callback,
        uriCodable,
      );
    }
    _$keyed.encodeValue(
      _$StdlibNativeModelSchema._$name$RequiredValue,
      _$instance.requiredValue,
      jsonValueCodable,
    );
    final _$v$OptionalValue = _$instance.optionalValue;
    if (_$v$OptionalValue != null) {
      _$keyed.encodeValue(
        _$StdlibNativeModelSchema._$name$OptionalValue,
        _$v$OptionalValue,
        jsonValueCodable,
      );
    }
    final _$v$RawDynamic = _$instance.rawDynamic;
    if (_$v$RawDynamic != null) {
      _$keyed.encodeValue(
        _$StdlibNativeModelSchema._$name$RawDynamic,
        _$v$RawDynamic,
        jsonValueCodable,
      );
    }
    _$keyed.encodeList(
      _$StdlibNativeModelSchema._$name$Milestones,
      _$instance.milestones,
      dateTimeCodable,
    );
    _$keyed.encodeList(
      _$StdlibNativeModelSchema._$name$Links,
      _$instance.links,
      Encodable.fromFunction((Uri? _$item, _$e) {
        if (_$item case final _$val0?) {
          uriCodable.encode(_$val0, _$e);
        } else {
          _$e.singleValue().encodeNull();
        }
      }),
    );
    _$keyed.encodeList(
      _$StdlibNativeModelSchema._$name$UniqueDates,
      _$instance.uniqueDates,
      dateTimeCodable,
    );
    _$keyed.encodeList(
      _$StdlibNativeModelSchema._$name$DynamicList,
      _$instance.dynamicList,
      jsonValueCodable,
    );
    _$keyed.encodeList(
      _$StdlibNativeModelSchema._$name$NonNullObjectList,
      _$instance.nonNullObjectList,
      jsonValueCodable,
    );
    _$keyed.encodeList(
      _$StdlibNativeModelSchema._$name$UntypedList,
      _$instance.untypedList,
      jsonValueCodable,
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$StdlibNativeModelSchema._$name$JsonMeta)
          .keyed(length: _$instance.jsonMeta.length);
      for (final _$entry in _$instance.jsonMeta.entries) {
        if (_$entry.value case final _$val1?) {
          jsonValueCodable.encode(_$val1, _$k.nestedEncoder(_$entry.key));
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$StdlibNativeModelSchema._$name$RawMap)
          .keyed(length: _$instance.rawMap.length);
      for (final _$entry in _$instance.rawMap.entries) {
        if (_$entry.value case final _$val1?) {
          jsonValueCodable.encode(_$val1, _$k.nestedEncoder(_$entry.key));
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$StdlibNativeModelSchema._$name$NonNullObjectMap)
          .keyed(length: _$instance.nonNullObjectMap.length);
      for (final _$entry in _$instance.nonNullObjectMap.entries) {
        jsonValueCodable.encode(_$entry.value, _$k.nestedEncoder(_$entry.key));
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$StdlibNativeModelSchema._$name$EventTimes)
          .keyed(length: _$instance.eventTimes.length);
      for (final _$entry in _$instance.eventTimes.entries) {
        if (_$entry.value case final _$val1?) {
          dateTimeCodable.encode(_$val1, _$k.nestedEncoder(_$entry.key));
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$StdlibNativeModelSchema._$name$IndexedLinks)
          .map(length: _$instance.indexedLinks.length);
      for (final _$entry in _$instance.indexedLinks.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        uriCodable.encode(_$entry.value, _$m.valueEncoder());
      }
    }
    _$keyed.encodeValue(
      _$StdlibNativeModelSchema._$name$WrappedTime,
      _$instance.wrappedTime,
      const EnvelopeCodable<DateTime>(dateTimeCodable),
    );
    _$keyed.encodeValue(
      _$StdlibNativeModelSchema._$name$WrappedAny,
      _$instance.wrappedAny,
      const EnvelopeCodable<Object?>(jsonValueCodable),
    );
    _$keyed.encodeValue(
      _$StdlibNativeModelSchema._$name$WrappedNonNull,
      _$instance.wrappedNonNull,
      _$StdlibNativeModelSchema._$codec$1,
    );
    _$keyed.encodeValue(
      _$StdlibNativeModelSchema._$name$Timeout,
      _$instance.timeout,
      durationCodable,
    );
    final _$v$RetryDelay = _$instance.retryDelay;
    if (_$v$RetryDelay != null) {
      _$keyed.encodeValue(
        _$StdlibNativeModelSchema._$name$RetryDelay,
        _$v$RetryDelay,
        const DurationCodable(),
      );
    }
    _$keyed.encodeValue(
      _$StdlibNativeModelSchema._$name$TotalSupply,
      _$instance.totalSupply,
      bigIntCodable,
    );
    final _$v$MaxSupply = _$instance.maxSupply;
    if (_$v$MaxSupply != null) {
      _$keyed.encodeValue(
        _$StdlibNativeModelSchema._$name$MaxSupply,
        _$v$MaxSupply,
        const BigIntCodable(),
      );
    }
  }

  @override
  void encode(StdlibNativeModel _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for IncludeIfNullClassModel
// =============================================================================
extension type const _$IncludeIfNullClassModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Nickname = 'nickname';
  static const String _$name$OmittedWhenNull = 'omittedWhenNull';
  static const String _$name$DeletedAt = 'deletedAt';
  static const String _$name$Metadata = 'metadata';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Nickname = 1;
  static const int _$key$OmittedWhenNull = 2;
  static const int _$key$DeletedAt = 3;
  static const int _$key$Metadata = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$IncludeIfNullClassModelSchema._$name$Id,
    _$IncludeIfNullClassModelSchema._$name$Nickname,
    _$IncludeIfNullClassModelSchema._$name$OmittedWhenNull,
    _$IncludeIfNullClassModelSchema._$name$DeletedAt,
    _$IncludeIfNullClassModelSchema._$name$Metadata,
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
      'Missing required fields for IncludeIfNullClassModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for IncludeIfNullClassModel
// =============================================================================
final class IncludeIfNullClassModelCodable
    implements KeyedCodable<IncludeIfNullClassModel> {
  const IncludeIfNullClassModelCodable();

  @override
  IncludeIfNullClassModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$IncludeIfNullClassModelSchema._$keyOptions,
    );

    String? _$v$Id;
    String? _$v$Nickname;
    String? _$v$OmittedWhenNull;
    DateTime? _$v$DeletedAt;
    Object? _$v$Metadata;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$IncludeIfNullClassModelSchema._$keyOptions,
      )) {
        case _$IncludeIfNullClassModelSchema._$key$Id:
          if ((_$seen0 & _$IncludeIfNullClassModelSchema._$bit$Id) != 0) {
            throw const CodableException(
              'Duplicate field "id"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Id = _$keyed.readString();
          _$seen0 |= _$IncludeIfNullClassModelSchema._$bit$Id;
        case _$IncludeIfNullClassModelSchema._$key$Nickname:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Nickname = null;
          } else {
            _$v$Nickname = _$keyed.readString();
          }
        case _$IncludeIfNullClassModelSchema._$key$OmittedWhenNull:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OmittedWhenNull = null;
          } else {
            _$v$OmittedWhenNull = _$keyed.readString();
          }
        case _$IncludeIfNullClassModelSchema._$key$DeletedAt:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$DeletedAt = null;
          } else {
            _$v$DeletedAt = _$keyed.decodeValue(dateTimeCodable);
          }
        case _$IncludeIfNullClassModelSchema._$key$Metadata:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Metadata = null;
          } else {
            _$v$Metadata = _$keyed.decodeValue(jsonValueCodable);
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$IncludeIfNullClassModelSchema._$validate(_$seen0);

    return IncludeIfNullClassModel(
      id: _$v$Id!,
      nickname: _$v$Nickname,
      omittedWhenNull: _$v$OmittedWhenNull,
      deletedAt: _$v$DeletedAt,
      metadata: _$v$Metadata,
    );
  }

  @override
  int encodedFieldCount(IncludeIfNullClassModel _$instance) {
    var _$count = 4;
    if (_$instance.omittedWhenNull != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(IncludeIfNullClassModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$IncludeIfNullClassModelSchema._$name$Id,
      _$instance.id,
    );
    final _$v$Nickname = _$instance.nickname;
    if (_$v$Nickname != null) {
      _$keyed.encodeString(
        _$IncludeIfNullClassModelSchema._$name$Nickname,
        _$v$Nickname,
      );
    } else {
      _$keyed.encodeNull(_$IncludeIfNullClassModelSchema._$name$Nickname);
    }
    final _$v$OmittedWhenNull = _$instance.omittedWhenNull;
    if (_$v$OmittedWhenNull != null) {
      _$keyed.encodeString(
        _$IncludeIfNullClassModelSchema._$name$OmittedWhenNull,
        _$v$OmittedWhenNull,
      );
    }
    final _$v$DeletedAt = _$instance.deletedAt;
    if (_$v$DeletedAt != null) {
      _$keyed.encodeValue(
        _$IncludeIfNullClassModelSchema._$name$DeletedAt,
        _$v$DeletedAt,
        dateTimeCodable,
      );
    } else {
      _$keyed.encodeNull(_$IncludeIfNullClassModelSchema._$name$DeletedAt);
    }
    final _$v$Metadata = _$instance.metadata;
    if (_$v$Metadata != null) {
      _$keyed.encodeValue(
        _$IncludeIfNullClassModelSchema._$name$Metadata,
        _$v$Metadata,
        jsonValueCodable,
      );
    } else {
      _$keyed.encodeNull(_$IncludeIfNullClassModelSchema._$name$Metadata);
    }
  }

  @override
  void encode(IncludeIfNullClassModel _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for IncludeIfNullDefaultsModel
// =============================================================================
extension type const _$IncludeIfNullDefaultsModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Label = 'label';
  static const String _$name$OptOutLabel = 'optOutLabel';
  static const String _$name$PlainNullable = 'plainNullable';
  static const String _$name$ExplicitInclude = 'explicitInclude';
  static const String _$name$AnnDefaultNullable = 'annDefaultNullable';
  static const String _$name$NullOverrideDefault = 'nullOverrideDefault';

  // Key Indices for selectKeyIndex()
  static const int _$key$Label = 0;
  static const int _$key$OptOutLabel = 1;
  static const int _$key$PlainNullable = 2;
  static const int _$key$ExplicitInclude = 3;
  static const int _$key$AnnDefaultNullable = 4;
  static const int _$key$NullOverrideDefault = 5;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$IncludeIfNullDefaultsModelSchema._$name$Label,
    _$IncludeIfNullDefaultsModelSchema._$name$OptOutLabel,
    _$IncludeIfNullDefaultsModelSchema._$name$PlainNullable,
    _$IncludeIfNullDefaultsModelSchema._$name$ExplicitInclude,
    _$IncludeIfNullDefaultsModelSchema._$name$AnnDefaultNullable,
    _$IncludeIfNullDefaultsModelSchema._$name$NullOverrideDefault,
  ]);
}

// =============================================================================
// 2. Companion Codable for IncludeIfNullDefaultsModel
// =============================================================================
final class IncludeIfNullDefaultsModelCodable
    implements KeyedCodable<IncludeIfNullDefaultsModel> {
  const IncludeIfNullDefaultsModelCodable();

  @override
  IncludeIfNullDefaultsModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$IncludeIfNullDefaultsModelSchema._$keyOptions,
    );

    String? _$v$Label = 'fallback';
    String? _$v$OptOutLabel = 'fallback';
    String? _$v$PlainNullable;
    String? _$v$ExplicitInclude;
    String? _$v$AnnDefaultNullable = 'ann_default';
    String? _$v$NullOverrideDefault;
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$IncludeIfNullDefaultsModelSchema._$keyOptions,
      )) {
        case _$IncludeIfNullDefaultsModelSchema._$key$Label:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Label = null;
          } else {
            _$v$Label = _$keyed.readString();
          }
        case _$IncludeIfNullDefaultsModelSchema._$key$OptOutLabel:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptOutLabel = null;
          } else {
            _$v$OptOutLabel = _$keyed.readString();
          }
        case _$IncludeIfNullDefaultsModelSchema._$key$PlainNullable:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$PlainNullable = null;
          } else {
            _$v$PlainNullable = _$keyed.readString();
          }
        case _$IncludeIfNullDefaultsModelSchema._$key$ExplicitInclude:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$ExplicitInclude = null;
          } else {
            _$v$ExplicitInclude = _$keyed.readString();
          }
        case _$IncludeIfNullDefaultsModelSchema._$key$AnnDefaultNullable:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$AnnDefaultNullable = null;
          } else {
            _$v$AnnDefaultNullable = _$keyed.readString();
          }
        case _$IncludeIfNullDefaultsModelSchema._$key$NullOverrideDefault:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$NullOverrideDefault = null;
          } else {
            _$v$NullOverrideDefault = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    return IncludeIfNullDefaultsModel(
      label: _$v$Label,
      optOutLabel: _$v$OptOutLabel,
      plainNullable: _$v$PlainNullable,
      explicitInclude: _$v$ExplicitInclude,
      annDefaultNullable: _$v$AnnDefaultNullable,
      nullOverrideDefault: _$v$NullOverrideDefault,
    );
  }

  @override
  int encodedFieldCount(IncludeIfNullDefaultsModel _$instance) {
    var _$count = 3;
    if (_$instance.optOutLabel != null) _$count++;
    if (_$instance.plainNullable != null) _$count++;
    if (_$instance.nullOverrideDefault != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(
    IncludeIfNullDefaultsModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    final _$v$Label = _$instance.label;
    if (_$v$Label != null) {
      _$keyed.encodeString(
        _$IncludeIfNullDefaultsModelSchema._$name$Label,
        _$v$Label,
      );
    } else {
      _$keyed.encodeNull(_$IncludeIfNullDefaultsModelSchema._$name$Label);
    }
    final _$v$OptOutLabel = _$instance.optOutLabel;
    if (_$v$OptOutLabel != null) {
      _$keyed.encodeString(
        _$IncludeIfNullDefaultsModelSchema._$name$OptOutLabel,
        _$v$OptOutLabel,
      );
    }
    final _$v$PlainNullable = _$instance.plainNullable;
    if (_$v$PlainNullable != null) {
      _$keyed.encodeString(
        _$IncludeIfNullDefaultsModelSchema._$name$PlainNullable,
        _$v$PlainNullable,
      );
    }
    final _$v$ExplicitInclude = _$instance.explicitInclude;
    if (_$v$ExplicitInclude != null) {
      _$keyed.encodeString(
        _$IncludeIfNullDefaultsModelSchema._$name$ExplicitInclude,
        _$v$ExplicitInclude,
      );
    } else {
      _$keyed.encodeNull(
        _$IncludeIfNullDefaultsModelSchema._$name$ExplicitInclude,
      );
    }
    final _$v$AnnDefaultNullable = _$instance.annDefaultNullable;
    if (_$v$AnnDefaultNullable != null) {
      _$keyed.encodeString(
        _$IncludeIfNullDefaultsModelSchema._$name$AnnDefaultNullable,
        _$v$AnnDefaultNullable,
      );
    } else {
      _$keyed.encodeNull(
        _$IncludeIfNullDefaultsModelSchema._$name$AnnDefaultNullable,
      );
    }
    final _$v$NullOverrideDefault = _$instance.nullOverrideDefault;
    if (_$v$NullOverrideDefault != null) {
      _$keyed.encodeString(
        _$IncludeIfNullDefaultsModelSchema._$name$NullOverrideDefault,
        _$v$NullOverrideDefault,
      );
    }
  }

  @override
  void encode(IncludeIfNullDefaultsModel _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for IncludeIfNullGeneric
// =============================================================================
extension type const _$IncludeIfNullGenericSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Data = 'data';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Data = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$IncludeIfNullGenericSchema._$name$Id,
    _$IncludeIfNullGenericSchema._$name$Data,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Id = 1 << 0;
  static const int _$bit$Data = 1 << 1;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Id | _$bit$Data;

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
    if ((_$seen0 & _$bit$Data) == 0) {
      _$missing.add(_$name$Data);
    }
    throw CodableException(
      'Missing required fields for IncludeIfNullGeneric: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for IncludeIfNullGeneric
// =============================================================================
final class IncludeIfNullGenericCodable<T>
    implements KeyedCodable<IncludeIfNullGeneric<T>> {
  final Codable<T> _$t;

  const IncludeIfNullGenericCodable(this._$t);

  @override
  IncludeIfNullGeneric<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$IncludeIfNullGenericSchema._$keyOptions,
    );

    int? _$v$Id;
    T? _$v$Data;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$IncludeIfNullGenericSchema._$keyOptions,
      )) {
        case _$IncludeIfNullGenericSchema._$key$Id:
          if ((_$seen0 & _$IncludeIfNullGenericSchema._$bit$Id) != 0) {
            throw const CodableException(
              'Duplicate field "id"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Id = _$keyed.readInt();
          _$seen0 |= _$IncludeIfNullGenericSchema._$bit$Id;
        case _$IncludeIfNullGenericSchema._$key$Data:
          if ((_$seen0 & _$IncludeIfNullGenericSchema._$bit$Data) != 0) {
            throw const CodableException(
              'Duplicate field "data"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Data = null as T;
          } else {
            _$v$Data = _$keyed.decodeValue(this._$t);
          }
          _$seen0 |= _$IncludeIfNullGenericSchema._$bit$Data;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen0 |= _$IncludeIfNullGenericSchema._$bit$Data;
    }
    // Inlined fast-path check
    _$IncludeIfNullGenericSchema._$validate(_$seen0);

    return IncludeIfNullGeneric<T>(id: _$v$Id!, data: _$v$Data as T);
  }

  @override
  int encodedFieldCount(IncludeIfNullGeneric<T> _$instance) => 2;

  @override
  void encodeFields(IncludeIfNullGeneric<T> _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$IncludeIfNullGenericSchema._$name$Id, _$instance.id);
    final _$v$Data = _$instance.data;
    if (_$v$Data != null) {
      _$keyed.encodeValue(
        _$IncludeIfNullGenericSchema._$name$Data,
        _$v$Data,
        this._$t,
      );
    } else {
      _$keyed.encodeNull(_$IncludeIfNullGenericSchema._$name$Data);
    }
  }

  @override
  void encode(IncludeIfNullGeneric<T> _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Polymorphic Schema Descriptor for IncludeIfNullPolyBase
// =============================================================================
extension type const _$IncludeIfNullPolyBaseSchema(int _value) {
  static const String _$discriminatorKey = 'kind';
  static const String _$subtype$IncludeIfNullPolyLeaf = 'leaf';
}

// =============================================================================
// 2. Companion Codable for IncludeIfNullPolyBase
// =============================================================================
final class IncludeIfNullPolyBaseCodable
    implements KeyedCodable<IncludeIfNullPolyBase> {
  const IncludeIfNullPolyBaseCodable();

  @override
  IncludeIfNullPolyBase decode(Decoder _$decoder) {
    final _$mapped = _$decoder.mapped();
    if (!_$mapped.containsKey(
          _$IncludeIfNullPolyBaseSchema._$discriminatorKey,
        ) ||
        _$mapped.isNull(_$IncludeIfNullPolyBaseSchema._$discriminatorKey)) {
      throw CodableException.missingKey(
        _$IncludeIfNullPolyBaseSchema._$discriminatorKey,
      );
    }
    final _$discriminator = _$mapped.readString(
      _$IncludeIfNullPolyBaseSchema._$discriminatorKey,
    );
    return switch (_$discriminator) {
      _$IncludeIfNullPolyBaseSchema._$subtype$IncludeIfNullPolyLeaf =>
        const IncludeIfNullPolyLeafCodable().decode(_$decoder),
      _ => throw CodableException.unknownSubtype(
        discriminatorKey: _$IncludeIfNullPolyBaseSchema._$discriminatorKey,
        subtypeValue: _$discriminator,
      ),
    };
  }

  @override
  int encodedFieldCount(IncludeIfNullPolyBase _$instance) =>
      switch (_$instance) {
        final IncludeIfNullPolyLeaf _$sub =>
          1 + const IncludeIfNullPolyLeafCodable().encodedFieldCount(_$sub),
      };

  @override
  void encodeFields(IncludeIfNullPolyBase _$instance, KeyedEncoder _$keyed) {
    switch (_$instance) {
      case final IncludeIfNullPolyLeaf _$sub:
        _$keyed.encodeString(
          _$IncludeIfNullPolyBaseSchema._$discriminatorKey,
          _$IncludeIfNullPolyBaseSchema._$subtype$IncludeIfNullPolyLeaf,
        );
        const IncludeIfNullPolyLeafCodable().encodeFields(_$sub, _$keyed);
    }
  }

  @override
  void encode(IncludeIfNullPolyBase _$instance, Encoder _$encoder) {
    switch (_$instance) {
      case final IncludeIfNullPolyLeaf _$sub:
        final _$keyed = _$encoder.keyed(
          length:
              1 + const IncludeIfNullPolyLeafCodable().encodedFieldCount(_$sub),
        );
        _$keyed.encodeString(
          _$IncludeIfNullPolyBaseSchema._$discriminatorKey,
          _$IncludeIfNullPolyBaseSchema._$subtype$IncludeIfNullPolyLeaf,
        );
        const IncludeIfNullPolyLeafCodable().encodeFields(_$sub, _$keyed);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for IncludeIfNullPolyLeaf
// =============================================================================
extension type const _$IncludeIfNullPolyLeafSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Note = 'note';
  static const String _$name$OptionalTag = 'optionalTag';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Note = 1;
  static const int _$key$OptionalTag = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$IncludeIfNullPolyLeafSchema._$name$Id,
    _$IncludeIfNullPolyLeafSchema._$name$Note,
    _$IncludeIfNullPolyLeafSchema._$name$OptionalTag,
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
      'Missing required fields for IncludeIfNullPolyLeaf: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for IncludeIfNullPolyLeaf
// =============================================================================
final class IncludeIfNullPolyLeafCodable
    implements KeyedCodable<IncludeIfNullPolyLeaf> {
  const IncludeIfNullPolyLeafCodable();

  @override
  IncludeIfNullPolyLeaf decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$IncludeIfNullPolyLeafSchema._$keyOptions,
    );

    String? _$v$Id;
    String? _$v$Note;
    String? _$v$OptionalTag;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$IncludeIfNullPolyLeafSchema._$keyOptions,
      )) {
        case _$IncludeIfNullPolyLeafSchema._$key$Id:
          if ((_$seen0 & _$IncludeIfNullPolyLeafSchema._$bit$Id) != 0) {
            throw const CodableException(
              'Duplicate field "id"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Id = _$keyed.readString();
          _$seen0 |= _$IncludeIfNullPolyLeafSchema._$bit$Id;
        case _$IncludeIfNullPolyLeafSchema._$key$Note:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Note = null;
          } else {
            _$v$Note = _$keyed.readString();
          }
        case _$IncludeIfNullPolyLeafSchema._$key$OptionalTag:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptionalTag = null;
          } else {
            _$v$OptionalTag = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$IncludeIfNullPolyLeafSchema._$validate(_$seen0);

    return IncludeIfNullPolyLeaf(
      id: _$v$Id!,
      note: _$v$Note,
      optionalTag: _$v$OptionalTag,
    );
  }

  @override
  int encodedFieldCount(IncludeIfNullPolyLeaf _$instance) {
    var _$count = 2;
    if (_$instance.optionalTag != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(IncludeIfNullPolyLeaf _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$IncludeIfNullPolyLeafSchema._$name$Id,
      _$instance.id,
    );
    final _$v$Note = _$instance.note;
    if (_$v$Note != null) {
      _$keyed.encodeString(_$IncludeIfNullPolyLeafSchema._$name$Note, _$v$Note);
    } else {
      _$keyed.encodeNull(_$IncludeIfNullPolyLeafSchema._$name$Note);
    }
    final _$v$OptionalTag = _$instance.optionalTag;
    if (_$v$OptionalTag != null) {
      _$keyed.encodeString(
        _$IncludeIfNullPolyLeafSchema._$name$OptionalTag,
        _$v$OptionalTag,
      );
    }
  }

  @override
  void encode(IncludeIfNullPolyLeaf _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for MutableNullableModel
// =============================================================================
extension type const _$MutableNullableModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Note = 'note';
  static const String _$name$AlwaysEmit = 'alwaysEmit';

  // Key Indices for selectKeyIndex()
  static const int _$key$Note = 0;
  static const int _$key$AlwaysEmit = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$MutableNullableModelSchema._$name$Note,
    _$MutableNullableModelSchema._$name$AlwaysEmit,
  ]);
}

// =============================================================================
// 2. Companion Codable for MutableNullableModel
// =============================================================================
final class MutableNullableModelCodable
    implements KeyedCodable<MutableNullableModel> {
  const MutableNullableModelCodable();

  @override
  MutableNullableModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$MutableNullableModelSchema._$keyOptions,
    );

    String? _$v$Note;
    String? _$v$AlwaysEmit;
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$MutableNullableModelSchema._$keyOptions,
      )) {
        case _$MutableNullableModelSchema._$key$Note:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Note = null;
          } else {
            _$v$Note = _$keyed.readString();
          }
        case _$MutableNullableModelSchema._$key$AlwaysEmit:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$AlwaysEmit = null;
          } else {
            _$v$AlwaysEmit = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    return MutableNullableModel(note: _$v$Note, alwaysEmit: _$v$AlwaysEmit);
  }

  @override
  int encodedFieldCount(MutableNullableModel _$instance) {
    var _$count = 1;
    if (_$instance.note != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(MutableNullableModel _$instance, KeyedEncoder _$keyed) {
    final _$v$Note = _$instance.note;
    if (_$v$Note != null) {
      _$keyed.encodeString(_$MutableNullableModelSchema._$name$Note, _$v$Note);
    }
    final _$v$AlwaysEmit = _$instance.alwaysEmit;
    if (_$v$AlwaysEmit != null) {
      _$keyed.encodeString(
        _$MutableNullableModelSchema._$name$AlwaysEmit,
        _$v$AlwaysEmit,
      );
    } else {
      _$keyed.encodeNull(_$MutableNullableModelSchema._$name$AlwaysEmit);
    }
  }

  @override
  void encode(MutableNullableModel _$instance, Encoder _$encoder) {
    var _$count = 1;
    final _$v$Note = _$instance.note;
    if (_$v$Note != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Note != null) {
      _$keyed.encodeString(_$MutableNullableModelSchema._$name$Note, _$v$Note);
    }
    final _$v$AlwaysEmit = _$instance.alwaysEmit;
    if (_$v$AlwaysEmit != null) {
      _$keyed.encodeString(
        _$MutableNullableModelSchema._$name$AlwaysEmit,
        _$v$AlwaysEmit,
      );
    } else {
      _$keyed.encodeNull(_$MutableNullableModelSchema._$name$AlwaysEmit);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NestedPrimitiveListsModel
// =============================================================================
extension type const _$NestedPrimitiveListsModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Doubles3d = 'doubles3d';
  static const String _$name$Ints2d = 'ints2d';
  static const String _$name$Ints3d = 'ints3d';
  static const String _$name$Ints4d = 'ints4d';
  static const String _$name$Strings2d = 'strings2d';
  static const String _$name$Strings3d = 'strings3d';
  static const String _$name$Bools2d = 'bools2d';
  static const String _$name$Bools3d = 'bools3d';
  static const String _$name$NullableInnerDoubles = 'nullableInnerDoubles';
  static const String _$name$Nullable3dInts = 'nullable3dInts';
  static const String _$name$NullableElementDoubles = 'nullableElementDoubles';
  static const String _$name$Nullable3dStrings = 'nullable3dStrings';
  static const String _$name$NullableMixedBools = 'nullableMixedBools';
  static const String _$name$OptionalDoubles3d = 'optionalDoubles3d';
  static const String _$name$MapOfDoubles2d = 'mapOfDoubles2d';

  // Key Indices for selectKeyIndex()
  static const int _$key$Doubles3d = 0;
  static const int _$key$Ints2d = 1;
  static const int _$key$Ints3d = 2;
  static const int _$key$Ints4d = 3;
  static const int _$key$Strings2d = 4;
  static const int _$key$Strings3d = 5;
  static const int _$key$Bools2d = 6;
  static const int _$key$Bools3d = 7;
  static const int _$key$NullableInnerDoubles = 8;
  static const int _$key$Nullable3dInts = 9;
  static const int _$key$NullableElementDoubles = 10;
  static const int _$key$Nullable3dStrings = 11;
  static const int _$key$NullableMixedBools = 12;
  static const int _$key$OptionalDoubles3d = 13;
  static const int _$key$MapOfDoubles2d = 14;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$NestedPrimitiveListsModelSchema._$name$Doubles3d,
    _$NestedPrimitiveListsModelSchema._$name$Ints2d,
    _$NestedPrimitiveListsModelSchema._$name$Ints3d,
    _$NestedPrimitiveListsModelSchema._$name$Ints4d,
    _$NestedPrimitiveListsModelSchema._$name$Strings2d,
    _$NestedPrimitiveListsModelSchema._$name$Strings3d,
    _$NestedPrimitiveListsModelSchema._$name$Bools2d,
    _$NestedPrimitiveListsModelSchema._$name$Bools3d,
    _$NestedPrimitiveListsModelSchema._$name$NullableInnerDoubles,
    _$NestedPrimitiveListsModelSchema._$name$Nullable3dInts,
    _$NestedPrimitiveListsModelSchema._$name$NullableElementDoubles,
    _$NestedPrimitiveListsModelSchema._$name$Nullable3dStrings,
    _$NestedPrimitiveListsModelSchema._$name$NullableMixedBools,
    _$NestedPrimitiveListsModelSchema._$name$OptionalDoubles3d,
    _$NestedPrimitiveListsModelSchema._$name$MapOfDoubles2d,
  ]);
}

// =============================================================================
// 2. Companion Codable for NestedPrimitiveListsModel
// =============================================================================
final class NestedPrimitiveListsModelCodable
    implements KeyedCodable<NestedPrimitiveListsModel> {
  const NestedPrimitiveListsModelCodable();

  @override
  NestedPrimitiveListsModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NestedPrimitiveListsModelSchema._$keyOptions,
    );

    List<List<List<double>>> _$v$Doubles3d = const [];
    List<List<int>> _$v$Ints2d = const [];
    List<List<List<int>>> _$v$Ints3d = const [];
    List<List<List<List<int>>>> _$v$Ints4d = const [];
    List<List<String>> _$v$Strings2d = const [];
    List<List<List<String>>> _$v$Strings3d = const [];
    List<List<bool>> _$v$Bools2d = const [];
    List<List<List<bool>>> _$v$Bools3d = const [];
    List<List<double>?> _$v$NullableInnerDoubles = const [];
    List<List<List<int>?>?> _$v$Nullable3dInts = const [];
    List<List<double?>> _$v$NullableElementDoubles = const [];
    List<List<List<String?>>> _$v$Nullable3dStrings = const [];
    List<List<List<bool?>?>> _$v$NullableMixedBools = const [];
    List<List<List<double>>>? _$v$OptionalDoubles3d;
    Map<String, List<List<double>>> _$v$MapOfDoubles2d = const {};
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$NestedPrimitiveListsModelSchema._$keyOptions,
      )) {
        case _$NestedPrimitiveListsModelSchema._$key$Doubles3d:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<List<double>>>[];
            while (_$u.moveNext()) {
              final _$u1 = _$u.nestedDecoder().unkeyed();
              final _$l1 = <List<double>>[];
              while (_$u1.moveNext()) {
                _$l1.add(_$u1.decodeDoubleList());
              }
              _$l.add(_$l1);
            }
            _$v$Doubles3d = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$Ints2d:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<int>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeIntList());
            }
            _$v$Ints2d = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$Ints3d:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<List<int>>>[];
            while (_$u.moveNext()) {
              final _$u1 = _$u.nestedDecoder().unkeyed();
              final _$l1 = <List<int>>[];
              while (_$u1.moveNext()) {
                _$l1.add(_$u1.decodeIntList());
              }
              _$l.add(_$l1);
            }
            _$v$Ints3d = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$Ints4d:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<List<List<int>>>>[];
            while (_$u.moveNext()) {
              final _$u1 = _$u.nestedDecoder().unkeyed();
              final _$l1 = <List<List<int>>>[];
              while (_$u1.moveNext()) {
                final _$u2 = _$u1.nestedDecoder().unkeyed();
                final _$l2 = <List<int>>[];
                while (_$u2.moveNext()) {
                  _$l2.add(_$u2.decodeIntList());
                }
                _$l1.add(_$l2);
              }
              _$l.add(_$l1);
            }
            _$v$Ints4d = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$Strings2d:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<String>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeStringList());
            }
            _$v$Strings2d = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$Strings3d:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<List<String>>>[];
            while (_$u.moveNext()) {
              final _$u1 = _$u.nestedDecoder().unkeyed();
              final _$l1 = <List<String>>[];
              while (_$u1.moveNext()) {
                _$l1.add(_$u1.decodeStringList());
              }
              _$l.add(_$l1);
            }
            _$v$Strings3d = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$Bools2d:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<bool>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeBoolList());
            }
            _$v$Bools2d = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$Bools3d:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<List<bool>>>[];
            while (_$u.moveNext()) {
              final _$u1 = _$u.nestedDecoder().unkeyed();
              final _$l1 = <List<bool>>[];
              while (_$u1.moveNext()) {
                _$l1.add(_$u1.decodeBoolList());
              }
              _$l.add(_$l1);
            }
            _$v$Bools3d = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$NullableInnerDoubles:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<double>?>[];
            while (_$u.moveNext()) {
              if (_$u.isNextNull()) {
                _$u.readNull();
                _$l.add(null);
              } else {
                _$l.add(_$u.decodeDoubleList());
              }
            }
            _$v$NullableInnerDoubles = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$Nullable3dInts:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<List<int>?>?>[];
            while (_$u.moveNext()) {
              if (_$u.isNextNull()) {
                _$u.readNull();
                _$l.add(null);
              } else {
                final _$u1 = _$u.nestedDecoder().unkeyed();
                final _$l1 = <List<int>?>[];
                while (_$u1.moveNext()) {
                  if (_$u1.isNextNull()) {
                    _$u1.readNull();
                    _$l1.add(null);
                  } else {
                    _$l1.add(_$u1.decodeIntList());
                  }
                }
                _$l.add(_$l1);
              }
            }
            _$v$Nullable3dInts = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$NullableElementDoubles:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<double?>>[];
            while (_$u.moveNext()) {
              final _$u1 = _$u.nestedDecoder().unkeyed();
              final _$l1 = <double?>[];
              while (_$u1.moveNext()) {
                _$l1.add(_$u1.readNullableDouble());
              }
              _$l.add(_$l1);
            }
            _$v$NullableElementDoubles = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$Nullable3dStrings:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<List<String?>>>[];
            while (_$u.moveNext()) {
              final _$u1 = _$u.nestedDecoder().unkeyed();
              final _$l1 = <List<String?>>[];
              while (_$u1.moveNext()) {
                final _$u2 = _$u1.nestedDecoder().unkeyed();
                final _$l2 = <String?>[];
                while (_$u2.moveNext()) {
                  _$l2.add(_$u2.readNullableString());
                }
                _$l1.add(_$l2);
              }
              _$l.add(_$l1);
            }
            _$v$Nullable3dStrings = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$NullableMixedBools:
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<List<bool?>?>>[];
            while (_$u.moveNext()) {
              final _$u1 = _$u.nestedDecoder().unkeyed();
              final _$l1 = <List<bool?>?>[];
              while (_$u1.moveNext()) {
                if (_$u1.isNextNull()) {
                  _$u1.readNull();
                  _$l1.add(null);
                } else {
                  final _$u2 = _$u1.nestedDecoder().unkeyed();
                  final _$l2 = <bool?>[];
                  while (_$u2.moveNext()) {
                    _$l2.add(_$u2.readNullableBool());
                  }
                  _$l1.add(_$l2);
                }
              }
              _$l.add(_$l1);
            }
            _$v$NullableMixedBools = _$l;
          }
        case _$NestedPrimitiveListsModelSchema._$key$OptionalDoubles3d:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptionalDoubles3d = null;
          } else {
            {
              final _$u = _$keyed.nestedDecoder().unkeyed();
              final _$l = <List<List<double>>>[];
              while (_$u.moveNext()) {
                final _$u1 = _$u.nestedDecoder().unkeyed();
                final _$l1 = <List<double>>[];
                while (_$u1.moveNext()) {
                  _$l1.add(_$u1.decodeDoubleList());
                }
                _$l.add(_$l1);
              }
              _$v$OptionalDoubles3d = _$l;
            }
          }
        case _$NestedPrimitiveListsModelSchema._$key$MapOfDoubles2d:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, List<List<double>>>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              {
                final _$u1 = _$k.nestedDecoder().unkeyed();
                final _$l1 = <List<double>>[];
                while (_$u1.moveNext()) {
                  _$l1.add(_$u1.decodeDoubleList());
                }
                _$m[_$key] = _$l1;
              }
            }
            _$v$MapOfDoubles2d = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return NestedPrimitiveListsModel(
      doubles3d: _$v$Doubles3d,
      ints2d: _$v$Ints2d,
      ints3d: _$v$Ints3d,
      ints4d: _$v$Ints4d,
      strings2d: _$v$Strings2d,
      strings3d: _$v$Strings3d,
      bools2d: _$v$Bools2d,
      bools3d: _$v$Bools3d,
      nullableInnerDoubles: _$v$NullableInnerDoubles,
      nullable3dInts: _$v$Nullable3dInts,
      nullableElementDoubles: _$v$NullableElementDoubles,
      nullable3dStrings: _$v$Nullable3dStrings,
      nullableMixedBools: _$v$NullableMixedBools,
      optionalDoubles3d: _$v$OptionalDoubles3d,
      mapOfDoubles2d: _$v$MapOfDoubles2d,
    );
  }

  @override
  int encodedFieldCount(NestedPrimitiveListsModel _$instance) {
    var _$count = 14;
    if (_$instance.optionalDoubles3d != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(
    NestedPrimitiveListsModel _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$Doubles3d,
      _$instance.doubles3d,
      Encodable.fromFunction((List<List<double>> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            {
              final _$u1 = _$u.nestedEncoder().unkeyed(length: _$elem.length);
              for (final _$elem1 in _$elem) {
                _$u1.encodeDouble(_$elem1);
              }
            }
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$Ints2d,
      _$instance.ints2d,
      Encodable.fromFunction((List<int> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeInt(_$elem);
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$Ints3d,
      _$instance.ints3d,
      Encodable.fromFunction((List<List<int>> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            {
              final _$u1 = _$u.nestedEncoder().unkeyed(length: _$elem.length);
              for (final _$elem1 in _$elem) {
                _$u1.encodeInt(_$elem1);
              }
            }
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$Ints4d,
      _$instance.ints4d,
      Encodable.fromFunction((List<List<List<int>>> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            {
              final _$u1 = _$u.nestedEncoder().unkeyed(length: _$elem.length);
              for (final _$elem1 in _$elem) {
                {
                  final _$u2 = _$u1.nestedEncoder().unkeyed(
                    length: _$elem1.length,
                  );
                  for (final _$elem2 in _$elem1) {
                    _$u2.encodeInt(_$elem2);
                  }
                }
              }
            }
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$Strings2d,
      _$instance.strings2d,
      Encodable.fromFunction((List<String> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeString(_$elem);
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$Strings3d,
      _$instance.strings3d,
      Encodable.fromFunction((List<List<String>> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            {
              final _$u1 = _$u.nestedEncoder().unkeyed(length: _$elem.length);
              for (final _$elem1 in _$elem) {
                _$u1.encodeString(_$elem1);
              }
            }
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$Bools2d,
      _$instance.bools2d,
      Encodable.fromFunction((List<bool> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeBool(_$elem);
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$Bools3d,
      _$instance.bools3d,
      Encodable.fromFunction((List<List<bool>> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            {
              final _$u1 = _$u.nestedEncoder().unkeyed(length: _$elem.length);
              for (final _$elem1 in _$elem) {
                _$u1.encodeBool(_$elem1);
              }
            }
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$NullableInnerDoubles,
      _$instance.nullableInnerDoubles,
      Encodable.fromFunction((List<double>? _$item, _$e) {
        if (_$item case final _$val0?) {
          {
            final _$u1 = _$e.unkeyed(length: _$val0.length);
            for (final _$elem1 in _$val0) {
              _$u1.encodeDouble(_$elem1);
            }
          }
        } else {
          _$e.singleValue().encodeNull();
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$Nullable3dInts,
      _$instance.nullable3dInts,
      Encodable.fromFunction((List<List<int>?>? _$item, _$e) {
        if (_$item case final _$val0?) {
          {
            final _$u1 = _$e.unkeyed(length: _$val0.length);
            for (final _$elem1 in _$val0) {
              if (_$elem1 case final _$val2?) {
                {
                  final _$u3 = _$u1.nestedEncoder().unkeyed(
                    length: _$val2.length,
                  );
                  for (final _$elem3 in _$val2) {
                    _$u3.encodeInt(_$elem3);
                  }
                }
              } else {
                _$u1.nestedEncoder().singleValue().encodeNull();
              }
            }
          }
        } else {
          _$e.singleValue().encodeNull();
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$NullableElementDoubles,
      _$instance.nullableElementDoubles,
      Encodable.fromFunction((List<double?> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            _$u.encodeNullableDouble(_$elem);
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$Nullable3dStrings,
      _$instance.nullable3dStrings,
      Encodable.fromFunction((List<List<String?>> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            {
              final _$u1 = _$u.nestedEncoder().unkeyed(length: _$elem.length);
              for (final _$elem1 in _$elem) {
                _$u1.encodeNullableString(_$elem1);
              }
            }
          }
        }
      }),
    );
    _$keyed.encodeList(
      _$NestedPrimitiveListsModelSchema._$name$NullableMixedBools,
      _$instance.nullableMixedBools,
      Encodable.fromFunction((List<List<bool?>?> _$item, _$e) {
        {
          final _$u = _$e.unkeyed(length: _$item.length);
          for (final _$elem in _$item) {
            if (_$elem case final _$val1?) {
              {
                final _$u2 = _$u.nestedEncoder().unkeyed(length: _$val1.length);
                for (final _$elem2 in _$val1) {
                  _$u2.encodeNullableBool(_$elem2);
                }
              }
            } else {
              _$u.nestedEncoder().singleValue().encodeNull();
            }
          }
        }
      }),
    );
    final _$v$OptionalDoubles3d = _$instance.optionalDoubles3d;
    if (_$v$OptionalDoubles3d != null) {
      _$keyed.encodeList(
        _$NestedPrimitiveListsModelSchema._$name$OptionalDoubles3d,
        _$v$OptionalDoubles3d,
        Encodable.fromFunction((List<List<double>> _$item, _$e) {
          {
            final _$u = _$e.unkeyed(length: _$item.length);
            for (final _$elem in _$item) {
              {
                final _$u1 = _$u.nestedEncoder().unkeyed(length: _$elem.length);
                for (final _$elem1 in _$elem) {
                  _$u1.encodeDouble(_$elem1);
                }
              }
            }
          }
        }),
      );
    }
    {
      final _$k = _$keyed
          .nestedEncoder(
            _$NestedPrimitiveListsModelSchema._$name$MapOfDoubles2d,
          )
          .keyed(length: _$instance.mapOfDoubles2d.length);
      for (final _$entry in _$instance.mapOfDoubles2d.entries) {
        {
          final _$u1 = _$k
              .nestedEncoder(_$entry.key)
              .unkeyed(length: _$entry.value.length);
          for (final _$elem1 in _$entry.value) {
            {
              final _$u2 = _$u1.nestedEncoder().unkeyed(length: _$elem1.length);
              for (final _$elem2 in _$elem1) {
                _$u2.encodeDouble(_$elem2);
              }
            }
          }
        }
      }
    }
  }

  @override
  void encode(NestedPrimitiveListsModel _$instance, Encoder _$encoder) {
    encodeFields(
      _$instance,
      _$encoder.keyed(length: encodedFieldCount(_$instance)),
    );
  }
}
