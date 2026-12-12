// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'basic_example.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for Person
// =============================================================================
extension type const _$PersonSchema(int _value) {
  // String Name Constants
  static const String _$name$FirstName = 'firstName';
  static const String _$name$LastName = 'lastName';
  static const String _$name$DateOfBirth = 'date-of-birth';
  static const String _$alias$DateOfBirthDob = 'dob';
  static const String _$name$MiddleName = 'middleName';
  static const String _$name$LastOrder = 'last-order';
  static const String _$name$Orders = 'orders';

  // Key Indices for selectKeyIndex()
  static const int _$key$FirstName = 0;
  static const int _$key$LastName = 1;
  static const int _$key$DateOfBirth = 2;
  static const int _$aliasKey$DateOfBirthDob = 3;
  static const int _$key$MiddleName = 4;
  static const int _$key$LastOrder = 5;
  static const int _$key$Orders = 6;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$PersonSchema._$name$FirstName,
    _$PersonSchema._$name$LastName,
    _$PersonSchema._$name$DateOfBirth,
    _$PersonSchema._$alias$DateOfBirthDob,
    _$PersonSchema._$name$MiddleName,
    _$PersonSchema._$name$LastOrder,
    _$PersonSchema._$name$Orders,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$PersonSchema _$none = _$PersonSchema(0);
  static const int _$bit$FirstName = 1 << 0;
  static const _$PersonSchema _$flag$FirstName = _$PersonSchema(
    _$bit$FirstName,
  );
  static const int _$bit$LastName = 1 << 1;
  static const _$PersonSchema _$flag$LastName = _$PersonSchema(_$bit$LastName);
  static const int _$bit$DateOfBirth = 1 << 2;
  static const _$PersonSchema _$flag$DateOfBirth = _$PersonSchema(
    _$bit$DateOfBirth,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$PersonSchema _$golden = _$PersonSchema(
    _$bit$FirstName | _$bit$LastName | _$bit$DateOfBirth,
  );

  @pragma('vm:prefer-inline')
  _$PersonSchema operator |(_$PersonSchema other) =>
      _$PersonSchema(_value | other._value);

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
    if ((_value & _$bit$FirstName) == 0) {
      _$missing.add(_$name$FirstName);
    }
    if ((_value & _$bit$LastName) == 0) {
      _$missing.add(_$name$LastName);
    }
    if ((_value & _$bit$DateOfBirth) == 0) {
      _$missing.add(_$name$DateOfBirth);
    }
    throw CodableException(
      'Missing required fields for Person: ${_$missing.join(", ")}',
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
    String? _$v$MiddleName;
    DateTime? _$v$LastOrder;
    List<Order> _$v$Orders = const [];
    var _$seen = _$PersonSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PersonSchema._$keyOptions)) {
        case _$PersonSchema._$key$FirstName:
          if ((_$seen._value & _$PersonSchema._$bit$FirstName) != 0) {
            throw const CodableException('Duplicate field "firstName"');
          }
          _$v$FirstName = _$keyed.readString();
          _$seen |= _$PersonSchema._$flag$FirstName;
        case _$PersonSchema._$key$LastName:
          if ((_$seen._value & _$PersonSchema._$bit$LastName) != 0) {
            throw const CodableException('Duplicate field "lastName"');
          }
          _$v$LastName = _$keyed.readString();
          _$seen |= _$PersonSchema._$flag$LastName;
        case _$PersonSchema._$key$DateOfBirth:
        case _$PersonSchema._$aliasKey$DateOfBirthDob:
          if ((_$seen._value & _$PersonSchema._$bit$DateOfBirth) != 0) {
            throw const CodableException('Duplicate field "date-of-birth"');
          }
          _$v$DateOfBirth = _$keyed.decodeValue(const DateTimeIsoDecoder());
          _$seen |= _$PersonSchema._$flag$DateOfBirth;
        case _$PersonSchema._$key$MiddleName:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$MiddleName = null;
          } else {
            _$v$MiddleName = _$keyed.readString();
          }
        case _$PersonSchema._$key$LastOrder:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$LastOrder = null;
          } else {
            _$v$LastOrder = _$keyed.decodeValue(const DateTimeIsoDecoder());
          }
        case _$PersonSchema._$key$Orders:
          _$v$Orders = const OrderCodable().decodeList(_$keyed.nestedDecoder());
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return Person(
      firstName: _$v$FirstName!,
      lastName: _$v$LastName!,
      dateOfBirth: _$v$DateOfBirth!,
      middleName: _$v$MiddleName,
      lastOrder: _$v$LastOrder,
      orders: _$v$Orders,
    );
  }

  @override
  int encodedFieldCount(Person _$instance) {
    var _$count = 4;
    if (_$instance.middleName != null) _$count++;
    if (_$instance.lastOrder != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(Person _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$PersonSchema._$name$FirstName, _$instance.firstName);
    _$keyed.encodeString(_$PersonSchema._$name$LastName, _$instance.lastName);
    _$keyed.encodeValue(
      _$PersonSchema._$name$DateOfBirth,
      _$instance.dateOfBirth,
      const DateTimeIsoDecoder(),
    );
    final _$v$MiddleName = _$instance.middleName;
    if (_$v$MiddleName != null) {
      _$keyed.encodeString(_$PersonSchema._$name$MiddleName, _$v$MiddleName);
    }
    final _$v$LastOrder = _$instance.lastOrder;
    if (_$v$LastOrder != null) {
      _$keyed.encodeValue(
        _$PersonSchema._$name$LastOrder,
        _$v$LastOrder,
        const DateTimeIsoDecoder(),
      );
    }
    _$keyed.encodeList(
      _$PersonSchema._$name$Orders,
      _$instance.orders,
      const OrderCodable(),
    );
  }

  @override
  void encode(Person _$instance, Encoder _$encoder) {
    var _$count = 4;
    final _$v$MiddleName = _$instance.middleName;
    if (_$v$MiddleName != null) _$count++;
    final _$v$LastOrder = _$instance.lastOrder;
    if (_$v$LastOrder != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(_$PersonSchema._$name$FirstName, _$instance.firstName);
    _$keyed.encodeString(_$PersonSchema._$name$LastName, _$instance.lastName);
    _$keyed.encodeValue(
      _$PersonSchema._$name$DateOfBirth,
      _$instance.dateOfBirth,
      const DateTimeIsoDecoder(),
    );
    if (_$v$MiddleName != null) {
      _$keyed.encodeString(_$PersonSchema._$name$MiddleName, _$v$MiddleName);
    }
    if (_$v$LastOrder != null) {
      _$keyed.encodeValue(
        _$PersonSchema._$name$LastOrder,
        _$v$LastOrder,
        const DateTimeIsoDecoder(),
      );
    }
    _$keyed.encodeList(
      _$PersonSchema._$name$Orders,
      _$instance.orders,
      const OrderCodable(),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Order
// =============================================================================
extension type const _$OrderSchema(int _value) {
  // String Name Constants
  static const String _$name$DateUs = 'dateUs';
  static const String _$name$Count = 'count';
  static const String _$name$ItemNumber = 'itemNumber';
  static const String _$name$IsRushed = 'isRushed';
  static const String _$name$Item = 'item';
  static const String _$name$PrepTimeMs = 'prepTimeMs';

  // Key Indices for selectKeyIndex()
  static const int _$key$DateUs = 0;
  static const int _$key$Count = 1;
  static const int _$key$ItemNumber = 2;
  static const int _$key$IsRushed = 3;
  static const int _$key$Item = 4;
  static const int _$key$PrepTimeMs = 5;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$OrderSchema._$name$DateUs,
    _$OrderSchema._$name$Count,
    _$OrderSchema._$name$ItemNumber,
    _$OrderSchema._$name$IsRushed,
    _$OrderSchema._$name$Item,
    _$OrderSchema._$name$PrepTimeMs,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$OrderSchema _$none = _$OrderSchema(0);
  static const int _$bit$DateUs = 1 << 0;
  static const _$OrderSchema _$flag$DateUs = _$OrderSchema(_$bit$DateUs);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$OrderSchema _$golden = _$OrderSchema(_$bit$DateUs);

  @pragma('vm:prefer-inline')
  _$OrderSchema operator |(_$OrderSchema other) =>
      _$OrderSchema(_value | other._value);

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
    if ((_value & _$bit$DateUs) == 0) {
      _$missing.add(_$name$DateUs);
    }
    throw CodableException(
      'Missing required fields for Order: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for Order
// =============================================================================
final class OrderCodable implements KeyedCodable<Order> {
  const OrderCodable();

  @override
  Order decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$OrderSchema._$keyOptions);

    int? _$v$DateUs;
    int? _$v$Count;
    int? _$v$ItemNumber;
    bool? _$v$IsRushed;
    Item? _$v$Item;
    int? _$v$PrepTimeMs;
    var _$seen = _$OrderSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$OrderSchema._$keyOptions)) {
        case _$OrderSchema._$key$DateUs:
          if ((_$seen._value & _$OrderSchema._$bit$DateUs) != 0) {
            throw const CodableException('Duplicate field "dateUs"');
          }
          _$v$DateUs = _$keyed.readInt();
          _$seen |= _$OrderSchema._$flag$DateUs;
        case _$OrderSchema._$key$Count:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Count = null;
          } else {
            _$v$Count = _$keyed.readInt();
          }
        case _$OrderSchema._$key$ItemNumber:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$ItemNumber = null;
          } else {
            _$v$ItemNumber = _$keyed.readInt();
          }
        case _$OrderSchema._$key$IsRushed:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$IsRushed = null;
          } else {
            _$v$IsRushed = _$keyed.readBool();
          }
        case _$OrderSchema._$key$Item:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Item = null;
          } else {
            _$v$Item = const ItemCodable().decode(_$keyed.nestedDecoder());
          }
        case _$OrderSchema._$key$PrepTimeMs:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$PrepTimeMs = null;
          } else {
            _$v$PrepTimeMs = _$keyed.readInt();
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return Order(
      dateUs: _$v$DateUs!,
      count: _$v$Count,
      itemNumber: _$v$ItemNumber,
      isRushed: _$v$IsRushed,
      item: _$v$Item,
      prepTimeMs: _$v$PrepTimeMs,
    );
  }

  @override
  int encodedFieldCount(Order _$instance) {
    var _$count = 1;
    if (_$instance.count != null) _$count++;
    if (_$instance.itemNumber != null) _$count++;
    if (_$instance.isRushed != null) _$count++;
    if (_$instance.item != null) _$count++;
    if (_$instance.prepTimeMs != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(Order _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$OrderSchema._$name$DateUs, _$instance.dateUs);
    final _$v$Count = _$instance.count;
    if (_$v$Count != null) {
      _$keyed.encodeInt(_$OrderSchema._$name$Count, _$v$Count);
    }
    final _$v$ItemNumber = _$instance.itemNumber;
    if (_$v$ItemNumber != null) {
      _$keyed.encodeInt(_$OrderSchema._$name$ItemNumber, _$v$ItemNumber);
    }
    final _$v$IsRushed = _$instance.isRushed;
    if (_$v$IsRushed != null) {
      _$keyed.encodeBool(_$OrderSchema._$name$IsRushed, _$v$IsRushed);
    }
    final _$v$Item = _$instance.item;
    if (_$v$Item != null) {
      _$keyed.encodeValue(
        _$OrderSchema._$name$Item,
        _$v$Item,
        const ItemCodable(),
      );
    }
    final _$v$PrepTimeMs = _$instance.prepTimeMs;
    if (_$v$PrepTimeMs != null) {
      _$keyed.encodeInt(_$OrderSchema._$name$PrepTimeMs, _$v$PrepTimeMs);
    }
  }

  @override
  void encode(Order _$instance, Encoder _$encoder) {
    var _$count = 1;
    final _$v$Count = _$instance.count;
    if (_$v$Count != null) _$count++;
    final _$v$ItemNumber = _$instance.itemNumber;
    if (_$v$ItemNumber != null) _$count++;
    final _$v$IsRushed = _$instance.isRushed;
    if (_$v$IsRushed != null) _$count++;
    final _$v$Item = _$instance.item;
    if (_$v$Item != null) _$count++;
    final _$v$PrepTimeMs = _$instance.prepTimeMs;
    if (_$v$PrepTimeMs != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(_$OrderSchema._$name$DateUs, _$instance.dateUs);
    if (_$v$Count != null) {
      _$keyed.encodeInt(_$OrderSchema._$name$Count, _$v$Count);
    }
    if (_$v$ItemNumber != null) {
      _$keyed.encodeInt(_$OrderSchema._$name$ItemNumber, _$v$ItemNumber);
    }
    if (_$v$IsRushed != null) {
      _$keyed.encodeBool(_$OrderSchema._$name$IsRushed, _$v$IsRushed);
    }
    if (_$v$Item != null) {
      _$keyed.encodeValue(
        _$OrderSchema._$name$Item,
        _$v$Item,
        const ItemCodable(),
      );
    }
    if (_$v$PrepTimeMs != null) {
      _$keyed.encodeInt(_$OrderSchema._$name$PrepTimeMs, _$v$PrepTimeMs);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Item
// =============================================================================
extension type const _$ItemSchema(int _value) {
  // String Name Constants
  static const String _$name$Count = 'count';
  static const String _$name$ItemNumber = 'itemNumber';
  static const String _$name$IsRushed = 'isRushed';

  // Key Indices for selectKeyIndex()
  static const int _$key$Count = 0;
  static const int _$key$ItemNumber = 1;
  static const int _$key$IsRushed = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ItemSchema._$name$Count,
    _$ItemSchema._$name$ItemNumber,
    _$ItemSchema._$name$IsRushed,
  ]);
}

// =============================================================================
// 2. Companion Codable for Item
// =============================================================================
final class ItemCodable implements KeyedCodable<Item> {
  const ItemCodable();

  @override
  Item decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$ItemSchema._$keyOptions);

    int? _$v$Count;
    int? _$v$ItemNumber;
    bool? _$v$IsRushed;
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ItemSchema._$keyOptions)) {
        case _$ItemSchema._$key$Count:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Count = null;
          } else {
            _$v$Count = _$keyed.readInt();
          }
        case _$ItemSchema._$key$ItemNumber:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$ItemNumber = null;
          } else {
            _$v$ItemNumber = _$keyed.readInt();
          }
        case _$ItemSchema._$key$IsRushed:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$IsRushed = null;
          } else {
            _$v$IsRushed = _$keyed.readBool();
          }
        default:
          _$keyed.skipValue();
      }
    }

    return Item(
      count: _$v$Count,
      itemNumber: _$v$ItemNumber,
      isRushed: _$v$IsRushed,
    );
  }

  @override
  int encodedFieldCount(Item _$instance) {
    var _$count = 0;
    if (_$instance.count != null) _$count++;
    if (_$instance.itemNumber != null) _$count++;
    if (_$instance.isRushed != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(Item _$instance, KeyedEncoder _$keyed) {
    final _$v$Count = _$instance.count;
    if (_$v$Count != null) {
      _$keyed.encodeInt(_$ItemSchema._$name$Count, _$v$Count);
    }
    final _$v$ItemNumber = _$instance.itemNumber;
    if (_$v$ItemNumber != null) {
      _$keyed.encodeInt(_$ItemSchema._$name$ItemNumber, _$v$ItemNumber);
    }
    final _$v$IsRushed = _$instance.isRushed;
    if (_$v$IsRushed != null) {
      _$keyed.encodeBool(_$ItemSchema._$name$IsRushed, _$v$IsRushed);
    }
  }

  @override
  void encode(Item _$instance, Encoder _$encoder) {
    var _$count = 0;
    final _$v$Count = _$instance.count;
    if (_$v$Count != null) _$count++;
    final _$v$ItemNumber = _$instance.itemNumber;
    if (_$v$ItemNumber != null) _$count++;
    final _$v$IsRushed = _$instance.isRushed;
    if (_$v$IsRushed != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Count != null) {
      _$keyed.encodeInt(_$ItemSchema._$name$Count, _$v$Count);
    }
    if (_$v$ItemNumber != null) {
      _$keyed.encodeInt(_$ItemSchema._$name$ItemNumber, _$v$ItemNumber);
    }
    if (_$v$IsRushed != null) {
      _$keyed.encodeBool(_$ItemSchema._$name$IsRushed, _$v$IsRushed);
    }
  }
}
