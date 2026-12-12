// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'citm_catalog.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for CitmCatalog
// =============================================================================
extension type const _$CitmCatalogSchema(int _value) {
  // String Name Constants
  static const String _$name$AreaNames = 'areaNames';
  static const String _$name$AudienceSubCategoryNames =
      'audienceSubCategoryNames';
  static const String _$name$BlockNames = 'blockNames';
  static const String _$name$Events = 'events';
  static const String _$name$Performances = 'performances';
  static const String _$name$SeatCategoryNames = 'seatCategoryNames';
  static const String _$name$SubTopicNames = 'subTopicNames';
  static const String _$name$SubjectNames = 'subjectNames';
  static const String _$name$TopicNames = 'topicNames';
  static const String _$name$TopicSynced = 'topicSynced';
  static const String _$name$VenueNames = 'venueNames';

  // Key Indices for selectKeyIndex()
  static const int _$key$AreaNames = 0;
  static const int _$key$AudienceSubCategoryNames = 1;
  static const int _$key$BlockNames = 2;
  static const int _$key$Events = 3;
  static const int _$key$Performances = 4;
  static const int _$key$SeatCategoryNames = 5;
  static const int _$key$SubTopicNames = 6;
  static const int _$key$SubjectNames = 7;
  static const int _$key$TopicNames = 8;
  static const int _$key$TopicSynced = 9;
  static const int _$key$VenueNames = 10;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CitmCatalogSchema._$name$AreaNames,
    _$CitmCatalogSchema._$name$AudienceSubCategoryNames,
    _$CitmCatalogSchema._$name$BlockNames,
    _$CitmCatalogSchema._$name$Events,
    _$CitmCatalogSchema._$name$Performances,
    _$CitmCatalogSchema._$name$SeatCategoryNames,
    _$CitmCatalogSchema._$name$SubTopicNames,
    _$CitmCatalogSchema._$name$SubjectNames,
    _$CitmCatalogSchema._$name$TopicNames,
    _$CitmCatalogSchema._$name$TopicSynced,
    _$CitmCatalogSchema._$name$VenueNames,
  ]);
}

// =============================================================================
// 2. Companion Codable for CitmCatalog
// =============================================================================
final class CitmCatalogCodable implements KeyedCodable<CitmCatalog> {
  const CitmCatalogCodable();

