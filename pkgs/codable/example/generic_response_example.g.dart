// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'generic_response_example.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for BaseResponse
// =============================================================================
extension type const _$BaseResponseSchema(int _value) {
  // String Name Constants
  static const String _$name$Status = 'status';
  static const String _$name$Message = 'message';
  static const String _$name$Data = 'data';

  // Key Indices for selectKeyIndex()
  static const int _$key$Status = 0;
  static const int _$key$Message = 1;
  static const int _$key$Data = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$BaseResponseSchema._$name$Status,
    _$BaseResponseSchema._$name$Message,
    _$BaseResponseSchema._$name$Data,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$BaseResponseSchema _$none = _$BaseResponseSchema(0);
  static const int _$bit$Status = 1 << 0;
  static const _$BaseResponseSchema _$flag$Status = _$BaseResponseSchema(
    _$bit$Status,
  );
  static const int _$bit$Message = 1 << 1;
  static const _$BaseResponseSchema _$flag$Message = _$BaseResponseSchema(
    _$bit$Message,
  );
  static const int _$bit$Data = 1 << 2;
  static const _$BaseResponseSchema _$flag$Data = _$BaseResponseSchema(
    _$bit$Data,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$BaseResponseSchema _$golden = _$BaseResponseSchema(
    _$bit$Status | _$bit$Message | _$bit$Data,
  );

  @pragma('vm:prefer-inline')
  _$BaseResponseSchema operator |(_$BaseResponseSchema other) =>
      _$BaseResponseSchema(_value | other._value);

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
    if ((_value & _$bit$Message) == 0) {
      _$missing.add(_$name$Message);
    }
    if ((_value & _$bit$Data) == 0) {
      _$missing.add(_$name$Data);
    }
    throw CodableException(
      'Missing required fields for BaseResponse: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for BaseResponse
// =============================================================================
final class BaseResponseCodable<T> implements KeyedCodable<BaseResponse<T>> {
  final Codable<T> _$t;

  const BaseResponseCodable(this._$t);

  @override
  BaseResponse<T> decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$BaseResponseSchema._$keyOptions);

    int? _$v$Status;
    String? _$v$Message;
    T? _$v$Data;
    var _$seen = _$BaseResponseSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$BaseResponseSchema._$keyOptions)) {
        case _$BaseResponseSchema._$key$Status:
          if ((_$seen._value & _$BaseResponseSchema._$bit$Status) != 0) {
            throw const CodableException('Duplicate field "status"');
          }
          _$v$Status = _$keyed.readInt();
          _$seen |= _$BaseResponseSchema._$flag$Status;
        case _$BaseResponseSchema._$key$Message:
          if ((_$seen._value & _$BaseResponseSchema._$bit$Message) != 0) {
            throw const CodableException('Duplicate field "message"');
          }
          _$v$Message = _$keyed.readString();
          _$seen |= _$BaseResponseSchema._$flag$Message;
        case _$BaseResponseSchema._$key$Data:
          if ((_$seen._value & _$BaseResponseSchema._$bit$Data) != 0) {
            throw const CodableException('Duplicate field "data"');
          }
          if (_$keyed.isNextNull() && null is T) {
            _$keyed.readNull();
            _$v$Data = null as T;
          } else {
            _$v$Data = _$keyed.decodeValue(this._$t);
          }
          _$seen |= _$BaseResponseSchema._$flag$Data;
        default:
          _$keyed.skipValue();
      }
    }

    if (null is T) {
      _$seen |= _$BaseResponseSchema._$flag$Data;
    }
    // Inlined fast-path check
    _$seen._$validate();

    return BaseResponse<T>(
      status: _$v$Status!,
      message: _$v$Message!,
      data: _$v$Data as T,
    );
  }

  @override
  int encodedFieldCount(BaseResponse<T> _$instance) {
    var _$count = 2;
    if (_$instance.data != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(BaseResponse<T> _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$BaseResponseSchema._$name$Status, _$instance.status);
    _$keyed.encodeString(
      _$BaseResponseSchema._$name$Message,
      _$instance.message,
    );
    final _$v$Data = _$instance.data;
    if (_$v$Data != null) {
      _$keyed.encodeValue(_$BaseResponseSchema._$name$Data, _$v$Data, this._$t);
    }
  }

  @override
  void encode(BaseResponse<T> _$instance, Encoder _$encoder) {
    var _$count = 2;
    final _$v$Data = _$instance.data;
    if (_$v$Data != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(_$BaseResponseSchema._$name$Status, _$instance.status);
    _$keyed.encodeString(
      _$BaseResponseSchema._$name$Message,
      _$instance.message,
    );
    if (_$v$Data != null) {
      _$keyed.encodeValue(_$BaseResponseSchema._$name$Data, _$v$Data, this._$t);
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for Article
// =============================================================================
extension type const _$ArticleSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Title = 'title';
  static const String _$name$Author = 'author';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Title = 1;
  static const int _$key$Author = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$ArticleSchema._$name$Id,
    _$ArticleSchema._$name$Title,
    _$ArticleSchema._$name$Author,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$ArticleSchema _$none = _$ArticleSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$ArticleSchema _$flag$Id = _$ArticleSchema(_$bit$Id);
  static const int _$bit$Title = 1 << 1;
  static const _$ArticleSchema _$flag$Title = _$ArticleSchema(_$bit$Title);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$ArticleSchema _$golden = _$ArticleSchema(
    _$bit$Id | _$bit$Title,
  );

  @pragma('vm:prefer-inline')
  _$ArticleSchema operator |(_$ArticleSchema other) =>
      _$ArticleSchema(_value | other._value);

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
    if ((_value & _$bit$Title) == 0) {
      _$missing.add(_$name$Title);
    }
    throw CodableException(
      'Missing required fields for Article: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for Article
// =============================================================================
final class ArticleCodable implements KeyedCodable<Article> {
  const ArticleCodable();

  @override
  Article decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$ArticleSchema._$keyOptions);

    int? _$v$Id;
    String? _$v$Title;
    User? _$v$Author;
    var _$seen = _$ArticleSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$ArticleSchema._$keyOptions)) {
        case _$ArticleSchema._$key$Id:
          if ((_$seen._value & _$ArticleSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen |= _$ArticleSchema._$flag$Id;
        case _$ArticleSchema._$key$Title:
          if ((_$seen._value & _$ArticleSchema._$bit$Title) != 0) {
            throw const CodableException('Duplicate field "title"');
          }
          _$v$Title = _$keyed.readString();
          _$seen |= _$ArticleSchema._$flag$Title;
        case _$ArticleSchema._$key$Author:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Author = null;
          } else {
            _$v$Author = const UserCodable().decode(_$keyed.nestedDecoder());
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return Article(id: _$v$Id!, title: _$v$Title!, author: _$v$Author);
  }

  @override
  int encodedFieldCount(Article _$instance) {
    var _$count = 2;
    if (_$instance.author != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(Article _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$ArticleSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(_$ArticleSchema._$name$Title, _$instance.title);
    final _$v$Author = _$instance.author;
    if (_$v$Author != null) {
      _$keyed.encodeValue(
        _$ArticleSchema._$name$Author,
        _$v$Author,
        const UserCodable(),
      );
    }
  }

  @override
  void encode(Article _$instance, Encoder _$encoder) {
    var _$count = 2;
    final _$v$Author = _$instance.author;
    if (_$v$Author != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(_$ArticleSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(_$ArticleSchema._$name$Title, _$instance.title);
    if (_$v$Author != null) {
      _$keyed.encodeValue(
        _$ArticleSchema._$name$Author,
        _$v$Author,
        const UserCodable(),
      );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for User
// =============================================================================
extension type const _$UserSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$Email = 'email';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$Email = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$UserSchema._$name$Id,
    _$UserSchema._$name$Email,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$UserSchema _$none = _$UserSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$UserSchema _$flag$Id = _$UserSchema(_$bit$Id);
  static const int _$bit$Email = 1 << 1;
  static const _$UserSchema _$flag$Email = _$UserSchema(_$bit$Email);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$UserSchema _$golden = _$UserSchema(_$bit$Id | _$bit$Email);

  @pragma('vm:prefer-inline')
  _$UserSchema operator |(_$UserSchema other) =>
      _$UserSchema(_value | other._value);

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
    if ((_value & _$bit$Email) == 0) {
      _$missing.add(_$name$Email);
    }
    throw CodableException(
      'Missing required fields for User: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for User
// =============================================================================
final class UserCodable implements KeyedCodable<User> {
  const UserCodable();

  @override
  User decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$UserSchema._$keyOptions);

    int? _$v$Id;
    String? _$v$Email;
    var _$seen = _$UserSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$UserSchema._$keyOptions)) {
        case _$UserSchema._$key$Id:
          if ((_$seen._value & _$UserSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen |= _$UserSchema._$flag$Id;
        case _$UserSchema._$key$Email:
          if ((_$seen._value & _$UserSchema._$bit$Email) != 0) {
            throw const CodableException('Duplicate field "email"');
          }
          _$v$Email = _$keyed.readString();
          _$seen |= _$UserSchema._$flag$Email;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return User(id: _$v$Id!, email: _$v$Email!);
  }

  @override
  int encodedFieldCount(User _$instance) => 2;

  @override
  void encodeFields(User _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$UserSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(_$UserSchema._$name$Email, _$instance.email);
  }

  @override
  void encode(User _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}
