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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$PointSchema._$name$X,
    _$PointSchema._$name$Y,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$PointSchema _$none = _$PointSchema(0);
  static const int _$bit$X = 1 << 0;
  static const _$PointSchema _$flag$X = _$PointSchema(_$bit$X);
  static const int _$bit$Y = 1 << 1;
  static const _$PointSchema _$flag$Y = _$PointSchema(_$bit$Y);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PointSchema _$golden = _$PointSchema(_$bit$X | _$bit$Y);

  @pragma('vm:prefer-inline')
  _$PointSchema operator |(_$PointSchema other) =>
      _$PointSchema(_value | other._value);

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
      'Missing required fields for Point: ${_$missing.join(", ")}',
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
    var _$seen = _$PointSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PointSchema._$keyOptions)) {
        case _$PointSchema._$key$X:
          if ((_$seen._value & _$PointSchema._$bit$X) != 0) {
            throw const CodableException('Duplicate field "x"');
          }
          _$v$X = _$keyed.readDouble();
          _$seen |= _$PointSchema._$flag$X;
        case _$PointSchema._$key$Y:
          if ((_$seen._value & _$PointSchema._$bit$Y) != 0) {
            throw const CodableException('Duplicate field "y"');
          }
          _$v$Y = _$keyed.readDouble();
          _$seen |= _$PointSchema._$flag$Y;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return Point(_$v$X!, _$v$Y!);
  }

  List<Point> decodeList(Decoder _$decoder) {
    final _$flatDoubles = _$decoder.decodeUniformDoubleList(const [
      ['x'],
      ['y'],
    ]);
    if (_$flatDoubles != null) {
      final _$count = _$flatDoubles.length ~/ 2;
      return List<Point>.generate(
        _$count,
        (_$i) => Point(_$flatDoubles[_$i * 2 + 0], _$flatDoubles[_$i * 2 + 1]),
        growable: true,
      );
    }

    final _$unkeyed = _$decoder.unkeyed();
    final _$list = <Point>[];
    while (_$unkeyed.moveNext()) {
      _$list.add(decode(_$unkeyed.nestedDecoder()));
    }
    return _$list;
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$UserAccountSchema._$name$Id,
    _$UserAccountSchema._$name$EmailAddress,
    _$UserAccountSchema._$alias$EmailAddressEmail,
    _$UserAccountSchema._$alias$EmailAddressContactEmail,
    _$UserAccountSchema._$name$Role,
    _$UserAccountSchema._$name$Tags,
    _$UserAccountSchema._$name$Location,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$UserAccountSchema _$none = _$UserAccountSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$UserAccountSchema _$flag$Id = _$UserAccountSchema(_$bit$Id);
  static const int _$bit$EmailAddress = 1 << 1;
  static const _$UserAccountSchema _$flag$EmailAddress = _$UserAccountSchema(
    _$bit$EmailAddress,
  );
  static const int _$bit$Role = 1 << 2;
  static const _$UserAccountSchema _$flag$Role = _$UserAccountSchema(
    _$bit$Role,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$UserAccountSchema _$golden = _$UserAccountSchema(
    _$bit$Id | _$bit$EmailAddress | _$bit$Role,
  );

  @pragma('vm:prefer-inline')
  _$UserAccountSchema operator |(_$UserAccountSchema other) =>
      _$UserAccountSchema(_value | other._value);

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
    if ((_value & _$bit$EmailAddress) == 0) {
      _$missing.add(_$name$EmailAddress);
    }
    if ((_value & _$bit$Role) == 0) {
      _$missing.add(_$name$Role);
    }
    throw CodableException(
      'Missing required fields for UserAccount: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
    var _$seen = _$UserAccountSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$UserAccountSchema._$keyOptions)) {
        case _$UserAccountSchema._$key$Id:
          if ((_$seen._value & _$UserAccountSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readString();
          _$seen |= _$UserAccountSchema._$flag$Id;
        case _$UserAccountSchema._$key$EmailAddress:
        case _$UserAccountSchema._$aliasKey$EmailAddressEmail:
        case _$UserAccountSchema._$aliasKey$EmailAddressContactEmail:
          if ((_$seen._value & _$UserAccountSchema._$bit$EmailAddress) != 0) {
            throw const CodableException('Duplicate field "email_address"');
          }
          _$v$EmailAddress = _$keyed.readString();
          _$seen |= _$UserAccountSchema._$flag$EmailAddress;
        case _$UserAccountSchema._$key$Role:
          if ((_$seen._value & _$UserAccountSchema._$bit$Role) != 0) {
            throw const CodableException('Duplicate field "role"');
          }
          final _$enumIndex = _$keyed.selectStringIndex(
            _$UserAccountSchema._$enum$UserRole,
          );
          if (_$enumIndex >= 0 && _$enumIndex < UserRole.values.length) {
            _$v$Role = UserRole.values[_$enumIndex];
          } else {
            throw const CodableException('Unknown UserRole value');
          }
          _$seen |= _$UserAccountSchema._$flag$Role;
        case _$UserAccountSchema._$key$Tags:
          _$v$Tags = _$keyed.decodeStringList();
        case _$UserAccountSchema._$key$Location:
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

    // Inlined fast-path check
    _$seen._$validate();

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
    var _$count = 4;
    final _$v$Location = _$instance.location;
    if (_$v$Location != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(_$UserAccountSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(
      _$UserAccountSchema._$name$EmailAddress,
      _$instance.emailAddress,
    );
    _$keyed.encodeString(_$UserAccountSchema._$name$Role, _$instance.role.name);
    _$keyed.encodeStringList(_$UserAccountSchema._$name$Tags, _$instance.tags);
    if (_$v$Location != null) {
      _$keyed.encodeDoubleList(
        _$UserAccountSchema._$name$Location,
        _$v$Location,
      );
    }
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$AddressSchema._$name$City,
    _$AddressSchema._$name$Street,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$AddressSchema _$none = _$AddressSchema(0);
  static const int _$bit$City = 1 << 0;
  static const _$AddressSchema _$flag$City = _$AddressSchema(_$bit$City);
  static const int _$bit$Street = 1 << 1;
  static const _$AddressSchema _$flag$Street = _$AddressSchema(_$bit$Street);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$AddressSchema _$golden = _$AddressSchema(
    _$bit$City | _$bit$Street,
  );

  @pragma('vm:prefer-inline')
  _$AddressSchema operator |(_$AddressSchema other) =>
      _$AddressSchema(_value | other._value);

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
    if ((_value & _$bit$City) == 0) {
      _$missing.add(_$name$City);
    }
    if ((_value & _$bit$Street) == 0) {
      _$missing.add(_$name$Street);
    }
    throw CodableException(
      'Missing required fields for Address: ${_$missing.join(", ")}',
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
    var _$seen = _$AddressSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$AddressSchema._$keyOptions)) {
        case _$AddressSchema._$key$City:
          if ((_$seen._value & _$AddressSchema._$bit$City) != 0) {
            throw const CodableException('Duplicate field "city"');
          }
          _$v$City = _$keyed.readString();
          _$seen |= _$AddressSchema._$flag$City;
        case _$AddressSchema._$key$Street:
          if ((_$seen._value & _$AddressSchema._$bit$Street) != 0) {
            throw const CodableException('Duplicate field "street"');
          }
          _$v$Street = _$keyed.readString();
          _$seen |= _$AddressSchema._$flag$Street;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$EnterpriseSchema._$name$Name,
    _$EnterpriseSchema._$name$Headquarter,
    _$EnterpriseSchema._$name$Branches,
    _$EnterpriseSchema._$name$Categories,
    _$EnterpriseSchema._$name$HeadcountByDept,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$EnterpriseSchema _$none = _$EnterpriseSchema(0);
  static const int _$bit$Name = 1 << 0;
  static const _$EnterpriseSchema _$flag$Name = _$EnterpriseSchema(_$bit$Name);
  static const int _$bit$Headquarter = 1 << 1;
  static const _$EnterpriseSchema _$flag$Headquarter = _$EnterpriseSchema(
    _$bit$Headquarter,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$EnterpriseSchema _$golden = _$EnterpriseSchema(
    _$bit$Name | _$bit$Headquarter,
  );

  @pragma('vm:prefer-inline')
  _$EnterpriseSchema operator |(_$EnterpriseSchema other) =>
      _$EnterpriseSchema(_value | other._value);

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
    if ((_value & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    if ((_value & _$bit$Headquarter) == 0) {
      _$missing.add(_$name$Headquarter);
    }
    throw CodableException(
      'Missing required fields for Enterprise: ${_$missing.join(", ")}',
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
    var _$seen = _$EnterpriseSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EnterpriseSchema._$keyOptions)) {
        case _$EnterpriseSchema._$key$Name:
          if ((_$seen._value & _$EnterpriseSchema._$bit$Name) != 0) {
            throw const CodableException('Duplicate field "name"');
          }
          _$v$Name = _$keyed.readString();
          _$seen |= _$EnterpriseSchema._$flag$Name;
        case _$EnterpriseSchema._$key$Headquarter:
          if ((_$seen._value & _$EnterpriseSchema._$bit$Headquarter) != 0) {
            throw const CodableException('Duplicate field "headquarter"');
          }
          _$v$Headquarter = const AddressCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$EnterpriseSchema._$flag$Headquarter;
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
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$UserProfileCustomSchema._$name$Id,
    _$UserProfileCustomSchema._$name$Zip,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$UserProfileCustomSchema _$none = _$UserProfileCustomSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$UserProfileCustomSchema _$flag$Id = _$UserProfileCustomSchema(
    _$bit$Id,
  );
  static const int _$bit$Zip = 1 << 1;
  static const _$UserProfileCustomSchema _$flag$Zip = _$UserProfileCustomSchema(
    _$bit$Zip,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$UserProfileCustomSchema _$golden = _$UserProfileCustomSchema(
    _$bit$Id | _$bit$Zip,
  );

  @pragma('vm:prefer-inline')
  _$UserProfileCustomSchema operator |(_$UserProfileCustomSchema other) =>
      _$UserProfileCustomSchema(_value | other._value);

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
    if ((_value & _$bit$Zip) == 0) {
      _$missing.add(_$name$Zip);
    }
    throw CodableException(
      'Missing required fields for UserProfileCustom: ${_$missing.join(", ")}',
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
    var _$seen = _$UserProfileCustomSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$UserProfileCustomSchema._$keyOptions)) {
        case _$UserProfileCustomSchema._$key$Id:
          if ((_$seen._value & _$UserProfileCustomSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readString();
          _$seen |= _$UserProfileCustomSchema._$flag$Id;
        case _$UserProfileCustomSchema._$key$Zip:
          if ((_$seen._value & _$UserProfileCustomSchema._$bit$Zip) != 0) {
            throw const CodableException('Duplicate field "zip"');
          }
          _$v$Zip = _$keyed.decodeValue(const ZipCodeDecoder());
          _$seen |= _$UserProfileCustomSchema._$flag$Zip;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CodableKeyVariantsModelSchema._$name$Zip,
    _$CodableKeyVariantsModelSchema._$name$DecodeOnlyZip,
    _$CodableKeyVariantsModelSchema._$name$UpperCode,
    _$CodableKeyVariantsModelSchema._$name$CreatedAt,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CodableKeyVariantsModelSchema _$none =
      _$CodableKeyVariantsModelSchema(0);
  static const int _$bit$Zip = 1 << 0;
  static const _$CodableKeyVariantsModelSchema _$flag$Zip =
      _$CodableKeyVariantsModelSchema(_$bit$Zip);
  static const int _$bit$DecodeOnlyZip = 1 << 1;
  static const _$CodableKeyVariantsModelSchema _$flag$DecodeOnlyZip =
      _$CodableKeyVariantsModelSchema(_$bit$DecodeOnlyZip);
  static const int _$bit$UpperCode = 1 << 2;
  static const _$CodableKeyVariantsModelSchema _$flag$UpperCode =
      _$CodableKeyVariantsModelSchema(_$bit$UpperCode);
  static const int _$bit$CreatedAt = 1 << 3;
  static const _$CodableKeyVariantsModelSchema _$flag$CreatedAt =
      _$CodableKeyVariantsModelSchema(_$bit$CreatedAt);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CodableKeyVariantsModelSchema _$golden =
      _$CodableKeyVariantsModelSchema(
        _$bit$Zip | _$bit$DecodeOnlyZip | _$bit$UpperCode | _$bit$CreatedAt,
      );

  @pragma('vm:prefer-inline')
  _$CodableKeyVariantsModelSchema operator |(
    _$CodableKeyVariantsModelSchema other,
  ) => _$CodableKeyVariantsModelSchema(_value | other._value);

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
    if ((_value & _$bit$Zip) == 0) {
      _$missing.add(_$name$Zip);
    }
    if ((_value & _$bit$DecodeOnlyZip) == 0) {
      _$missing.add(_$name$DecodeOnlyZip);
    }
    if ((_value & _$bit$UpperCode) == 0) {
      _$missing.add(_$name$UpperCode);
    }
    if ((_value & _$bit$CreatedAt) == 0) {
      _$missing.add(_$name$CreatedAt);
    }
    throw CodableException(
      'Missing required fields for CodableKeyVariantsModel: ${_$missing.join(", ")}',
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
    var _$seen = _$CodableKeyVariantsModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$CodableKeyVariantsModelSchema._$keyOptions,
      )) {
        case _$CodableKeyVariantsModelSchema._$key$Zip:
          if ((_$seen._value & _$CodableKeyVariantsModelSchema._$bit$Zip) !=
              0) {
            throw const CodableException('Duplicate field "zip"');
          }
          _$v$Zip = _$keyed.decodeValue(const ZipCodeDecoder());
          _$seen |= _$CodableKeyVariantsModelSchema._$flag$Zip;
        case _$CodableKeyVariantsModelSchema._$key$DecodeOnlyZip:
          if ((_$seen._value &
                  _$CodableKeyVariantsModelSchema._$bit$DecodeOnlyZip) !=
              0) {
            throw const CodableException('Duplicate field "decodeOnlyZip"');
          }
          _$v$DecodeOnlyZip = _$keyed.decodeValue(const ZipDecodeOnly());
          _$seen |= _$CodableKeyVariantsModelSchema._$flag$DecodeOnlyZip;
        case _$CodableKeyVariantsModelSchema._$key$UpperCode:
          if ((_$seen._value &
                  _$CodableKeyVariantsModelSchema._$bit$UpperCode) !=
              0) {
            throw const CodableException('Duplicate field "upperCode"');
          }
          _$v$UpperCode = _$keyed.readString();
          _$seen |= _$CodableKeyVariantsModelSchema._$flag$UpperCode;
        case _$CodableKeyVariantsModelSchema._$key$CreatedAt:
          if ((_$seen._value &
                  _$CodableKeyVariantsModelSchema._$bit$CreatedAt) !=
              0) {
            throw const CodableException('Duplicate field "createdAt"');
          }
          _$v$CreatedAt = _$keyed.decodeValue(const EpochMsDateTimeDecoder());
          _$seen |= _$CodableKeyVariantsModelSchema._$flag$CreatedAt;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NumericMeasurementSchema._$name$Score,
    _$NumericMeasurementSchema._$name$OptionalScore,
    _$NumericMeasurementSchema._$name$Samples,
    _$NumericMeasurementSchema._$name$NullableSamples,
    _$NumericMeasurementSchema._$name$DistinctValues,
    _$NumericMeasurementSchema._$name$Metrics,
    _$NumericMeasurementSchema._$name$NullableMetrics,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$NumericMeasurementSchema _$none = _$NumericMeasurementSchema(
    0,
  );
  static const int _$bit$Score = 1 << 0;
  static const _$NumericMeasurementSchema _$flag$Score =
      _$NumericMeasurementSchema(_$bit$Score);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$NumericMeasurementSchema _$golden = _$NumericMeasurementSchema(
    _$bit$Score,
  );

  @pragma('vm:prefer-inline')
  _$NumericMeasurementSchema operator |(_$NumericMeasurementSchema other) =>
      _$NumericMeasurementSchema(_value | other._value);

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
    if ((_value & _$bit$Score) == 0) {
      _$missing.add(_$name$Score);
    }
    throw CodableException(
      'Missing required fields for NumericMeasurement: ${_$missing.join(", ")}',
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
    var _$seen = _$NumericMeasurementSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NumericMeasurementSchema._$keyOptions)) {
        case _$NumericMeasurementSchema._$key$Score:
          if ((_$seen._value & _$NumericMeasurementSchema._$bit$Score) != 0) {
            throw const CodableException('Duplicate field "score"');
          }
          _$v$Score = _$keyed.readNum();
          _$seen |= _$NumericMeasurementSchema._$flag$Score;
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
    _$seen._$validate();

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
    var _$count = 6;
    final _$v$OptionalScore = _$instance.optionalScore;
    if (_$v$OptionalScore != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    switch (_$instance.score) {
      case final int _$v:
        _$keyed.encodeInt(_$NumericMeasurementSchema._$name$Score, _$v);
      case final _$v:
        _$keyed.encodeDouble(
          _$NumericMeasurementSchema._$name$Score,
          _$v.toDouble(),
        );
    }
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TeamSchema._$name$Name,
    _$TeamSchema._$name$Roles,
    _$TeamSchema._$name$NullableTags,
    _$TeamSchema._$name$Scores,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TeamSchema _$none = _$TeamSchema(0);
  static const int _$bit$Name = 1 << 0;
  static const _$TeamSchema _$flag$Name = _$TeamSchema(_$bit$Name);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TeamSchema _$golden = _$TeamSchema(_$bit$Name);

  @pragma('vm:prefer-inline')
  _$TeamSchema operator |(_$TeamSchema other) =>
      _$TeamSchema(_value | other._value);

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
    if ((_value & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    throw CodableException(
      'Missing required fields for Team: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
    var _$seen = _$TeamSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TeamSchema._$keyOptions)) {
        case _$TeamSchema._$key$Name:
          if ((_$seen._value & _$TeamSchema._$bit$Name) != 0) {
            throw const CodableException('Duplicate field "name"');
          }
          _$v$Name = _$keyed.readString();
          _$seen |= _$TeamSchema._$flag$Name;
        case _$TeamSchema._$key$Roles:
          _$v$Roles = _$keyed.decodeList(
            Decodable.fromFunction((_$d) {
              final _$raw = _$d.singleValue().readString();
              final _$idx = _$TeamSchema._$enum$UserRole.indexOf(_$raw);
              if (_$idx < 0) {
                throw CodableException(
                  'Unknown UserRole value: "${_$raw}"',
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
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$PrimitiveCollectionsModelSchema._$name$Ints,
    _$PrimitiveCollectionsModelSchema._$name$Doubles,
    _$PrimitiveCollectionsModelSchema._$name$Strings,
    _$PrimitiveCollectionsModelSchema._$name$Bools,
    _$PrimitiveCollectionsModelSchema._$name$Float64s,
    _$PrimitiveCollectionsModelSchema._$name$Matrix,
    _$PrimitiveCollectionsModelSchema._$name$NestedFloats,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$PrimitiveCollectionsModelSchema _$none =
      _$PrimitiveCollectionsModelSchema(0);
  static const int _$bit$Float64s = 1 << 0;
  static const _$PrimitiveCollectionsModelSchema _$flag$Float64s =
      _$PrimitiveCollectionsModelSchema(_$bit$Float64s);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PrimitiveCollectionsModelSchema _$golden =
      _$PrimitiveCollectionsModelSchema(_$bit$Float64s);

  @pragma('vm:prefer-inline')
  _$PrimitiveCollectionsModelSchema operator |(
    _$PrimitiveCollectionsModelSchema other,
  ) => _$PrimitiveCollectionsModelSchema(_value | other._value);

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
    if ((_value & _$bit$Float64s) == 0) {
      _$missing.add(_$name$Float64s);
    }
    throw CodableException(
      'Missing required fields for PrimitiveCollectionsModel: ${_$missing.join(", ")}',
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
    var _$seen = _$PrimitiveCollectionsModelSchema._$none;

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
          if ((_$seen._value &
                  _$PrimitiveCollectionsModelSchema._$bit$Float64s) !=
              0) {
            throw const CodableException('Duplicate field "float64s"');
          }
          _$v$Float64s = _$keyed.decodeFloat64List();
          _$seen |= _$PrimitiveCollectionsModelSchema._$flag$Float64s;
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
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$BinaryPayloadModelSchema._$name$Payload,
    _$BinaryPayloadModelSchema._$name$Signature,
    _$BinaryPayloadModelSchema._$name$Chunks,
    _$BinaryPayloadModelSchema._$name$NullableChunks,
    _$BinaryPayloadModelSchema._$name$NamedBlobs,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$BinaryPayloadModelSchema _$none = _$BinaryPayloadModelSchema(
    0,
  );
  static const int _$bit$Payload = 1 << 0;
  static const _$BinaryPayloadModelSchema _$flag$Payload =
      _$BinaryPayloadModelSchema(_$bit$Payload);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$BinaryPayloadModelSchema _$golden = _$BinaryPayloadModelSchema(
    _$bit$Payload,
  );

  @pragma('vm:prefer-inline')
  _$BinaryPayloadModelSchema operator |(_$BinaryPayloadModelSchema other) =>
      _$BinaryPayloadModelSchema(_value | other._value);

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
    if ((_value & _$bit$Payload) == 0) {
      _$missing.add(_$name$Payload);
    }
    throw CodableException(
      'Missing required fields for BinaryPayloadModel: ${_$missing.join(", ")}',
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
    var _$seen = _$BinaryPayloadModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$BinaryPayloadModelSchema._$keyOptions)) {
        case _$BinaryPayloadModelSchema._$key$Payload:
          if ((_$seen._value & _$BinaryPayloadModelSchema._$bit$Payload) != 0) {
            throw const CodableException('Duplicate field "payload"');
          }
          _$v$Payload = _$keyed.readBytes();
          _$seen |= _$BinaryPayloadModelSchema._$flag$Payload;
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
    _$seen._$validate();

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
    var _$count = 4;
    final _$v$Signature = _$instance.signature;
    if (_$v$Signature != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeBytes(
      _$BinaryPayloadModelSchema._$name$Payload,
      _$instance.payload,
    );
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TypedKeyMapModelSchema._$name$StatusMessages,
    _$TypedKeyMapModelSchema._$name$RoleCounts,
    _$TypedKeyMapModelSchema._$name$FlagWeights,
    _$TypedKeyMapModelSchema._$name$Buckets,
  ]);

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$StringKeyedNestedMapModelSchema._$name$RolesByUser,
    _$StringKeyedNestedMapModelSchema._$name$OfficesByCode,
    _$StringKeyedNestedMapModelSchema._$name$NestedCounts,
  ]);

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NullableGetterTelemetrySchema._$name$Id,
    _$NullableGetterTelemetrySchema._$name$Tag,
    _$NullableGetterTelemetrySchema._$name$Score,
    _$NullableGetterTelemetrySchema._$name$Location,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$NullableGetterTelemetrySchema _$none =
      _$NullableGetterTelemetrySchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$NullableGetterTelemetrySchema _$flag$Id =
      _$NullableGetterTelemetrySchema(_$bit$Id);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$NullableGetterTelemetrySchema _$golden =
      _$NullableGetterTelemetrySchema(_$bit$Id);

  @pragma('vm:prefer-inline')
  _$NullableGetterTelemetrySchema operator |(
    _$NullableGetterTelemetrySchema other,
  ) => _$NullableGetterTelemetrySchema(_value | other._value);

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
    throw CodableException(
      'Missing required fields for NullableGetterTelemetry: ${_$missing.join(", ")}',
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
    var _$seen = _$NullableGetterTelemetrySchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$NullableGetterTelemetrySchema._$keyOptions,
      )) {
        case _$NullableGetterTelemetrySchema._$key$Id:
          if ((_$seen._value & _$NullableGetterTelemetrySchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readString();
          _$seen |= _$NullableGetterTelemetrySchema._$flag$Id;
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
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$AllNullableModelSchema._$name$A,
    _$AllNullableModelSchema._$name$B,
    _$AllNullableModelSchema._$name$Items,
    _$AllNullableModelSchema._$name$Roles,
    _$AllNullableModelSchema._$name$Labels,
    _$AllNullableModelSchema._$name$Codes,
  ]);

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
    var _$count = 0;
    final _$v$A = _$instance.a;
    if (_$v$A != null) _$count++;
    final _$v$B = _$instance.b;
    if (_$v$B != null) _$count++;
    final _$v$Items = _$instance.items;
    if (_$v$Items != null) _$count++;
    final _$v$Roles = _$instance.roles;
    if (_$v$Roles != null) _$count++;
    final _$v$Labels = _$instance.labels;
    if (_$v$Labels != null) _$count++;
    final _$v$Codes = _$instance.codes;
    if (_$v$Codes != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$A != null) {
      _$keyed.encodeInt(_$AllNullableModelSchema._$name$A, _$v$A);
    }
    if (_$v$B != null) {
      _$keyed.encodeString(_$AllNullableModelSchema._$name$B, _$v$B);
    }
    if (_$v$Items != null) {
      _$keyed.encodeIntList(_$AllNullableModelSchema._$name$Items, _$v$Items);
    }
    if (_$v$Roles != null) {
      _$keyed.encodeList(
        _$AllNullableModelSchema._$name$Roles,
        _$v$Roles,
        Encodable.fromFunction((UserRole _$item, _$e) {
          _$e.singleValue().encodeString(_$item.name);
        }),
      );
    }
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
}

// =============================================================================
// 1. Unified Schema Descriptor for EmptyRecord
// =============================================================================
extension type const _$EmptyRecordSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const []);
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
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

  // Chunked 30-bit Golden Bitmasks (Smi-safe across VM, Wasm, and JS)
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
  static void _$validateChunks(int _$seen0, int _$seen1, int _$seen2) {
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
            throw const CodableException('Duplicate field "f00"');
          }
          _$v$F00 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F00;
        case _$HugeModel63Schema._$key$F01:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F01) != 0) {
            throw const CodableException('Duplicate field "f01"');
          }
          _$v$F01 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F01;
        case _$HugeModel63Schema._$key$F02:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F02) != 0) {
            throw const CodableException('Duplicate field "f02"');
          }
          _$v$F02 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F02;
        case _$HugeModel63Schema._$key$F03:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F03) != 0) {
            throw const CodableException('Duplicate field "f03"');
          }
          _$v$F03 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F03;
        case _$HugeModel63Schema._$key$F04:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F04) != 0) {
            throw const CodableException('Duplicate field "f04"');
          }
          _$v$F04 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F04;
        case _$HugeModel63Schema._$key$F05:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F05) != 0) {
            throw const CodableException('Duplicate field "f05"');
          }
          _$v$F05 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F05;
        case _$HugeModel63Schema._$key$F06:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F06) != 0) {
            throw const CodableException('Duplicate field "f06"');
          }
          _$v$F06 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F06;
        case _$HugeModel63Schema._$key$F07:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F07) != 0) {
            throw const CodableException('Duplicate field "f07"');
          }
          _$v$F07 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F07;
        case _$HugeModel63Schema._$key$F08:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F08) != 0) {
            throw const CodableException('Duplicate field "f08"');
          }
          _$v$F08 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F08;
        case _$HugeModel63Schema._$key$F09:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F09) != 0) {
            throw const CodableException('Duplicate field "f09"');
          }
          _$v$F09 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F09;
        case _$HugeModel63Schema._$key$F10:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F10) != 0) {
            throw const CodableException('Duplicate field "f10"');
          }
          _$v$F10 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F10;
        case _$HugeModel63Schema._$key$F11:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F11) != 0) {
            throw const CodableException('Duplicate field "f11"');
          }
          _$v$F11 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F11;
        case _$HugeModel63Schema._$key$F12:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F12) != 0) {
            throw const CodableException('Duplicate field "f12"');
          }
          _$v$F12 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F12;
        case _$HugeModel63Schema._$key$F13:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F13) != 0) {
            throw const CodableException('Duplicate field "f13"');
          }
          _$v$F13 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F13;
        case _$HugeModel63Schema._$key$F14:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F14) != 0) {
            throw const CodableException('Duplicate field "f14"');
          }
          _$v$F14 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F14;
        case _$HugeModel63Schema._$key$F15:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F15) != 0) {
            throw const CodableException('Duplicate field "f15"');
          }
          _$v$F15 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F15;
        case _$HugeModel63Schema._$key$F16:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F16) != 0) {
            throw const CodableException('Duplicate field "f16"');
          }
          _$v$F16 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F16;
        case _$HugeModel63Schema._$key$F17:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F17) != 0) {
            throw const CodableException('Duplicate field "f17"');
          }
          _$v$F17 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F17;
        case _$HugeModel63Schema._$key$F18:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F18) != 0) {
            throw const CodableException('Duplicate field "f18"');
          }
          _$v$F18 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F18;
        case _$HugeModel63Schema._$key$F19:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F19) != 0) {
            throw const CodableException('Duplicate field "f19"');
          }
          _$v$F19 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F19;
        case _$HugeModel63Schema._$key$F20:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F20) != 0) {
            throw const CodableException('Duplicate field "f20"');
          }
          _$v$F20 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F20;
        case _$HugeModel63Schema._$key$F21:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F21) != 0) {
            throw const CodableException('Duplicate field "f21"');
          }
          _$v$F21 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F21;
        case _$HugeModel63Schema._$key$F22:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F22) != 0) {
            throw const CodableException('Duplicate field "f22"');
          }
          _$v$F22 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F22;
        case _$HugeModel63Schema._$key$F23:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F23) != 0) {
            throw const CodableException('Duplicate field "f23"');
          }
          _$v$F23 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F23;
        case _$HugeModel63Schema._$key$F24:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F24) != 0) {
            throw const CodableException('Duplicate field "f24"');
          }
          _$v$F24 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F24;
        case _$HugeModel63Schema._$key$F25:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F25) != 0) {
            throw const CodableException('Duplicate field "f25"');
          }
          _$v$F25 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F25;
        case _$HugeModel63Schema._$key$F26:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F26) != 0) {
            throw const CodableException('Duplicate field "f26"');
          }
          _$v$F26 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F26;
        case _$HugeModel63Schema._$key$F27:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F27) != 0) {
            throw const CodableException('Duplicate field "f27"');
          }
          _$v$F27 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F27;
        case _$HugeModel63Schema._$key$F28:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F28) != 0) {
            throw const CodableException('Duplicate field "f28"');
          }
          _$v$F28 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F28;
        case _$HugeModel63Schema._$key$F29:
          if ((_$seen0 & _$HugeModel63Schema._$bit$F29) != 0) {
            throw const CodableException('Duplicate field "f29"');
          }
          _$v$F29 = _$keyed.readInt();
          _$seen0 |= _$HugeModel63Schema._$bit$F29;
        case _$HugeModel63Schema._$key$F30:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F30) != 0) {
            throw const CodableException('Duplicate field "f30"');
          }
          _$v$F30 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F30;
        case _$HugeModel63Schema._$key$F31:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F31) != 0) {
            throw const CodableException('Duplicate field "f31"');
          }
          _$v$F31 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F31;
        case _$HugeModel63Schema._$key$F32:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F32) != 0) {
            throw const CodableException('Duplicate field "f32"');
          }
          _$v$F32 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F32;
        case _$HugeModel63Schema._$key$F33:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F33) != 0) {
            throw const CodableException('Duplicate field "f33"');
          }
          _$v$F33 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F33;
        case _$HugeModel63Schema._$key$F34:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F34) != 0) {
            throw const CodableException('Duplicate field "f34"');
          }
          _$v$F34 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F34;
        case _$HugeModel63Schema._$key$F35:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F35) != 0) {
            throw const CodableException('Duplicate field "f35"');
          }
          _$v$F35 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F35;
        case _$HugeModel63Schema._$key$F36:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F36) != 0) {
            throw const CodableException('Duplicate field "f36"');
          }
          _$v$F36 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F36;
        case _$HugeModel63Schema._$key$F37:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F37) != 0) {
            throw const CodableException('Duplicate field "f37"');
          }
          _$v$F37 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F37;
        case _$HugeModel63Schema._$key$F38:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F38) != 0) {
            throw const CodableException('Duplicate field "f38"');
          }
          _$v$F38 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F38;
        case _$HugeModel63Schema._$key$F39:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F39) != 0) {
            throw const CodableException('Duplicate field "f39"');
          }
          _$v$F39 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F39;
        case _$HugeModel63Schema._$key$F40:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F40) != 0) {
            throw const CodableException('Duplicate field "f40"');
          }
          _$v$F40 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F40;
        case _$HugeModel63Schema._$key$F41:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F41) != 0) {
            throw const CodableException('Duplicate field "f41"');
          }
          _$v$F41 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F41;
        case _$HugeModel63Schema._$key$F42:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F42) != 0) {
            throw const CodableException('Duplicate field "f42"');
          }
          _$v$F42 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F42;
        case _$HugeModel63Schema._$key$F43:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F43) != 0) {
            throw const CodableException('Duplicate field "f43"');
          }
          _$v$F43 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F43;
        case _$HugeModel63Schema._$key$F44:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F44) != 0) {
            throw const CodableException('Duplicate field "f44"');
          }
          _$v$F44 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F44;
        case _$HugeModel63Schema._$key$F45:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F45) != 0) {
            throw const CodableException('Duplicate field "f45"');
          }
          _$v$F45 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F45;
        case _$HugeModel63Schema._$key$F46:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F46) != 0) {
            throw const CodableException('Duplicate field "f46"');
          }
          _$v$F46 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F46;
        case _$HugeModel63Schema._$key$F47:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F47) != 0) {
            throw const CodableException('Duplicate field "f47"');
          }
          _$v$F47 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F47;
        case _$HugeModel63Schema._$key$F48:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F48) != 0) {
            throw const CodableException('Duplicate field "f48"');
          }
          _$v$F48 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F48;
        case _$HugeModel63Schema._$key$F49:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F49) != 0) {
            throw const CodableException('Duplicate field "f49"');
          }
          _$v$F49 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F49;
        case _$HugeModel63Schema._$key$F50:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F50) != 0) {
            throw const CodableException('Duplicate field "f50"');
          }
          _$v$F50 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F50;
        case _$HugeModel63Schema._$key$F51:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F51) != 0) {
            throw const CodableException('Duplicate field "f51"');
          }
          _$v$F51 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F51;
        case _$HugeModel63Schema._$key$F52:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F52) != 0) {
            throw const CodableException('Duplicate field "f52"');
          }
          _$v$F52 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F52;
        case _$HugeModel63Schema._$key$F53:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F53) != 0) {
            throw const CodableException('Duplicate field "f53"');
          }
          _$v$F53 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F53;
        case _$HugeModel63Schema._$key$F54:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F54) != 0) {
            throw const CodableException('Duplicate field "f54"');
          }
          _$v$F54 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F54;
        case _$HugeModel63Schema._$key$F55:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F55) != 0) {
            throw const CodableException('Duplicate field "f55"');
          }
          _$v$F55 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F55;
        case _$HugeModel63Schema._$key$F56:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F56) != 0) {
            throw const CodableException('Duplicate field "f56"');
          }
          _$v$F56 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F56;
        case _$HugeModel63Schema._$key$F57:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F57) != 0) {
            throw const CodableException('Duplicate field "f57"');
          }
          _$v$F57 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F57;
        case _$HugeModel63Schema._$key$F58:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F58) != 0) {
            throw const CodableException('Duplicate field "f58"');
          }
          _$v$F58 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F58;
        case _$HugeModel63Schema._$key$F59:
          if ((_$seen1 & _$HugeModel63Schema._$bit$F59) != 0) {
            throw const CodableException('Duplicate field "f59"');
          }
          _$v$F59 = _$keyed.readInt();
          _$seen1 |= _$HugeModel63Schema._$bit$F59;
        case _$HugeModel63Schema._$key$F60:
          if ((_$seen2 & _$HugeModel63Schema._$bit$F60) != 0) {
            throw const CodableException('Duplicate field "f60"');
          }
          _$v$F60 = _$keyed.readInt();
          _$seen2 |= _$HugeModel63Schema._$bit$F60;
        case _$HugeModel63Schema._$key$F61:
          if ((_$seen2 & _$HugeModel63Schema._$bit$F61) != 0) {
            throw const CodableException('Duplicate field "f61"');
          }
          _$v$F61 = _$keyed.readInt();
          _$seen2 |= _$HugeModel63Schema._$bit$F61;
        case _$HugeModel63Schema._$key$F62:
          if ((_$seen2 & _$HugeModel63Schema._$bit$F62) != 0) {
            throw const CodableException('Duplicate field "f62"');
          }
          _$v$F62 = _$keyed.readInt();
          _$seen2 |= _$HugeModel63Schema._$bit$F62;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined chunked fast-path check
    _$HugeModel63Schema._$validateChunks(_$seen0, _$seen1, _$seen2);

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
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
                    final _$sv = _$d.singleValue();
                    if (_$sv.isNull()) {
                      _$sv.readNull();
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NestedCollectionMatrixSchema._$name$Tensor3d,
    _$NestedCollectionMatrixSchema._$name$PointSets,
    _$NestedCollectionMatrixSchema._$name$IntRowsSet,
    _$NestedCollectionMatrixSchema._$name$MapGrid,
    _$NestedCollectionMatrixSchema._$name$RoleSets,
  ]);

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
              _$l.add(
                _$u.decodeList(
                  Decodable.fromFunction((_$d) {
                    Float64List _$res;
                    {
                      final _$u = _$d.unkeyed();
                      final _$l = <double>[];
                      while (_$u.moveNext()) {
                        _$l.add(_$u.readDouble());
                      }
                      _$res = Float64List.fromList(_$l);
                    }
                    return _$res;
                  }),
                ),
              );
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
              List<int> _$item;
              {
                final _$u1 = _$u.nestedDecoder().unkeyed();
                final _$l1 = <int>[];
                while (_$u1.moveNext()) {
                  _$l1.add(_$u1.readInt());
                }
                _$item = _$l1;
              }
              _$s.add(_$item);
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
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
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
            throw const CodableException('Unknown UserRole value');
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
    var _$count = 17;
    if (_$instance.nullableOverride != null) _$count++;
    if (_$instance.omittedDefaultKeepCtor != null) _$count++;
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
    var _$count = 17;
    final _$v$NullableOverride = _$instance.nullableOverride;
    if (_$v$NullableOverride != null) _$count++;
    final _$v$OmittedDefaultKeepCtor = _$instance.omittedDefaultKeepCtor;
    if (_$v$OmittedDefaultKeepCtor != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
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
    if (_$v$NullableOverride != null) {
      _$keyed.encodeString(
        _$DefaultValuesModelSchema._$name$NullableOverride,
        _$v$NullableOverride,
      );
    }
    if (_$v$OmittedDefaultKeepCtor != null) {
      _$keyed.encodeString(
        _$DefaultValuesModelSchema._$name$OmittedDefaultKeepCtor,
        _$v$OmittedDefaultKeepCtor,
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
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
  static const _$PortableTypedDataModelSchema _$none =
      _$PortableTypedDataModelSchema(0);
  static const int _$bit$Uint8 = 1 << 0;
  static const _$PortableTypedDataModelSchema _$flag$Uint8 =
      _$PortableTypedDataModelSchema(_$bit$Uint8);
  static const int _$bit$Uint8Clamped = 1 << 1;
  static const _$PortableTypedDataModelSchema _$flag$Uint8Clamped =
      _$PortableTypedDataModelSchema(_$bit$Uint8Clamped);
  static const int _$bit$Uint16 = 1 << 2;
  static const _$PortableTypedDataModelSchema _$flag$Uint16 =
      _$PortableTypedDataModelSchema(_$bit$Uint16);
  static const int _$bit$Uint32 = 1 << 3;
  static const _$PortableTypedDataModelSchema _$flag$Uint32 =
      _$PortableTypedDataModelSchema(_$bit$Uint32);
  static const int _$bit$Int8 = 1 << 4;
  static const _$PortableTypedDataModelSchema _$flag$Int8 =
      _$PortableTypedDataModelSchema(_$bit$Int8);
  static const int _$bit$Int16 = 1 << 5;
  static const _$PortableTypedDataModelSchema _$flag$Int16 =
      _$PortableTypedDataModelSchema(_$bit$Int16);
  static const int _$bit$Int32 = 1 << 6;
  static const _$PortableTypedDataModelSchema _$flag$Int32 =
      _$PortableTypedDataModelSchema(_$bit$Int32);
  static const int _$bit$Float32 = 1 << 7;
  static const _$PortableTypedDataModelSchema _$flag$Float32 =
      _$PortableTypedDataModelSchema(_$bit$Float32);
  static const int _$bit$Float64 = 1 << 8;
  static const _$PortableTypedDataModelSchema _$flag$Float64 =
      _$PortableTypedDataModelSchema(_$bit$Float64);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PortableTypedDataModelSchema _$golden =
      _$PortableTypedDataModelSchema(
        _$bit$Uint8 |
            _$bit$Uint8Clamped |
            _$bit$Uint16 |
            _$bit$Uint32 |
            _$bit$Int8 |
            _$bit$Int16 |
            _$bit$Int32 |
            _$bit$Float32 |
            _$bit$Float64,
      );

  @pragma('vm:prefer-inline')
  _$PortableTypedDataModelSchema operator |(
    _$PortableTypedDataModelSchema other,
  ) => _$PortableTypedDataModelSchema(_value | other._value);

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
    if ((_value & _$bit$Uint8) == 0) {
      _$missing.add(_$name$Uint8);
    }
    if ((_value & _$bit$Uint8Clamped) == 0) {
      _$missing.add(_$name$Uint8Clamped);
    }
    if ((_value & _$bit$Uint16) == 0) {
      _$missing.add(_$name$Uint16);
    }
    if ((_value & _$bit$Uint32) == 0) {
      _$missing.add(_$name$Uint32);
    }
    if ((_value & _$bit$Int8) == 0) {
      _$missing.add(_$name$Int8);
    }
    if ((_value & _$bit$Int16) == 0) {
      _$missing.add(_$name$Int16);
    }
    if ((_value & _$bit$Int32) == 0) {
      _$missing.add(_$name$Int32);
    }
    if ((_value & _$bit$Float32) == 0) {
      _$missing.add(_$name$Float32);
    }
    if ((_value & _$bit$Float64) == 0) {
      _$missing.add(_$name$Float64);
    }
    throw CodableException(
      'Missing required fields for PortableTypedDataModel: ${_$missing.join(", ")}',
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
    var _$seen = _$PortableTypedDataModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$PortableTypedDataModelSchema._$keyOptions,
      )) {
        case _$PortableTypedDataModelSchema._$key$Uint8:
          if ((_$seen._value & _$PortableTypedDataModelSchema._$bit$Uint8) !=
              0) {
            throw const CodableException('Duplicate field "uint8"');
          }
          _$v$Uint8 = _$keyed.readBytes();
          _$seen |= _$PortableTypedDataModelSchema._$flag$Uint8;
        case _$PortableTypedDataModelSchema._$key$Uint8Clamped:
          if ((_$seen._value &
                  _$PortableTypedDataModelSchema._$bit$Uint8Clamped) !=
              0) {
            throw const CodableException('Duplicate field "uint8Clamped"');
          }
          _$v$Uint8Clamped = Uint8ClampedList.fromList(_$keyed.decodeIntList());
          _$seen |= _$PortableTypedDataModelSchema._$flag$Uint8Clamped;
        case _$PortableTypedDataModelSchema._$key$Uint16:
          if ((_$seen._value & _$PortableTypedDataModelSchema._$bit$Uint16) !=
              0) {
            throw const CodableException('Duplicate field "uint16"');
          }
          _$v$Uint16 = Uint16List.fromList(_$keyed.decodeIntList());
          _$seen |= _$PortableTypedDataModelSchema._$flag$Uint16;
        case _$PortableTypedDataModelSchema._$key$Uint32:
          if ((_$seen._value & _$PortableTypedDataModelSchema._$bit$Uint32) !=
              0) {
            throw const CodableException('Duplicate field "uint32"');
          }
          _$v$Uint32 = Uint32List.fromList(_$keyed.decodeIntList());
          _$seen |= _$PortableTypedDataModelSchema._$flag$Uint32;
        case _$PortableTypedDataModelSchema._$key$Int8:
          if ((_$seen._value & _$PortableTypedDataModelSchema._$bit$Int8) !=
              0) {
            throw const CodableException('Duplicate field "int8"');
          }
          _$v$Int8 = Int8List.fromList(_$keyed.decodeIntList());
          _$seen |= _$PortableTypedDataModelSchema._$flag$Int8;
        case _$PortableTypedDataModelSchema._$key$Int16:
          if ((_$seen._value & _$PortableTypedDataModelSchema._$bit$Int16) !=
              0) {
            throw const CodableException('Duplicate field "int16"');
          }
          _$v$Int16 = Int16List.fromList(_$keyed.decodeIntList());
          _$seen |= _$PortableTypedDataModelSchema._$flag$Int16;
        case _$PortableTypedDataModelSchema._$key$Int32:
          if ((_$seen._value & _$PortableTypedDataModelSchema._$bit$Int32) !=
              0) {
            throw const CodableException('Duplicate field "int32"');
          }
          _$v$Int32 = Int32List.fromList(_$keyed.decodeIntList());
          _$seen |= _$PortableTypedDataModelSchema._$flag$Int32;
        case _$PortableTypedDataModelSchema._$key$Float32:
          if ((_$seen._value & _$PortableTypedDataModelSchema._$bit$Float32) !=
              0) {
            throw const CodableException('Duplicate field "float32"');
          }
          _$v$Float32 = Float32List.fromList(_$keyed.decodeDoubleList());
          _$seen |= _$PortableTypedDataModelSchema._$flag$Float32;
        case _$PortableTypedDataModelSchema._$key$Float64:
          if ((_$seen._value & _$PortableTypedDataModelSchema._$bit$Float64) !=
              0) {
            throw const CodableException('Duplicate field "float64"');
          }
          _$v$Float64 = _$keyed.decodeFloat64List();
          _$seen |= _$PortableTypedDataModelSchema._$flag$Float64;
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
              final _$sv1 = _$dec1.singleValue();
              if (_$sv1.isNull()) {
                _$sv1.readNull();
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
    _$seen._$validate();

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
    var _$count = 13;
    final _$v$NullableInt16 = _$instance.nullableInt16;
    if (_$v$NullableInt16 != null) _$count++;
    final _$v$NullableFloat32 = _$instance.nullableFloat32;
    if (_$v$NullableFloat32 != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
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
    if (_$v$NullableInt16 != null) {
      _$keyed.encodeIntList(
        _$PortableTypedDataModelSchema._$name$NullableInt16,
        _$v$NullableInt16,
      );
    }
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
  static const String _$name$TupleInt64 = 'tupleInt64';
  static const String _$name$TupleUint64 = 'tupleUint64';

  // Key Indices for selectKeyIndex()
  static const int _$key$Int64 = 0;
  static const int _$key$Uint64 = 1;
  static const int _$key$NullableInt64 = 2;
  static const int _$key$NullableUint64 = 3;
  static const int _$key$NestedUint64s = 4;
  static const int _$key$NamedUint64s = 5;
  static const int _$key$TupleInt64 = 6;
  static const int _$key$TupleUint64 = 7;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$Vm64BitTypedDataModelSchema._$name$Int64,
    _$Vm64BitTypedDataModelSchema._$name$Uint64,
    _$Vm64BitTypedDataModelSchema._$name$NullableInt64,
    _$Vm64BitTypedDataModelSchema._$name$NullableUint64,
    _$Vm64BitTypedDataModelSchema._$name$NestedUint64s,
    _$Vm64BitTypedDataModelSchema._$name$NamedUint64s,
    _$Vm64BitTypedDataModelSchema._$name$TupleInt64,
    _$Vm64BitTypedDataModelSchema._$name$TupleUint64,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$Vm64BitTypedDataModelSchema _$none =
      _$Vm64BitTypedDataModelSchema(0);
  static const int _$bit$Int64 = 1 << 0;
  static const _$Vm64BitTypedDataModelSchema _$flag$Int64 =
      _$Vm64BitTypedDataModelSchema(_$bit$Int64);
  static const int _$bit$Uint64 = 1 << 1;
  static const _$Vm64BitTypedDataModelSchema _$flag$Uint64 =
      _$Vm64BitTypedDataModelSchema(_$bit$Uint64);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$Vm64BitTypedDataModelSchema _$golden =
      _$Vm64BitTypedDataModelSchema(_$bit$Int64 | _$bit$Uint64);

  @pragma('vm:prefer-inline')
  _$Vm64BitTypedDataModelSchema operator |(
    _$Vm64BitTypedDataModelSchema other,
  ) => _$Vm64BitTypedDataModelSchema(_value | other._value);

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
    if ((_value & _$bit$Int64) == 0) {
      _$missing.add(_$name$Int64);
    }
    if ((_value & _$bit$Uint64) == 0) {
      _$missing.add(_$name$Uint64);
    }
    throw CodableException(
      'Missing required fields for Vm64BitTypedDataModel: ${_$missing.join(", ")}',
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
    Int64List? _$v$TupleInt64;
    Uint64List? _$v$TupleUint64;
    var _$seen = _$Vm64BitTypedDataModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$Vm64BitTypedDataModelSchema._$keyOptions,
      )) {
        case _$Vm64BitTypedDataModelSchema._$key$Int64:
          if ((_$seen._value & _$Vm64BitTypedDataModelSchema._$bit$Int64) !=
              0) {
            throw const CodableException('Duplicate field "int64"');
          }
          _$v$Int64 = Int64List.fromList(_$keyed.decodeIntList());
          _$seen |= _$Vm64BitTypedDataModelSchema._$flag$Int64;
        case _$Vm64BitTypedDataModelSchema._$key$Uint64:
          if ((_$seen._value & _$Vm64BitTypedDataModelSchema._$bit$Uint64) !=
              0) {
            throw const CodableException('Duplicate field "uint64"');
          }
          _$v$Uint64 = Uint64List.fromList(_$keyed.decodeIntList());
          _$seen |= _$Vm64BitTypedDataModelSchema._$flag$Uint64;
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
        case _$Vm64BitTypedDataModelSchema._$key$TupleInt64:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$TupleInt64 = null;
          } else {
            _$v$TupleInt64 = Int64List.fromList(_$keyed.decodeIntList());
            if (_$v$TupleInt64.length != 2) {
              throw CodableException(
                'Expected tuple of length 2 for "tupleInt64", got ${_$v$TupleInt64.length}',
                actualValue: _$v$TupleInt64.length,
              );
            }
          }
        case _$Vm64BitTypedDataModelSchema._$key$TupleUint64:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$TupleUint64 = null;
          } else {
            _$v$TupleUint64 = Uint64List.fromList(_$keyed.decodeIntList());
            if (_$v$TupleUint64.length != 2) {
              throw CodableException(
                'Expected tuple of length 2 for "tupleUint64", got ${_$v$TupleUint64.length}',
                actualValue: _$v$TupleUint64.length,
              );
            }
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return Vm64BitTypedDataModel(
      int64: _$v$Int64!,
      uint64: _$v$Uint64!,
      nullableInt64: _$v$NullableInt64,
      nullableUint64: _$v$NullableUint64,
      nestedUint64s: _$v$NestedUint64s,
      namedUint64s: _$v$NamedUint64s,
      tupleInt64: _$v$TupleInt64,
      tupleUint64: _$v$TupleUint64,
    );
  }

  @override
  int encodedFieldCount(Vm64BitTypedDataModel _$instance) {
    var _$count = 4;
    if (_$instance.nullableInt64 != null) _$count++;
    if (_$instance.nullableUint64 != null) _$count++;
    if (_$instance.tupleInt64 != null) _$count++;
    if (_$instance.tupleUint64 != null) _$count++;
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
    final _$v$TupleInt64 = _$instance.tupleInt64;
    if (_$v$TupleInt64 != null) {
      _$keyed.encodeIntList(
        _$Vm64BitTypedDataModelSchema._$name$TupleInt64,
        _$v$TupleInt64,
      );
    }
    final _$v$TupleUint64 = _$instance.tupleUint64;
    if (_$v$TupleUint64 != null) {
      _$keyed.encodeIntList(
        _$Vm64BitTypedDataModelSchema._$name$TupleUint64,
        _$v$TupleUint64,
      );
    }
  }

  @override
  void encode(Vm64BitTypedDataModel _$instance, Encoder _$encoder) {
    var _$count = 4;
    final _$v$NullableInt64 = _$instance.nullableInt64;
    if (_$v$NullableInt64 != null) _$count++;
    final _$v$NullableUint64 = _$instance.nullableUint64;
    if (_$v$NullableUint64 != null) _$count++;
    final _$v$TupleInt64 = _$instance.tupleInt64;
    if (_$v$TupleInt64 != null) _$count++;
    final _$v$TupleUint64 = _$instance.tupleUint64;
    if (_$v$TupleUint64 != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeIntList(
      _$Vm64BitTypedDataModelSchema._$name$Int64,
      _$instance.int64,
    );
    _$keyed.encodeIntList(
      _$Vm64BitTypedDataModelSchema._$name$Uint64,
      _$instance.uint64,
    );
    if (_$v$NullableInt64 != null) {
      _$keyed.encodeIntList(
        _$Vm64BitTypedDataModelSchema._$name$NullableInt64,
        _$v$NullableInt64,
      );
    }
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
    if (_$v$TupleInt64 != null) {
      _$keyed.encodeIntList(
        _$Vm64BitTypedDataModelSchema._$name$TupleInt64,
        _$v$TupleInt64,
      );
    }
    if (_$v$TupleUint64 != null) {
      _$keyed.encodeIntList(
        _$Vm64BitTypedDataModelSchema._$name$TupleUint64,
        _$v$TupleUint64,
      );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TupleVariantsModel
// =============================================================================
extension type const _$TupleVariantsModelSchema(int _value) {
  // String Name Constants
  static const String _$name$IntPair = 'intPair';
  static const String _$name$DoubleTriple = 'doubleTriple';
  static const String _$name$Float64Pair = 'float64Pair';
  static const String _$name$Float32Pair = 'float32Pair';
  static const String _$name$Int32Triple = 'int32Triple';
  static const String _$name$OptionalIntPair = 'optionalIntPair';
  static const String _$name$OptionalUint16Pair = 'optionalUint16Pair';

  // Key Indices for selectKeyIndex()
  static const int _$key$IntPair = 0;
  static const int _$key$DoubleTriple = 1;
  static const int _$key$Float64Pair = 2;
  static const int _$key$Float32Pair = 3;
  static const int _$key$Int32Triple = 4;
  static const int _$key$OptionalIntPair = 5;
  static const int _$key$OptionalUint16Pair = 6;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TupleVariantsModelSchema._$name$IntPair,
    _$TupleVariantsModelSchema._$name$DoubleTriple,
    _$TupleVariantsModelSchema._$name$Float64Pair,
    _$TupleVariantsModelSchema._$name$Float32Pair,
    _$TupleVariantsModelSchema._$name$Int32Triple,
    _$TupleVariantsModelSchema._$name$OptionalIntPair,
    _$TupleVariantsModelSchema._$name$OptionalUint16Pair,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TupleVariantsModelSchema _$none = _$TupleVariantsModelSchema(
    0,
  );
  static const int _$bit$IntPair = 1 << 0;
  static const _$TupleVariantsModelSchema _$flag$IntPair =
      _$TupleVariantsModelSchema(_$bit$IntPair);
  static const int _$bit$DoubleTriple = 1 << 1;
  static const _$TupleVariantsModelSchema _$flag$DoubleTriple =
      _$TupleVariantsModelSchema(_$bit$DoubleTriple);
  static const int _$bit$Float64Pair = 1 << 2;
  static const _$TupleVariantsModelSchema _$flag$Float64Pair =
      _$TupleVariantsModelSchema(_$bit$Float64Pair);
  static const int _$bit$Float32Pair = 1 << 3;
  static const _$TupleVariantsModelSchema _$flag$Float32Pair =
      _$TupleVariantsModelSchema(_$bit$Float32Pair);
  static const int _$bit$Int32Triple = 1 << 4;
  static const _$TupleVariantsModelSchema _$flag$Int32Triple =
      _$TupleVariantsModelSchema(_$bit$Int32Triple);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TupleVariantsModelSchema _$golden = _$TupleVariantsModelSchema(
    _$bit$IntPair |
        _$bit$DoubleTriple |
        _$bit$Float64Pair |
        _$bit$Float32Pair |
        _$bit$Int32Triple,
  );

  @pragma('vm:prefer-inline')
  _$TupleVariantsModelSchema operator |(_$TupleVariantsModelSchema other) =>
      _$TupleVariantsModelSchema(_value | other._value);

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
    if ((_value & _$bit$IntPair) == 0) {
      _$missing.add(_$name$IntPair);
    }
    if ((_value & _$bit$DoubleTriple) == 0) {
      _$missing.add(_$name$DoubleTriple);
    }
    if ((_value & _$bit$Float64Pair) == 0) {
      _$missing.add(_$name$Float64Pair);
    }
    if ((_value & _$bit$Float32Pair) == 0) {
      _$missing.add(_$name$Float32Pair);
    }
    if ((_value & _$bit$Int32Triple) == 0) {
      _$missing.add(_$name$Int32Triple);
    }
    throw CodableException(
      'Missing required fields for TupleVariantsModel: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for TupleVariantsModel
// =============================================================================
final class TupleVariantsModelCodable
    implements KeyedCodable<TupleVariantsModel> {
  const TupleVariantsModelCodable();

  @override
  TupleVariantsModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TupleVariantsModelSchema._$keyOptions,
    );

    List<int>? _$v$IntPair;
    List<double>? _$v$DoubleTriple;
    Float64List? _$v$Float64Pair;
    Float32List? _$v$Float32Pair;
    Int32List? _$v$Int32Triple;
    List<int>? _$v$OptionalIntPair;
    Uint16List? _$v$OptionalUint16Pair;
    var _$seen = _$TupleVariantsModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TupleVariantsModelSchema._$keyOptions)) {
        case _$TupleVariantsModelSchema._$key$IntPair:
          if ((_$seen._value & _$TupleVariantsModelSchema._$bit$IntPair) != 0) {
            throw const CodableException('Duplicate field "intPair"');
          }
          _$v$IntPair = _$keyed.decodeIntList();
          if (_$v$IntPair.length != 2) {
            throw CodableException(
              'Expected tuple of length 2 for "intPair", got ${_$v$IntPair.length}',
              actualValue: _$v$IntPair.length,
            );
          }
          _$seen |= _$TupleVariantsModelSchema._$flag$IntPair;
        case _$TupleVariantsModelSchema._$key$DoubleTriple:
          if ((_$seen._value & _$TupleVariantsModelSchema._$bit$DoubleTriple) !=
              0) {
            throw const CodableException('Duplicate field "doubleTriple"');
          }
          _$v$DoubleTriple = _$keyed.decodeDoubleList();
          if (_$v$DoubleTriple.length != 3) {
            throw CodableException(
              'Expected tuple of length 3 for "doubleTriple", got ${_$v$DoubleTriple.length}',
              actualValue: _$v$DoubleTriple.length,
            );
          }
          _$seen |= _$TupleVariantsModelSchema._$flag$DoubleTriple;
        case _$TupleVariantsModelSchema._$key$Float64Pair:
          if ((_$seen._value & _$TupleVariantsModelSchema._$bit$Float64Pair) !=
              0) {
            throw const CodableException('Duplicate field "float64Pair"');
          }
          _$v$Float64Pair = _$keyed.decodeFloat64List();
          if (_$v$Float64Pair.length != 2) {
            throw CodableException(
              'Expected tuple of length 2 for "float64Pair", got ${_$v$Float64Pair.length}',
              actualValue: _$v$Float64Pair.length,
            );
          }
          _$seen |= _$TupleVariantsModelSchema._$flag$Float64Pair;
        case _$TupleVariantsModelSchema._$key$Float32Pair:
          if ((_$seen._value & _$TupleVariantsModelSchema._$bit$Float32Pair) !=
              0) {
            throw const CodableException('Duplicate field "float32Pair"');
          }
          _$v$Float32Pair = Float32List.fromList(_$keyed.decodeDoubleList());
          if (_$v$Float32Pair.length != 2) {
            throw CodableException(
              'Expected tuple of length 2 for "float32Pair", got ${_$v$Float32Pair.length}',
              actualValue: _$v$Float32Pair.length,
            );
          }
          _$seen |= _$TupleVariantsModelSchema._$flag$Float32Pair;
        case _$TupleVariantsModelSchema._$key$Int32Triple:
          if ((_$seen._value & _$TupleVariantsModelSchema._$bit$Int32Triple) !=
              0) {
            throw const CodableException('Duplicate field "int32Triple"');
          }
          _$v$Int32Triple = Int32List.fromList(_$keyed.decodeIntList());
          if (_$v$Int32Triple.length != 3) {
            throw CodableException(
              'Expected tuple of length 3 for "int32Triple", got ${_$v$Int32Triple.length}',
              actualValue: _$v$Int32Triple.length,
            );
          }
          _$seen |= _$TupleVariantsModelSchema._$flag$Int32Triple;
        case _$TupleVariantsModelSchema._$key$OptionalIntPair:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptionalIntPair = null;
          } else {
            _$v$OptionalIntPair = _$keyed.decodeIntList();
            if (_$v$OptionalIntPair.length != 2) {
              throw CodableException(
                'Expected tuple of length 2 for "optionalIntPair", got ${_$v$OptionalIntPair.length}',
                actualValue: _$v$OptionalIntPair.length,
              );
            }
          }
        case _$TupleVariantsModelSchema._$key$OptionalUint16Pair:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$OptionalUint16Pair = null;
          } else {
            _$v$OptionalUint16Pair = Uint16List.fromList(
              _$keyed.decodeIntList(),
            );
            if (_$v$OptionalUint16Pair.length != 2) {
              throw CodableException(
                'Expected tuple of length 2 for "optionalUint16Pair", got ${_$v$OptionalUint16Pair.length}',
                actualValue: _$v$OptionalUint16Pair.length,
              );
            }
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return TupleVariantsModel(
      intPair: _$v$IntPair!,
      doubleTriple: _$v$DoubleTriple!,
      float64Pair: _$v$Float64Pair!,
      float32Pair: _$v$Float32Pair!,
      int32Triple: _$v$Int32Triple!,
      optionalIntPair: _$v$OptionalIntPair,
      optionalUint16Pair: _$v$OptionalUint16Pair,
    );
  }

  @override
  int encodedFieldCount(TupleVariantsModel _$instance) {
    var _$count = 5;
    if (_$instance.optionalIntPair != null) _$count++;
    if (_$instance.optionalUint16Pair != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(TupleVariantsModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeIntList(
      _$TupleVariantsModelSchema._$name$IntPair,
      _$instance.intPair,
    );
    _$keyed.encodeDoubleList(
      _$TupleVariantsModelSchema._$name$DoubleTriple,
      _$instance.doubleTriple,
    );
    _$keyed.encodeDoubleList(
      _$TupleVariantsModelSchema._$name$Float64Pair,
      _$instance.float64Pair,
    );
    _$keyed.encodeDoubleList(
      _$TupleVariantsModelSchema._$name$Float32Pair,
      _$instance.float32Pair,
    );
    _$keyed.encodeIntList(
      _$TupleVariantsModelSchema._$name$Int32Triple,
      _$instance.int32Triple,
    );
    final _$v$OptionalIntPair = _$instance.optionalIntPair;
    if (_$v$OptionalIntPair != null) {
      _$keyed.encodeIntList(
        _$TupleVariantsModelSchema._$name$OptionalIntPair,
        _$v$OptionalIntPair,
      );
    }
    final _$v$OptionalUint16Pair = _$instance.optionalUint16Pair;
    if (_$v$OptionalUint16Pair != null) {
      _$keyed.encodeIntList(
        _$TupleVariantsModelSchema._$name$OptionalUint16Pair,
        _$v$OptionalUint16Pair,
      );
    }
  }

  @override
  void encode(TupleVariantsModel _$instance, Encoder _$encoder) {
    var _$count = 5;
    final _$v$OptionalIntPair = _$instance.optionalIntPair;
    if (_$v$OptionalIntPair != null) _$count++;
    final _$v$OptionalUint16Pair = _$instance.optionalUint16Pair;
    if (_$v$OptionalUint16Pair != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeIntList(
      _$TupleVariantsModelSchema._$name$IntPair,
      _$instance.intPair,
    );
    _$keyed.encodeDoubleList(
      _$TupleVariantsModelSchema._$name$DoubleTriple,
      _$instance.doubleTriple,
    );
    _$keyed.encodeDoubleList(
      _$TupleVariantsModelSchema._$name$Float64Pair,
      _$instance.float64Pair,
    );
    _$keyed.encodeDoubleList(
      _$TupleVariantsModelSchema._$name$Float32Pair,
      _$instance.float32Pair,
    );
    _$keyed.encodeIntList(
      _$TupleVariantsModelSchema._$name$Int32Triple,
      _$instance.int32Triple,
    );
    if (_$v$OptionalIntPair != null) {
      _$keyed.encodeIntList(
        _$TupleVariantsModelSchema._$name$OptionalIntPair,
        _$v$OptionalIntPair,
      );
    }
    if (_$v$OptionalUint16Pair != null) {
      _$keyed.encodeIntList(
        _$TupleVariantsModelSchema._$name$OptionalUint16Pair,
        _$v$OptionalUint16Pair,
      );
    }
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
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
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$EnvelopeSchema._$name$Status,
    _$EnvelopeSchema._$name$Data,
    _$EnvelopeSchema._$name$History,
    _$EnvelopeSchema._$name$Lookup,
    _$EnvelopeSchema._$name$Fallback,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$EnvelopeSchema _$none = _$EnvelopeSchema(0);
  static const int _$bit$Status = 1 << 0;
  static const _$EnvelopeSchema _$flag$Status = _$EnvelopeSchema(_$bit$Status);
  static const int _$bit$Data = 1 << 1;
  static const _$EnvelopeSchema _$flag$Data = _$EnvelopeSchema(_$bit$Data);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$EnvelopeSchema _$golden = _$EnvelopeSchema(
    _$bit$Status | _$bit$Data,
  );

  @pragma('vm:prefer-inline')
  _$EnvelopeSchema operator |(_$EnvelopeSchema other) =>
      _$EnvelopeSchema(_value | other._value);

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
    if ((_value & _$bit$Status) == 0) {
      _$missing.add(_$name$Status);
    }
    if ((_value & _$bit$Data) == 0) {
      _$missing.add(_$name$Data);
    }
    throw CodableException(
      'Missing required fields for Envelope: ${_$missing.join(", ")}',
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
    var _$seen = _$EnvelopeSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EnvelopeSchema._$keyOptions)) {
        case _$EnvelopeSchema._$key$Status:
          if ((_$seen._value & _$EnvelopeSchema._$bit$Status) != 0) {
            throw const CodableException('Duplicate field "status"');
          }
          _$v$Status = _$keyed.readInt();
          _$seen |= _$EnvelopeSchema._$flag$Status;
        case _$EnvelopeSchema._$key$Data:
          if ((_$seen._value & _$EnvelopeSchema._$bit$Data) != 0) {
            throw const CodableException('Duplicate field "data"');
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Data = null as T;
          } else {
            _$v$Data = _$keyed.decodeValue(this._$t);
          }
          _$seen |= _$EnvelopeSchema._$flag$Data;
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
      _$seen |= _$EnvelopeSchema._$flag$Data;
    }
    // Inlined fast-path check
    _$seen._$validate();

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
    var _$count = 3;
    final _$v$Data = _$instance.data;
    if (_$v$Data != null) _$count++;
    final _$v$Fallback = _$instance.fallback;
    if (_$v$Fallback != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(_$EnvelopeSchema._$name$Status, _$instance.status);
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
    if (_$v$Fallback != null) {
      _$keyed.encodeValue(
        _$EnvelopeSchema._$name$Fallback,
        _$v$Fallback,
        this._$t,
      );
    }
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$PairSchema._$name$First,
    _$PairSchema._$name$Second,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$PairSchema _$none = _$PairSchema(0);
  static const int _$bit$First = 1 << 0;
  static const _$PairSchema _$flag$First = _$PairSchema(_$bit$First);
  static const int _$bit$Second = 1 << 1;
  static const _$PairSchema _$flag$Second = _$PairSchema(_$bit$Second);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PairSchema _$golden = _$PairSchema(_$bit$First | _$bit$Second);

  @pragma('vm:prefer-inline')
  _$PairSchema operator |(_$PairSchema other) =>
      _$PairSchema(_value | other._value);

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
    if ((_value & _$bit$First) == 0) {
      _$missing.add(_$name$First);
    }
    if ((_value & _$bit$Second) == 0) {
      _$missing.add(_$name$Second);
    }
    throw CodableException(
      'Missing required fields for Pair: ${_$missing.join(", ")}',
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
    var _$seen = _$PairSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PairSchema._$keyOptions)) {
        case _$PairSchema._$key$First:
          if ((_$seen._value & _$PairSchema._$bit$First) != 0) {
            throw const CodableException('Duplicate field "first"');
          }
          if (_$keyed.isNextNull() && null is A) {
            _$keyed.readNull();
            _$v$First = null as A;
          } else {
            _$v$First = _$keyed.decodeValue(this._$a);
          }
          _$seen |= _$PairSchema._$flag$First;
        case _$PairSchema._$key$Second:
          if ((_$seen._value & _$PairSchema._$bit$Second) != 0) {
            throw const CodableException('Duplicate field "second"');
          }
          _$v$Second = _$keyed.decodeValue(this._$b);
          _$seen |= _$PairSchema._$flag$Second;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is A) {
      _$seen |= _$PairSchema._$flag$First;
    }
    // Inlined fast-path check
    _$seen._$validate();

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
    var _$count = 1;
    final _$v$First = _$instance.first;
    if (_$v$First != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$First != null) {
      _$keyed.encodeValue(_$PairSchema._$name$First, _$v$First, this._$a);
    }
    _$keyed.encodeValue(
      _$PairSchema._$name$Second,
      _$instance.second,
      this._$b,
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$KeyedBucketSchema._$name$Entries,
    _$KeyedBucketSchema._$name$ActiveKeys,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$KeyedBucketSchema _$none = _$KeyedBucketSchema(0);
  static const int _$bit$Entries = 1 << 0;
  static const _$KeyedBucketSchema _$flag$Entries = _$KeyedBucketSchema(
    _$bit$Entries,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$KeyedBucketSchema _$golden = _$KeyedBucketSchema(
    _$bit$Entries,
  );

  @pragma('vm:prefer-inline')
  _$KeyedBucketSchema operator |(_$KeyedBucketSchema other) =>
      _$KeyedBucketSchema(_value | other._value);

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
    if ((_value & _$bit$Entries) == 0) {
      _$missing.add(_$name$Entries);
    }
    throw CodableException(
      'Missing required fields for KeyedBucket: ${_$missing.join(", ")}',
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
    var _$seen = _$KeyedBucketSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$KeyedBucketSchema._$keyOptions)) {
        case _$KeyedBucketSchema._$key$Entries:
          if ((_$seen._value & _$KeyedBucketSchema._$bit$Entries) != 0) {
            throw const CodableException('Duplicate field "entries"');
          }
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <K, V>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = this._$k.decode(_$mDecoder.keyDecoder());
              final _$dec1Val = _$mDecoder.valueDecoder();
              if (null is V) {
                final _$sv1Val = _$dec1Val.singleValue();
                if (_$sv1Val.isNull()) {
                  _$sv1Val.readNull();
                  _$m[_$key] = null as V;
                } else {
                  _$m[_$key] = this._$v.decode(_$dec1Val);
                }
              } else {
                _$m[_$key] = this._$v.decode(_$dec1Val);
              }
            }
            _$v$Entries = _$m;
          }
          _$seen |= _$KeyedBucketSchema._$flag$Entries;
        case _$KeyedBucketSchema._$key$ActiveKeys:
          _$v$ActiveKeys = this._$k.decodeList(_$keyed.nestedDecoder()).toSet();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TreeNodeSchema._$name$Value,
    _$TreeNodeSchema._$name$Children,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TreeNodeSchema _$none = _$TreeNodeSchema(0);
  static const int _$bit$Value = 1 << 0;
  static const _$TreeNodeSchema _$flag$Value = _$TreeNodeSchema(_$bit$Value);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TreeNodeSchema _$golden = _$TreeNodeSchema(_$bit$Value);

  @pragma('vm:prefer-inline')
  _$TreeNodeSchema operator |(_$TreeNodeSchema other) =>
      _$TreeNodeSchema(_value | other._value);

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
    if ((_value & _$bit$Value) == 0) {
      _$missing.add(_$name$Value);
    }
    throw CodableException(
      'Missing required fields for TreeNode: ${_$missing.join(", ")}',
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
    var _$seen = _$TreeNodeSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TreeNodeSchema._$keyOptions)) {
        case _$TreeNodeSchema._$key$Value:
          if ((_$seen._value & _$TreeNodeSchema._$bit$Value) != 0) {
            throw const CodableException('Duplicate field "value"');
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Value = null as T;
          } else {
            _$v$Value = _$keyed.decodeValue(this._$t);
          }
          _$seen |= _$TreeNodeSchema._$flag$Value;
        case _$TreeNodeSchema._$key$Children:
          _$v$Children = TreeNodeCodable<T>(this._$t)
              .decodeList(_$keyed.nestedDecoder());
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen |= _$TreeNodeSchema._$flag$Value;
    }
    // Inlined fast-path check
    _$seen._$validate();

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
    var _$count = 1;
    final _$v$Value = _$instance.value;
    if (_$v$Value != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Value != null) {
      _$keyed.encodeValue(_$TreeNodeSchema._$name$Value, _$v$Value, this._$t);
    }
    _$keyed.encodeList(
      _$TreeNodeSchema._$name$Children,
      _$instance.children,
      TreeNodeCodable<T>(this._$t),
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$DecodeOnlyBoxSchema._$name$Item,
    _$DecodeOnlyBoxSchema._$name$Wrapped,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$DecodeOnlyBoxSchema _$none = _$DecodeOnlyBoxSchema(0);
  static const int _$bit$Item = 1 << 0;
  static const _$DecodeOnlyBoxSchema _$flag$Item = _$DecodeOnlyBoxSchema(
    _$bit$Item,
  );
  static const int _$bit$Wrapped = 1 << 1;
  static const _$DecodeOnlyBoxSchema _$flag$Wrapped = _$DecodeOnlyBoxSchema(
    _$bit$Wrapped,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$DecodeOnlyBoxSchema _$golden = _$DecodeOnlyBoxSchema(
    _$bit$Item | _$bit$Wrapped,
  );

  @pragma('vm:prefer-inline')
  _$DecodeOnlyBoxSchema operator |(_$DecodeOnlyBoxSchema other) =>
      _$DecodeOnlyBoxSchema(_value | other._value);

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
    if ((_value & _$bit$Item) == 0) {
      _$missing.add(_$name$Item);
    }
    if ((_value & _$bit$Wrapped) == 0) {
      _$missing.add(_$name$Wrapped);
    }
    throw CodableException(
      'Missing required fields for DecodeOnlyBox: ${_$missing.join(", ")}',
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
    var _$seen = _$DecodeOnlyBoxSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DecodeOnlyBoxSchema._$keyOptions)) {
        case _$DecodeOnlyBoxSchema._$key$Item:
          if ((_$seen._value & _$DecodeOnlyBoxSchema._$bit$Item) != 0) {
            throw const CodableException('Duplicate field "item"');
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Item = null as T;
          } else {
            _$v$Item = _$keyed.decodeValue(this._$t);
          }
          _$seen |= _$DecodeOnlyBoxSchema._$flag$Item;
        case _$DecodeOnlyBoxSchema._$key$Wrapped:
          if ((_$seen._value & _$DecodeOnlyBoxSchema._$bit$Wrapped) != 0) {
            throw const CodableException('Duplicate field "wrapped"');
          }
          _$v$Wrapped = EnvelopeCodable<T>(
            Codable<T>.fromFunctions(
              decode: this._$t.decode,
              encode: (_, _) => throw UnsupportedError('Decode-only codec'),
            ),
          ).decode(_$keyed.nestedDecoder());
          _$seen |= _$DecodeOnlyBoxSchema._$flag$Wrapped;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen |= _$DecodeOnlyBoxSchema._$flag$Item;
    }
    // Inlined fast-path check
    _$seen._$validate();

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
    var _$count = 1;
    final _$v$Item = _$instance.item;
    if (_$v$Item != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$GenericDashboardSchema._$name$MainLocation,
    _$GenericDashboardSchema._$name$FallbackLocation,
    _$GenericDashboardSchema._$name$Route,
    _$GenericDashboardSchema._$name$TotalCount,
    _$GenericDashboardSchema._$name$RoleMetric,
    _$GenericDashboardSchema._$name$Notifications,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$GenericDashboardSchema _$none = _$GenericDashboardSchema(0);
  static const int _$bit$MainLocation = 1 << 0;
  static const _$GenericDashboardSchema _$flag$MainLocation =
      _$GenericDashboardSchema(_$bit$MainLocation);
  static const int _$bit$FallbackLocation = 1 << 1;
  static const _$GenericDashboardSchema _$flag$FallbackLocation =
      _$GenericDashboardSchema(_$bit$FallbackLocation);
  static const int _$bit$Route = 1 << 2;
  static const _$GenericDashboardSchema _$flag$Route = _$GenericDashboardSchema(
    _$bit$Route,
  );
  static const int _$bit$TotalCount = 1 << 3;
  static const _$GenericDashboardSchema _$flag$TotalCount =
      _$GenericDashboardSchema(_$bit$TotalCount);
  static const int _$bit$RoleMetric = 1 << 4;
  static const _$GenericDashboardSchema _$flag$RoleMetric =
      _$GenericDashboardSchema(_$bit$RoleMetric);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$GenericDashboardSchema _$golden = _$GenericDashboardSchema(
    _$bit$MainLocation |
        _$bit$FallbackLocation |
        _$bit$Route |
        _$bit$TotalCount |
        _$bit$RoleMetric,
  );

  @pragma('vm:prefer-inline')
  _$GenericDashboardSchema operator |(_$GenericDashboardSchema other) =>
      _$GenericDashboardSchema(_value | other._value);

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
    if ((_value & _$bit$MainLocation) == 0) {
      _$missing.add(_$name$MainLocation);
    }
    if ((_value & _$bit$FallbackLocation) == 0) {
      _$missing.add(_$name$FallbackLocation);
    }
    if ((_value & _$bit$Route) == 0) {
      _$missing.add(_$name$Route);
    }
    if ((_value & _$bit$TotalCount) == 0) {
      _$missing.add(_$name$TotalCount);
    }
    if ((_value & _$bit$RoleMetric) == 0) {
      _$missing.add(_$name$RoleMetric);
    }
    throw CodableException(
      'Missing required fields for GenericDashboard: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
    var _$seen = _$GenericDashboardSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$GenericDashboardSchema._$keyOptions)) {
        case _$GenericDashboardSchema._$key$MainLocation:
          if ((_$seen._value & _$GenericDashboardSchema._$bit$MainLocation) !=
              0) {
            throw const CodableException('Duplicate field "mainLocation"');
          }
          _$v$MainLocation = const EnvelopeCodable<Address>(AddressCodable())
              .decode(_$keyed.nestedDecoder());
          _$seen |= _$GenericDashboardSchema._$flag$MainLocation;
        case _$GenericDashboardSchema._$key$FallbackLocation:
          if ((_$seen._value &
                  _$GenericDashboardSchema._$bit$FallbackLocation) !=
              0) {
            throw const CodableException('Duplicate field "fallbackLocation"');
          }
          _$v$FallbackLocation = _$GenericDashboardSchema._$codec$0.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$GenericDashboardSchema._$flag$FallbackLocation;
        case _$GenericDashboardSchema._$key$Route:
          if ((_$seen._value & _$GenericDashboardSchema._$bit$Route) != 0) {
            throw const CodableException('Duplicate field "route"');
          }
          _$v$Route = _$GenericDashboardSchema._$codec$1.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$GenericDashboardSchema._$flag$Route;
        case _$GenericDashboardSchema._$key$TotalCount:
          if ((_$seen._value & _$GenericDashboardSchema._$bit$TotalCount) !=
              0) {
            throw const CodableException('Duplicate field "totalCount"');
          }
          _$v$TotalCount = _$GenericDashboardSchema._$codec$2.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$GenericDashboardSchema._$flag$TotalCount;
        case _$GenericDashboardSchema._$key$RoleMetric:
          if ((_$seen._value & _$GenericDashboardSchema._$bit$RoleMetric) !=
              0) {
            throw const CodableException('Duplicate field "roleMetric"');
          }
          _$v$RoleMetric = _$GenericDashboardSchema._$codec$3.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$GenericDashboardSchema._$flag$RoleMetric;
        case _$GenericDashboardSchema._$key$Notifications:
          _$v$Notifications = _$GenericDashboardSchema._$codec$4.decodeList(
            _$keyed.nestedDecoder(),
          );
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$OuterGenericWrapperSchema._$name$Primary,
    _$OuterGenericWrapperSchema._$name$Forest,
    _$OuterGenericWrapperSchema._$name$TaggedCount,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$OuterGenericWrapperSchema _$none = _$OuterGenericWrapperSchema(
    0,
  );
  static const int _$bit$Primary = 1 << 0;
  static const _$OuterGenericWrapperSchema _$flag$Primary =
      _$OuterGenericWrapperSchema(_$bit$Primary);
  static const int _$bit$TaggedCount = 1 << 1;
  static const _$OuterGenericWrapperSchema _$flag$TaggedCount =
      _$OuterGenericWrapperSchema(_$bit$TaggedCount);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$OuterGenericWrapperSchema _$golden =
      _$OuterGenericWrapperSchema(_$bit$Primary | _$bit$TaggedCount);

  @pragma('vm:prefer-inline')
  _$OuterGenericWrapperSchema operator |(_$OuterGenericWrapperSchema other) =>
      _$OuterGenericWrapperSchema(_value | other._value);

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
    if ((_value & _$bit$Primary) == 0) {
      _$missing.add(_$name$Primary);
    }
    if ((_value & _$bit$TaggedCount) == 0) {
      _$missing.add(_$name$TaggedCount);
    }
    throw CodableException(
      'Missing required fields for OuterGenericWrapper: ${_$missing.join(", ")}',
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
    var _$seen = _$OuterGenericWrapperSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$OuterGenericWrapperSchema._$keyOptions,
      )) {
        case _$OuterGenericWrapperSchema._$key$Primary:
          if ((_$seen._value & _$OuterGenericWrapperSchema._$bit$Primary) !=
              0) {
            throw const CodableException('Duplicate field "primary"');
          }
          _$v$Primary = EnvelopeCodable<U>(this._$u)
              .decode(_$keyed.nestedDecoder());
          _$seen |= _$OuterGenericWrapperSchema._$flag$Primary;
        case _$OuterGenericWrapperSchema._$key$Forest:
          _$v$Forest = TreeNodeCodable<U>(this._$u)
              .decodeList(_$keyed.nestedDecoder());
        case _$OuterGenericWrapperSchema._$key$TaggedCount:
          if ((_$seen._value & _$OuterGenericWrapperSchema._$bit$TaggedCount) !=
              0) {
            throw const CodableException('Duplicate field "taggedCount"');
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
          _$seen |= _$OuterGenericWrapperSchema._$flag$TaggedCount;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CircleEventSchema._$name$Radius,
    _$CircleEventSchema._$name$Label,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CircleEventSchema _$none = _$CircleEventSchema(0);
  static const int _$bit$Radius = 1 << 0;
  static const _$CircleEventSchema _$flag$Radius = _$CircleEventSchema(
    _$bit$Radius,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CircleEventSchema _$golden = _$CircleEventSchema(_$bit$Radius);

  @pragma('vm:prefer-inline')
  _$CircleEventSchema operator |(_$CircleEventSchema other) =>
      _$CircleEventSchema(_value | other._value);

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
      'Missing required fields for CircleEvent: ${_$missing.join(", ")}',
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
    var _$seen = _$CircleEventSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CircleEventSchema._$keyOptions)) {
        case _$CircleEventSchema._$key$Radius:
          if ((_$seen._value & _$CircleEventSchema._$bit$Radius) != 0) {
            throw const CodableException('Duplicate field "radius"');
          }
          _$v$Radius = _$keyed.readDouble();
          _$seen |= _$CircleEventSchema._$flag$Radius;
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
    _$seen._$validate();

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
    var _$count = 1;
    final _$v$Label = _$instance.label;
    if (_$v$Label != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeDouble(_$CircleEventSchema._$name$Radius, _$instance.radius);
    if (_$v$Label != null) {
      _$keyed.encodeString(_$CircleEventSchema._$name$Label, _$v$Label);
    }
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$RectEventSchema._$name$Width,
    _$RectEventSchema._$name$Height,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$RectEventSchema _$none = _$RectEventSchema(0);
  static const int _$bit$Width = 1 << 0;
  static const _$RectEventSchema _$flag$Width = _$RectEventSchema(_$bit$Width);
  static const int _$bit$Height = 1 << 1;
  static const _$RectEventSchema _$flag$Height = _$RectEventSchema(
    _$bit$Height,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$RectEventSchema _$golden = _$RectEventSchema(
    _$bit$Width | _$bit$Height,
  );

  @pragma('vm:prefer-inline')
  _$RectEventSchema operator |(_$RectEventSchema other) =>
      _$RectEventSchema(_value | other._value);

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
    if ((_value & _$bit$Width) == 0) {
      _$missing.add(_$name$Width);
    }
    if ((_value & _$bit$Height) == 0) {
      _$missing.add(_$name$Height);
    }
    throw CodableException(
      'Missing required fields for RectEvent: ${_$missing.join(", ")}',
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
    var _$seen = _$RectEventSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$RectEventSchema._$keyOptions)) {
        case _$RectEventSchema._$key$Width:
          if ((_$seen._value & _$RectEventSchema._$bit$Width) != 0) {
            throw const CodableException('Duplicate field "width"');
          }
          _$v$Width = _$keyed.readInt();
          _$seen |= _$RectEventSchema._$flag$Width;
        case _$RectEventSchema._$key$Height:
          if ((_$seen._value & _$RectEventSchema._$bit$Height) != 0) {
            throw const CodableException('Duplicate field "height"');
          }
          _$v$Height = _$keyed.readInt();
          _$seen |= _$RectEventSchema._$flag$Height;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CreditCardPaymentSchema._$name$Last4,
    _$CreditCardPaymentSchema._$name$ExpMonth,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CreditCardPaymentSchema _$none = _$CreditCardPaymentSchema(0);
  static const int _$bit$Last4 = 1 << 0;
  static const _$CreditCardPaymentSchema _$flag$Last4 =
      _$CreditCardPaymentSchema(_$bit$Last4);
  static const int _$bit$ExpMonth = 1 << 1;
  static const _$CreditCardPaymentSchema _$flag$ExpMonth =
      _$CreditCardPaymentSchema(_$bit$ExpMonth);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CreditCardPaymentSchema _$golden = _$CreditCardPaymentSchema(
    _$bit$Last4 | _$bit$ExpMonth,
  );

  @pragma('vm:prefer-inline')
  _$CreditCardPaymentSchema operator |(_$CreditCardPaymentSchema other) =>
      _$CreditCardPaymentSchema(_value | other._value);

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
    if ((_value & _$bit$Last4) == 0) {
      _$missing.add(_$name$Last4);
    }
    if ((_value & _$bit$ExpMonth) == 0) {
      _$missing.add(_$name$ExpMonth);
    }
    throw CodableException(
      'Missing required fields for CreditCardPayment: ${_$missing.join(", ")}',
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
    var _$seen = _$CreditCardPaymentSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CreditCardPaymentSchema._$keyOptions)) {
        case _$CreditCardPaymentSchema._$key$Last4:
          if ((_$seen._value & _$CreditCardPaymentSchema._$bit$Last4) != 0) {
            throw const CodableException('Duplicate field "last4"');
          }
          _$v$Last4 = _$keyed.readString();
          _$seen |= _$CreditCardPaymentSchema._$flag$Last4;
        case _$CreditCardPaymentSchema._$key$ExpMonth:
          if ((_$seen._value & _$CreditCardPaymentSchema._$bit$ExpMonth) != 0) {
            throw const CodableException('Duplicate field "expMonth"');
          }
          _$v$ExpMonth = _$keyed.readInt();
          _$seen |= _$CreditCardPaymentSchema._$flag$ExpMonth;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$DebitCardPaymentSchema._$name$Last4,
    _$DebitCardPaymentSchema._$name$PinVerified,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$DebitCardPaymentSchema _$none = _$DebitCardPaymentSchema(0);
  static const int _$bit$Last4 = 1 << 0;
  static const _$DebitCardPaymentSchema _$flag$Last4 = _$DebitCardPaymentSchema(
    _$bit$Last4,
  );
  static const int _$bit$PinVerified = 1 << 1;
  static const _$DebitCardPaymentSchema _$flag$PinVerified =
      _$DebitCardPaymentSchema(_$bit$PinVerified);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$DebitCardPaymentSchema _$golden = _$DebitCardPaymentSchema(
    _$bit$Last4 | _$bit$PinVerified,
  );

  @pragma('vm:prefer-inline')
  _$DebitCardPaymentSchema operator |(_$DebitCardPaymentSchema other) =>
      _$DebitCardPaymentSchema(_value | other._value);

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
    if ((_value & _$bit$Last4) == 0) {
      _$missing.add(_$name$Last4);
    }
    if ((_value & _$bit$PinVerified) == 0) {
      _$missing.add(_$name$PinVerified);
    }
    throw CodableException(
      'Missing required fields for DebitCardPayment: ${_$missing.join(", ")}',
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
    var _$seen = _$DebitCardPaymentSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$DebitCardPaymentSchema._$keyOptions)) {
        case _$DebitCardPaymentSchema._$key$Last4:
          if ((_$seen._value & _$DebitCardPaymentSchema._$bit$Last4) != 0) {
            throw const CodableException('Duplicate field "last4"');
          }
          _$v$Last4 = _$keyed.readString();
          _$seen |= _$DebitCardPaymentSchema._$flag$Last4;
        case _$DebitCardPaymentSchema._$key$PinVerified:
          if ((_$seen._value & _$DebitCardPaymentSchema._$bit$PinVerified) !=
              0) {
            throw const CodableException('Duplicate field "pinVerified"');
          }
          _$v$PinVerified = _$keyed.readBool();
          _$seen |= _$DebitCardPaymentSchema._$flag$PinVerified;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$WireTransferPaymentSchema._$name$RoutingCode,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$WireTransferPaymentSchema _$none = _$WireTransferPaymentSchema(
    0,
  );
  static const int _$bit$RoutingCode = 1 << 0;
  static const _$WireTransferPaymentSchema _$flag$RoutingCode =
      _$WireTransferPaymentSchema(_$bit$RoutingCode);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$WireTransferPaymentSchema _$golden =
      _$WireTransferPaymentSchema(_$bit$RoutingCode);

  @pragma('vm:prefer-inline')
  _$WireTransferPaymentSchema operator |(_$WireTransferPaymentSchema other) =>
      _$WireTransferPaymentSchema(_value | other._value);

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
    if ((_value & _$bit$RoutingCode) == 0) {
      _$missing.add(_$name$RoutingCode);
    }
    throw CodableException(
      'Missing required fields for WireTransferPayment: ${_$missing.join(", ")}',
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
    var _$seen = _$WireTransferPaymentSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$WireTransferPaymentSchema._$keyOptions,
      )) {
        case _$WireTransferPaymentSchema._$key$RoutingCode:
          if ((_$seen._value & _$WireTransferPaymentSchema._$bit$RoutingCode) !=
              0) {
            throw const CodableException('Duplicate field "routingCode"');
          }
          _$v$RoutingCode = _$keyed.readString();
          _$seen |= _$WireTransferPaymentSchema._$flag$RoutingCode;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CheckoutSessionSchema._$name$Primary,
    _$CheckoutSessionSchema._$name$Backup,
    _$CheckoutSessionSchema._$name$SavedMethods,
    _$CheckoutSessionSchema._$name$MethodsByAlias,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CheckoutSessionSchema _$none = _$CheckoutSessionSchema(0);
  static const int _$bit$Primary = 1 << 0;
  static const _$CheckoutSessionSchema _$flag$Primary = _$CheckoutSessionSchema(
    _$bit$Primary,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CheckoutSessionSchema _$golden = _$CheckoutSessionSchema(
    _$bit$Primary,
  );

  @pragma('vm:prefer-inline')
  _$CheckoutSessionSchema operator |(_$CheckoutSessionSchema other) =>
      _$CheckoutSessionSchema(_value | other._value);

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
    if ((_value & _$bit$Primary) == 0) {
      _$missing.add(_$name$Primary);
    }
    throw CodableException(
      'Missing required fields for CheckoutSession: ${_$missing.join(", ")}',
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
    var _$seen = _$CheckoutSessionSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CheckoutSessionSchema._$keyOptions)) {
        case _$CheckoutSessionSchema._$key$Primary:
          if ((_$seen._value & _$CheckoutSessionSchema._$bit$Primary) != 0) {
            throw const CodableException('Duplicate field "primary"');
          }
          _$v$Primary = const PaymentMethodCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$CheckoutSessionSchema._$flag$Primary;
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
    _$seen._$validate();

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
    var _$count = 3;
    final _$v$Backup = _$instance.backup;
    if (_$v$Backup != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeValue(
      _$CheckoutSessionSchema._$name$Primary,
      _$instance.primary,
      const PaymentMethodCodable(),
    );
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ApiSuccessSchema._$name$Payload,
    _$ApiSuccessSchema._$name$RequestId,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ApiSuccessSchema _$none = _$ApiSuccessSchema(0);
  static const int _$bit$Payload = 1 << 0;
  static const _$ApiSuccessSchema _$flag$Payload = _$ApiSuccessSchema(
    _$bit$Payload,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ApiSuccessSchema _$golden = _$ApiSuccessSchema(_$bit$Payload);

  @pragma('vm:prefer-inline')
  _$ApiSuccessSchema operator |(_$ApiSuccessSchema other) =>
      _$ApiSuccessSchema(_value | other._value);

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
    if ((_value & _$bit$Payload) == 0) {
      _$missing.add(_$name$Payload);
    }
    throw CodableException(
      'Missing required fields for ApiSuccess: ${_$missing.join(", ")}',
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
    var _$seen = _$ApiSuccessSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ApiSuccessSchema._$keyOptions)) {
        case _$ApiSuccessSchema._$key$Payload:
          if ((_$seen._value & _$ApiSuccessSchema._$bit$Payload) != 0) {
            throw const CodableException('Duplicate field "payload"');
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Payload = null as T;
          } else {
            _$v$Payload = _$keyed.decodeValue(this._$t);
          }
          _$seen |= _$ApiSuccessSchema._$flag$Payload;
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
      _$seen |= _$ApiSuccessSchema._$flag$Payload;
    }
    // Inlined fast-path check
    _$seen._$validate();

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
    var _$count = 0;
    final _$v$Payload = _$instance.payload;
    if (_$v$Payload != null) _$count++;
    final _$v$RequestId = _$instance.requestId;
    if (_$v$RequestId != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Payload != null) {
      _$keyed.encodeValue(
        _$ApiSuccessSchema._$name$Payload,
        _$v$Payload,
        this._$t,
      );
    }
    if (_$v$RequestId != null) {
      _$keyed.encodeString(_$ApiSuccessSchema._$name$RequestId, _$v$RequestId);
    }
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ApiFailureSchema._$name$Code,
    _$ApiFailureSchema._$name$Reason,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ApiFailureSchema _$none = _$ApiFailureSchema(0);
  static const int _$bit$Code = 1 << 0;
  static const _$ApiFailureSchema _$flag$Code = _$ApiFailureSchema(_$bit$Code);
  static const int _$bit$Reason = 1 << 1;
  static const _$ApiFailureSchema _$flag$Reason = _$ApiFailureSchema(
    _$bit$Reason,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ApiFailureSchema _$golden = _$ApiFailureSchema(
    _$bit$Code | _$bit$Reason,
  );

  @pragma('vm:prefer-inline')
  _$ApiFailureSchema operator |(_$ApiFailureSchema other) =>
      _$ApiFailureSchema(_value | other._value);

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
    if ((_value & _$bit$Code) == 0) {
      _$missing.add(_$name$Code);
    }
    if ((_value & _$bit$Reason) == 0) {
      _$missing.add(_$name$Reason);
    }
    throw CodableException(
      'Missing required fields for ApiFailure: ${_$missing.join(", ")}',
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
    var _$seen = _$ApiFailureSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ApiFailureSchema._$keyOptions)) {
        case _$ApiFailureSchema._$key$Code:
          if ((_$seen._value & _$ApiFailureSchema._$bit$Code) != 0) {
            throw const CodableException('Duplicate field "code"');
          }
          _$v$Code = _$keyed.readInt();
          _$seen |= _$ApiFailureSchema._$flag$Code;
        case _$ApiFailureSchema._$key$Reason:
          if ((_$seen._value & _$ApiFailureSchema._$bit$Reason) != 0) {
            throw const CodableException('Duplicate field "reason"');
          }
          _$v$Reason = _$keyed.readString();
          _$seen |= _$ApiFailureSchema._$flag$Reason;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$OutcomeBundleSchema._$name$LocationOutcome,
    _$OutcomeBundleSchema._$name$CountOutcome,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$OutcomeBundleSchema _$none = _$OutcomeBundleSchema(0);
  static const int _$bit$LocationOutcome = 1 << 0;
  static const _$OutcomeBundleSchema _$flag$LocationOutcome =
      _$OutcomeBundleSchema(_$bit$LocationOutcome);
  static const int _$bit$CountOutcome = 1 << 1;
  static const _$OutcomeBundleSchema _$flag$CountOutcome =
      _$OutcomeBundleSchema(_$bit$CountOutcome);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$OutcomeBundleSchema _$golden = _$OutcomeBundleSchema(
    _$bit$LocationOutcome | _$bit$CountOutcome,
  );

  @pragma('vm:prefer-inline')
  _$OutcomeBundleSchema operator |(_$OutcomeBundleSchema other) =>
      _$OutcomeBundleSchema(_value | other._value);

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
    if ((_value & _$bit$LocationOutcome) == 0) {
      _$missing.add(_$name$LocationOutcome);
    }
    if ((_value & _$bit$CountOutcome) == 0) {
      _$missing.add(_$name$CountOutcome);
    }
    throw CodableException(
      'Missing required fields for OutcomeBundle: ${_$missing.join(", ")}',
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
    var _$seen = _$OutcomeBundleSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$OutcomeBundleSchema._$keyOptions)) {
        case _$OutcomeBundleSchema._$key$LocationOutcome:
          if ((_$seen._value & _$OutcomeBundleSchema._$bit$LocationOutcome) !=
              0) {
            throw const CodableException('Duplicate field "locationOutcome"');
          }
          _$v$LocationOutcome = const ApiOutcomeCodable<Address>(
            AddressCodable(),
          ).decode(_$keyed.nestedDecoder());
          _$seen |= _$OutcomeBundleSchema._$flag$LocationOutcome;
        case _$OutcomeBundleSchema._$key$CountOutcome:
          if ((_$seen._value & _$OutcomeBundleSchema._$bit$CountOutcome) != 0) {
            throw const CodableException('Duplicate field "countOutcome"');
          }
          _$v$CountOutcome = _$OutcomeBundleSchema._$codec$0.decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$OutcomeBundleSchema._$flag$CountOutcome;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$PingActionSchema._$name$Seq,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$PingActionSchema _$none = _$PingActionSchema(0);
  static const int _$bit$Seq = 1 << 0;
  static const _$PingActionSchema _$flag$Seq = _$PingActionSchema(_$bit$Seq);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PingActionSchema _$golden = _$PingActionSchema(_$bit$Seq);

  @pragma('vm:prefer-inline')
  _$PingActionSchema operator |(_$PingActionSchema other) =>
      _$PingActionSchema(_value | other._value);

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
    if ((_value & _$bit$Seq) == 0) {
      _$missing.add(_$name$Seq);
    }
    throw CodableException(
      'Missing required fields for PingAction: ${_$missing.join(", ")}',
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
    var _$seen = _$PingActionSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PingActionSchema._$keyOptions)) {
        case _$PingActionSchema._$key$Seq:
          if ((_$seen._value & _$PingActionSchema._$bit$Seq) != 0) {
            throw const CodableException('Duplicate field "seq"');
          }
          _$v$Seq = _$keyed.readInt();
          _$seen |= _$PingActionSchema._$flag$Seq;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$EchoActionSchema._$name$Text,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$EchoActionSchema _$none = _$EchoActionSchema(0);
  static const int _$bit$Text = 1 << 0;
  static const _$EchoActionSchema _$flag$Text = _$EchoActionSchema(_$bit$Text);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$EchoActionSchema _$golden = _$EchoActionSchema(_$bit$Text);

  @pragma('vm:prefer-inline')
  _$EchoActionSchema operator |(_$EchoActionSchema other) =>
      _$EchoActionSchema(_value | other._value);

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
    if ((_value & _$bit$Text) == 0) {
      _$missing.add(_$name$Text);
    }
    throw CodableException(
      'Missing required fields for EchoAction: ${_$missing.join(", ")}',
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
    var _$seen = _$EchoActionSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$EchoActionSchema._$keyOptions)) {
        case _$EchoActionSchema._$key$Text:
          if ((_$seen._value & _$EchoActionSchema._$bit$Text) != 0) {
            throw const CodableException('Duplicate field "text"');
          }
          _$v$Text = _$keyed.readString();
          _$seen |= _$EchoActionSchema._$flag$Text;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const []);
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const []);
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ConcreteIntOnlySubSchema._$name$Value,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ConcreteIntOnlySubSchema _$none = _$ConcreteIntOnlySubSchema(
    0,
  );
  static const int _$bit$Value = 1 << 0;
  static const _$ConcreteIntOnlySubSchema _$flag$Value =
      _$ConcreteIntOnlySubSchema(_$bit$Value);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ConcreteIntOnlySubSchema _$golden = _$ConcreteIntOnlySubSchema(
    _$bit$Value,
  );

  @pragma('vm:prefer-inline')
  _$ConcreteIntOnlySubSchema operator |(_$ConcreteIntOnlySubSchema other) =>
      _$ConcreteIntOnlySubSchema(_value | other._value);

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
    if ((_value & _$bit$Value) == 0) {
      _$missing.add(_$name$Value);
    }
    throw CodableException(
      'Missing required fields for ConcreteIntOnlySub: ${_$missing.join(", ")}',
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
    var _$seen = _$ConcreteIntOnlySubSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ConcreteIntOnlySubSchema._$keyOptions)) {
        case _$ConcreteIntOnlySubSchema._$key$Value:
          if ((_$seen._value & _$ConcreteIntOnlySubSchema._$bit$Value) != 0) {
            throw const CodableException('Duplicate field "value"');
          }
          _$v$Value = _$keyed.readInt();
          _$seen |= _$ConcreteIntOnlySubSchema._$flag$Value;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ExtraTypeParamSubSchema._$name$First,
    _$ExtraTypeParamSubSchema._$name$Extra,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ExtraTypeParamSubSchema _$none = _$ExtraTypeParamSubSchema(0);
  static const int _$bit$First = 1 << 0;
  static const _$ExtraTypeParamSubSchema _$flag$First =
      _$ExtraTypeParamSubSchema(_$bit$First);
  static const int _$bit$Extra = 1 << 1;
  static const _$ExtraTypeParamSubSchema _$flag$Extra =
      _$ExtraTypeParamSubSchema(_$bit$Extra);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ExtraTypeParamSubSchema _$golden = _$ExtraTypeParamSubSchema(
    _$bit$First | _$bit$Extra,
  );

  @pragma('vm:prefer-inline')
  _$ExtraTypeParamSubSchema operator |(_$ExtraTypeParamSubSchema other) =>
      _$ExtraTypeParamSubSchema(_value | other._value);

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
    if ((_value & _$bit$First) == 0) {
      _$missing.add(_$name$First);
    }
    if ((_value & _$bit$Extra) == 0) {
      _$missing.add(_$name$Extra);
    }
    throw CodableException(
      'Missing required fields for ExtraTypeParamSub: ${_$missing.join(", ")}',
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
    var _$seen = _$ExtraTypeParamSubSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ExtraTypeParamSubSchema._$keyOptions)) {
        case _$ExtraTypeParamSubSchema._$key$First:
          if ((_$seen._value & _$ExtraTypeParamSubSchema._$bit$First) != 0) {
            throw const CodableException('Duplicate field "first"');
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$First = null as T;
          } else {
            _$v$First = _$keyed.decodeValue(this._$t);
          }
          _$seen |= _$ExtraTypeParamSubSchema._$flag$First;
        case _$ExtraTypeParamSubSchema._$key$Extra:
          if ((_$seen._value & _$ExtraTypeParamSubSchema._$bit$Extra) != 0) {
            throw const CodableException('Duplicate field "extra"');
          }
          if (_$keyed.isNextNull() && null is U) {
            _$keyed.readNull();
            _$v$Extra = null as U;
          } else {
            _$v$Extra = _$keyed.decodeValue(this._$u);
          }
          _$seen |= _$ExtraTypeParamSubSchema._$flag$Extra;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen |= _$ExtraTypeParamSubSchema._$flag$First;
    }
    if (null is U) {
      _$seen |= _$ExtraTypeParamSubSchema._$flag$Extra;
    }
    // Inlined fast-path check
    _$seen._$validate();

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
    var _$count = 0;
    final _$v$First = _$instance.first;
    if (_$v$First != null) _$count++;
    final _$v$Extra = _$instance.extra;
    if (_$v$Extra != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$First != null) {
      _$keyed.encodeValue(
        _$ExtraTypeParamSubSchema._$name$First,
        _$v$First,
        this._$t,
      );
    }
    if (_$v$Extra != null) {
      _$keyed.encodeValue(
        _$ExtraTypeParamSubSchema._$name$Extra,
        _$v$Extra,
        this._$u,
      );
    }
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$SedanVehicleSchema._$name$Seats,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$SedanVehicleSchema _$none = _$SedanVehicleSchema(0);
  static const int _$bit$Seats = 1 << 0;
  static const _$SedanVehicleSchema _$flag$Seats = _$SedanVehicleSchema(
    _$bit$Seats,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$SedanVehicleSchema _$golden = _$SedanVehicleSchema(
    _$bit$Seats,
  );

  @pragma('vm:prefer-inline')
  _$SedanVehicleSchema operator |(_$SedanVehicleSchema other) =>
      _$SedanVehicleSchema(_value | other._value);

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
    if ((_value & _$bit$Seats) == 0) {
      _$missing.add(_$name$Seats);
    }
    throw CodableException(
      'Missing required fields for SedanVehicle: ${_$missing.join(", ")}',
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
    var _$seen = _$SedanVehicleSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SedanVehicleSchema._$keyOptions)) {
        case _$SedanVehicleSchema._$key$Seats:
          if ((_$seen._value & _$SedanVehicleSchema._$bit$Seats) != 0) {
            throw const CodableException('Duplicate field "seats"');
          }
          _$v$Seats = _$keyed.readInt();
          _$seen |= _$SedanVehicleSchema._$flag$Seats;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$LuxurySedanVehicleSchema._$name$Seats,
    _$LuxurySedanVehicleSchema._$name$MassageSeats,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$LuxurySedanVehicleSchema _$none = _$LuxurySedanVehicleSchema(
    0,
  );
  static const int _$bit$Seats = 1 << 0;
  static const _$LuxurySedanVehicleSchema _$flag$Seats =
      _$LuxurySedanVehicleSchema(_$bit$Seats);
  static const int _$bit$MassageSeats = 1 << 1;
  static const _$LuxurySedanVehicleSchema _$flag$MassageSeats =
      _$LuxurySedanVehicleSchema(_$bit$MassageSeats);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$LuxurySedanVehicleSchema _$golden = _$LuxurySedanVehicleSchema(
    _$bit$Seats | _$bit$MassageSeats,
  );

  @pragma('vm:prefer-inline')
  _$LuxurySedanVehicleSchema operator |(_$LuxurySedanVehicleSchema other) =>
      _$LuxurySedanVehicleSchema(_value | other._value);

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
    if ((_value & _$bit$Seats) == 0) {
      _$missing.add(_$name$Seats);
    }
    if ((_value & _$bit$MassageSeats) == 0) {
      _$missing.add(_$name$MassageSeats);
    }
    throw CodableException(
      'Missing required fields for LuxurySedanVehicle: ${_$missing.join(", ")}',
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
    var _$seen = _$LuxurySedanVehicleSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$LuxurySedanVehicleSchema._$keyOptions)) {
        case _$LuxurySedanVehicleSchema._$key$Seats:
          if ((_$seen._value & _$LuxurySedanVehicleSchema._$bit$Seats) != 0) {
            throw const CodableException('Duplicate field "seats"');
          }
          _$v$Seats = _$keyed.readInt();
          _$seen |= _$LuxurySedanVehicleSchema._$flag$Seats;
        case _$LuxurySedanVehicleSchema._$key$MassageSeats:
          if ((_$seen._value & _$LuxurySedanVehicleSchema._$bit$MassageSeats) !=
              0) {
            throw const CodableException('Duplicate field "massageSeats"');
          }
          _$v$MassageSeats = _$keyed.readBool();
          _$seen |= _$LuxurySedanVehicleSchema._$flag$MassageSeats;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ClassSealedBranchSchema._$name$Label,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ClassSealedBranchSchema _$none = _$ClassSealedBranchSchema(0);
  static const int _$bit$Label = 1 << 0;
  static const _$ClassSealedBranchSchema _$flag$Label =
      _$ClassSealedBranchSchema(_$bit$Label);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ClassSealedBranchSchema _$golden = _$ClassSealedBranchSchema(
    _$bit$Label,
  );

  @pragma('vm:prefer-inline')
  _$ClassSealedBranchSchema operator |(_$ClassSealedBranchSchema other) =>
      _$ClassSealedBranchSchema(_value | other._value);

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
    if ((_value & _$bit$Label) == 0) {
      _$missing.add(_$name$Label);
    }
    throw CodableException(
      'Missing required fields for ClassSealedBranch: ${_$missing.join(", ")}',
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
    var _$seen = _$ClassSealedBranchSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ClassSealedBranchSchema._$keyOptions)) {
        case _$ClassSealedBranchSchema._$key$Label:
          if ((_$seen._value & _$ClassSealedBranchSchema._$bit$Label) != 0) {
            throw const CodableException('Duplicate field "label"');
          }
          _$v$Label = _$keyed.readString();
          _$seen |= _$ClassSealedBranchSchema._$flag$Label;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TightenedNumericSubSchema._$name$Number,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TightenedNumericSubSchema _$none = _$TightenedNumericSubSchema(
    0,
  );
  static const int _$bit$Number = 1 << 0;
  static const _$TightenedNumericSubSchema _$flag$Number =
      _$TightenedNumericSubSchema(_$bit$Number);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TightenedNumericSubSchema _$golden =
      _$TightenedNumericSubSchema(_$bit$Number);

  @pragma('vm:prefer-inline')
  _$TightenedNumericSubSchema operator |(_$TightenedNumericSubSchema other) =>
      _$TightenedNumericSubSchema(_value | other._value);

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
    if ((_value & _$bit$Number) == 0) {
      _$missing.add(_$name$Number);
    }
    throw CodableException(
      'Missing required fields for TightenedNumericSub: ${_$missing.join(", ")}',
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
    var _$seen = _$TightenedNumericSubSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$TightenedNumericSubSchema._$keyOptions,
      )) {
        case _$TightenedNumericSubSchema._$key$Number:
          if ((_$seen._value & _$TightenedNumericSubSchema._$bit$Number) != 0) {
            throw const CodableException('Duplicate field "number"');
          }
          _$v$Number = _$keyed.decodeValue(this._$t);
          _$seen |= _$TightenedNumericSubSchema._$flag$Number;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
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

  // Chunked 30-bit Golden Bitmasks (Smi-safe across VM, Wasm, and JS)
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
  static void _$validateChunks(int _$seen0, int _$seen1) {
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
            throw const CodableException('Duplicate field "f00"');
          }
          _$v$F00 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F00;
        case _$WideModel35Schema._$key$F01:
          if ((_$seen0 & _$WideModel35Schema._$bit$F01) != 0) {
            throw const CodableException('Duplicate field "f01"');
          }
          _$v$F01 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F01;
        case _$WideModel35Schema._$key$F02:
          if ((_$seen0 & _$WideModel35Schema._$bit$F02) != 0) {
            throw const CodableException('Duplicate field "f02"');
          }
          _$v$F02 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F02;
        case _$WideModel35Schema._$key$F03:
          if ((_$seen0 & _$WideModel35Schema._$bit$F03) != 0) {
            throw const CodableException('Duplicate field "f03"');
          }
          _$v$F03 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F03;
        case _$WideModel35Schema._$key$F04:
          if ((_$seen0 & _$WideModel35Schema._$bit$F04) != 0) {
            throw const CodableException('Duplicate field "f04"');
          }
          _$v$F04 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F04;
        case _$WideModel35Schema._$key$F05:
          if ((_$seen0 & _$WideModel35Schema._$bit$F05) != 0) {
            throw const CodableException('Duplicate field "f05"');
          }
          _$v$F05 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F05;
        case _$WideModel35Schema._$key$F06:
          if ((_$seen0 & _$WideModel35Schema._$bit$F06) != 0) {
            throw const CodableException('Duplicate field "f06"');
          }
          _$v$F06 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F06;
        case _$WideModel35Schema._$key$F07:
          if ((_$seen0 & _$WideModel35Schema._$bit$F07) != 0) {
            throw const CodableException('Duplicate field "f07"');
          }
          _$v$F07 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F07;
        case _$WideModel35Schema._$key$F08:
          if ((_$seen0 & _$WideModel35Schema._$bit$F08) != 0) {
            throw const CodableException('Duplicate field "f08"');
          }
          _$v$F08 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F08;
        case _$WideModel35Schema._$key$F09:
          if ((_$seen0 & _$WideModel35Schema._$bit$F09) != 0) {
            throw const CodableException('Duplicate field "f09"');
          }
          _$v$F09 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F09;
        case _$WideModel35Schema._$key$F10:
          if ((_$seen0 & _$WideModel35Schema._$bit$F10) != 0) {
            throw const CodableException('Duplicate field "f10"');
          }
          _$v$F10 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F10;
        case _$WideModel35Schema._$key$F11:
          if ((_$seen0 & _$WideModel35Schema._$bit$F11) != 0) {
            throw const CodableException('Duplicate field "f11"');
          }
          _$v$F11 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F11;
        case _$WideModel35Schema._$key$F12:
          if ((_$seen0 & _$WideModel35Schema._$bit$F12) != 0) {
            throw const CodableException('Duplicate field "f12"');
          }
          _$v$F12 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F12;
        case _$WideModel35Schema._$key$F13:
          if ((_$seen0 & _$WideModel35Schema._$bit$F13) != 0) {
            throw const CodableException('Duplicate field "f13"');
          }
          _$v$F13 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F13;
        case _$WideModel35Schema._$key$F14:
          if ((_$seen0 & _$WideModel35Schema._$bit$F14) != 0) {
            throw const CodableException('Duplicate field "f14"');
          }
          _$v$F14 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F14;
        case _$WideModel35Schema._$key$F15:
          if ((_$seen0 & _$WideModel35Schema._$bit$F15) != 0) {
            throw const CodableException('Duplicate field "f15"');
          }
          _$v$F15 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F15;
        case _$WideModel35Schema._$key$F16:
          if ((_$seen0 & _$WideModel35Schema._$bit$F16) != 0) {
            throw const CodableException('Duplicate field "f16"');
          }
          _$v$F16 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F16;
        case _$WideModel35Schema._$key$F17:
          if ((_$seen0 & _$WideModel35Schema._$bit$F17) != 0) {
            throw const CodableException('Duplicate field "f17"');
          }
          _$v$F17 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F17;
        case _$WideModel35Schema._$key$F18:
          if ((_$seen0 & _$WideModel35Schema._$bit$F18) != 0) {
            throw const CodableException('Duplicate field "f18"');
          }
          _$v$F18 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F18;
        case _$WideModel35Schema._$key$F19:
          if ((_$seen0 & _$WideModel35Schema._$bit$F19) != 0) {
            throw const CodableException('Duplicate field "f19"');
          }
          _$v$F19 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F19;
        case _$WideModel35Schema._$key$F20:
          if ((_$seen0 & _$WideModel35Schema._$bit$F20) != 0) {
            throw const CodableException('Duplicate field "f20"');
          }
          _$v$F20 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F20;
        case _$WideModel35Schema._$key$F21:
          if ((_$seen0 & _$WideModel35Schema._$bit$F21) != 0) {
            throw const CodableException('Duplicate field "f21"');
          }
          _$v$F21 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F21;
        case _$WideModel35Schema._$key$F22:
          if ((_$seen0 & _$WideModel35Schema._$bit$F22) != 0) {
            throw const CodableException('Duplicate field "f22"');
          }
          _$v$F22 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F22;
        case _$WideModel35Schema._$key$F23:
          if ((_$seen0 & _$WideModel35Schema._$bit$F23) != 0) {
            throw const CodableException('Duplicate field "f23"');
          }
          _$v$F23 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F23;
        case _$WideModel35Schema._$key$F24:
          if ((_$seen0 & _$WideModel35Schema._$bit$F24) != 0) {
            throw const CodableException('Duplicate field "f24"');
          }
          _$v$F24 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F24;
        case _$WideModel35Schema._$key$F25:
          if ((_$seen0 & _$WideModel35Schema._$bit$F25) != 0) {
            throw const CodableException('Duplicate field "f25"');
          }
          _$v$F25 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F25;
        case _$WideModel35Schema._$key$F26:
          if ((_$seen0 & _$WideModel35Schema._$bit$F26) != 0) {
            throw const CodableException('Duplicate field "f26"');
          }
          _$v$F26 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F26;
        case _$WideModel35Schema._$key$F27:
          if ((_$seen0 & _$WideModel35Schema._$bit$F27) != 0) {
            throw const CodableException('Duplicate field "f27"');
          }
          _$v$F27 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F27;
        case _$WideModel35Schema._$key$F28:
          if ((_$seen0 & _$WideModel35Schema._$bit$F28) != 0) {
            throw const CodableException('Duplicate field "f28"');
          }
          _$v$F28 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F28;
        case _$WideModel35Schema._$key$F29:
          if ((_$seen0 & _$WideModel35Schema._$bit$F29) != 0) {
            throw const CodableException('Duplicate field "f29"');
          }
          _$v$F29 = _$keyed.readInt();
          _$seen0 |= _$WideModel35Schema._$bit$F29;
        case _$WideModel35Schema._$key$F30:
          if ((_$seen1 & _$WideModel35Schema._$bit$F30) != 0) {
            throw const CodableException('Duplicate field "f30"');
          }
          _$v$F30 = _$keyed.readInt();
          _$seen1 |= _$WideModel35Schema._$bit$F30;
        case _$WideModel35Schema._$key$F31:
          if ((_$seen1 & _$WideModel35Schema._$bit$F31) != 0) {
            throw const CodableException('Duplicate field "f31"');
          }
          _$v$F31 = _$keyed.readInt();
          _$seen1 |= _$WideModel35Schema._$bit$F31;
        case _$WideModel35Schema._$key$F32:
          if ((_$seen1 & _$WideModel35Schema._$bit$F32) != 0) {
            throw const CodableException('Duplicate field "f32"');
          }
          _$v$F32 = _$keyed.readInt();
          _$seen1 |= _$WideModel35Schema._$bit$F32;
        case _$WideModel35Schema._$key$F33:
          if ((_$seen1 & _$WideModel35Schema._$bit$F33) != 0) {
            throw const CodableException('Duplicate field "f33"');
          }
          _$v$F33 = _$keyed.readInt();
          _$seen1 |= _$WideModel35Schema._$bit$F33;
        case _$WideModel35Schema._$key$F34:
          if ((_$seen1 & _$WideModel35Schema._$bit$F34) != 0) {
            throw const CodableException('Duplicate field "f34"');
          }
          _$v$F34 = _$keyed.readInt();
          _$seen1 |= _$WideModel35Schema._$bit$F34;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined chunked fast-path check
    _$WideModel35Schema._$validateChunks(_$seen0, _$seen1);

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
// 1. Unified Schema Descriptor for NoGoldenMaskModel
// =============================================================================
extension type const _$NoGoldenMaskModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Name = 'name';
  static const String _$name$Tag = 'tag';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Name = 1;
  static const int _$key$Tag = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NoGoldenMaskModelSchema._$name$Id,
    _$NoGoldenMaskModelSchema._$name$Name,
    _$NoGoldenMaskModelSchema._$name$Tag,
  ]);
}

// =============================================================================
// 2. Companion Codable for NoGoldenMaskModel
// =============================================================================
final class NoGoldenMaskModelCodable
    implements KeyedCodable<NoGoldenMaskModel> {
  const NoGoldenMaskModelCodable();

  @override
  NoGoldenMaskModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NoGoldenMaskModelSchema._$keyOptions,
    );

    String? _$v$Id;
    String? _$v$Name;
    String? _$v$Tag;
    var _$seen$Id = false;
    var _$seen$Name = false;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NoGoldenMaskModelSchema._$keyOptions)) {
        case _$NoGoldenMaskModelSchema._$key$Id:
          if (_$seen$Id) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readString();
          _$seen$Id = true;
        case _$NoGoldenMaskModelSchema._$key$Name:
          if (_$seen$Name) {
            throw const CodableException('Duplicate field "name"');
          }
          _$v$Name = _$keyed.readString();
          _$seen$Name = true;
        case _$NoGoldenMaskModelSchema._$key$Tag:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Tag = null;
          } else {
            _$v$Tag = _$keyed.readString();
          }
        default:
          _$keyed.skipValue();
      }
    }

    if (!_$seen$Id) {
      throw CodableException.missingKey(_$NoGoldenMaskModelSchema._$name$Id);
    }
    if (!_$seen$Name) {
      throw CodableException.missingKey(_$NoGoldenMaskModelSchema._$name$Name);
    }

    return NoGoldenMaskModel(id: _$v$Id!, name: _$v$Name!, tag: _$v$Tag);
  }

  @override
  int encodedFieldCount(NoGoldenMaskModel _$instance) {
    var _$count = 2;
    if (_$instance.tag != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(NoGoldenMaskModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$NoGoldenMaskModelSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(
      _$NoGoldenMaskModelSchema._$name$Name,
      _$instance.name,
    );
    final _$v$Tag = _$instance.tag;
    if (_$v$Tag != null) {
      _$keyed.encodeString(_$NoGoldenMaskModelSchema._$name$Tag, _$v$Tag);
    }
  }

  @override
  void encode(NoGoldenMaskModel _$instance, Encoder _$encoder) {
    var _$count = 2;
    final _$v$Tag = _$instance.tag;
    if (_$v$Tag != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(_$NoGoldenMaskModelSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(
      _$NoGoldenMaskModelSchema._$name$Name,
      _$instance.name,
    );
    if (_$v$Tag != null) {
      _$keyed.encodeString(_$NoGoldenMaskModelSchema._$name$Tag, _$v$Tag);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for NoGoldenMaskGeneric
// =============================================================================
extension type const _$NoGoldenMaskGenericSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Data = 'data';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Data = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NoGoldenMaskGenericSchema._$name$Id,
    _$NoGoldenMaskGenericSchema._$name$Data,
  ]);
}

// =============================================================================
// 2. Companion Codable for NoGoldenMaskGeneric
// =============================================================================
final class NoGoldenMaskGenericCodable<T>
    implements KeyedCodable<NoGoldenMaskGeneric<T>> {
  final Codable<T> _$t;

  const NoGoldenMaskGenericCodable(this._$t);

  @override
  NoGoldenMaskGeneric<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$NoGoldenMaskGenericSchema._$keyOptions,
    );

    int? _$v$Id;
    T? _$v$Data;
    var _$seen$Id = false;
    var _$seen$Data = false;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$NoGoldenMaskGenericSchema._$keyOptions,
      )) {
        case _$NoGoldenMaskGenericSchema._$key$Id:
          if (_$seen$Id) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen$Id = true;
        case _$NoGoldenMaskGenericSchema._$key$Data:
          if (_$seen$Data) {
            throw const CodableException('Duplicate field "data"');
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Data = null as T;
          } else {
            _$v$Data = _$keyed.decodeValue(this._$t);
          }
          _$seen$Data = true;
        default:
          _$keyed.skipValue();
      }
    }

    if (!_$seen$Id) {
      throw CodableException.missingKey(_$NoGoldenMaskGenericSchema._$name$Id);
    }
    if (!_$seen$Data && null is! T) {
      throw CodableException.missingKey(
        _$NoGoldenMaskGenericSchema._$name$Data,
      );
    }

    return NoGoldenMaskGeneric<T>(id: _$v$Id!, data: _$v$Data as T);
  }

  @override
  int encodedFieldCount(NoGoldenMaskGeneric<T> _$instance) {
    var _$count = 1;
    if (_$instance.data != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(NoGoldenMaskGeneric<T> _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$NoGoldenMaskGenericSchema._$name$Id, _$instance.id);
    final _$v$Data = _$instance.data;
    if (_$v$Data != null) {
      _$keyed.encodeValue(
        _$NoGoldenMaskGenericSchema._$name$Data,
        _$v$Data,
        this._$t,
      );
    }
  }

  @override
  void encode(NoGoldenMaskGeneric<T> _$instance, Encoder _$encoder) {
    var _$count = 1;
    final _$v$Data = _$instance.data;
    if (_$v$Data != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(_$NoGoldenMaskGenericSchema._$name$Id, _$instance.id);
    if (_$v$Data != null) {
      _$keyed.encodeValue(
        _$NoGoldenMaskGenericSchema._$name$Data,
        _$v$Data,
        this._$t,
      );
    }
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ParameterizedCodecModelSchema._$name$Score,
    _$ParameterizedCodecModelSchema._$name$Level,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ParameterizedCodecModelSchema _$none =
      _$ParameterizedCodecModelSchema(0);
  static const int _$bit$Score = 1 << 0;
  static const _$ParameterizedCodecModelSchema _$flag$Score =
      _$ParameterizedCodecModelSchema(_$bit$Score);
  static const int _$bit$Level = 1 << 1;
  static const _$ParameterizedCodecModelSchema _$flag$Level =
      _$ParameterizedCodecModelSchema(_$bit$Level);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ParameterizedCodecModelSchema _$golden =
      _$ParameterizedCodecModelSchema(_$bit$Score | _$bit$Level);

  @pragma('vm:prefer-inline')
  _$ParameterizedCodecModelSchema operator |(
    _$ParameterizedCodecModelSchema other,
  ) => _$ParameterizedCodecModelSchema(_value | other._value);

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
    if ((_value & _$bit$Score) == 0) {
      _$missing.add(_$name$Score);
    }
    if ((_value & _$bit$Level) == 0) {
      _$missing.add(_$name$Level);
    }
    throw CodableException(
      'Missing required fields for ParameterizedCodecModel: ${_$missing.join(", ")}',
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
    var _$seen = _$ParameterizedCodecModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$ParameterizedCodecModelSchema._$keyOptions,
      )) {
        case _$ParameterizedCodecModelSchema._$key$Score:
          if ((_$seen._value & _$ParameterizedCodecModelSchema._$bit$Score) !=
              0) {
            throw const CodableException('Duplicate field "score"');
          }
          _$v$Score = _$keyed.decodeValue(
            const ClampedIntCodec(1, 100, offset: 5),
          );
          _$seen |= _$ParameterizedCodecModelSchema._$flag$Score;
        case _$ParameterizedCodecModelSchema._$key$Level:
          if ((_$seen._value & _$ParameterizedCodecModelSchema._$bit$Level) !=
              0) {
            throw const CodableException('Duplicate field "level"');
          }
          _$v$Level = _$keyed.decodeValue(
            const alt.AltClampedIntCodec(0, 50, offset: 2),
          );
          _$seen |= _$ParameterizedCodecModelSchema._$flag$Level;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
      const alt.AltClampedIntCodec(0, 50, offset: 2),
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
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
  static const _$CollidingIdentifiersModelSchema _$none =
      _$CollidingIdentifiersModelSchema(0);
  static const int _$bit$Seen = 1 << 0;
  static const _$CollidingIdentifiersModelSchema _$flag$Seen =
      _$CollidingIdentifiersModelSchema(_$bit$Seen);
  static const int _$bit$Keyed = 1 << 1;
  static const _$CollidingIdentifiersModelSchema _$flag$Keyed =
      _$CollidingIdentifiersModelSchema(_$bit$Keyed);
  static const int _$bit$Decoder = 1 << 2;
  static const _$CollidingIdentifiersModelSchema _$flag$Decoder =
      _$CollidingIdentifiersModelSchema(_$bit$Decoder);
  static const int _$bit$Encoder = 1 << 3;
  static const _$CollidingIdentifiersModelSchema _$flag$Encoder =
      _$CollidingIdentifiersModelSchema(_$bit$Encoder);
  static const int _$bit$Instance = 1 << 4;
  static const _$CollidingIdentifiersModelSchema _$flag$Instance =
      _$CollidingIdentifiersModelSchema(_$bit$Instance);
  static const int _$bit$Options = 1 << 5;
  static const _$CollidingIdentifiersModelSchema _$flag$Options =
      _$CollidingIdentifiersModelSchema(_$bit$Options);
  static const int _$bit$KeyOptions = 1 << 6;
  static const _$CollidingIdentifiersModelSchema _$flag$KeyOptions =
      _$CollidingIdentifiersModelSchema(_$bit$KeyOptions);
  static const int _$bit$None = 1 << 7;
  static const _$CollidingIdentifiersModelSchema _$flag$None =
      _$CollidingIdentifiersModelSchema(_$bit$None);
  static const int _$bit$Golden = 1 << 8;
  static const _$CollidingIdentifiersModelSchema _$flag$Golden =
      _$CollidingIdentifiersModelSchema(_$bit$Golden);
  static const int _$bit$Validate = 1 << 9;
  static const _$CollidingIdentifiersModelSchema _$flag$Validate =
      _$CollidingIdentifiersModelSchema(_$bit$Validate);
  static const int _$bit$M = 1 << 10;
  static const _$CollidingIdentifiersModelSchema _$flag$M =
      _$CollidingIdentifiersModelSchema(_$bit$M);
  static const int _$bit$K = 1 << 11;
  static const _$CollidingIdentifiersModelSchema _$flag$K =
      _$CollidingIdentifiersModelSchema(_$bit$K);
  static const int _$bit$Key = 1 << 12;
  static const _$CollidingIdentifiersModelSchema _$flag$Key =
      _$CollidingIdentifiersModelSchema(_$bit$Key);
  static const int _$bit$L = 1 << 13;
  static const _$CollidingIdentifiersModelSchema _$flag$L =
      _$CollidingIdentifiersModelSchema(_$bit$L);
  static const int _$bit$U = 1 << 14;
  static const _$CollidingIdentifiersModelSchema _$flag$U =
      _$CollidingIdentifiersModelSchema(_$bit$U);
  static const int _$bit$S = 1 << 15;
  static const _$CollidingIdentifiersModelSchema _$flag$S =
      _$CollidingIdentifiersModelSchema(_$bit$S);
  static const int _$bit$EnumIndex = 1 << 16;
  static const _$CollidingIdentifiersModelSchema _$flag$EnumIndex =
      _$CollidingIdentifiersModelSchema(_$bit$EnumIndex);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CollidingIdentifiersModelSchema _$golden =
      _$CollidingIdentifiersModelSchema(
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
            _$bit$EnumIndex,
      );

  @pragma('vm:prefer-inline')
  _$CollidingIdentifiersModelSchema operator |(
    _$CollidingIdentifiersModelSchema other,
  ) => _$CollidingIdentifiersModelSchema(_value | other._value);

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
    if ((_value & _$bit$Seen) == 0) {
      _$missing.add(_$name$Seen);
    }
    if ((_value & _$bit$Keyed) == 0) {
      _$missing.add(_$name$Keyed);
    }
    if ((_value & _$bit$Decoder) == 0) {
      _$missing.add(_$name$Decoder);
    }
    if ((_value & _$bit$Encoder) == 0) {
      _$missing.add(_$name$Encoder);
    }
    if ((_value & _$bit$Instance) == 0) {
      _$missing.add(_$name$Instance);
    }
    if ((_value & _$bit$Options) == 0) {
      _$missing.add(_$name$Options);
    }
    if ((_value & _$bit$KeyOptions) == 0) {
      _$missing.add(_$name$KeyOptions);
    }
    if ((_value & _$bit$None) == 0) {
      _$missing.add(_$name$None);
    }
    if ((_value & _$bit$Golden) == 0) {
      _$missing.add(_$name$Golden);
    }
    if ((_value & _$bit$Validate) == 0) {
      _$missing.add(_$name$Validate);
    }
    if ((_value & _$bit$M) == 0) {
      _$missing.add(_$name$M);
    }
    if ((_value & _$bit$K) == 0) {
      _$missing.add(_$name$K);
    }
    if ((_value & _$bit$Key) == 0) {
      _$missing.add(_$name$Key);
    }
    if ((_value & _$bit$L) == 0) {
      _$missing.add(_$name$L);
    }
    if ((_value & _$bit$U) == 0) {
      _$missing.add(_$name$U);
    }
    if ((_value & _$bit$S) == 0) {
      _$missing.add(_$name$S);
    }
    if ((_value & _$bit$EnumIndex) == 0) {
      _$missing.add(_$name$EnumIndex);
    }
    throw CodableException(
      'Missing required fields for CollidingIdentifiersModel: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
    var _$seen = _$CollidingIdentifiersModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$CollidingIdentifiersModelSchema._$keyOptions,
      )) {
        case _$CollidingIdentifiersModelSchema._$key$Seen:
          if ((_$seen._value & _$CollidingIdentifiersModelSchema._$bit$Seen) !=
              0) {
            throw const CodableException('Duplicate field "seen"');
          }
          _$v$Seen = _$keyed.readInt();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$Seen;
        case _$CollidingIdentifiersModelSchema._$key$Keyed:
          if ((_$seen._value & _$CollidingIdentifiersModelSchema._$bit$Keyed) !=
              0) {
            throw const CodableException('Duplicate field "keyed"');
          }
          _$v$Keyed = _$keyed.readString();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$Keyed;
        case _$CollidingIdentifiersModelSchema._$key$Decoder:
          if ((_$seen._value &
                  _$CollidingIdentifiersModelSchema._$bit$Decoder) !=
              0) {
            throw const CodableException('Duplicate field "decoder"');
          }
          _$v$Decoder = _$keyed.readString();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$Decoder;
        case _$CollidingIdentifiersModelSchema._$key$Encoder:
          if ((_$seen._value &
                  _$CollidingIdentifiersModelSchema._$bit$Encoder) !=
              0) {
            throw const CodableException('Duplicate field "encoder"');
          }
          _$v$Encoder = _$keyed.readString();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$Encoder;
        case _$CollidingIdentifiersModelSchema._$key$Instance:
          if ((_$seen._value &
                  _$CollidingIdentifiersModelSchema._$bit$Instance) !=
              0) {
            throw const CodableException('Duplicate field "instance"');
          }
          _$v$Instance = _$keyed.readString();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$Instance;
        case _$CollidingIdentifiersModelSchema._$key$Options:
          if ((_$seen._value &
                  _$CollidingIdentifiersModelSchema._$bit$Options) !=
              0) {
            throw const CodableException('Duplicate field "options"');
          }
          _$v$Options = _$keyed.readString();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$Options;
        case _$CollidingIdentifiersModelSchema._$key$KeyOptions:
          if ((_$seen._value &
                  _$CollidingIdentifiersModelSchema._$bit$KeyOptions) !=
              0) {
            throw const CodableException('Duplicate field "keyOptions"');
          }
          _$v$KeyOptions = _$keyed.readString();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$KeyOptions;
        case _$CollidingIdentifiersModelSchema._$key$None:
          if ((_$seen._value & _$CollidingIdentifiersModelSchema._$bit$None) !=
              0) {
            throw const CodableException('Duplicate field "none"');
          }
          _$v$None = _$keyed.readString();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$None;
        case _$CollidingIdentifiersModelSchema._$key$Golden:
          if ((_$seen._value &
                  _$CollidingIdentifiersModelSchema._$bit$Golden) !=
              0) {
            throw const CodableException('Duplicate field "golden"');
          }
          _$v$Golden = _$keyed.readString();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$Golden;
        case _$CollidingIdentifiersModelSchema._$key$Validate:
          if ((_$seen._value &
                  _$CollidingIdentifiersModelSchema._$bit$Validate) !=
              0) {
            throw const CodableException('Duplicate field "validate"');
          }
          _$v$Validate = _$keyed.readString();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$Validate;
        case _$CollidingIdentifiersModelSchema._$key$M:
          if ((_$seen._value & _$CollidingIdentifiersModelSchema._$bit$M) !=
              0) {
            throw const CodableException('Duplicate field "m"');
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
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$M;
        case _$CollidingIdentifiersModelSchema._$key$K:
          if ((_$seen._value & _$CollidingIdentifiersModelSchema._$bit$K) !=
              0) {
            throw const CodableException('Duplicate field "k"');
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
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$K;
        case _$CollidingIdentifiersModelSchema._$key$Key:
          if ((_$seen._value & _$CollidingIdentifiersModelSchema._$bit$Key) !=
              0) {
            throw const CodableException('Duplicate field "key"');
          }
          _$v$Key = _$keyed.readString();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$Key;
        case _$CollidingIdentifiersModelSchema._$key$L:
          if ((_$seen._value & _$CollidingIdentifiersModelSchema._$bit$L) !=
              0) {
            throw const CodableException('Duplicate field "l"');
          }
          {
            final _$u = _$keyed.nestedDecoder().unkeyed();
            final _$l = <List<int>>[];
            while (_$u.moveNext()) {
              _$l.add(_$u.decodeIntList());
            }
            _$v$L = _$l;
          }
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$L;
        case _$CollidingIdentifiersModelSchema._$key$U:
          if ((_$seen._value & _$CollidingIdentifiersModelSchema._$bit$U) !=
              0) {
            throw const CodableException('Duplicate field "u"');
          }
          _$v$U = _$keyed.decodeIntList();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$U;
        case _$CollidingIdentifiersModelSchema._$key$S:
          if ((_$seen._value & _$CollidingIdentifiersModelSchema._$bit$S) !=
              0) {
            throw const CodableException('Duplicate field "s"');
          }
          _$v$S = _$keyed.decodeStringList().toSet();
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$S;
        case _$CollidingIdentifiersModelSchema._$key$EnumIndex:
          if ((_$seen._value &
                  _$CollidingIdentifiersModelSchema._$bit$EnumIndex) !=
              0) {
            throw const CodableException('Duplicate field "enumIndex"');
          }
          final _$enumIndex = _$keyed.selectStringIndex(
            _$CollidingIdentifiersModelSchema._$enum$UserRole,
          );
          if (_$enumIndex >= 0 && _$enumIndex < UserRole.values.length) {
            _$v$EnumIndex = UserRole.values[_$enumIndex];
          } else {
            throw const CodableException('Unknown UserRole value');
          }
          _$seen |= _$CollidingIdentifiersModelSchema._$flag$EnumIndex;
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
    _$seen._$validate();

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
    var _$count = 17;
    final _$v$Count = _$instance.count;
    if (_$v$Count != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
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
    if (_$v$Count != null) {
      _$keyed.encodeInt(
        _$CollidingIdentifiersModelSchema._$name$Count,
        _$v$Count,
      );
    }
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$DualEnumCollisionModelSchema._$name$LocalStatus,
    _$DualEnumCollisionModelSchema._$name$AltStatus,
    _$DualEnumCollisionModelSchema._$name$LocalList,
    _$DualEnumCollisionModelSchema._$name$AltList,
    _$DualEnumCollisionModelSchema._$name$AltMap,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$DualEnumCollisionModelSchema _$none =
      _$DualEnumCollisionModelSchema(0);
  static const int _$bit$LocalStatus = 1 << 0;
  static const _$DualEnumCollisionModelSchema _$flag$LocalStatus =
      _$DualEnumCollisionModelSchema(_$bit$LocalStatus);
  static const int _$bit$AltStatus = 1 << 1;
  static const _$DualEnumCollisionModelSchema _$flag$AltStatus =
      _$DualEnumCollisionModelSchema(_$bit$AltStatus);
  static const int _$bit$LocalList = 1 << 2;
  static const _$DualEnumCollisionModelSchema _$flag$LocalList =
      _$DualEnumCollisionModelSchema(_$bit$LocalList);
  static const int _$bit$AltList = 1 << 3;
  static const _$DualEnumCollisionModelSchema _$flag$AltList =
      _$DualEnumCollisionModelSchema(_$bit$AltList);
  static const int _$bit$AltMap = 1 << 4;
  static const _$DualEnumCollisionModelSchema _$flag$AltMap =
      _$DualEnumCollisionModelSchema(_$bit$AltMap);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$DualEnumCollisionModelSchema _$golden =
      _$DualEnumCollisionModelSchema(
        _$bit$LocalStatus |
            _$bit$AltStatus |
            _$bit$LocalList |
            _$bit$AltList |
            _$bit$AltMap,
      );

  @pragma('vm:prefer-inline')
  _$DualEnumCollisionModelSchema operator |(
    _$DualEnumCollisionModelSchema other,
  ) => _$DualEnumCollisionModelSchema(_value | other._value);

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
    if ((_value & _$bit$LocalStatus) == 0) {
      _$missing.add(_$name$LocalStatus);
    }
    if ((_value & _$bit$AltStatus) == 0) {
      _$missing.add(_$name$AltStatus);
    }
    if ((_value & _$bit$LocalList) == 0) {
      _$missing.add(_$name$LocalList);
    }
    if ((_value & _$bit$AltList) == 0) {
      _$missing.add(_$name$AltList);
    }
    if ((_value & _$bit$AltMap) == 0) {
      _$missing.add(_$name$AltMap);
    }
    throw CodableException(
      'Missing required fields for DualEnumCollisionModel: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for Status
  static final KeyOptions _$enum$Status = KeyOptions.of(const [
    'open',
    'closed',
  ]);

  // Enum Options for Status
  static final KeyOptions _$enum$Status$2 = KeyOptions.of(const [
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
    var _$seen = _$DualEnumCollisionModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$DualEnumCollisionModelSchema._$keyOptions,
      )) {
        case _$DualEnumCollisionModelSchema._$key$LocalStatus:
          if ((_$seen._value &
                  _$DualEnumCollisionModelSchema._$bit$LocalStatus) !=
              0) {
            throw const CodableException('Duplicate field "localStatus"');
          }
          final _$enumIndex = _$keyed.selectStringIndex(
            _$DualEnumCollisionModelSchema._$enum$Status,
          );
          if (_$enumIndex >= 0 && _$enumIndex < Status.values.length) {
            _$v$LocalStatus = Status.values[_$enumIndex];
          } else {
            throw const CodableException('Unknown Status value');
          }
          _$seen |= _$DualEnumCollisionModelSchema._$flag$LocalStatus;
        case _$DualEnumCollisionModelSchema._$key$AltStatus:
          if ((_$seen._value &
                  _$DualEnumCollisionModelSchema._$bit$AltStatus) !=
              0) {
            throw const CodableException('Duplicate field "altStatus"');
          }
          final _$enumIndex = _$keyed.selectStringIndex(
            _$DualEnumCollisionModelSchema._$enum$Status$2,
          );
          if (_$enumIndex >= 0 && _$enumIndex < alt.Status.values.length) {
            _$v$AltStatus = alt.Status.values[_$enumIndex];
          } else {
            throw const CodableException('Unknown alt.Status value');
          }
          _$seen |= _$DualEnumCollisionModelSchema._$flag$AltStatus;
        case _$DualEnumCollisionModelSchema._$key$LocalList:
          if ((_$seen._value &
                  _$DualEnumCollisionModelSchema._$bit$LocalList) !=
              0) {
            throw const CodableException('Duplicate field "localList"');
          }
          _$v$LocalList = _$keyed.decodeList(
            Decodable.fromFunction((_$d) {
              final _$raw = _$d.singleValue().readString();
              final _$idx = _$DualEnumCollisionModelSchema._$enum$Status
                  .indexOf(_$raw);
              if (_$idx < 0) {
                throw CodableException(
                  'Unknown Status value: "${_$raw}"',
                  actualValue: _$raw,
                );
              }
              return Status.values[_$idx];
            }),
          );
          _$seen |= _$DualEnumCollisionModelSchema._$flag$LocalList;
        case _$DualEnumCollisionModelSchema._$key$AltList:
          if ((_$seen._value & _$DualEnumCollisionModelSchema._$bit$AltList) !=
              0) {
            throw const CodableException('Duplicate field "altList"');
          }
          _$v$AltList = _$keyed.decodeList(
            Decodable.fromFunction((_$d) {
              final _$raw = _$d.singleValue().readString();
              final _$idx = _$DualEnumCollisionModelSchema._$enum$Status$2
                  .indexOf(_$raw);
              if (_$idx < 0) {
                throw CodableException(
                  'Unknown alt.Status value: "${_$raw}"',
                  actualValue: _$raw,
                );
              }
              return alt.Status.values[_$idx];
            }),
          );
          _$seen |= _$DualEnumCollisionModelSchema._$flag$AltList;
        case _$DualEnumCollisionModelSchema._$key$AltMap:
          if ((_$seen._value & _$DualEnumCollisionModelSchema._$bit$AltMap) !=
              0) {
            throw const CodableException('Duplicate field "altMap"');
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
                  actualValue: _$rawEnum1,
                );
              }
              _$m[_$key] = alt.Status.values[_$enumIdx1];
            }
            _$v$AltMap = _$m;
          }
          _$seen |= _$DualEnumCollisionModelSchema._$flag$AltMap;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$GenericShadowingBoxSchema._$name$ByName,
    _$GenericShadowingBoxSchema._$name$ByKey,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$GenericShadowingBoxSchema _$none = _$GenericShadowingBoxSchema(
    0,
  );
  static const int _$bit$ByName = 1 << 0;
  static const _$GenericShadowingBoxSchema _$flag$ByName =
      _$GenericShadowingBoxSchema(_$bit$ByName);
  static const int _$bit$ByKey = 1 << 1;
  static const _$GenericShadowingBoxSchema _$flag$ByKey =
      _$GenericShadowingBoxSchema(_$bit$ByKey);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$GenericShadowingBoxSchema _$golden =
      _$GenericShadowingBoxSchema(_$bit$ByName | _$bit$ByKey);

  @pragma('vm:prefer-inline')
  _$GenericShadowingBoxSchema operator |(_$GenericShadowingBoxSchema other) =>
      _$GenericShadowingBoxSchema(_value | other._value);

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
    if ((_value & _$bit$ByName) == 0) {
      _$missing.add(_$name$ByName);
    }
    if ((_value & _$bit$ByKey) == 0) {
      _$missing.add(_$name$ByKey);
    }
    throw CodableException(
      'Missing required fields for GenericShadowingBox: ${_$missing.join(", ")}',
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
    var _$seen = _$GenericShadowingBoxSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$GenericShadowingBoxSchema._$keyOptions,
      )) {
        case _$GenericShadowingBoxSchema._$key$ByName:
          if ((_$seen._value & _$GenericShadowingBoxSchema._$bit$ByName) != 0) {
            throw const CodableException('Duplicate field "byName"');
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
          _$seen |= _$GenericShadowingBoxSchema._$flag$ByName;
        case _$GenericShadowingBoxSchema._$key$ByKey:
          if ((_$seen._value & _$GenericShadowingBoxSchema._$bit$ByKey) != 0) {
            throw const CodableException('Duplicate field "byKey"');
          }
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <K, V>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = this._$k.decode(_$mDecoder.keyDecoder());
              final _$dec1Val = _$mDecoder.valueDecoder();
              if (null is V) {
                final _$sv1Val = _$dec1Val.singleValue();
                if (_$sv1Val.isNull()) {
                  _$sv1Val.readNull();
                  _$m[_$key] = null as V;
                } else {
                  _$m[_$key] = this._$v.decode(_$dec1Val);
                }
              } else {
                _$m[_$key] = this._$v.decode(_$dec1Val);
              }
            }
            _$v$ByKey = _$m;
          }
          _$seen |= _$GenericShadowingBoxSchema._$flag$ByKey;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NamedCtorModelSchema._$name$Id,
    _$NamedCtorModelSchema._$name$Label,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$NamedCtorModelSchema _$none = _$NamedCtorModelSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$NamedCtorModelSchema _$flag$Id = _$NamedCtorModelSchema(
    _$bit$Id,
  );
  static const int _$bit$Label = 1 << 1;
  static const _$NamedCtorModelSchema _$flag$Label = _$NamedCtorModelSchema(
    _$bit$Label,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$NamedCtorModelSchema _$golden = _$NamedCtorModelSchema(
    _$bit$Id | _$bit$Label,
  );

  @pragma('vm:prefer-inline')
  _$NamedCtorModelSchema operator |(_$NamedCtorModelSchema other) =>
      _$NamedCtorModelSchema(_value | other._value);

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
    if ((_value & _$bit$Label) == 0) {
      _$missing.add(_$name$Label);
    }
    throw CodableException(
      'Missing required fields for NamedCtorModel: ${_$missing.join(", ")}',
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
    var _$seen = _$NamedCtorModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NamedCtorModelSchema._$keyOptions)) {
        case _$NamedCtorModelSchema._$key$Id:
          if ((_$seen._value & _$NamedCtorModelSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen |= _$NamedCtorModelSchema._$flag$Id;
        case _$NamedCtorModelSchema._$key$Label:
          if ((_$seen._value & _$NamedCtorModelSchema._$bit$Label) != 0) {
            throw const CodableException('Duplicate field "label"');
          }
          _$v$Label = _$keyed.readString();
          _$seen |= _$NamedCtorModelSchema._$flag$Label;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NamedCtorPointSchema._$name$X,
    _$NamedCtorPointSchema._$name$Y,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$NamedCtorPointSchema _$none = _$NamedCtorPointSchema(0);
  static const int _$bit$X = 1 << 0;
  static const _$NamedCtorPointSchema _$flag$X = _$NamedCtorPointSchema(
    _$bit$X,
  );
  static const int _$bit$Y = 1 << 1;
  static const _$NamedCtorPointSchema _$flag$Y = _$NamedCtorPointSchema(
    _$bit$Y,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$NamedCtorPointSchema _$golden = _$NamedCtorPointSchema(
    _$bit$X | _$bit$Y,
  );

  @pragma('vm:prefer-inline')
  _$NamedCtorPointSchema operator |(_$NamedCtorPointSchema other) =>
      _$NamedCtorPointSchema(_value | other._value);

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
      'Missing required fields for NamedCtorPoint: ${_$missing.join(", ")}',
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
    var _$seen = _$NamedCtorPointSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NamedCtorPointSchema._$keyOptions)) {
        case _$NamedCtorPointSchema._$key$X:
          if ((_$seen._value & _$NamedCtorPointSchema._$bit$X) != 0) {
            throw const CodableException('Duplicate field "x"');
          }
          _$v$X = _$keyed.readDouble();
          _$seen |= _$NamedCtorPointSchema._$flag$X;
        case _$NamedCtorPointSchema._$key$Y:
          if ((_$seen._value & _$NamedCtorPointSchema._$bit$Y) != 0) {
            throw const CodableException('Duplicate field "y"');
          }
          _$v$Y = _$keyed.readDouble();
          _$seen |= _$NamedCtorPointSchema._$flag$Y;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return NamedCtorPoint.xy(_$v$X!, _$v$Y!);
  }

  List<NamedCtorPoint> decodeList(Decoder _$decoder) {
    final _$flatDoubles = _$decoder.decodeUniformDoubleList(const [
      ['x'],
      ['y'],
    ]);
    if (_$flatDoubles != null) {
      final _$count = _$flatDoubles.length ~/ 2;
      return List<NamedCtorPoint>.generate(
        _$count,
        (_$i) => NamedCtorPoint.xy(
          _$flatDoubles[_$i * 2 + 0],
          _$flatDoubles[_$i * 2 + 1],
        ),
        growable: true,
      );
    }

    final _$unkeyed = _$decoder.unkeyed();
    final _$list = <NamedCtorPoint>[];
    while (_$unkeyed.moveNext()) {
      _$list.add(decode(_$unkeyed.nestedDecoder()));
    }
    return _$list;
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$NamedCtorGenericSchema._$name$Value,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$NamedCtorGenericSchema _$none = _$NamedCtorGenericSchema(0);
  static const int _$bit$Value = 1 << 0;
  static const _$NamedCtorGenericSchema _$flag$Value = _$NamedCtorGenericSchema(
    _$bit$Value,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$NamedCtorGenericSchema _$golden = _$NamedCtorGenericSchema(
    _$bit$Value,
  );

  @pragma('vm:prefer-inline')
  _$NamedCtorGenericSchema operator |(_$NamedCtorGenericSchema other) =>
      _$NamedCtorGenericSchema(_value | other._value);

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
    if ((_value & _$bit$Value) == 0) {
      _$missing.add(_$name$Value);
    }
    throw CodableException(
      'Missing required fields for NamedCtorGeneric: ${_$missing.join(", ")}',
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
    var _$seen = _$NamedCtorGenericSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$NamedCtorGenericSchema._$keyOptions)) {
        case _$NamedCtorGenericSchema._$key$Value:
          if ((_$seen._value & _$NamedCtorGenericSchema._$bit$Value) != 0) {
            throw const CodableException('Duplicate field "value"');
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Value = null as T;
          } else {
            _$v$Value = _$keyed.decodeValue(this._$t);
          }
          _$seen |= _$NamedCtorGenericSchema._$flag$Value;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen |= _$NamedCtorGenericSchema._$flag$Value;
    }
    // Inlined fast-path check
    _$seen._$validate();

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
    var _$count = 0;
    final _$v$Value = _$instance.value;
    if (_$v$Value != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Value != null) {
      _$keyed.encodeValue(
        _$NamedCtorGenericSchema._$name$Value,
        _$v$Value,
        this._$t,
      );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for EmptyWithComputedGetter
// =============================================================================
extension type const _$EmptyWithComputedGetterSchema(int _value) {
  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const []);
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const []);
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$DecodeOnlyComputedModelSchema._$name$RawValue,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$DecodeOnlyComputedModelSchema _$none =
      _$DecodeOnlyComputedModelSchema(0);
  static const int _$bit$RawValue = 1 << 0;
  static const _$DecodeOnlyComputedModelSchema _$flag$RawValue =
      _$DecodeOnlyComputedModelSchema(_$bit$RawValue);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$DecodeOnlyComputedModelSchema _$golden =
      _$DecodeOnlyComputedModelSchema(_$bit$RawValue);

  @pragma('vm:prefer-inline')
  _$DecodeOnlyComputedModelSchema operator |(
    _$DecodeOnlyComputedModelSchema other,
  ) => _$DecodeOnlyComputedModelSchema(_value | other._value);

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
    if ((_value & _$bit$RawValue) == 0) {
      _$missing.add(_$name$RawValue);
    }
    throw CodableException(
      'Missing required fields for DecodeOnlyComputedModel: ${_$missing.join(", ")}',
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
    var _$seen = _$DecodeOnlyComputedModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$DecodeOnlyComputedModelSchema._$keyOptions,
      )) {
        case _$DecodeOnlyComputedModelSchema._$key$RawValue:
          if ((_$seen._value &
                  _$DecodeOnlyComputedModelSchema._$bit$RawValue) !=
              0) {
            throw const CodableException('Duplicate field "rawValue"');
          }
          _$v$RawValue = _$keyed.readInt();
          _$seen |= _$DecodeOnlyComputedModelSchema._$flag$RawValue;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CustomDecodedEnumEnvelopeModelSchema._$name$Wrapped,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CustomDecodedEnumEnvelopeModelSchema _$none =
      _$CustomDecodedEnumEnvelopeModelSchema(0);
  static const int _$bit$Wrapped = 1 << 0;
  static const _$CustomDecodedEnumEnvelopeModelSchema _$flag$Wrapped =
      _$CustomDecodedEnumEnvelopeModelSchema(_$bit$Wrapped);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CustomDecodedEnumEnvelopeModelSchema _$golden =
      _$CustomDecodedEnumEnvelopeModelSchema(_$bit$Wrapped);

  @pragma('vm:prefer-inline')
  _$CustomDecodedEnumEnvelopeModelSchema operator |(
    _$CustomDecodedEnumEnvelopeModelSchema other,
  ) => _$CustomDecodedEnumEnvelopeModelSchema(_value | other._value);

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
    if ((_value & _$bit$Wrapped) == 0) {
      _$missing.add(_$name$Wrapped);
    }
    throw CodableException(
      'Missing required fields for CustomDecodedEnumEnvelopeModel: ${_$missing.join(", ")}',
    );
  }

  // Enum Options for UserRole
  static final KeyOptions _$enum$UserRole = KeyOptions.of(const [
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
    var _$seen = _$CustomDecodedEnumEnvelopeModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$CustomDecodedEnumEnvelopeModelSchema._$keyOptions,
      )) {
        case _$CustomDecodedEnumEnvelopeModelSchema._$key$Wrapped:
          if ((_$seen._value &
                  _$CustomDecodedEnumEnvelopeModelSchema._$bit$Wrapped) !=
              0) {
            throw const CodableException('Duplicate field "wrapped"');
          }
          _$v$Wrapped = _$keyed.decodeValue(const EnvelopeRoleDecoder());
          _$seen |= _$CustomDecodedEnumEnvelopeModelSchema._$flag$Wrapped;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$SelfPolySubSchema._$name$Name,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$SelfPolySubSchema _$none = _$SelfPolySubSchema(0);
  static const int _$bit$Name = 1 << 0;
  static const _$SelfPolySubSchema _$flag$Name = _$SelfPolySubSchema(
    _$bit$Name,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$SelfPolySubSchema _$golden = _$SelfPolySubSchema(_$bit$Name);

  @pragma('vm:prefer-inline')
  _$SelfPolySubSchema operator |(_$SelfPolySubSchema other) =>
      _$SelfPolySubSchema(_value | other._value);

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
    if ((_value & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    throw CodableException(
      'Missing required fields for SelfPolySub: ${_$missing.join(", ")}',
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
    var _$seen = _$SelfPolySubSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$SelfPolySubSchema._$keyOptions)) {
        case _$SelfPolySubSchema._$key$Name:
          if ((_$seen._value & _$SelfPolySubSchema._$bit$Name) != 0) {
            throw const CodableException('Duplicate field "name"');
          }
          _$v$Name = _$keyed.readString();
          _$seen |= _$SelfPolySubSchema._$flag$Name;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ShadowedCollectionNamesModelSchema._$name$CustomMap,
    _$ShadowedCollectionNamesModelSchema._$name$CustomSet,
    _$ShadowedCollectionNamesModelSchema._$name$CustomList,
    _$ShadowedCollectionNamesModelSchema._$name$CustomMapList,
    _$ShadowedCollectionNamesModelSchema._$name$MapOfCustomSet,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ShadowedCollectionNamesModelSchema _$none =
      _$ShadowedCollectionNamesModelSchema(0);
  static const int _$bit$CustomMap = 1 << 0;
  static const _$ShadowedCollectionNamesModelSchema _$flag$CustomMap =
      _$ShadowedCollectionNamesModelSchema(_$bit$CustomMap);
  static const int _$bit$CustomSet = 1 << 1;
  static const _$ShadowedCollectionNamesModelSchema _$flag$CustomSet =
      _$ShadowedCollectionNamesModelSchema(_$bit$CustomSet);
  static const int _$bit$CustomList = 1 << 2;
  static const _$ShadowedCollectionNamesModelSchema _$flag$CustomList =
      _$ShadowedCollectionNamesModelSchema(_$bit$CustomList);
  static const int _$bit$CustomMapList = 1 << 3;
  static const _$ShadowedCollectionNamesModelSchema _$flag$CustomMapList =
      _$ShadowedCollectionNamesModelSchema(_$bit$CustomMapList);
  static const int _$bit$MapOfCustomSet = 1 << 4;
  static const _$ShadowedCollectionNamesModelSchema _$flag$MapOfCustomSet =
      _$ShadowedCollectionNamesModelSchema(_$bit$MapOfCustomSet);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ShadowedCollectionNamesModelSchema _$golden =
      _$ShadowedCollectionNamesModelSchema(
        _$bit$CustomMap |
            _$bit$CustomSet |
            _$bit$CustomList |
            _$bit$CustomMapList |
            _$bit$MapOfCustomSet,
      );

  @pragma('vm:prefer-inline')
  _$ShadowedCollectionNamesModelSchema operator |(
    _$ShadowedCollectionNamesModelSchema other,
  ) => _$ShadowedCollectionNamesModelSchema(_value | other._value);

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
    if ((_value & _$bit$CustomMap) == 0) {
      _$missing.add(_$name$CustomMap);
    }
    if ((_value & _$bit$CustomSet) == 0) {
      _$missing.add(_$name$CustomSet);
    }
    if ((_value & _$bit$CustomList) == 0) {
      _$missing.add(_$name$CustomList);
    }
    if ((_value & _$bit$CustomMapList) == 0) {
      _$missing.add(_$name$CustomMapList);
    }
    if ((_value & _$bit$MapOfCustomSet) == 0) {
      _$missing.add(_$name$MapOfCustomSet);
    }
    throw CodableException(
      'Missing required fields for ShadowedCollectionNamesModel: ${_$missing.join(", ")}',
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
    var _$seen = _$ShadowedCollectionNamesModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$ShadowedCollectionNamesModelSchema._$keyOptions,
      )) {
        case _$ShadowedCollectionNamesModelSchema._$key$CustomMap:
          if ((_$seen._value &
                  _$ShadowedCollectionNamesModelSchema._$bit$CustomMap) !=
              0) {
            throw const CodableException('Duplicate field "customMap"');
          }
          _$v$CustomMap = const alt.MapCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$ShadowedCollectionNamesModelSchema._$flag$CustomMap;
        case _$ShadowedCollectionNamesModelSchema._$key$CustomSet:
          if ((_$seen._value &
                  _$ShadowedCollectionNamesModelSchema._$bit$CustomSet) !=
              0) {
            throw const CodableException('Duplicate field "customSet"');
          }
          _$v$CustomSet = const alt.SetCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$ShadowedCollectionNamesModelSchema._$flag$CustomSet;
        case _$ShadowedCollectionNamesModelSchema._$key$CustomList:
          if ((_$seen._value &
                  _$ShadowedCollectionNamesModelSchema._$bit$CustomList) !=
              0) {
            throw const CodableException('Duplicate field "customList"');
          }
          _$v$CustomList = const alt.ListCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$ShadowedCollectionNamesModelSchema._$flag$CustomList;
        case _$ShadowedCollectionNamesModelSchema._$key$CustomMapList:
          if ((_$seen._value &
                  _$ShadowedCollectionNamesModelSchema._$bit$CustomMapList) !=
              0) {
            throw const CodableException('Duplicate field "customMapList"');
          }
          _$v$CustomMapList = const alt.MapCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$ShadowedCollectionNamesModelSchema._$flag$CustomMapList;
        case _$ShadowedCollectionNamesModelSchema._$key$MapOfCustomSet:
          if ((_$seen._value &
                  _$ShadowedCollectionNamesModelSchema._$bit$MapOfCustomSet) !=
              0) {
            throw const CodableException('Duplicate field "mapOfCustomSet"');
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
          _$seen |= _$ShadowedCollectionNamesModelSchema._$flag$MapOfCustomSet;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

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
// 1. Unified Schema Descriptor for DoubleWithDefaultModel
// =============================================================================
extension type const _$DoubleWithDefaultModelSchema(int _value) {
  // String Name Constants
  static const String _$name$X = 'x';
  static const String _$name$Y = 'y';
  static const String _$name$Z = 'z';

  // Key Indices for selectKeyIndex()
  static const int _$key$X = 0;
  static const int _$key$Y = 1;
  static const int _$key$Z = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$DoubleWithDefaultModelSchema._$name$X,
    _$DoubleWithDefaultModelSchema._$name$Y,
    _$DoubleWithDefaultModelSchema._$name$Z,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$DoubleWithDefaultModelSchema _$none =
      _$DoubleWithDefaultModelSchema(0);
  static const int _$bit$X = 1 << 0;
  static const _$DoubleWithDefaultModelSchema _$flag$X =
      _$DoubleWithDefaultModelSchema(_$bit$X);
  static const int _$bit$Y = 1 << 1;
  static const _$DoubleWithDefaultModelSchema _$flag$Y =
      _$DoubleWithDefaultModelSchema(_$bit$Y);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$DoubleWithDefaultModelSchema _$golden =
      _$DoubleWithDefaultModelSchema(_$bit$X | _$bit$Y);

  @pragma('vm:prefer-inline')
  _$DoubleWithDefaultModelSchema operator |(
    _$DoubleWithDefaultModelSchema other,
  ) => _$DoubleWithDefaultModelSchema(_value | other._value);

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
      'Missing required fields for DoubleWithDefaultModel: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for DoubleWithDefaultModel
// =============================================================================
final class DoubleWithDefaultModelCodable
    implements KeyedCodable<DoubleWithDefaultModel> {
  const DoubleWithDefaultModelCodable();

  @override
  DoubleWithDefaultModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$DoubleWithDefaultModelSchema._$keyOptions,
    );

    double? _$v$X;
    double? _$v$Y;
    double _$v$Z = 0.0;
    var _$seen = _$DoubleWithDefaultModelSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$DoubleWithDefaultModelSchema._$keyOptions,
      )) {
        case _$DoubleWithDefaultModelSchema._$key$X:
          if ((_$seen._value & _$DoubleWithDefaultModelSchema._$bit$X) != 0) {
            throw const CodableException('Duplicate field "x"');
          }
          _$v$X = _$keyed.readDouble();
          _$seen |= _$DoubleWithDefaultModelSchema._$flag$X;
        case _$DoubleWithDefaultModelSchema._$key$Y:
          if ((_$seen._value & _$DoubleWithDefaultModelSchema._$bit$Y) != 0) {
            throw const CodableException('Duplicate field "y"');
          }
          _$v$Y = _$keyed.readDouble();
          _$seen |= _$DoubleWithDefaultModelSchema._$flag$Y;
        case _$DoubleWithDefaultModelSchema._$key$Z:
          _$v$Z = _$keyed.readDouble();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return DoubleWithDefaultModel(x: _$v$X!, y: _$v$Y!, z: _$v$Z);
  }

  @override
  int encodedFieldCount(DoubleWithDefaultModel _$instance) => 3;

  @override
  void encodeFields(DoubleWithDefaultModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeDouble(_$DoubleWithDefaultModelSchema._$name$X, _$instance.x);
    _$keyed.encodeDouble(_$DoubleWithDefaultModelSchema._$name$Y, _$instance.y);
    _$keyed.encodeDouble(_$DoubleWithDefaultModelSchema._$name$Z, _$instance.z);
  }

  @override
  void encode(DoubleWithDefaultModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for DoubleWithIgnoredRequiredNamed
// =============================================================================
extension type const _$DoubleWithIgnoredRequiredNamedSchema(int _value) {
  // String Name Constants
  static const String _$name$X = 'x';
  static const String _$name$Y = 'y';

  // Key Indices for selectKeyIndex()
  static const int _$key$X = 0;
  static const int _$key$Y = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$DoubleWithIgnoredRequiredNamedSchema._$name$X,
    _$DoubleWithIgnoredRequiredNamedSchema._$name$Y,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$DoubleWithIgnoredRequiredNamedSchema _$none =
      _$DoubleWithIgnoredRequiredNamedSchema(0);
  static const int _$bit$X = 1 << 0;
  static const _$DoubleWithIgnoredRequiredNamedSchema _$flag$X =
      _$DoubleWithIgnoredRequiredNamedSchema(_$bit$X);
  static const int _$bit$Y = 1 << 1;
  static const _$DoubleWithIgnoredRequiredNamedSchema _$flag$Y =
      _$DoubleWithIgnoredRequiredNamedSchema(_$bit$Y);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$DoubleWithIgnoredRequiredNamedSchema _$golden =
      _$DoubleWithIgnoredRequiredNamedSchema(_$bit$X | _$bit$Y);

  @pragma('vm:prefer-inline')
  _$DoubleWithIgnoredRequiredNamedSchema operator |(
    _$DoubleWithIgnoredRequiredNamedSchema other,
  ) => _$DoubleWithIgnoredRequiredNamedSchema(_value | other._value);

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
      'Missing required fields for DoubleWithIgnoredRequiredNamed: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for DoubleWithIgnoredRequiredNamed
// =============================================================================
final class DoubleWithIgnoredRequiredNamedCodable
    implements KeyedCodable<DoubleWithIgnoredRequiredNamed> {
  const DoubleWithIgnoredRequiredNamedCodable();

  @override
  DoubleWithIgnoredRequiredNamed decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$DoubleWithIgnoredRequiredNamedSchema._$keyOptions,
    );

    double? _$v$X;
    double? _$v$Y;
    int _$v$Hidden = 7;
    var _$seen = _$DoubleWithIgnoredRequiredNamedSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$DoubleWithIgnoredRequiredNamedSchema._$keyOptions,
      )) {
        case _$DoubleWithIgnoredRequiredNamedSchema._$key$X:
          if ((_$seen._value &
                  _$DoubleWithIgnoredRequiredNamedSchema._$bit$X) !=
              0) {
            throw const CodableException('Duplicate field "x"');
          }
          _$v$X = _$keyed.readDouble();
          _$seen |= _$DoubleWithIgnoredRequiredNamedSchema._$flag$X;
        case _$DoubleWithIgnoredRequiredNamedSchema._$key$Y:
          if ((_$seen._value &
                  _$DoubleWithIgnoredRequiredNamedSchema._$bit$Y) !=
              0) {
            throw const CodableException('Duplicate field "y"');
          }
          _$v$Y = _$keyed.readDouble();
          _$seen |= _$DoubleWithIgnoredRequiredNamedSchema._$flag$Y;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return DoubleWithIgnoredRequiredNamed(
      x: _$v$X!,
      y: _$v$Y!,
      hidden: _$v$Hidden,
    );
  }

  @override
  int encodedFieldCount(DoubleWithIgnoredRequiredNamed _$instance) => 2;

  @override
  void encodeFields(
    DoubleWithIgnoredRequiredNamed _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeDouble(
      _$DoubleWithIgnoredRequiredNamedSchema._$name$X,
      _$instance.x,
    );
    _$keyed.encodeDouble(
      _$DoubleWithIgnoredRequiredNamedSchema._$name$Y,
      _$instance.y,
    );
  }

  @override
  void encode(DoubleWithIgnoredRequiredNamed _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for DoubleWithIgnoredPositional
// =============================================================================
extension type const _$DoubleWithIgnoredPositionalSchema(int _value) {
  // String Name Constants
  static const String _$name$X = 'x';
  static const String _$name$Y = 'y';

  // Key Indices for selectKeyIndex()
  static const int _$key$X = 0;
  static const int _$key$Y = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$DoubleWithIgnoredPositionalSchema._$name$X,
    _$DoubleWithIgnoredPositionalSchema._$name$Y,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$DoubleWithIgnoredPositionalSchema _$none =
      _$DoubleWithIgnoredPositionalSchema(0);
  static const int _$bit$X = 1 << 0;
  static const _$DoubleWithIgnoredPositionalSchema _$flag$X =
      _$DoubleWithIgnoredPositionalSchema(_$bit$X);
  static const int _$bit$Y = 1 << 1;
  static const _$DoubleWithIgnoredPositionalSchema _$flag$Y =
      _$DoubleWithIgnoredPositionalSchema(_$bit$Y);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$DoubleWithIgnoredPositionalSchema _$golden =
      _$DoubleWithIgnoredPositionalSchema(_$bit$X | _$bit$Y);

  @pragma('vm:prefer-inline')
  _$DoubleWithIgnoredPositionalSchema operator |(
    _$DoubleWithIgnoredPositionalSchema other,
  ) => _$DoubleWithIgnoredPositionalSchema(_value | other._value);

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
      'Missing required fields for DoubleWithIgnoredPositional: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for DoubleWithIgnoredPositional
// =============================================================================
final class DoubleWithIgnoredPositionalCodable
    implements KeyedCodable<DoubleWithIgnoredPositional> {
  const DoubleWithIgnoredPositionalCodable();

  @override
  DoubleWithIgnoredPositional decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$DoubleWithIgnoredPositionalSchema._$keyOptions,
    );

    double? _$v$X;
    double? _$v$Y;
    int _$v$Tag = 9;
    var _$seen = _$DoubleWithIgnoredPositionalSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$DoubleWithIgnoredPositionalSchema._$keyOptions,
      )) {
        case _$DoubleWithIgnoredPositionalSchema._$key$X:
          if ((_$seen._value & _$DoubleWithIgnoredPositionalSchema._$bit$X) !=
              0) {
            throw const CodableException('Duplicate field "x"');
          }
          _$v$X = _$keyed.readDouble();
          _$seen |= _$DoubleWithIgnoredPositionalSchema._$flag$X;
        case _$DoubleWithIgnoredPositionalSchema._$key$Y:
          if ((_$seen._value & _$DoubleWithIgnoredPositionalSchema._$bit$Y) !=
              0) {
            throw const CodableException('Duplicate field "y"');
          }
          _$v$Y = _$keyed.readDouble();
          _$seen |= _$DoubleWithIgnoredPositionalSchema._$flag$Y;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return DoubleWithIgnoredPositional(_$v$X!, _$v$Y!, _$v$Tag);
  }

  @override
  int encodedFieldCount(DoubleWithIgnoredPositional _$instance) => 2;

  @override
  void encodeFields(
    DoubleWithIgnoredPositional _$instance,
    KeyedEncoder _$keyed,
  ) {
    _$keyed.encodeDouble(
      _$DoubleWithIgnoredPositionalSchema._$name$X,
      _$instance.x,
    );
    _$keyed.encodeDouble(
      _$DoubleWithIgnoredPositionalSchema._$name$Y,
      _$instance.y,
    );
  }

  @override
  void encode(DoubleWithIgnoredPositional _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}