  @override
  CitmCatalog decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CitmCatalogSchema._$keyOptions);

    Map<String, String> _$v$AreaNames = const {};
    Map<String, String> _$v$AudienceSubCategoryNames = const {};
    Map<String, String> _$v$BlockNames = const {};
    Map<String, CitmEvent> _$v$Events = const {};
    List<CitmPerformance> _$v$Performances = const [];
    Map<String, String> _$v$SeatCategoryNames = const {};
    Map<String, String> _$v$SubTopicNames = const {};
    Map<String, String> _$v$SubjectNames = const {};
    Map<String, String> _$v$TopicNames = const {};
    Map<String, bool> _$v$TopicSynced = const {};
    Map<String, String> _$v$VenueNames = const {};
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CitmCatalogSchema._$keyOptions)) {
        case _$CitmCatalogSchema._$key$AreaNames:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, String>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readString();
            }
            _$v$AreaNames = _$m;
          }
        case _$CitmCatalogSchema._$key$AudienceSubCategoryNames:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, String>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readString();
            }
            _$v$AudienceSubCategoryNames = _$m;
          }
        case _$CitmCatalogSchema._$key$BlockNames:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, String>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readString();
            }
            _$v$BlockNames = _$m;
          }
        case _$CitmCatalogSchema._$key$Events:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, CitmEvent>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = const CitmEventCodable().decode(_$k.nestedDecoder());
            }
            _$v$Events = _$m;
          }
        case _$CitmCatalogSchema._$key$Performances:
          _$v$Performances = const CitmPerformanceCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$CitmCatalogSchema._$key$SeatCategoryNames:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, String>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readString();
            }
            _$v$SeatCategoryNames = _$m;
          }
        case _$CitmCatalogSchema._$key$SubTopicNames:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, String>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readString();
            }
            _$v$SubTopicNames = _$m;
          }
        case _$CitmCatalogSchema._$key$SubjectNames:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, String>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readString();
            }
            _$v$SubjectNames = _$m;
          }
        case _$CitmCatalogSchema._$key$TopicNames:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, String>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readString();
            }
            _$v$TopicNames = _$m;
          }
        case _$CitmCatalogSchema._$key$TopicSynced:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, bool>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readBool();
            }
            _$v$TopicSynced = _$m;
          }
        case _$CitmCatalogSchema._$key$VenueNames:
          {
            final _$k = _$keyed.nestedDecoder().keyed();
            final _$m = <String, String>{};
            while (_$k.moveNextKey()) {
              final _$key = _$k.nextKey();
              _$m[_$key] = _$k.readString();
            }
            _$v$VenueNames = _$m;
          }
        default:
          _$keyed.skipValue();
      }
    }

    return CitmCatalog(
      areaNames: _$v$AreaNames,
      audienceSubCategoryNames: _$v$AudienceSubCategoryNames,
      blockNames: _$v$BlockNames,
      events: _$v$Events,
      performances: _$v$Performances,
      seatCategoryNames: _$v$SeatCategoryNames,
      subTopicNames: _$v$SubTopicNames,
      subjectNames: _$v$SubjectNames,
      topicNames: _$v$TopicNames,
      topicSynced: _$v$TopicSynced,
      venueNames: _$v$VenueNames,
    );
  }

  @override
  int encodedFieldCount(CitmCatalog _$instance) => 11;

  @override
  void encodeFields(CitmCatalog _$instance, KeyedEncoder _$keyed) {
    {
      final _$k = _$keyed
          .nestedEncoder(_$CitmCatalogSchema._$name$AreaNames)
          .keyed(length: _$instance.areaNames.length);
      for (final _$entry in _$instance.areaNames.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$CitmCatalogSchema._$name$AudienceSubCategoryNames)
          .keyed(length: _$instance.audienceSubCategoryNames.length);
      for (final _$entry in _$instance.audienceSubCategoryNames.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$CitmCatalogSchema._$name$BlockNames)
          .keyed(length: _$instance.blockNames.length);
      for (final _$entry in _$instance.blockNames.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$CitmCatalogSchema._$name$Events)
          .keyed(length: _$instance.events.length);
      for (final _$entry in _$instance.events.entries) {
        const CitmEventCodable().encode(
          _$entry.value,
          _$k.nestedEncoder(_$entry.key),
        );
      }
    }
    _$keyed.encodeList(
      _$CitmCatalogSchema._$name$Performances,
      _$instance.performances,
      const CitmPerformanceCodable(),
    );
    {
      final _$k = _$keyed
          .nestedEncoder(_$CitmCatalogSchema._$name$SeatCategoryNames)
          .keyed(length: _$instance.seatCategoryNames.length);
      for (final _$entry in _$instance.seatCategoryNames.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$CitmCatalogSchema._$name$SubTopicNames)
          .keyed(length: _$instance.subTopicNames.length);
      for (final _$entry in _$instance.subTopicNames.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$CitmCatalogSchema._$name$SubjectNames)
          .keyed(length: _$instance.subjectNames.length);
      for (final _$entry in _$instance.subjectNames.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$CitmCatalogSchema._$name$TopicNames)
          .keyed(length: _$instance.topicNames.length);
      for (final _$entry in _$instance.topicNames.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$CitmCatalogSchema._$name$TopicSynced)
          .keyed(length: _$instance.topicSynced.length);
      for (final _$entry in _$instance.topicSynced.entries) {
        _$k.encodeBool(_$entry.key, _$entry.value);
      }
    }
    {
      final _$k = _$keyed
          .nestedEncoder(_$CitmCatalogSchema._$name$VenueNames)
          .keyed(length: _$instance.venueNames.length);
      for (final _$entry in _$instance.venueNames.entries) {
        _$k.encodeString(_$entry.key, _$entry.value);
      }
    }
  }

  @override
  void encode(CitmCatalog _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 11));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CitmEvent
// =============================================================================
extension type const _$CitmEventSchema(int _value) {
  // String Name Constants
  static const String _$name$Description = 'description';
  static const String _$name$Id = 'id';
  static const String _$name$Logo = 'logo';
  static const String _$name$Name = 'name';
  static const String _$name$SubTopicIds = 'subTopicIds';
  static const String _$name$SubjectCode = 'subjectCode';
  static const String _$name$Subtitle = 'subtitle';
  static const String _$name$TopicIds = 'topicIds';

