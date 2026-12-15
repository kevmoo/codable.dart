// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'cross_format_test.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for OrderItem
// =============================================================================
extension type const _$OrderItemSchema(int _value) {
  // String Name Constants
  static const String _$name$Count = 'count';
  static const String _$name$ItemNumber = 'itemNumber';
  static const String _$name$IsRushed = 'isRushed';

  // Key Indices for selectKeyIndex()
  static const int _$key$Count = 0;
  static const int _$key$ItemNumber = 1;
  static const int _$key$IsRushed = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$OrderItemSchema._$name$Count,
    _$OrderItemSchema._$name$ItemNumber,
    _$OrderItemSchema._$name$IsRushed,
  ]);
}

// =============================================================================
// 2. Companion Codable for OrderItem
// =============================================================================
final class OrderItemCodable implements KeyedCodable<OrderItem> {
  const OrderItemCodable();

  @override
  OrderItem decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$OrderItemSchema._$keyOptions);

    int? _$v$Count;
    int? _$v$ItemNumber;
    bool? _$v$IsRushed;
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$OrderItemSchema._$keyOptions)) {
        case _$OrderItemSchema._$key$Count:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Count = null;
          } else {
            _$v$Count = _$keyed.readInt();
          }
        case _$OrderItemSchema._$key$ItemNumber:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$ItemNumber = null;
          } else {
            _$v$ItemNumber = _$keyed.readInt();
          }
        case _$OrderItemSchema._$key$IsRushed:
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

    return OrderItem(
      count: _$v$Count,
      itemNumber: _$v$ItemNumber,
      isRushed: _$v$IsRushed,
    );
  }

  @override
  int encodedFieldCount(OrderItem _$instance) {
    var _$count = 0;
    if (_$instance.count != null) _$count++;
    if (_$instance.itemNumber != null) _$count++;
    if (_$instance.isRushed != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(OrderItem _$instance, KeyedEncoder _$keyed) {
    final _$v$Count = _$instance.count;
    if (_$v$Count != null) {
      _$keyed.encodeInt(_$OrderItemSchema._$name$Count, _$v$Count);
    }
    final _$v$ItemNumber = _$instance.itemNumber;
    if (_$v$ItemNumber != null) {
      _$keyed.encodeInt(_$OrderItemSchema._$name$ItemNumber, _$v$ItemNumber);
    }
    final _$v$IsRushed = _$instance.isRushed;
    if (_$v$IsRushed != null) {
      _$keyed.encodeBool(_$OrderItemSchema._$name$IsRushed, _$v$IsRushed);
    }
  }

  @override
  void encode(OrderItem _$instance, Encoder _$encoder) {
    var _$count = 0;
    final _$v$Count = _$instance.count;
    if (_$v$Count != null) _$count++;
    final _$v$ItemNumber = _$instance.itemNumber;
    if (_$v$ItemNumber != null) _$count++;
    final _$v$IsRushed = _$instance.isRushed;
    if (_$v$IsRushed != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Count != null) {
      _$keyed.encodeInt(_$OrderItemSchema._$name$Count, _$v$Count);
    }
    if (_$v$ItemNumber != null) {
      _$keyed.encodeInt(_$OrderItemSchema._$name$ItemNumber, _$v$ItemNumber);
    }
    if (_$v$IsRushed != null) {
      _$keyed.encodeBool(_$OrderItemSchema._$name$IsRushed, _$v$IsRushed);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Order
// =============================================================================
extension type const _$OrderSchema(int _value) {
  // String Name Constants
  static const String _$name$DateUs = 'dateUs';
  static const String _$name$Count = 'count';
  static const String _$name$Item = 'item';

  // Key Indices for selectKeyIndex()
  static const int _$key$DateUs = 0;
  static const int _$key$Count = 1;
  static const int _$key$Item = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$OrderSchema._$name$DateUs,
    _$OrderSchema._$name$Count,
    _$OrderSchema._$name$Item,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$DateUs = 1 << 0;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$DateUs;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$DateUs) == 0) {
      _$missing.add(_$name$DateUs);
    }
    throw CodableException(
      'Missing required fields for Order: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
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
    OrderItem? _$v$Item;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$OrderSchema._$keyOptions)) {
        case _$OrderSchema._$key$DateUs:
          if ((_$seen0 & _$OrderSchema._$bit$DateUs) != 0) {
            throw const CodableException(
              'Duplicate field "dateUs"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$DateUs = _$keyed.readInt();
          _$seen0 |= _$OrderSchema._$bit$DateUs;
        case _$OrderSchema._$key$Count:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Count = null;
          } else {
            _$v$Count = _$keyed.readInt();
          }
        case _$OrderSchema._$key$Item:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Item = null;
          } else {
            _$v$Item = const OrderItemCodable().decode(_$keyed.nestedDecoder());
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$OrderSchema._$validate(_$seen0);

    return Order(dateUs: _$v$DateUs!, count: _$v$Count, item: _$v$Item);
  }

  @override
  int encodedFieldCount(Order _$instance) {
    var _$count = 1;
    if (_$instance.count != null) _$count++;
    if (_$instance.item != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(Order _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$OrderSchema._$name$DateUs, _$instance.dateUs);
    final _$v$Count = _$instance.count;
    if (_$v$Count != null) {
      _$keyed.encodeInt(_$OrderSchema._$name$Count, _$v$Count);
    }
    final _$v$Item = _$instance.item;
    if (_$v$Item != null) {
      _$keyed.encodeValue(
        _$OrderSchema._$name$Item,
        _$v$Item,
        const OrderItemCodable(),
      );
    }
  }

  @override
  void encode(Order _$instance, Encoder _$encoder) {
    var _$count = 1;
    final _$v$Count = _$instance.count;
    if (_$v$Count != null) _$count++;
    final _$v$Item = _$instance.item;
    if (_$v$Item != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(_$OrderSchema._$name$DateUs, _$instance.dateUs);
    if (_$v$Count != null) {
      _$keyed.encodeInt(_$OrderSchema._$name$Count, _$v$Count);
    }
    if (_$v$Item != null) {
      _$keyed.encodeValue(
        _$OrderSchema._$name$Item,
        _$v$Item,
        const OrderItemCodable(),
      );
    }
  }
}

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
  static const String _$name$Orders = 'orders';

  // Key Indices for selectKeyIndex()
  static const int _$key$FirstName = 0;
  static const int _$key$LastName = 1;
  static const int _$key$DateOfBirth = 2;
  static const int _$aliasKey$DateOfBirthDob = 3;
  static const int _$key$MiddleName = 4;
  static const int _$key$Orders = 5;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$PersonSchema._$name$FirstName,
    _$PersonSchema._$name$LastName,
    _$PersonSchema._$name$DateOfBirth,
    _$PersonSchema._$alias$DateOfBirthDob,
    _$PersonSchema._$name$MiddleName,
    _$PersonSchema._$name$Orders,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$FirstName = 1 << 0;
  static const int _$bit$LastName = 1 << 1;
  static const int _$bit$DateOfBirth = 1 << 2;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$FirstName | _$bit$LastName | _$bit$DateOfBirth;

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
    if ((_$seen0 & _$bit$DateOfBirth) == 0) {
      _$missing.add(_$name$DateOfBirth);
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
    String? _$v$MiddleName;
    List<Order> _$v$Orders = const [];
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PersonSchema._$keyOptions)) {
        case _$PersonSchema._$key$FirstName:
          if ((_$seen0 & _$PersonSchema._$bit$FirstName) != 0) {
            throw const CodableException(
              'Duplicate field "firstName"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$FirstName = _$keyed.readString();
          _$seen0 |= _$PersonSchema._$bit$FirstName;
        case _$PersonSchema._$key$LastName:
          if ((_$seen0 & _$PersonSchema._$bit$LastName) != 0) {
            throw const CodableException(
              'Duplicate field "lastName"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$LastName = _$keyed.readString();
          _$seen0 |= _$PersonSchema._$bit$LastName;
        case _$PersonSchema._$key$DateOfBirth:
        case _$PersonSchema._$aliasKey$DateOfBirthDob:
          if ((_$seen0 & _$PersonSchema._$bit$DateOfBirth) != 0) {
            throw const CodableException(
              'Duplicate field "date-of-birth"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$DateOfBirth = _$keyed.decodeValue(const DateTimeIsoCodec());
          _$seen0 |= _$PersonSchema._$bit$DateOfBirth;
        case _$PersonSchema._$key$MiddleName:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$MiddleName = null;
          } else {
            _$v$MiddleName = _$keyed.readString();
          }
        case _$PersonSchema._$key$Orders:
          _$v$Orders = const OrderCodable().decodeList(_$keyed.nestedDecoder());
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$PersonSchema._$validate(_$seen0);

    return Person(
      firstName: _$v$FirstName!,
      lastName: _$v$LastName!,
      dateOfBirth: _$v$DateOfBirth!,
      middleName: _$v$MiddleName,
      orders: _$v$Orders,
    );
  }

  @override
  int encodedFieldCount(Person _$instance) {
    var _$count = 4;
    if (_$instance.middleName != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(Person _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$PersonSchema._$name$FirstName, _$instance.firstName);
    _$keyed.encodeString(_$PersonSchema._$name$LastName, _$instance.lastName);
    _$keyed.encodeValue(
      _$PersonSchema._$name$DateOfBirth,
      _$instance.dateOfBirth,
      const DateTimeIsoCodec(),
    );
    final _$v$MiddleName = _$instance.middleName;
    if (_$v$MiddleName != null) {
      _$keyed.encodeString(_$PersonSchema._$name$MiddleName, _$v$MiddleName);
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
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(_$PersonSchema._$name$FirstName, _$instance.firstName);
    _$keyed.encodeString(_$PersonSchema._$name$LastName, _$instance.lastName);
    _$keyed.encodeValue(
      _$PersonSchema._$name$DateOfBirth,
      _$instance.dateOfBirth,
      const DateTimeIsoCodec(),
    );
    if (_$v$MiddleName != null) {
      _$keyed.encodeString(_$PersonSchema._$name$MiddleName, _$v$MiddleName);
    }
    _$keyed.encodeList(
      _$PersonSchema._$name$Orders,
      _$instance.orders,
      const OrderCodable(),
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for PointKey
// =============================================================================
extension type const _$PointKeySchema(int _value) {
  // String Name Constants
  static const String _$name$X = 'x';
  static const String _$name$Y = 'y';

  // Key Indices for selectKeyIndex()
  static const int _$key$X = 0;
  static const int _$key$Y = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$PointKeySchema._$name$X,
    _$PointKeySchema._$name$Y,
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
      'Missing required fields for PointKey: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for PointKey
// =============================================================================
final class PointKeyCodable implements KeyedCodable<PointKey> {
  const PointKeyCodable();

  @override
  PointKey decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$PointKeySchema._$keyOptions);

    int? _$v$X;
    int? _$v$Y;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$PointKeySchema._$keyOptions)) {
        case _$PointKeySchema._$key$X:
          if ((_$seen0 & _$PointKeySchema._$bit$X) != 0) {
            throw const CodableException(
              'Duplicate field "x"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$X = _$keyed.readInt();
          _$seen0 |= _$PointKeySchema._$bit$X;
        case _$PointKeySchema._$key$Y:
          if ((_$seen0 & _$PointKeySchema._$bit$Y) != 0) {
            throw const CodableException(
              'Duplicate field "y"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Y = _$keyed.readInt();
          _$seen0 |= _$PointKeySchema._$bit$Y;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$PointKeySchema._$validate(_$seen0);

    return PointKey(_$v$X!, _$v$Y!);
  }

  @override
  int encodedFieldCount(PointKey _$instance) => 2;

  @override
  void encodeFields(PointKey _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$PointKeySchema._$name$X, _$instance.x);
    _$keyed.encodeInt(_$PointKeySchema._$name$Y, _$instance.y);
  }

  @override
  void encode(PointKey _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for OpenApiSpecModel
// =============================================================================
extension type const _$OpenApiSpecModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Path = 'path';
  static const String _$name$Method = 'method';
  static const String _$name$SchemaHash = 'schemaHash';
  static const String _$name$Signature = 'signature';
  static const String _$name$Responses = 'responses';
  static const String _$name$RateLimits = 'rateLimits';
  static const String _$name$LatencyBuckets = 'latencyBuckets';

  // Key Indices for selectKeyIndex()
  static const int _$key$Path = 0;
  static const int _$key$Method = 1;
  static const int _$key$SchemaHash = 2;
  static const int _$key$Signature = 3;
  static const int _$key$Responses = 4;
  static const int _$key$RateLimits = 5;
  static const int _$key$LatencyBuckets = 6;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$OpenApiSpecModelSchema._$name$Path,
    _$OpenApiSpecModelSchema._$name$Method,
    _$OpenApiSpecModelSchema._$name$SchemaHash,
    _$OpenApiSpecModelSchema._$name$Signature,
    _$OpenApiSpecModelSchema._$name$Responses,
    _$OpenApiSpecModelSchema._$name$RateLimits,
    _$OpenApiSpecModelSchema._$name$LatencyBuckets,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Path = 1 << 0;
  static const int _$bit$Method = 1 << 1;
  static const int _$bit$SchemaHash = 1 << 2;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Path | _$bit$Method | _$bit$SchemaHash;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$Path) == 0) {
      _$missing.add(_$name$Path);
    }
    if ((_$seen0 & _$bit$Method) == 0) {
      _$missing.add(_$name$Method);
    }
    if ((_$seen0 & _$bit$SchemaHash) == 0) {
      _$missing.add(_$name$SchemaHash);
    }
    throw CodableException(
      'Missing required fields for OpenApiSpecModel: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }

  // Enum Options for HttpVerb
  static final KeyOptions _$enum$HttpVerb = KeyOptions(const [
    'get',
    'post',
    'delete',
  ]);
}

// =============================================================================
// 2. Companion Codable for OpenApiSpecModel
// =============================================================================
final class OpenApiSpecModelCodable implements KeyedCodable<OpenApiSpecModel> {
  const OpenApiSpecModelCodable();

  @override
  OpenApiSpecModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$OpenApiSpecModelSchema._$keyOptions,
    );

    String? _$v$Path;
    HttpVerb? _$v$Method;
    Uint8List? _$v$SchemaHash;
    Uint8List? _$v$Signature;
    Map<int, String> _$v$Responses = const {};
    Map<HttpVerb, int> _$v$RateLimits = const {};
    Map<String, List<int>> _$v$LatencyBuckets = const {};
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$OpenApiSpecModelSchema._$keyOptions)) {
        case _$OpenApiSpecModelSchema._$key$Path:
          if ((_$seen0 & _$OpenApiSpecModelSchema._$bit$Path) != 0) {
            throw const CodableException(
              'Duplicate field "path"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Path = _$keyed.readString();
          _$seen0 |= _$OpenApiSpecModelSchema._$bit$Path;
        case _$OpenApiSpecModelSchema._$key$Method:
          if ((_$seen0 & _$OpenApiSpecModelSchema._$bit$Method) != 0) {
            throw const CodableException(
              'Duplicate field "method"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          final _$enumIndex = _$keyed.selectStringIndex(
            _$OpenApiSpecModelSchema._$enum$HttpVerb,
          );
          if (_$enumIndex >= 0 && _$enumIndex < HttpVerb.values.length) {
            _$v$Method = HttpVerb.values[_$enumIndex];
          } else {
            throw const CodableException(
              'Unknown HttpVerb value',
              kind: CodableErrorKind.invalidValue,
            );
          }
          _$seen0 |= _$OpenApiSpecModelSchema._$bit$Method;
        case _$OpenApiSpecModelSchema._$key$SchemaHash:
          if ((_$seen0 & _$OpenApiSpecModelSchema._$bit$SchemaHash) != 0) {
            throw const CodableException(
              'Duplicate field "schemaHash"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$SchemaHash = _$keyed.readBytes();
          _$seen0 |= _$OpenApiSpecModelSchema._$bit$SchemaHash;
        case _$OpenApiSpecModelSchema._$key$Signature:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Signature = null;
          } else {
            _$v$Signature = _$keyed.readBytes();
          }
        case _$OpenApiSpecModelSchema._$key$Responses:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <int, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = _$mDecoder.keyDecoder().singleValue().readInt();
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$Responses = _$m;
          }
        case _$OpenApiSpecModelSchema._$key$RateLimits:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <HttpVerb, int>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$rawEnum1Key = _$mDecoder
                  .keyDecoder()
                  .singleValue()
                  .readString();
              final _$enumIdx1Key = _$OpenApiSpecModelSchema._$enum$HttpVerb
                  .indexOf(_$rawEnum1Key);
              if (_$enumIdx1Key < 0) {
                throw CodableException(
                  'Unknown HttpVerb value: "${_$rawEnum1Key}"',
                  kind: CodableErrorKind.invalidValue,
                  actualValue: _$rawEnum1Key,
                );
              }
              final _$key = HttpVerb.values[_$enumIdx1Key];
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readInt();
            }
            _$v$RateLimits = _$m;
          }
        case _$OpenApiSpecModelSchema._$key$LatencyBuckets:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, List<int>>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.decodeIntList();
            }
            _$v$LatencyBuckets = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$OpenApiSpecModelSchema._$validate(_$seen0);

    return OpenApiSpecModel(
      path: _$v$Path!,
      method: _$v$Method!,
      schemaHash: _$v$SchemaHash!,
      signature: _$v$Signature,
      responses: _$v$Responses,
      rateLimits: _$v$RateLimits,
      latencyBuckets: _$v$LatencyBuckets,
    );
  }

  @override
  int encodedFieldCount(OpenApiSpecModel _$instance) {
    var _$count = 6;
    if (_$instance.signature != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(OpenApiSpecModel _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$OpenApiSpecModelSchema._$name$Path, _$instance.path);
    _$keyed.encodeString(
      _$OpenApiSpecModelSchema._$name$Method,
      _$instance.method.name,
    );
    _$keyed.encodeBytes(
      _$OpenApiSpecModelSchema._$name$SchemaHash,
      _$instance.schemaHash,
    );
    final _$v$Signature = _$instance.signature;
    if (_$v$Signature != null) {
      _$keyed.encodeBytes(
        _$OpenApiSpecModelSchema._$name$Signature,
        _$v$Signature,
      );
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$OpenApiSpecModelSchema._$name$Responses)
          .map(length: _$instance.responses.length);
      for (final _$entry in _$instance.responses.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$OpenApiSpecModelSchema._$name$RateLimits)
          .map(length: _$instance.rateLimits.length);
      for (final _$entry in _$instance.rateLimits.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeInt(_$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$OpenApiSpecModelSchema._$name$LatencyBuckets)
          .keyed(length: _$instance.latencyBuckets.length);
      for (final _$entry in _$instance.latencyBuckets.entries) {
        _$k.encodeIntList(_$entry.key, _$entry.value);
      }
    }
  }

  @override
  void encode(OpenApiSpecModel _$instance, Encoder _$encoder) {
    var _$count = 6;
    final _$v$Signature = _$instance.signature;
    if (_$v$Signature != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeString(_$OpenApiSpecModelSchema._$name$Path, _$instance.path);
    _$keyed.encodeString(
      _$OpenApiSpecModelSchema._$name$Method,
      _$instance.method.name,
    );
    _$keyed.encodeBytes(
      _$OpenApiSpecModelSchema._$name$SchemaHash,
      _$instance.schemaHash,
    );
    if (_$v$Signature != null) {
      _$keyed.encodeBytes(
        _$OpenApiSpecModelSchema._$name$Signature,
        _$v$Signature,
      );
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$OpenApiSpecModelSchema._$name$Responses)
          .map(length: _$instance.responses.length);
      for (final _$entry in _$instance.responses.entries) {
        _$m.keyEncoder().singleValue().encodeInt(_$entry.key);
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
    {
      final _$m = _$keyed
          .nestedEncoder(_$OpenApiSpecModelSchema._$name$RateLimits)
          .map(length: _$instance.rateLimits.length);
      for (final _$entry in _$instance.rateLimits.entries) {
        _$m.keyEncoder().singleValue().encodeString(_$entry.key.name);
        _$m.valueEncoder().singleValue().encodeInt(_$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$OpenApiSpecModelSchema._$name$LatencyBuckets)
          .keyed(length: _$instance.latencyBuckets.length);
      for (final _$entry in _$instance.latencyBuckets.entries) {
        _$k.encodeIntList(_$entry.key, _$entry.value);
      }
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for GridOverlayModel
// =============================================================================
extension type const _$GridOverlayModelSchema(int _value) {
  // String Name Constants
  static const String _$name$Cells = 'cells';

  // Key Indices for selectKeyIndex()
  static const int _$key$Cells = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$GridOverlayModelSchema._$name$Cells,
  ]);
}

// =============================================================================
// 2. Companion Codable for GridOverlayModel
// =============================================================================
final class GridOverlayModelCodable implements KeyedCodable<GridOverlayModel> {
  const GridOverlayModelCodable();

  @override
  GridOverlayModel decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$GridOverlayModelSchema._$keyOptions,
    );

    Map<PointKey, String> _$v$Cells = const {};
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$GridOverlayModelSchema._$keyOptions)) {
        case _$GridOverlayModelSchema._$key$Cells:
          {
            final _$mDecoder = _$keyed.nestedDecoder().map();
            final _$m = <PointKey, String>{};
            while (_$mDecoder.moveNextEntry()) {
              final _$key = const PointKeyCodable().decode(
                _$mDecoder.keyDecoder(),
              );
              _$m[_$key] = _$mDecoder.valueDecoder().singleValue().readString();
            }
            _$v$Cells = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return GridOverlayModel(cells: _$v$Cells);
  }

  @override
  int encodedFieldCount(GridOverlayModel _$instance) => 1;

  @override
  void encodeFields(GridOverlayModel _$instance, KeyedEncoder _$keyed) {
    {
      final _$m = _$keyed
          .nestedEncoder(_$GridOverlayModelSchema._$name$Cells)
          .map(length: _$instance.cells.length);
      for (final _$entry in _$instance.cells.entries) {
        const PointKeyCodable().encode(_$entry.key, _$m.keyEncoder());
        _$m.valueEncoder().singleValue().encodeString(_$entry.value);
      }
    }
  }

  @override
  void encode(GridOverlayModel _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for StringMapBundle
// =============================================================================
extension type const _$StringMapBundleSchema(int _value) {
  // String Name Constants
  static const String _$name$EmptyLabels = 'emptyLabels';
  static const String _$name$BulkAttributes = 'bulkAttributes';
  static const String _$name$NullableScores = 'nullableScores';
  static const String _$name$SeriesByTag = 'seriesByTag';

  // Key Indices for selectKeyIndex()
  static const int _$key$EmptyLabels = 0;
  static const int _$key$BulkAttributes = 1;
  static const int _$key$NullableScores = 2;
  static const int _$key$SeriesByTag = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$StringMapBundleSchema._$name$EmptyLabels,
    _$StringMapBundleSchema._$name$BulkAttributes,
    _$StringMapBundleSchema._$name$NullableScores,
    _$StringMapBundleSchema._$name$SeriesByTag,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$EmptyLabels = 1 << 0;
  static const int _$bit$BulkAttributes = 1 << 1;
  static const int _$bit$NullableScores = 1 << 2;
  static const int _$bit$SeriesByTag = 1 << 3;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 =
      _$bit$EmptyLabels |
      _$bit$BulkAttributes |
      _$bit$NullableScores |
      _$bit$SeriesByTag;

  @pragma('vm:prefer-inline')
  static void _$validate(int _$seen0) {
    if ((_$seen0 & _$golden0) != _$golden0) {
      _$throwMissingFields(_$seen0);
    }
  }

  /// Out-of-line cold diagnostic reporting
  static Never _$throwMissingFields(int _$seen0) {
    final _$missing = <String>[];
    if ((_$seen0 & _$bit$EmptyLabels) == 0) {
      _$missing.add(_$name$EmptyLabels);
    }
    if ((_$seen0 & _$bit$BulkAttributes) == 0) {
      _$missing.add(_$name$BulkAttributes);
    }
    if ((_$seen0 & _$bit$NullableScores) == 0) {
      _$missing.add(_$name$NullableScores);
    }
    if ((_$seen0 & _$bit$SeriesByTag) == 0) {
      _$missing.add(_$name$SeriesByTag);
    }
    throw CodableException(
      'Missing required fields for StringMapBundle: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for StringMapBundle
// =============================================================================
final class StringMapBundleCodable implements KeyedCodable<StringMapBundle> {
  const StringMapBundleCodable();

  @override
  StringMapBundle decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$StringMapBundleSchema._$keyOptions,
    );

    Map<String, String>? _$v$EmptyLabels;
    Map<String, String>? _$v$BulkAttributes;
    Map<String, int?>? _$v$NullableScores;
    Map<String, List<int>>? _$v$SeriesByTag;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$StringMapBundleSchema._$keyOptions)) {
        case _$StringMapBundleSchema._$key$EmptyLabels:
          if ((_$seen0 & _$StringMapBundleSchema._$bit$EmptyLabels) != 0) {
            throw const CodableException(
              'Duplicate field "emptyLabels"',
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
            _$v$EmptyLabels = _$m;
          }
          _$seen0 |= _$StringMapBundleSchema._$bit$EmptyLabels;
        case _$StringMapBundleSchema._$key$BulkAttributes:
          if ((_$seen0 & _$StringMapBundleSchema._$bit$BulkAttributes) != 0) {
            throw const CodableException(
              'Duplicate field "bulkAttributes"',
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
            _$v$BulkAttributes = _$m;
          }
          _$seen0 |= _$StringMapBundleSchema._$bit$BulkAttributes;
        case _$StringMapBundleSchema._$key$NullableScores:
          if ((_$seen0 & _$StringMapBundleSchema._$bit$NullableScores) != 0) {
            throw const CodableException(
              'Duplicate field "nullableScores"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, int?>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readNullableInt();
            }
            _$v$NullableScores = _$m;
          }
          _$seen0 |= _$StringMapBundleSchema._$bit$NullableScores;
        case _$StringMapBundleSchema._$key$SeriesByTag:
          if ((_$seen0 & _$StringMapBundleSchema._$bit$SeriesByTag) != 0) {
            throw const CodableException(
              'Duplicate field "seriesByTag"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, List<int>>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.decodeIntList();
            }
            _$v$SeriesByTag = _$m;
          }
          _$seen0 |= _$StringMapBundleSchema._$bit$SeriesByTag;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$StringMapBundleSchema._$validate(_$seen0);

    return StringMapBundle(
      emptyLabels: _$v$EmptyLabels!,
      bulkAttributes: _$v$BulkAttributes!,
      nullableScores: _$v$NullableScores!,
      seriesByTag: _$v$SeriesByTag!,
    );
  }

  @override
  int encodedFieldCount(StringMapBundle _$instance) => 4;

  @override
  void encodeFields(StringMapBundle _$instance, KeyedEncoder _$keyed) {
    {
      final _$k = _$keyed
          .nestedEncoder(_$StringMapBundleSchema._$name$EmptyLabels)
          .keyed(length: _$instance.emptyLabels.length);
      for (final _$entry in _$instance.emptyLabels.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$StringMapBundleSchema._$name$BulkAttributes)
          .keyed(length: _$instance.bulkAttributes.length);
      for (final _$entry in _$instance.bulkAttributes.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$StringMapBundleSchema._$name$NullableScores)
          .keyed(length: _$instance.nullableScores.length);
      for (final _$entry in _$instance.nullableScores.entries) {
        if (_$entry.value case final _$val1?) {
          _$k.encodeInt(_$entry.key, _$val1);
        } else {
          _$k.encodeNull(_$entry.key);
        }
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$StringMapBundleSchema._$name$SeriesByTag)
          .keyed(length: _$instance.seriesByTag.length);
      for (final _$entry in _$instance.seriesByTag.entries) {
        _$k.encodeIntList(_$entry.key, _$entry.value);
      }
    }
  }

  @override
  void encode(StringMapBundle _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 4));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CircleShape
// =============================================================================
extension type const _$CircleShapeSchema(int _value) {
  // String Name Constants
  static const String _$name$Radius = 'radius';
  static const String _$name$Kind = 'kind';

  // Key Indices for selectKeyIndex()
  static const int _$key$Radius = 0;
  static const int _$key$Kind = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$CircleShapeSchema._$name$Radius,
    _$CircleShapeSchema._$name$Kind,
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
      'Missing required fields for CircleShape: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for CircleShape
// =============================================================================
final class CircleShapeCodable implements KeyedCodable<CircleShape> {
  const CircleShapeCodable();

  @override
  CircleShape decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CircleShapeSchema._$keyOptions);

    double? _$v$Radius;
    String _$v$Kind = 'circle';
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CircleShapeSchema._$keyOptions)) {
        case _$CircleShapeSchema._$key$Radius:
          if ((_$seen0 & _$CircleShapeSchema._$bit$Radius) != 0) {
            throw const CodableException(
              'Duplicate field "radius"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Radius = _$keyed.readDouble();
          _$seen0 |= _$CircleShapeSchema._$bit$Radius;
        case _$CircleShapeSchema._$key$Kind:
          _$v$Kind = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$CircleShapeSchema._$validate(_$seen0);

    return CircleShape(_$v$Radius!, kind: _$v$Kind);
  }

  @override
  int encodedFieldCount(CircleShape _$instance) => 2;

  @override
  void encodeFields(CircleShape _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeDouble(_$CircleShapeSchema._$name$Radius, _$instance.radius);
    _$keyed.encodeString(_$CircleShapeSchema._$name$Kind, _$instance.kind);
  }

  @override
  void encode(CircleShape _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for RectShape
// =============================================================================
extension type const _$RectShapeSchema(int _value) {
  // String Name Constants
  static const String _$name$Width = 'width';
  static const String _$name$Height = 'height';
  static const String _$name$Kind = 'kind';

  // Key Indices for selectKeyIndex()
  static const int _$key$Width = 0;
  static const int _$key$Height = 1;
  static const int _$key$Kind = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$RectShapeSchema._$name$Width,
    _$RectShapeSchema._$name$Height,
    _$RectShapeSchema._$name$Kind,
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
      'Missing required fields for RectShape: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for RectShape
// =============================================================================
final class RectShapeCodable implements KeyedCodable<RectShape> {
  const RectShapeCodable();

  @override
  RectShape decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$RectShapeSchema._$keyOptions);

    int? _$v$Width;
    int? _$v$Height;
    String _$v$Kind = 'rect';
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$RectShapeSchema._$keyOptions)) {
        case _$RectShapeSchema._$key$Width:
          if ((_$seen0 & _$RectShapeSchema._$bit$Width) != 0) {
            throw const CodableException(
              'Duplicate field "width"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Width = _$keyed.readInt();
          _$seen0 |= _$RectShapeSchema._$bit$Width;
        case _$RectShapeSchema._$key$Height:
          if ((_$seen0 & _$RectShapeSchema._$bit$Height) != 0) {
            throw const CodableException(
              'Duplicate field "height"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Height = _$keyed.readInt();
          _$seen0 |= _$RectShapeSchema._$bit$Height;
        case _$RectShapeSchema._$key$Kind:
          _$v$Kind = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$RectShapeSchema._$validate(_$seen0);

    return RectShape(_$v$Width!, _$v$Height!, kind: _$v$Kind);
  }

  @override
  int encodedFieldCount(RectShape _$instance) => 3;

  @override
  void encodeFields(RectShape _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$RectShapeSchema._$name$Width, _$instance.width);
    _$keyed.encodeInt(_$RectShapeSchema._$name$Height, _$instance.height);
    _$keyed.encodeString(_$RectShapeSchema._$name$Kind, _$instance.kind);
  }

  @override
  void encode(RectShape _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for AuditEvent
// =============================================================================
extension type const _$AuditEventSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Timestamp = 'timestamp';
  static const String _$name$Action = 'action';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Timestamp = 1;
  static const int _$key$Action = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions(const [
    _$AuditEventSchema._$name$Id,
    _$AuditEventSchema._$name$Timestamp,
    _$AuditEventSchema._$name$Action,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const int _$bit$Id = 1 << 0;
  static const int _$bit$Timestamp = 1 << 1;
  static const int _$bit$Action = 1 << 2;

  // 30-bit Smi-safe Golden Bitmasks (VM, Wasm, and JS safe)
  static const int _$golden0 = _$bit$Id | _$bit$Timestamp | _$bit$Action;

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
    if ((_$seen0 & _$bit$Timestamp) == 0) {
      _$missing.add(_$name$Timestamp);
    }
    if ((_$seen0 & _$bit$Action) == 0) {
      _$missing.add(_$name$Action);
    }
    throw CodableException(
      'Missing required fields for AuditEvent: ${_$missing.join(", ")}',
      kind: CodableErrorKind.missingKey,
    );
  }
}

// =============================================================================
// 2. Companion Codable for AuditEvent
// =============================================================================
final class AuditEventCodable implements KeyedCodable<AuditEvent> {
  const AuditEventCodable();

  @override
  AuditEvent decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$AuditEventSchema._$keyOptions);

    UuidValue? _$v$Id;
    DateTime? _$v$Timestamp;
    String? _$v$Action;
    var _$seen0 = 0;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$AuditEventSchema._$keyOptions)) {
        case _$AuditEventSchema._$key$Id:
          if ((_$seen0 & _$AuditEventSchema._$bit$Id) != 0) {
            throw const CodableException(
              'Duplicate field "id"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Id = _$keyed.decodeValue(const AdaptiveUuidCodable());
          _$seen0 |= _$AuditEventSchema._$bit$Id;
        case _$AuditEventSchema._$key$Timestamp:
          if ((_$seen0 & _$AuditEventSchema._$bit$Timestamp) != 0) {
            throw const CodableException(
              'Duplicate field "timestamp"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Timestamp = _$keyed.decodeValue(const AdaptiveDateTimeCodable());
          _$seen0 |= _$AuditEventSchema._$bit$Timestamp;
        case _$AuditEventSchema._$key$Action:
          if ((_$seen0 & _$AuditEventSchema._$bit$Action) != 0) {
            throw const CodableException(
              'Duplicate field "action"',
              kind: CodableErrorKind.duplicateKey,
            );
          }
          _$v$Action = _$keyed.readString();
          _$seen0 |= _$AuditEventSchema._$bit$Action;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$AuditEventSchema._$validate(_$seen0);

    return AuditEvent(
      id: _$v$Id!,
      timestamp: _$v$Timestamp!,
      action: _$v$Action!,
    );
  }

  @override
  int encodedFieldCount(AuditEvent _$instance) => 3;

  @override
  void encodeFields(AuditEvent _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeValue(
      _$AuditEventSchema._$name$Id,
      _$instance.id,
      const AdaptiveUuidCodable(),
    );
    _$keyed.encodeValue(
      _$AuditEventSchema._$name$Timestamp,
      _$instance.timestamp,
      const AdaptiveDateTimeCodable(),
    );
    _$keyed.encodeString(_$AuditEventSchema._$name$Action, _$instance.action);
  }

  @override
  void encode(AuditEvent _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}