  // Key Indices for selectKeyIndex()
  static const int _$key$Description = 0;
  static const int _$key$Id = 1;
  static const int _$key$Logo = 2;
  static const int _$key$Name = 3;
  static const int _$key$SubTopicIds = 4;
  static const int _$key$SubjectCode = 5;
  static const int _$key$Subtitle = 6;
  static const int _$key$TopicIds = 7;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CitmEventSchema._$name$Description,
    _$CitmEventSchema._$name$Id,
    _$CitmEventSchema._$name$Logo,
    _$CitmEventSchema._$name$Name,
    _$CitmEventSchema._$name$SubTopicIds,
    _$CitmEventSchema._$name$SubjectCode,
    _$CitmEventSchema._$name$Subtitle,
    _$CitmEventSchema._$name$TopicIds,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CitmEventSchema _$none = _$CitmEventSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$CitmEventSchema _$flag$Id = _$CitmEventSchema(_$bit$Id);
  static const int _$bit$Name = 1 << 1;
  static const _$CitmEventSchema _$flag$Name = _$CitmEventSchema(_$bit$Name);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CitmEventSchema _$golden = _$CitmEventSchema(
    _$bit$Id | _$bit$Name,
  );

  @pragma('vm:prefer-inline')
  _$CitmEventSchema operator |(_$CitmEventSchema other) =>
      _$CitmEventSchema(_value | other._value);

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
    if ((_value & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    throw CodableException(
      'Missing required fields for CitmEvent: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for CitmEvent
// =============================================================================
final class CitmEventCodable implements KeyedCodable<CitmEvent> {
  const CitmEventCodable();

  @override
  CitmEvent decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CitmEventSchema._$keyOptions);

    String? _$v$Description;
    int? _$v$Id;
    String? _$v$Logo;
    String? _$v$Name;
    List<int> _$v$SubTopicIds = const [];
    int? _$v$SubjectCode;
    String? _$v$Subtitle;
    List<int> _$v$TopicIds = const [];
    var _$seen = _$CitmEventSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CitmEventSchema._$keyOptions)) {
        case _$CitmEventSchema._$key$Description:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Description = null;
          } else {
            _$v$Description = _$keyed.readString();
          }
        case _$CitmEventSchema._$key$Id:
          if ((_$seen._value & _$CitmEventSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen |= _$CitmEventSchema._$flag$Id;
        case _$CitmEventSchema._$key$Logo:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Logo = null;
          } else {
            _$v$Logo = _$keyed.readString();
          }
        case _$CitmEventSchema._$key$Name:
          if ((_$seen._value & _$CitmEventSchema._$bit$Name) != 0) {
            throw const CodableException('Duplicate field "name"');
          }
          _$v$Name = _$keyed.readString();
          _$seen |= _$CitmEventSchema._$flag$Name;
        case _$CitmEventSchema._$key$SubTopicIds:
          _$v$SubTopicIds = _$keyed.decodeIntList();
        case _$CitmEventSchema._$key$SubjectCode:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$SubjectCode = null;
          } else {
            _$v$SubjectCode = _$keyed.readInt();
          }
        case _$CitmEventSchema._$key$Subtitle:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Subtitle = null;
          } else {
            _$v$Subtitle = _$keyed.readString();
          }
        case _$CitmEventSchema._$key$TopicIds:
          _$v$TopicIds = _$keyed.decodeIntList();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CitmEvent(
      description: _$v$Description,
      id: _$v$Id!,
      logo: _$v$Logo,
      name: _$v$Name!,
      subTopicIds: _$v$SubTopicIds,
      subjectCode: _$v$SubjectCode,
      subtitle: _$v$Subtitle,
      topicIds: _$v$TopicIds,
    );
  }

  @override
  int encodedFieldCount(CitmEvent _$instance) {
    var _$count = 4;
    if (_$instance.description != null) _$count++;
    if (_$instance.logo != null) _$count++;
    if (_$instance.subjectCode != null) _$count++;
    if (_$instance.subtitle != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(CitmEvent _$instance, KeyedEncoder _$keyed) {
    final _$v$Description = _$instance.description;
    if (_$v$Description != null) {
      _$keyed.encodeString(
        _$CitmEventSchema._$name$Description,
        _$v$Description,
      );
    }
    _$keyed.encodeInt(_$CitmEventSchema._$name$Id, _$instance.id);
    final _$v$Logo = _$instance.logo;
    if (_$v$Logo != null) {
      _$keyed.encodeString(_$CitmEventSchema._$name$Logo, _$v$Logo);
    }
    _$keyed.encodeString(_$CitmEventSchema._$name$Name, _$instance.name);
    _$keyed.encodeIntList(
      _$CitmEventSchema._$name$SubTopicIds,
      _$instance.subTopicIds,
    );
    final _$v$SubjectCode = _$instance.subjectCode;
    if (_$v$SubjectCode != null) {
      _$keyed.encodeInt(_$CitmEventSchema._$name$SubjectCode, _$v$SubjectCode);
    }
    final _$v$Subtitle = _$instance.subtitle;
    if (_$v$Subtitle != null) {
      _$keyed.encodeString(_$CitmEventSchema._$name$Subtitle, _$v$Subtitle);
    }
    _$keyed.encodeIntList(
      _$CitmEventSchema._$name$TopicIds,
      _$instance.topicIds,
    );
  }

  @override
  void encode(CitmEvent _$instance, Encoder _$encoder) {
    var _$count = 4;
    final _$v$Description = _$instance.description;
    if (_$v$Description != null) _$count++;
    final _$v$Logo = _$instance.logo;
    if (_$v$Logo != null) _$count++;
    final _$v$SubjectCode = _$instance.subjectCode;
    if (_$v$SubjectCode != null) _$count++;
    final _$v$Subtitle = _$instance.subtitle;
    if (_$v$Subtitle != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Description != null) {
      _$keyed.encodeString(
        _$CitmEventSchema._$name$Description,
        _$v$Description,
      );
    }
    _$keyed.encodeInt(_$CitmEventSchema._$name$Id, _$instance.id);
    if (_$v$Logo != null) {
      _$keyed.encodeString(_$CitmEventSchema._$name$Logo, _$v$Logo);
    }
    _$keyed.encodeString(_$CitmEventSchema._$name$Name, _$instance.name);
    _$keyed.encodeIntList(
      _$CitmEventSchema._$name$SubTopicIds,
      _$instance.subTopicIds,
    );
    if (_$v$SubjectCode != null) {
      _$keyed.encodeInt(_$CitmEventSchema._$name$SubjectCode, _$v$SubjectCode);
    }
    if (_$v$Subtitle != null) {
      _$keyed.encodeString(_$CitmEventSchema._$name$Subtitle, _$v$Subtitle);
    }
    _$keyed.encodeIntList(
      _$CitmEventSchema._$name$TopicIds,
      _$instance.topicIds,
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CitmPerformance
// =============================================================================
extension type const _$CitmPerformanceSchema(int _value) {
  // String Name Constants
  static const String _$name$EventId = 'eventId';
  static const String _$name$Id = 'id';
  static const String _$name$Logo = 'logo';
  static const String _$name$Name = 'name';
  static const String _$name$Prices = 'prices';
  static const String _$name$SeatCategories = 'seatCategories';
  static const String _$name$Start = 'start';
  static const String _$name$VenueCode = 'venueCode';

  // Key Indices for selectKeyIndex()
  static const int _$key$EventId = 0;
  static const int _$key$Id = 1;
  static const int _$key$Logo = 2;
  static const int _$key$Name = 3;
  static const int _$key$Prices = 4;
  static const int _$key$SeatCategories = 5;
  static const int _$key$Start = 6;
  static const int _$key$VenueCode = 7;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CitmPerformanceSchema._$name$EventId,
    _$CitmPerformanceSchema._$name$Id,
    _$CitmPerformanceSchema._$name$Logo,
    _$CitmPerformanceSchema._$name$Name,
    _$CitmPerformanceSchema._$name$Prices,
    _$CitmPerformanceSchema._$name$SeatCategories,
    _$CitmPerformanceSchema._$name$Start,
    _$CitmPerformanceSchema._$name$VenueCode,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CitmPerformanceSchema _$none = _$CitmPerformanceSchema(0);
  static const int _$bit$EventId = 1 << 0;
  static const _$CitmPerformanceSchema _$flag$EventId = _$CitmPerformanceSchema(
    _$bit$EventId,
  );
  static const int _$bit$Id = 1 << 1;
  static const _$CitmPerformanceSchema _$flag$Id = _$CitmPerformanceSchema(
    _$bit$Id,
  );
  static const int _$bit$Start = 1 << 2;
  static const _$CitmPerformanceSchema _$flag$Start = _$CitmPerformanceSchema(
    _$bit$Start,
  );
  static const int _$bit$VenueCode = 1 << 3;
  static const _$CitmPerformanceSchema _$flag$VenueCode =
      _$CitmPerformanceSchema(_$bit$VenueCode);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CitmPerformanceSchema _$golden = _$CitmPerformanceSchema(
    _$bit$EventId | _$bit$Id | _$bit$Start | _$bit$VenueCode,
  );

  @pragma('vm:prefer-inline')
  _$CitmPerformanceSchema operator |(_$CitmPerformanceSchema other) =>
      _$CitmPerformanceSchema(_value | other._value);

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
    if ((_value & _$bit$EventId) == 0) {
      _$missing.add(_$name$EventId);
    }
    if ((_value & _$bit$Id) == 0) {
      _$missing.add(_$name$Id);
    }
    if ((_value & _$bit$Start) == 0) {
      _$missing.add(_$name$Start);
    }
    if ((_value & _$bit$VenueCode) == 0) {
      _$missing.add(_$name$VenueCode);
    }
    throw CodableException(
      'Missing required fields for CitmPerformance: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for CitmPerformance
// =============================================================================
final class CitmPerformanceCodable implements KeyedCodable<CitmPerformance> {
  const CitmPerformanceCodable();

  @override
  CitmPerformance decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CitmPerformanceSchema._$keyOptions,
    );

    int? _$v$EventId;
    int? _$v$Id;
    String? _$v$Logo;
    String? _$v$Name;
    List<CitmPrice> _$v$Prices = const [];
    List<CitmSeatCategory> _$v$SeatCategories = const [];
    int? _$v$Start;
    String? _$v$VenueCode;
    var _$seen = _$CitmPerformanceSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CitmPerformanceSchema._$keyOptions)) {
        case _$CitmPerformanceSchema._$key$EventId:
          if ((_$seen._value & _$CitmPerformanceSchema._$bit$EventId) != 0) {
            throw const CodableException('Duplicate field "eventId"');
          }
          _$v$EventId = _$keyed.readInt();
          _$seen |= _$CitmPerformanceSchema._$flag$EventId;
        case _$CitmPerformanceSchema._$key$Id:
          if ((_$seen._value & _$CitmPerformanceSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen |= _$CitmPerformanceSchema._$flag$Id;
        case _$CitmPerformanceSchema._$key$Logo:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Logo = null;
          } else {
            _$v$Logo = _$keyed.readString();
          }
        case _$CitmPerformanceSchema._$key$Name:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Name = null;
          } else {
            _$v$Name = _$keyed.readString();
          }
        case _$CitmPerformanceSchema._$key$Prices:
          _$v$Prices = const CitmPriceCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$CitmPerformanceSchema._$key$SeatCategories:
          _$v$SeatCategories = const CitmSeatCategoryCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$CitmPerformanceSchema._$key$Start:
          if ((_$seen._value & _$CitmPerformanceSchema._$bit$Start) != 0) {
            throw const CodableException('Duplicate field "start"');
          }
          _$v$Start = _$keyed.readInt();
          _$seen |= _$CitmPerformanceSchema._$flag$Start;
        case _$CitmPerformanceSchema._$key$VenueCode:
          if ((_$seen._value & _$CitmPerformanceSchema._$bit$VenueCode) != 0) {
            throw const CodableException('Duplicate field "venueCode"');
          }
          _$v$VenueCode = _$keyed.readString();
          _$seen |= _$CitmPerformanceSchema._$flag$VenueCode;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CitmPerformance(
      eventId: _$v$EventId!,
      id: _$v$Id!,
      logo: _$v$Logo,
      name: _$v$Name,
      prices: _$v$Prices,
      seatCategories: _$v$SeatCategories,
      start: _$v$Start!,
      venueCode: _$v$VenueCode!,
    );
  }

  @override
  int encodedFieldCount(CitmPerformance _$instance) {
    var _$count = 6;
    if (_$instance.logo != null) _$count++;
    if (_$instance.name != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(CitmPerformance _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(
      _$CitmPerformanceSchema._$name$EventId,
      _$instance.eventId,
    );
    _$keyed.encodeInt(_$CitmPerformanceSchema._$name$Id, _$instance.id);
    final _$v$Logo = _$instance.logo;
    if (_$v$Logo != null) {
      _$keyed.encodeString(_$CitmPerformanceSchema._$name$Logo, _$v$Logo);
    }
    final _$v$Name = _$instance.name;
    if (_$v$Name != null) {
      _$keyed.encodeString(_$CitmPerformanceSchema._$name$Name, _$v$Name);
    }
    _$keyed.encodeList(
      _$CitmPerformanceSchema._$name$Prices,
      _$instance.prices,
      const CitmPriceCodable(),
    );
    _$keyed.encodeList(
      _$CitmPerformanceSchema._$name$SeatCategories,
      _$instance.seatCategories,
      const CitmSeatCategoryCodable(),
    );
    _$keyed.encodeInt(_$CitmPerformanceSchema._$name$Start, _$instance.start);
    _$keyed.encodeString(
      _$CitmPerformanceSchema._$name$VenueCode,
      _$instance.venueCode,
    );
  }

  @override
  void encode(CitmPerformance _$instance, Encoder _$encoder) {
    var _$count = 6;
    final _$v$Logo = _$instance.logo;
    if (_$v$Logo != null) _$count++;
    final _$v$Name = _$instance.name;
    if (_$v$Name != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(
      _$CitmPerformanceSchema._$name$EventId,
      _$instance.eventId,
    );
    _$keyed.encodeInt(_$CitmPerformanceSchema._$name$Id, _$instance.id);
    if (_$v$Logo != null) {
      _$keyed.encodeString(_$CitmPerformanceSchema._$name$Logo, _$v$Logo);
    }
    if (_$v$Name != null) {
      _$keyed.encodeString(_$CitmPerformanceSchema._$name$Name, _$v$Name);
    }
    _$keyed.encodeList(
      _$CitmPerformanceSchema._$name$Prices,
      _$instance.prices,
      const CitmPriceCodable(),
    );
    _$keyed.encodeList(
      _$CitmPerformanceSchema._$name$SeatCategories,
      _$instance.seatCategories,
      const CitmSeatCategoryCodable(),
    );
    _$keyed.encodeInt(_$CitmPerformanceSchema._$name$Start, _$instance.start);
    _$keyed.encodeString(
      _$CitmPerformanceSchema._$name$VenueCode,
      _$instance.venueCode,
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CitmPrice
// =============================================================================
extension type const _$CitmPriceSchema(int _value) {
  // String Name Constants
  static const String _$name$Amount = 'amount';
  static const String _$name$AudienceSubCategoryId = 'audienceSubCategoryId';
  static const String _$name$SeatCategoryId = 'seatCategoryId';

  // Key Indices for selectKeyIndex()
  static const int _$key$Amount = 0;
  static const int _$key$AudienceSubCategoryId = 1;
  static const int _$key$SeatCategoryId = 2;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CitmPriceSchema._$name$Amount,
    _$CitmPriceSchema._$name$AudienceSubCategoryId,
    _$CitmPriceSchema._$name$SeatCategoryId,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CitmPriceSchema _$none = _$CitmPriceSchema(0);
  static const int _$bit$Amount = 1 << 0;
  static const _$CitmPriceSchema _$flag$Amount = _$CitmPriceSchema(
    _$bit$Amount,
  );
  static const int _$bit$AudienceSubCategoryId = 1 << 1;
  static const _$CitmPriceSchema _$flag$AudienceSubCategoryId =
      _$CitmPriceSchema(_$bit$AudienceSubCategoryId);
  static const int _$bit$SeatCategoryId = 1 << 2;
  static const _$CitmPriceSchema _$flag$SeatCategoryId = _$CitmPriceSchema(
    _$bit$SeatCategoryId,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CitmPriceSchema _$golden = _$CitmPriceSchema(
    _$bit$Amount | _$bit$AudienceSubCategoryId | _$bit$SeatCategoryId,
  );

  @pragma('vm:prefer-inline')
  _$CitmPriceSchema operator |(_$CitmPriceSchema other) =>
      _$CitmPriceSchema(_value | other._value);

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
    if ((_value & _$bit$Amount) == 0) {
      _$missing.add(_$name$Amount);
    }
    if ((_value & _$bit$AudienceSubCategoryId) == 0) {
      _$missing.add(_$name$AudienceSubCategoryId);
    }
    if ((_value & _$bit$SeatCategoryId) == 0) {
      _$missing.add(_$name$SeatCategoryId);
    }
    throw CodableException(
      'Missing required fields for CitmPrice: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for CitmPrice
// =============================================================================
final class CitmPriceCodable implements KeyedCodable<CitmPrice> {
  const CitmPriceCodable();

  @override
  CitmPrice decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CitmPriceSchema._$keyOptions);

    int? _$v$Amount;
    int? _$v$AudienceSubCategoryId;
    int? _$v$SeatCategoryId;
    var _$seen = _$CitmPriceSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CitmPriceSchema._$keyOptions)) {
        case _$CitmPriceSchema._$key$Amount:
          if ((_$seen._value & _$CitmPriceSchema._$bit$Amount) != 0) {
            throw const CodableException('Duplicate field "amount"');
          }
          _$v$Amount = _$keyed.readInt();
          _$seen |= _$CitmPriceSchema._$flag$Amount;
        case _$CitmPriceSchema._$key$AudienceSubCategoryId:
          if ((_$seen._value & _$CitmPriceSchema._$bit$AudienceSubCategoryId) !=
              0) {
            throw const CodableException(
              'Duplicate field "audienceSubCategoryId"',
            );
          }
          _$v$AudienceSubCategoryId = _$keyed.readInt();
          _$seen |= _$CitmPriceSchema._$flag$AudienceSubCategoryId;
        case _$CitmPriceSchema._$key$SeatCategoryId:
          if ((_$seen._value & _$CitmPriceSchema._$bit$SeatCategoryId) != 0) {
            throw const CodableException('Duplicate field "seatCategoryId"');
          }
          _$v$SeatCategoryId = _$keyed.readInt();
          _$seen |= _$CitmPriceSchema._$flag$SeatCategoryId;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CitmPrice(
      amount: _$v$Amount!,
      audienceSubCategoryId: _$v$AudienceSubCategoryId!,
      seatCategoryId: _$v$SeatCategoryId!,
    );
  }

  @override
  int encodedFieldCount(CitmPrice _$instance) => 3;

  @override
  void encodeFields(CitmPrice _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$CitmPriceSchema._$name$Amount, _$instance.amount);
    _$keyed.encodeInt(
      _$CitmPriceSchema._$name$AudienceSubCategoryId,
      _$instance.audienceSubCategoryId,
    );
    _$keyed.encodeInt(
      _$CitmPriceSchema._$name$SeatCategoryId,
      _$instance.seatCategoryId,
    );
  }

  @override
  void encode(CitmPrice _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 3));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CitmSeatCategory
// =============================================================================
extension type const _$CitmSeatCategorySchema(int _value) {
  // String Name Constants
  static const String _$name$Areas = 'areas';
  static const String _$name$SeatCategoryId = 'seatCategoryId';

  // Key Indices for selectKeyIndex()
  static const int _$key$Areas = 0;
  static const int _$key$SeatCategoryId = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CitmSeatCategorySchema._$name$Areas,
    _$CitmSeatCategorySchema._$name$SeatCategoryId,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CitmSeatCategorySchema _$none = _$CitmSeatCategorySchema(0);
  static const int _$bit$SeatCategoryId = 1 << 0;
  static const _$CitmSeatCategorySchema _$flag$SeatCategoryId =
      _$CitmSeatCategorySchema(_$bit$SeatCategoryId);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CitmSeatCategorySchema _$golden = _$CitmSeatCategorySchema(
    _$bit$SeatCategoryId,
  );

  @pragma('vm:prefer-inline')
  _$CitmSeatCategorySchema operator |(_$CitmSeatCategorySchema other) =>
      _$CitmSeatCategorySchema(_value | other._value);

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
    if ((_value & _$bit$SeatCategoryId) == 0) {
      _$missing.add(_$name$SeatCategoryId);
    }
    throw CodableException(
      'Missing required fields for CitmSeatCategory: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for CitmSeatCategory
// =============================================================================
final class CitmSeatCategoryCodable implements KeyedCodable<CitmSeatCategory> {
  const CitmSeatCategoryCodable();

  @override
  CitmSeatCategory decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$CitmSeatCategorySchema._$keyOptions,
    );

    List<CitmArea> _$v$Areas = const [];
    int? _$v$SeatCategoryId;
    var _$seen = _$CitmSeatCategorySchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CitmSeatCategorySchema._$keyOptions)) {
        case _$CitmSeatCategorySchema._$key$Areas:
          _$v$Areas = const CitmAreaCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$CitmSeatCategorySchema._$key$SeatCategoryId:
          if ((_$seen._value & _$CitmSeatCategorySchema._$bit$SeatCategoryId) !=
              0) {
            throw const CodableException('Duplicate field "seatCategoryId"');
          }
          _$v$SeatCategoryId = _$keyed.readInt();
          _$seen |= _$CitmSeatCategorySchema._$flag$SeatCategoryId;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CitmSeatCategory(
      areas: _$v$Areas,
      seatCategoryId: _$v$SeatCategoryId!,
    );
  }

  @override
  int encodedFieldCount(CitmSeatCategory _$instance) => 2;

  @override
  void encodeFields(CitmSeatCategory _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeList(
      _$CitmSeatCategorySchema._$name$Areas,
      _$instance.areas,
      const CitmAreaCodable(),
    );
    _$keyed.encodeInt(
      _$CitmSeatCategorySchema._$name$SeatCategoryId,
      _$instance.seatCategoryId,
    );
  }

  @override
  void encode(CitmSeatCategory _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for CitmArea
// =============================================================================
extension type const _$CitmAreaSchema(int _value) {
  // String Name Constants
  static const String _$name$AreaId = 'areaId';
  static const String _$name$BlockIds = 'blockIds';

  // Key Indices for selectKeyIndex()
  static const int _$key$AreaId = 0;
  static const int _$key$BlockIds = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$CitmAreaSchema._$name$AreaId,
    _$CitmAreaSchema._$name$BlockIds,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$CitmAreaSchema _$none = _$CitmAreaSchema(0);
  static const int _$bit$AreaId = 1 << 0;
  static const _$CitmAreaSchema _$flag$AreaId = _$CitmAreaSchema(_$bit$AreaId);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$CitmAreaSchema _$golden = _$CitmAreaSchema(_$bit$AreaId);

  @pragma('vm:prefer-inline')
  _$CitmAreaSchema operator |(_$CitmAreaSchema other) =>
      _$CitmAreaSchema(_value | other._value);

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
    if ((_value & _$bit$AreaId) == 0) {
      _$missing.add(_$name$AreaId);
    }
    throw CodableException(
      'Missing required fields for CitmArea: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for CitmArea
// =============================================================================
final class CitmAreaCodable implements KeyedCodable<CitmArea> {
  const CitmAreaCodable();

  @override
  CitmArea decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$CitmAreaSchema._$keyOptions);

    int? _$v$AreaId;
    List<int> _$v$BlockIds = const [];
    var _$seen = _$CitmAreaSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$CitmAreaSchema._$keyOptions)) {
        case _$CitmAreaSchema._$key$AreaId:
          if ((_$seen._value & _$CitmAreaSchema._$bit$AreaId) != 0) {
            throw const CodableException('Duplicate field "areaId"');
          }
          _$v$AreaId = _$keyed.readInt();
          _$seen |= _$CitmAreaSchema._$flag$AreaId;
        case _$CitmAreaSchema._$key$BlockIds:
          _$v$BlockIds = _$keyed.decodeIntList();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return CitmArea(areaId: _$v$AreaId!, blockIds: _$v$BlockIds);
  }

  @override
  int encodedFieldCount(CitmArea _$instance) => 2;

  @override
  void encodeFields(CitmArea _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$CitmAreaSchema._$name$AreaId, _$instance.areaId);
    _$keyed.encodeIntList(
      _$CitmAreaSchema._$name$BlockIds,
      _$instance.blockIds,
    );
  }

  @override
  void encode(CitmArea _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}
