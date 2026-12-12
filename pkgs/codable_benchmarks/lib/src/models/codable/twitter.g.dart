// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: lines_longer_than_80_chars, unnecessary_lambdas, deprecated_member_use, unused_element

part of 'twitter.dart';

// **************************************************************************
// CodableGenerator
// **************************************************************************

// ignore_for_file: type=lint

// =============================================================================
// 1. Unified Schema Descriptor for TwitterMetadata
// =============================================================================
extension type const _$TwitterMetadataSchema(int _value) {
  // String Name Constants
  static const String _$name$ResultType = 'result_type';
  static const String _$name$IsoLanguageCode = 'iso_language_code';

  // Key Indices for selectKeyIndex()
  static const int _$key$ResultType = 0;
  static const int _$key$IsoLanguageCode = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TwitterMetadataSchema._$name$ResultType,
    _$TwitterMetadataSchema._$name$IsoLanguageCode,
  ]);
}

// =============================================================================
// 2. Companion Codable for TwitterMetadata
// =============================================================================
final class TwitterMetadataCodable implements KeyedCodable<TwitterMetadata> {
  const TwitterMetadataCodable();

  @override
  TwitterMetadata decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TwitterMetadataSchema._$keyOptions,
    );

    String _$v$ResultType = '';
    String _$v$IsoLanguageCode = '';
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TwitterMetadataSchema._$keyOptions)) {
        case _$TwitterMetadataSchema._$key$ResultType:
          _$v$ResultType = _$keyed.readString();
        case _$TwitterMetadataSchema._$key$IsoLanguageCode:
          _$v$IsoLanguageCode = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    return TwitterMetadata(
      resultType: _$v$ResultType,
      isoLanguageCode: _$v$IsoLanguageCode,
    );
  }

  @override
  int encodedFieldCount(TwitterMetadata _$instance) => 2;

  @override
  void encodeFields(TwitterMetadata _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$TwitterMetadataSchema._$name$ResultType,
      _$instance.resultType,
    );
    _$keyed.encodeString(
      _$TwitterMetadataSchema._$name$IsoLanguageCode,
      _$instance.isoLanguageCode,
    );
  }

  @override
  void encode(TwitterMetadata _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TwitterUserMention
// =============================================================================
extension type const _$TwitterUserMentionSchema(int _value) {
  // String Name Constants
  static const String _$name$ScreenName = 'screen_name';
  static const String _$name$Name = 'name';
  static const String _$name$Id = 'id';
  static const String _$name$IdStr = 'id_str';
  static const String _$name$Indices = 'indices';

  // Key Indices for selectKeyIndex()
  static const int _$key$ScreenName = 0;
  static const int _$key$Name = 1;
  static const int _$key$Id = 2;
  static const int _$key$IdStr = 3;
  static const int _$key$Indices = 4;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TwitterUserMentionSchema._$name$ScreenName,
    _$TwitterUserMentionSchema._$name$Name,
    _$TwitterUserMentionSchema._$name$Id,
    _$TwitterUserMentionSchema._$name$IdStr,
    _$TwitterUserMentionSchema._$name$Indices,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TwitterUserMentionSchema _$none = _$TwitterUserMentionSchema(
    0,
  );
  static const int _$bit$ScreenName = 1 << 0;
  static const _$TwitterUserMentionSchema _$flag$ScreenName =
      _$TwitterUserMentionSchema(_$bit$ScreenName);
  static const int _$bit$Name = 1 << 1;
  static const _$TwitterUserMentionSchema _$flag$Name =
      _$TwitterUserMentionSchema(_$bit$Name);
  static const int _$bit$Id = 1 << 2;
  static const _$TwitterUserMentionSchema _$flag$Id =
      _$TwitterUserMentionSchema(_$bit$Id);
  static const int _$bit$IdStr = 1 << 3;
  static const _$TwitterUserMentionSchema _$flag$IdStr =
      _$TwitterUserMentionSchema(_$bit$IdStr);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TwitterUserMentionSchema _$golden = _$TwitterUserMentionSchema(
    _$bit$ScreenName | _$bit$Name | _$bit$Id | _$bit$IdStr,
  );

  @pragma('vm:prefer-inline')
  _$TwitterUserMentionSchema operator |(_$TwitterUserMentionSchema other) =>
      _$TwitterUserMentionSchema(_value | other._value);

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
    if ((_value & _$bit$ScreenName) == 0) {
      _$missing.add(_$name$ScreenName);
    }
    if ((_value & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    if ((_value & _$bit$Id) == 0) {
      _$missing.add(_$name$Id);
    }
    if ((_value & _$bit$IdStr) == 0) {
      _$missing.add(_$name$IdStr);
    }
    throw CodableException(
      'Missing required fields for TwitterUserMention: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for TwitterUserMention
// =============================================================================
final class TwitterUserMentionCodable
    implements KeyedCodable<TwitterUserMention> {
  const TwitterUserMentionCodable();

  @override
  TwitterUserMention decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TwitterUserMentionSchema._$keyOptions,
    );

    String? _$v$ScreenName;
    String? _$v$Name;
    int? _$v$Id;
    String? _$v$IdStr;
    List<int> _$v$Indices = const [];
    var _$seen = _$TwitterUserMentionSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TwitterUserMentionSchema._$keyOptions)) {
        case _$TwitterUserMentionSchema._$key$ScreenName:
          if ((_$seen._value & _$TwitterUserMentionSchema._$bit$ScreenName) !=
              0) {
            throw const CodableException('Duplicate field "screen_name"');
          }
          _$v$ScreenName = _$keyed.readString();
          _$seen |= _$TwitterUserMentionSchema._$flag$ScreenName;
        case _$TwitterUserMentionSchema._$key$Name:
          if ((_$seen._value & _$TwitterUserMentionSchema._$bit$Name) != 0) {
            throw const CodableException('Duplicate field "name"');
          }
          _$v$Name = _$keyed.readString();
          _$seen |= _$TwitterUserMentionSchema._$flag$Name;
        case _$TwitterUserMentionSchema._$key$Id:
          if ((_$seen._value & _$TwitterUserMentionSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen |= _$TwitterUserMentionSchema._$flag$Id;
        case _$TwitterUserMentionSchema._$key$IdStr:
          if ((_$seen._value & _$TwitterUserMentionSchema._$bit$IdStr) != 0) {
            throw const CodableException('Duplicate field "id_str"');
          }
          _$v$IdStr = _$keyed.readString();
          _$seen |= _$TwitterUserMentionSchema._$flag$IdStr;
        case _$TwitterUserMentionSchema._$key$Indices:
          _$v$Indices = _$keyed.decodeIntList();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return TwitterUserMention(
      screenName: _$v$ScreenName!,
      name: _$v$Name!,
      id: _$v$Id!,
      idStr: _$v$IdStr!,
      indices: _$v$Indices,
    );
  }

  @override
  int encodedFieldCount(TwitterUserMention _$instance) => 5;

  @override
  void encodeFields(TwitterUserMention _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(
      _$TwitterUserMentionSchema._$name$ScreenName,
      _$instance.screenName,
    );
    _$keyed.encodeString(
      _$TwitterUserMentionSchema._$name$Name,
      _$instance.name,
    );
    _$keyed.encodeInt(_$TwitterUserMentionSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(
      _$TwitterUserMentionSchema._$name$IdStr,
      _$instance.idStr,
    );
    _$keyed.encodeIntList(
      _$TwitterUserMentionSchema._$name$Indices,
      _$instance.indices,
    );
  }

  @override
  void encode(TwitterUserMention _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 5));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TwitterUrl
// =============================================================================
extension type const _$TwitterUrlSchema(int _value) {
  // String Name Constants
  static const String _$name$Url = 'url';
  static const String _$name$ExpandedUrl = 'expanded_url';
  static const String _$name$DisplayUrl = 'display_url';
  static const String _$name$Indices = 'indices';

  // Key Indices for selectKeyIndex()
  static const int _$key$Url = 0;
  static const int _$key$ExpandedUrl = 1;
  static const int _$key$DisplayUrl = 2;
  static const int _$key$Indices = 3;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TwitterUrlSchema._$name$Url,
    _$TwitterUrlSchema._$name$ExpandedUrl,
    _$TwitterUrlSchema._$name$DisplayUrl,
    _$TwitterUrlSchema._$name$Indices,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TwitterUrlSchema _$none = _$TwitterUrlSchema(0);
  static const int _$bit$Url = 1 << 0;
  static const _$TwitterUrlSchema _$flag$Url = _$TwitterUrlSchema(_$bit$Url);
  static const int _$bit$ExpandedUrl = 1 << 1;
  static const _$TwitterUrlSchema _$flag$ExpandedUrl = _$TwitterUrlSchema(
    _$bit$ExpandedUrl,
  );
  static const int _$bit$DisplayUrl = 1 << 2;
  static const _$TwitterUrlSchema _$flag$DisplayUrl = _$TwitterUrlSchema(
    _$bit$DisplayUrl,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TwitterUrlSchema _$golden = _$TwitterUrlSchema(
    _$bit$Url | _$bit$ExpandedUrl | _$bit$DisplayUrl,
  );

  @pragma('vm:prefer-inline')
  _$TwitterUrlSchema operator |(_$TwitterUrlSchema other) =>
      _$TwitterUrlSchema(_value | other._value);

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
    if ((_value & _$bit$Url) == 0) {
      _$missing.add(_$name$Url);
    }
    if ((_value & _$bit$ExpandedUrl) == 0) {
      _$missing.add(_$name$ExpandedUrl);
    }
    if ((_value & _$bit$DisplayUrl) == 0) {
      _$missing.add(_$name$DisplayUrl);
    }
    throw CodableException(
      'Missing required fields for TwitterUrl: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for TwitterUrl
// =============================================================================
final class TwitterUrlCodable implements KeyedCodable<TwitterUrl> {
  const TwitterUrlCodable();

  @override
  TwitterUrl decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$TwitterUrlSchema._$keyOptions);

    String? _$v$Url;
    String? _$v$ExpandedUrl;
    String? _$v$DisplayUrl;
    List<int> _$v$Indices = const [];
    var _$seen = _$TwitterUrlSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TwitterUrlSchema._$keyOptions)) {
        case _$TwitterUrlSchema._$key$Url:
          if ((_$seen._value & _$TwitterUrlSchema._$bit$Url) != 0) {
            throw const CodableException('Duplicate field "url"');
          }
          _$v$Url = _$keyed.readString();
          _$seen |= _$TwitterUrlSchema._$flag$Url;
        case _$TwitterUrlSchema._$key$ExpandedUrl:
          if ((_$seen._value & _$TwitterUrlSchema._$bit$ExpandedUrl) != 0) {
            throw const CodableException('Duplicate field "expanded_url"');
          }
          _$v$ExpandedUrl = _$keyed.readString();
          _$seen |= _$TwitterUrlSchema._$flag$ExpandedUrl;
        case _$TwitterUrlSchema._$key$DisplayUrl:
          if ((_$seen._value & _$TwitterUrlSchema._$bit$DisplayUrl) != 0) {
            throw const CodableException('Duplicate field "display_url"');
          }
          _$v$DisplayUrl = _$keyed.readString();
          _$seen |= _$TwitterUrlSchema._$flag$DisplayUrl;
        case _$TwitterUrlSchema._$key$Indices:
          _$v$Indices = _$keyed.decodeIntList();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return TwitterUrl(
      url: _$v$Url!,
      expandedUrl: _$v$ExpandedUrl!,
      displayUrl: _$v$DisplayUrl!,
      indices: _$v$Indices,
    );
  }

  @override
  int encodedFieldCount(TwitterUrl _$instance) => 4;

  @override
  void encodeFields(TwitterUrl _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeString(_$TwitterUrlSchema._$name$Url, _$instance.url);
    _$keyed.encodeString(
      _$TwitterUrlSchema._$name$ExpandedUrl,
      _$instance.expandedUrl,
    );
    _$keyed.encodeString(
      _$TwitterUrlSchema._$name$DisplayUrl,
      _$instance.displayUrl,
    );
    _$keyed.encodeIntList(
      _$TwitterUrlSchema._$name$Indices,
      _$instance.indices,
    );
  }

  @override
  void encode(TwitterUrl _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 4));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TwitterEntitiesUrls
// =============================================================================
extension type const _$TwitterEntitiesUrlsSchema(int _value) {
  // String Name Constants
  static const String _$name$Urls = 'urls';

  // Key Indices for selectKeyIndex()
  static const int _$key$Urls = 0;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TwitterEntitiesUrlsSchema._$name$Urls,
  ]);
}

// =============================================================================
// 2. Companion Codable for TwitterEntitiesUrls
// =============================================================================
final class TwitterEntitiesUrlsCodable
    implements KeyedCodable<TwitterEntitiesUrls> {
  const TwitterEntitiesUrlsCodable();

  @override
  TwitterEntitiesUrls decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TwitterEntitiesUrlsSchema._$keyOptions,
    );

    List<TwitterUrl> _$v$Urls = const [];
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$TwitterEntitiesUrlsSchema._$keyOptions,
      )) {
        case _$TwitterEntitiesUrlsSchema._$key$Urls:
          _$v$Urls = const TwitterUrlCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        default:
          _$keyed.skipValue();
      }
    }

    return TwitterEntitiesUrls(urls: _$v$Urls);
  }

  @override
  int encodedFieldCount(TwitterEntitiesUrls _$instance) => 1;

  @override
  void encodeFields(TwitterEntitiesUrls _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeList(
      _$TwitterEntitiesUrlsSchema._$name$Urls,
      _$instance.urls,
      const TwitterUrlCodable(),
    );
  }

  @override
  void encode(TwitterEntitiesUrls _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 1));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TwitterUserEntities
// =============================================================================
extension type const _$TwitterUserEntitiesSchema(int _value) {
  // String Name Constants
  static const String _$name$Url = 'url';
  static const String _$name$Description = 'description';

  // Key Indices for selectKeyIndex()
  static const int _$key$Url = 0;
  static const int _$key$Description = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TwitterUserEntitiesSchema._$name$Url,
    _$TwitterUserEntitiesSchema._$name$Description,
  ]);
}

// =============================================================================
// 2. Companion Codable for TwitterUserEntities
// =============================================================================
final class TwitterUserEntitiesCodable
    implements KeyedCodable<TwitterUserEntities> {
  const TwitterUserEntitiesCodable();

  @override
  TwitterUserEntities decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TwitterUserEntitiesSchema._$keyOptions,
    );

    TwitterEntitiesUrls? _$v$Url;
    TwitterEntitiesUrls? _$v$Description;
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$TwitterUserEntitiesSchema._$keyOptions,
      )) {
        case _$TwitterUserEntitiesSchema._$key$Url:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Url = null;
          } else {
            _$v$Url = const TwitterEntitiesUrlsCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        case _$TwitterUserEntitiesSchema._$key$Description:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Description = null;
          } else {
            _$v$Description = const TwitterEntitiesUrlsCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        default:
          _$keyed.skipValue();
      }
    }

    return TwitterUserEntities(url: _$v$Url, description: _$v$Description);
  }

  @override
  int encodedFieldCount(TwitterUserEntities _$instance) {
    var _$count = 0;
    if (_$instance.url != null) _$count++;
    if (_$instance.description != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(TwitterUserEntities _$instance, KeyedEncoder _$keyed) {
    final _$v$Url = _$instance.url;
    if (_$v$Url != null) {
      _$keyed.encodeValue(
        _$TwitterUserEntitiesSchema._$name$Url,
        _$v$Url,
        const TwitterEntitiesUrlsCodable(),
      );
    }
    final _$v$Description = _$instance.description;
    if (_$v$Description != null) {
      _$keyed.encodeValue(
        _$TwitterUserEntitiesSchema._$name$Description,
        _$v$Description,
        const TwitterEntitiesUrlsCodable(),
      );
    }
  }

  @override
  void encode(TwitterUserEntities _$instance, Encoder _$encoder) {
    var _$count = 0;
    final _$v$Url = _$instance.url;
    if (_$v$Url != null) _$count++;
    final _$v$Description = _$instance.description;
    if (_$v$Description != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Url != null) {
      _$keyed.encodeValue(
        _$TwitterUserEntitiesSchema._$name$Url,
        _$v$Url,
        const TwitterEntitiesUrlsCodable(),
      );
    }
    if (_$v$Description != null) {
      _$keyed.encodeValue(
        _$TwitterUserEntitiesSchema._$name$Description,
        _$v$Description,
        const TwitterEntitiesUrlsCodable(),
      );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TwitterEntities
// =============================================================================
extension type const _$TwitterEntitiesSchema(int _value) {
  // String Name Constants
  static const String _$name$Urls = 'urls';
  static const String _$name$UserMentions = 'user_mentions';

  // Key Indices for selectKeyIndex()
  static const int _$key$Urls = 0;
  static const int _$key$UserMentions = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TwitterEntitiesSchema._$name$Urls,
    _$TwitterEntitiesSchema._$name$UserMentions,
  ]);
}

// =============================================================================
// 2. Companion Codable for TwitterEntities
// =============================================================================
final class TwitterEntitiesCodable implements KeyedCodable<TwitterEntities> {
  const TwitterEntitiesCodable();

  @override
  TwitterEntities decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TwitterEntitiesSchema._$keyOptions,
    );

    List<TwitterUrl> _$v$Urls = const [];
    List<TwitterUserMention> _$v$UserMentions = const [];
    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TwitterEntitiesSchema._$keyOptions)) {
        case _$TwitterEntitiesSchema._$key$Urls:
          _$v$Urls = const TwitterUrlCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$TwitterEntitiesSchema._$key$UserMentions:
          _$v$UserMentions = const TwitterUserMentionCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        default:
          _$keyed.skipValue();
      }
    }

    return TwitterEntities(urls: _$v$Urls, userMentions: _$v$UserMentions);
  }

  @override
  int encodedFieldCount(TwitterEntities _$instance) => 2;

  @override
  void encodeFields(TwitterEntities _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeList(
      _$TwitterEntitiesSchema._$name$Urls,
      _$instance.urls,
      const TwitterUrlCodable(),
    );
    _$keyed.encodeList(
      _$TwitterEntitiesSchema._$name$UserMentions,
      _$instance.userMentions,
      const TwitterUserMentionCodable(),
    );
  }

  @override
  void encode(TwitterEntities _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TwitterUser
// =============================================================================
extension type const _$TwitterUserSchema(int _value) {
  // String Name Constants
  static const String _$name$Id = 'id';
  static const String _$name$IdStr = 'id_str';
  static const String _$name$Name = 'name';
  static const String _$name$ScreenName = 'screen_name';
  static const String _$name$Location = 'location';
  static const String _$name$Description = 'description';
  static const String _$name$Url = 'url';
  static const String _$name$Entities = 'entities';
  static const String _$name$Protected = 'protected';
  static const String _$name$FollowersCount = 'followers_count';
  static const String _$name$FriendsCount = 'friends_count';
  static const String _$name$ListedCount = 'listed_count';
  static const String _$name$CreatedAt = 'created_at';
  static const String _$name$FavouritesCount = 'favourites_count';
  static const String _$name$UtcOffset = 'utc_offset';
  static const String _$name$TimeZone = 'time_zone';
  static const String _$name$GeoEnabled = 'geo_enabled';
  static const String _$name$Verified = 'verified';
  static const String _$name$StatusesCount = 'statuses_count';
  static const String _$name$Lang = 'lang';
  static const String _$name$ContributorsEnabled = 'contributors_enabled';
  static const String _$name$IsTranslator = 'is_translator';
  static const String _$name$IsTranslationEnabled = 'is_translation_enabled';
  static const String _$name$ProfileBackgroundColor =
      'profile_background_color';
  static const String _$name$ProfileBackgroundImageUrl =
      'profile_background_image_url';
  static const String _$name$ProfileBackgroundImageUrlHttps =
      'profile_background_image_url_https';
  static const String _$name$ProfileBackgroundTile = 'profile_background_tile';
  static const String _$name$ProfileImageUrl = 'profile_image_url';
  static const String _$name$ProfileImageUrlHttps = 'profile_image_url_https';
  static const String _$name$ProfileBannerUrl = 'profile_banner_url';
  static const String _$name$ProfileLinkColor = 'profile_link_color';
  static const String _$name$ProfileSidebarBorderColor =
      'profile_sidebar_border_color';
  static const String _$name$ProfileSidebarFillColor =
      'profile_sidebar_fill_color';
  static const String _$name$ProfileTextColor = 'profile_text_color';
  static const String _$name$ProfileUseBackgroundImage =
      'profile_use_background_image';
  static const String _$name$DefaultProfile = 'default_profile';
  static const String _$name$DefaultProfileImage = 'default_profile_image';
  static const String _$name$Following = 'following';
  static const String _$name$FollowRequestSent = 'follow_request_sent';
  static const String _$name$Notifications = 'notifications';

  // Key Indices for selectKeyIndex()
  static const int _$key$Id = 0;
  static const int _$key$IdStr = 1;
  static const int _$key$Name = 2;
  static const int _$key$ScreenName = 3;
  static const int _$key$Location = 4;
  static const int _$key$Description = 5;
  static const int _$key$Url = 6;
  static const int _$key$Entities = 7;
  static const int _$key$Protected = 8;
  static const int _$key$FollowersCount = 9;
  static const int _$key$FriendsCount = 10;
  static const int _$key$ListedCount = 11;
  static const int _$key$CreatedAt = 12;
  static const int _$key$FavouritesCount = 13;
  static const int _$key$UtcOffset = 14;
  static const int _$key$TimeZone = 15;
  static const int _$key$GeoEnabled = 16;
  static const int _$key$Verified = 17;
  static const int _$key$StatusesCount = 18;
  static const int _$key$Lang = 19;
  static const int _$key$ContributorsEnabled = 20;
  static const int _$key$IsTranslator = 21;
  static const int _$key$IsTranslationEnabled = 22;
  static const int _$key$ProfileBackgroundColor = 23;
  static const int _$key$ProfileBackgroundImageUrl = 24;
  static const int _$key$ProfileBackgroundImageUrlHttps = 25;
  static const int _$key$ProfileBackgroundTile = 26;
  static const int _$key$ProfileImageUrl = 27;
  static const int _$key$ProfileImageUrlHttps = 28;
  static const int _$key$ProfileBannerUrl = 29;
  static const int _$key$ProfileLinkColor = 30;
  static const int _$key$ProfileSidebarBorderColor = 31;
  static const int _$key$ProfileSidebarFillColor = 32;
  static const int _$key$ProfileTextColor = 33;
  static const int _$key$ProfileUseBackgroundImage = 34;
  static const int _$key$DefaultProfile = 35;
  static const int _$key$DefaultProfileImage = 36;
  static const int _$key$Following = 37;
  static const int _$key$FollowRequestSent = 38;
  static const int _$key$Notifications = 39;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TwitterUserSchema._$name$Id,
    _$TwitterUserSchema._$name$IdStr,
    _$TwitterUserSchema._$name$Name,
    _$TwitterUserSchema._$name$ScreenName,
    _$TwitterUserSchema._$name$Location,
    _$TwitterUserSchema._$name$Description,
    _$TwitterUserSchema._$name$Url,
    _$TwitterUserSchema._$name$Entities,
    _$TwitterUserSchema._$name$Protected,
    _$TwitterUserSchema._$name$FollowersCount,
    _$TwitterUserSchema._$name$FriendsCount,
    _$TwitterUserSchema._$name$ListedCount,
    _$TwitterUserSchema._$name$CreatedAt,
    _$TwitterUserSchema._$name$FavouritesCount,
    _$TwitterUserSchema._$name$UtcOffset,
    _$TwitterUserSchema._$name$TimeZone,
    _$TwitterUserSchema._$name$GeoEnabled,
    _$TwitterUserSchema._$name$Verified,
    _$TwitterUserSchema._$name$StatusesCount,
    _$TwitterUserSchema._$name$Lang,
    _$TwitterUserSchema._$name$ContributorsEnabled,
    _$TwitterUserSchema._$name$IsTranslator,
    _$TwitterUserSchema._$name$IsTranslationEnabled,
    _$TwitterUserSchema._$name$ProfileBackgroundColor,
    _$TwitterUserSchema._$name$ProfileBackgroundImageUrl,
    _$TwitterUserSchema._$name$ProfileBackgroundImageUrlHttps,
    _$TwitterUserSchema._$name$ProfileBackgroundTile,
    _$TwitterUserSchema._$name$ProfileImageUrl,
    _$TwitterUserSchema._$name$ProfileImageUrlHttps,
    _$TwitterUserSchema._$name$ProfileBannerUrl,
    _$TwitterUserSchema._$name$ProfileLinkColor,
    _$TwitterUserSchema._$name$ProfileSidebarBorderColor,
    _$TwitterUserSchema._$name$ProfileSidebarFillColor,
    _$TwitterUserSchema._$name$ProfileTextColor,
    _$TwitterUserSchema._$name$ProfileUseBackgroundImage,
    _$TwitterUserSchema._$name$DefaultProfile,
    _$TwitterUserSchema._$name$DefaultProfileImage,
    _$TwitterUserSchema._$name$Following,
    _$TwitterUserSchema._$name$FollowRequestSent,
    _$TwitterUserSchema._$name$Notifications,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TwitterUserSchema _$none = _$TwitterUserSchema(0);
  static const int _$bit$Id = 1 << 0;
  static const _$TwitterUserSchema _$flag$Id = _$TwitterUserSchema(_$bit$Id);
  static const int _$bit$IdStr = 1 << 1;
  static const _$TwitterUserSchema _$flag$IdStr = _$TwitterUserSchema(
    _$bit$IdStr,
  );
  static const int _$bit$Name = 1 << 2;
  static const _$TwitterUserSchema _$flag$Name = _$TwitterUserSchema(
    _$bit$Name,
  );
  static const int _$bit$ScreenName = 1 << 3;
  static const _$TwitterUserSchema _$flag$ScreenName = _$TwitterUserSchema(
    _$bit$ScreenName,
  );
  static const int _$bit$CreatedAt = 1 << 4;
  static const _$TwitterUserSchema _$flag$CreatedAt = _$TwitterUserSchema(
    _$bit$CreatedAt,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TwitterUserSchema _$golden = _$TwitterUserSchema(
    _$bit$Id | _$bit$IdStr | _$bit$Name | _$bit$ScreenName | _$bit$CreatedAt,
  );

  @pragma('vm:prefer-inline')
  _$TwitterUserSchema operator |(_$TwitterUserSchema other) =>
      _$TwitterUserSchema(_value | other._value);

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
    if ((_value & _$bit$IdStr) == 0) {
      _$missing.add(_$name$IdStr);
    }
    if ((_value & _$bit$Name) == 0) {
      _$missing.add(_$name$Name);
    }
    if ((_value & _$bit$ScreenName) == 0) {
      _$missing.add(_$name$ScreenName);
    }
    if ((_value & _$bit$CreatedAt) == 0) {
      _$missing.add(_$name$CreatedAt);
    }
    throw CodableException(
      'Missing required fields for TwitterUser: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for TwitterUser
// =============================================================================
final class TwitterUserCodable implements KeyedCodable<TwitterUser> {
  const TwitterUserCodable();

  @override
  TwitterUser decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(options: _$TwitterUserSchema._$keyOptions);

    int? _$v$Id;
    String? _$v$IdStr;
    String? _$v$Name;
    String? _$v$ScreenName;
    String _$v$Location = '';
    String _$v$Description = '';
    String? _$v$Url;
    TwitterUserEntities? _$v$Entities;
    bool _$v$Protected = false;
    int _$v$FollowersCount = 0;
    int _$v$FriendsCount = 0;
    int _$v$ListedCount = 0;
    String? _$v$CreatedAt;
    int _$v$FavouritesCount = 0;
    int? _$v$UtcOffset;
    String? _$v$TimeZone;
    bool _$v$GeoEnabled = false;
    bool _$v$Verified = false;
    int _$v$StatusesCount = 0;
    String _$v$Lang = 'en';
    bool _$v$ContributorsEnabled = false;
    bool _$v$IsTranslator = false;
    bool _$v$IsTranslationEnabled = false;
    String _$v$ProfileBackgroundColor = '';
    String _$v$ProfileBackgroundImageUrl = '';
    String _$v$ProfileBackgroundImageUrlHttps = '';
    bool _$v$ProfileBackgroundTile = false;
    String _$v$ProfileImageUrl = '';
    String _$v$ProfileImageUrlHttps = '';
    String? _$v$ProfileBannerUrl;
    String _$v$ProfileLinkColor = '';
    String _$v$ProfileSidebarBorderColor = '';
    String _$v$ProfileSidebarFillColor = '';
    String _$v$ProfileTextColor = '';
    bool _$v$ProfileUseBackgroundImage = false;
    bool _$v$DefaultProfile = false;
    bool _$v$DefaultProfileImage = false;
    bool _$v$Following = false;
    bool _$v$FollowRequestSent = false;
    bool _$v$Notifications = false;
    var _$seen = _$TwitterUserSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TwitterUserSchema._$keyOptions)) {
        case _$TwitterUserSchema._$key$Id:
          if ((_$seen._value & _$TwitterUserSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen |= _$TwitterUserSchema._$flag$Id;
        case _$TwitterUserSchema._$key$IdStr:
          if ((_$seen._value & _$TwitterUserSchema._$bit$IdStr) != 0) {
            throw const CodableException('Duplicate field "id_str"');
          }
          _$v$IdStr = _$keyed.readString();
          _$seen |= _$TwitterUserSchema._$flag$IdStr;
        case _$TwitterUserSchema._$key$Name:
          if ((_$seen._value & _$TwitterUserSchema._$bit$Name) != 0) {
            throw const CodableException('Duplicate field "name"');
          }
          _$v$Name = _$keyed.readString();
          _$seen |= _$TwitterUserSchema._$flag$Name;
        case _$TwitterUserSchema._$key$ScreenName:
          if ((_$seen._value & _$TwitterUserSchema._$bit$ScreenName) != 0) {
            throw const CodableException('Duplicate field "screen_name"');
          }
          _$v$ScreenName = _$keyed.readString();
          _$seen |= _$TwitterUserSchema._$flag$ScreenName;
        case _$TwitterUserSchema._$key$Location:
          _$v$Location = _$keyed.readString();
        case _$TwitterUserSchema._$key$Description:
          _$v$Description = _$keyed.readString();
        case _$TwitterUserSchema._$key$Url:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Url = null;
          } else {
            _$v$Url = _$keyed.readString();
          }
        case _$TwitterUserSchema._$key$Entities:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Entities = null;
          } else {
            _$v$Entities = const TwitterUserEntitiesCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        case _$TwitterUserSchema._$key$Protected:
          _$v$Protected = _$keyed.readBool();
        case _$TwitterUserSchema._$key$FollowersCount:
          _$v$FollowersCount = _$keyed.readInt();
        case _$TwitterUserSchema._$key$FriendsCount:
          _$v$FriendsCount = _$keyed.readInt();
        case _$TwitterUserSchema._$key$ListedCount:
          _$v$ListedCount = _$keyed.readInt();
        case _$TwitterUserSchema._$key$CreatedAt:
          if ((_$seen._value & _$TwitterUserSchema._$bit$CreatedAt) != 0) {
            throw const CodableException('Duplicate field "created_at"');
          }
          _$v$CreatedAt = _$keyed.readString();
          _$seen |= _$TwitterUserSchema._$flag$CreatedAt;
        case _$TwitterUserSchema._$key$FavouritesCount:
          _$v$FavouritesCount = _$keyed.readInt();
        case _$TwitterUserSchema._$key$UtcOffset:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$UtcOffset = null;
          } else {
            _$v$UtcOffset = _$keyed.readInt();
          }
        case _$TwitterUserSchema._$key$TimeZone:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$TimeZone = null;
          } else {
            _$v$TimeZone = _$keyed.readString();
          }
        case _$TwitterUserSchema._$key$GeoEnabled:
          _$v$GeoEnabled = _$keyed.readBool();
        case _$TwitterUserSchema._$key$Verified:
          _$v$Verified = _$keyed.readBool();
        case _$TwitterUserSchema._$key$StatusesCount:
          _$v$StatusesCount = _$keyed.readInt();
        case _$TwitterUserSchema._$key$Lang:
          _$v$Lang = _$keyed.readString();
        case _$TwitterUserSchema._$key$ContributorsEnabled:
          _$v$ContributorsEnabled = _$keyed.readBool();
        case _$TwitterUserSchema._$key$IsTranslator:
          _$v$IsTranslator = _$keyed.readBool();
        case _$TwitterUserSchema._$key$IsTranslationEnabled:
          _$v$IsTranslationEnabled = _$keyed.readBool();
        case _$TwitterUserSchema._$key$ProfileBackgroundColor:
          _$v$ProfileBackgroundColor = _$keyed.readString();
        case _$TwitterUserSchema._$key$ProfileBackgroundImageUrl:
          _$v$ProfileBackgroundImageUrl = _$keyed.readString();
        case _$TwitterUserSchema._$key$ProfileBackgroundImageUrlHttps:
          _$v$ProfileBackgroundImageUrlHttps = _$keyed.readString();
        case _$TwitterUserSchema._$key$ProfileBackgroundTile:
          _$v$ProfileBackgroundTile = _$keyed.readBool();
        case _$TwitterUserSchema._$key$ProfileImageUrl:
          _$v$ProfileImageUrl = _$keyed.readString();
        case _$TwitterUserSchema._$key$ProfileImageUrlHttps:
          _$v$ProfileImageUrlHttps = _$keyed.readString();
        case _$TwitterUserSchema._$key$ProfileBannerUrl:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$ProfileBannerUrl = null;
          } else {
            _$v$ProfileBannerUrl = _$keyed.readString();
          }
        case _$TwitterUserSchema._$key$ProfileLinkColor:
          _$v$ProfileLinkColor = _$keyed.readString();
        case _$TwitterUserSchema._$key$ProfileSidebarBorderColor:
          _$v$ProfileSidebarBorderColor = _$keyed.readString();
        case _$TwitterUserSchema._$key$ProfileSidebarFillColor:
          _$v$ProfileSidebarFillColor = _$keyed.readString();
        case _$TwitterUserSchema._$key$ProfileTextColor:
          _$v$ProfileTextColor = _$keyed.readString();
        case _$TwitterUserSchema._$key$ProfileUseBackgroundImage:
          _$v$ProfileUseBackgroundImage = _$keyed.readBool();
        case _$TwitterUserSchema._$key$DefaultProfile:
          _$v$DefaultProfile = _$keyed.readBool();
        case _$TwitterUserSchema._$key$DefaultProfileImage:
          _$v$DefaultProfileImage = _$keyed.readBool();
        case _$TwitterUserSchema._$key$Following:
          _$v$Following = _$keyed.readBool();
        case _$TwitterUserSchema._$key$FollowRequestSent:
          _$v$FollowRequestSent = _$keyed.readBool();
        case _$TwitterUserSchema._$key$Notifications:
          _$v$Notifications = _$keyed.readBool();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return TwitterUser(
      id: _$v$Id!,
      idStr: _$v$IdStr!,
      name: _$v$Name!,
      screenName: _$v$ScreenName!,
      location: _$v$Location,
      description: _$v$Description,
      url: _$v$Url,
      entities: _$v$Entities,
      protected: _$v$Protected,
      followersCount: _$v$FollowersCount,
      friendsCount: _$v$FriendsCount,
      listedCount: _$v$ListedCount,
      createdAt: _$v$CreatedAt!,
      favouritesCount: _$v$FavouritesCount,
      utcOffset: _$v$UtcOffset,
      timeZone: _$v$TimeZone,
      geoEnabled: _$v$GeoEnabled,
      verified: _$v$Verified,
      statusesCount: _$v$StatusesCount,
      lang: _$v$Lang,
      contributorsEnabled: _$v$ContributorsEnabled,
      isTranslator: _$v$IsTranslator,
      isTranslationEnabled: _$v$IsTranslationEnabled,
      profileBackgroundColor: _$v$ProfileBackgroundColor,
      profileBackgroundImageUrl: _$v$ProfileBackgroundImageUrl,
      profileBackgroundImageUrlHttps: _$v$ProfileBackgroundImageUrlHttps,
      profileBackgroundTile: _$v$ProfileBackgroundTile,
      profileImageUrl: _$v$ProfileImageUrl,
      profileImageUrlHttps: _$v$ProfileImageUrlHttps,
      profileBannerUrl: _$v$ProfileBannerUrl,
      profileLinkColor: _$v$ProfileLinkColor,
      profileSidebarBorderColor: _$v$ProfileSidebarBorderColor,
      profileSidebarFillColor: _$v$ProfileSidebarFillColor,
      profileTextColor: _$v$ProfileTextColor,
      profileUseBackgroundImage: _$v$ProfileUseBackgroundImage,
      defaultProfile: _$v$DefaultProfile,
      defaultProfileImage: _$v$DefaultProfileImage,
      following: _$v$Following,
      followRequestSent: _$v$FollowRequestSent,
      notifications: _$v$Notifications,
    );
  }

  @override
  int encodedFieldCount(TwitterUser _$instance) {
    var _$count = 35;
    if (_$instance.url != null) _$count++;
    if (_$instance.entities != null) _$count++;
    if (_$instance.utcOffset != null) _$count++;
    if (_$instance.timeZone != null) _$count++;
    if (_$instance.profileBannerUrl != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(TwitterUser _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeInt(_$TwitterUserSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(_$TwitterUserSchema._$name$IdStr, _$instance.idStr);
    _$keyed.encodeString(_$TwitterUserSchema._$name$Name, _$instance.name);
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ScreenName,
      _$instance.screenName,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$Location,
      _$instance.location,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$Description,
      _$instance.description,
    );
    final _$v$Url = _$instance.url;
    if (_$v$Url != null) {
      _$keyed.encodeString(_$TwitterUserSchema._$name$Url, _$v$Url);
    }
    final _$v$Entities = _$instance.entities;
    if (_$v$Entities != null) {
      _$keyed.encodeValue(
        _$TwitterUserSchema._$name$Entities,
        _$v$Entities,
        const TwitterUserEntitiesCodable(),
      );
    }
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$Protected,
      _$instance.protected,
    );
    _$keyed.encodeInt(
      _$TwitterUserSchema._$name$FollowersCount,
      _$instance.followersCount,
    );
    _$keyed.encodeInt(
      _$TwitterUserSchema._$name$FriendsCount,
      _$instance.friendsCount,
    );
    _$keyed.encodeInt(
      _$TwitterUserSchema._$name$ListedCount,
      _$instance.listedCount,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$CreatedAt,
      _$instance.createdAt,
    );
    _$keyed.encodeInt(
      _$TwitterUserSchema._$name$FavouritesCount,
      _$instance.favouritesCount,
    );
    final _$v$UtcOffset = _$instance.utcOffset;
    if (_$v$UtcOffset != null) {
      _$keyed.encodeInt(_$TwitterUserSchema._$name$UtcOffset, _$v$UtcOffset);
    }
    final _$v$TimeZone = _$instance.timeZone;
    if (_$v$TimeZone != null) {
      _$keyed.encodeString(_$TwitterUserSchema._$name$TimeZone, _$v$TimeZone);
    }
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$GeoEnabled,
      _$instance.geoEnabled,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$Verified,
      _$instance.verified,
    );
    _$keyed.encodeInt(
      _$TwitterUserSchema._$name$StatusesCount,
      _$instance.statusesCount,
    );
    _$keyed.encodeString(_$TwitterUserSchema._$name$Lang, _$instance.lang);
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$ContributorsEnabled,
      _$instance.contributorsEnabled,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$IsTranslator,
      _$instance.isTranslator,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$IsTranslationEnabled,
      _$instance.isTranslationEnabled,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileBackgroundColor,
      _$instance.profileBackgroundColor,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileBackgroundImageUrl,
      _$instance.profileBackgroundImageUrl,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileBackgroundImageUrlHttps,
      _$instance.profileBackgroundImageUrlHttps,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$ProfileBackgroundTile,
      _$instance.profileBackgroundTile,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileImageUrl,
      _$instance.profileImageUrl,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileImageUrlHttps,
      _$instance.profileImageUrlHttps,
    );
    final _$v$ProfileBannerUrl = _$instance.profileBannerUrl;
    if (_$v$ProfileBannerUrl != null) {
      _$keyed.encodeString(
        _$TwitterUserSchema._$name$ProfileBannerUrl,
        _$v$ProfileBannerUrl,
      );
    }
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileLinkColor,
      _$instance.profileLinkColor,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileSidebarBorderColor,
      _$instance.profileSidebarBorderColor,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileSidebarFillColor,
      _$instance.profileSidebarFillColor,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileTextColor,
      _$instance.profileTextColor,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$ProfileUseBackgroundImage,
      _$instance.profileUseBackgroundImage,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$DefaultProfile,
      _$instance.defaultProfile,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$DefaultProfileImage,
      _$instance.defaultProfileImage,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$Following,
      _$instance.following,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$FollowRequestSent,
      _$instance.followRequestSent,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$Notifications,
      _$instance.notifications,
    );
  }

  @override
  void encode(TwitterUser _$instance, Encoder _$encoder) {
    var _$count = 35;
    final _$v$Url = _$instance.url;
    if (_$v$Url != null) _$count++;
    final _$v$Entities = _$instance.entities;
    if (_$v$Entities != null) _$count++;
    final _$v$UtcOffset = _$instance.utcOffset;
    if (_$v$UtcOffset != null) _$count++;
    final _$v$TimeZone = _$instance.timeZone;
    if (_$v$TimeZone != null) _$count++;
    final _$v$ProfileBannerUrl = _$instance.profileBannerUrl;
    if (_$v$ProfileBannerUrl != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    _$keyed.encodeInt(_$TwitterUserSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(_$TwitterUserSchema._$name$IdStr, _$instance.idStr);
    _$keyed.encodeString(_$TwitterUserSchema._$name$Name, _$instance.name);
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ScreenName,
      _$instance.screenName,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$Location,
      _$instance.location,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$Description,
      _$instance.description,
    );
    if (_$v$Url != null) {
      _$keyed.encodeString(_$TwitterUserSchema._$name$Url, _$v$Url);
    }
    if (_$v$Entities != null) {
      _$keyed.encodeValue(
        _$TwitterUserSchema._$name$Entities,
        _$v$Entities,
        const TwitterUserEntitiesCodable(),
      );
    }
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$Protected,
      _$instance.protected,
    );
    _$keyed.encodeInt(
      _$TwitterUserSchema._$name$FollowersCount,
      _$instance.followersCount,
    );
    _$keyed.encodeInt(
      _$TwitterUserSchema._$name$FriendsCount,
      _$instance.friendsCount,
    );
    _$keyed.encodeInt(
      _$TwitterUserSchema._$name$ListedCount,
      _$instance.listedCount,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$CreatedAt,
      _$instance.createdAt,
    );
    _$keyed.encodeInt(
      _$TwitterUserSchema._$name$FavouritesCount,
      _$instance.favouritesCount,
    );
    if (_$v$UtcOffset != null) {
      _$keyed.encodeInt(_$TwitterUserSchema._$name$UtcOffset, _$v$UtcOffset);
    }
    if (_$v$TimeZone != null) {
      _$keyed.encodeString(_$TwitterUserSchema._$name$TimeZone, _$v$TimeZone);
    }
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$GeoEnabled,
      _$instance.geoEnabled,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$Verified,
      _$instance.verified,
    );
    _$keyed.encodeInt(
      _$TwitterUserSchema._$name$StatusesCount,
      _$instance.statusesCount,
    );
    _$keyed.encodeString(_$TwitterUserSchema._$name$Lang, _$instance.lang);
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$ContributorsEnabled,
      _$instance.contributorsEnabled,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$IsTranslator,
      _$instance.isTranslator,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$IsTranslationEnabled,
      _$instance.isTranslationEnabled,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileBackgroundColor,
      _$instance.profileBackgroundColor,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileBackgroundImageUrl,
      _$instance.profileBackgroundImageUrl,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileBackgroundImageUrlHttps,
      _$instance.profileBackgroundImageUrlHttps,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$ProfileBackgroundTile,
      _$instance.profileBackgroundTile,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileImageUrl,
      _$instance.profileImageUrl,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileImageUrlHttps,
      _$instance.profileImageUrlHttps,
    );
    if (_$v$ProfileBannerUrl != null) {
      _$keyed.encodeString(
        _$TwitterUserSchema._$name$ProfileBannerUrl,
        _$v$ProfileBannerUrl,
      );
    }
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileLinkColor,
      _$instance.profileLinkColor,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileSidebarBorderColor,
      _$instance.profileSidebarBorderColor,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileSidebarFillColor,
      _$instance.profileSidebarFillColor,
    );
    _$keyed.encodeString(
      _$TwitterUserSchema._$name$ProfileTextColor,
      _$instance.profileTextColor,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$ProfileUseBackgroundImage,
      _$instance.profileUseBackgroundImage,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$DefaultProfile,
      _$instance.defaultProfile,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$DefaultProfileImage,
      _$instance.defaultProfileImage,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$Following,
      _$instance.following,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$FollowRequestSent,
      _$instance.followRequestSent,
    );
    _$keyed.encodeBool(
      _$TwitterUserSchema._$name$Notifications,
      _$instance.notifications,
    );
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TwitterStatus
// =============================================================================
extension type const _$TwitterStatusSchema(int _value) {
  // String Name Constants
  static const String _$name$Metadata = 'metadata';
  static const String _$name$CreatedAt = 'created_at';
  static const String _$name$Id = 'id';
  static const String _$name$IdStr = 'id_str';
  static const String _$name$Text = 'text';
  static const String _$name$Source = 'source';
  static const String _$name$Truncated = 'truncated';
  static const String _$name$InReplyToStatusId = 'in_reply_to_status_id';
  static const String _$name$InReplyToStatusIdStr = 'in_reply_to_status_id_str';
  static const String _$name$InReplyToUserId = 'in_reply_to_user_id';
  static const String _$name$InReplyToUserIdStr = 'in_reply_to_user_id_str';
  static const String _$name$InReplyToScreenName = 'in_reply_to_screen_name';
  static const String _$name$User = 'user';
  static const String _$name$RetweetCount = 'retweet_count';
  static const String _$name$FavoriteCount = 'favorite_count';
  static const String _$name$Entities = 'entities';
  static const String _$name$Favorited = 'favorited';
  static const String _$name$Retweeted = 'retweeted';
  static const String _$name$PossiblySensitive = 'possibly_sensitive';
  static const String _$name$Lang = 'lang';
  static const String _$name$RetweetedStatus = 'retweeted_status';

  // Key Indices for selectKeyIndex()
  static const int _$key$Metadata = 0;
  static const int _$key$CreatedAt = 1;
  static const int _$key$Id = 2;
  static const int _$key$IdStr = 3;
  static const int _$key$Text = 4;
  static const int _$key$Source = 5;
  static const int _$key$Truncated = 6;
  static const int _$key$InReplyToStatusId = 7;
  static const int _$key$InReplyToStatusIdStr = 8;
  static const int _$key$InReplyToUserId = 9;
  static const int _$key$InReplyToUserIdStr = 10;
  static const int _$key$InReplyToScreenName = 11;
  static const int _$key$User = 12;
  static const int _$key$RetweetCount = 13;
  static const int _$key$FavoriteCount = 14;
  static const int _$key$Entities = 15;
  static const int _$key$Favorited = 16;
  static const int _$key$Retweeted = 17;
  static const int _$key$PossiblySensitive = 18;
  static const int _$key$Lang = 19;
  static const int _$key$RetweetedStatus = 20;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TwitterStatusSchema._$name$Metadata,
    _$TwitterStatusSchema._$name$CreatedAt,
    _$TwitterStatusSchema._$name$Id,
    _$TwitterStatusSchema._$name$IdStr,
    _$TwitterStatusSchema._$name$Text,
    _$TwitterStatusSchema._$name$Source,
    _$TwitterStatusSchema._$name$Truncated,
    _$TwitterStatusSchema._$name$InReplyToStatusId,
    _$TwitterStatusSchema._$name$InReplyToStatusIdStr,
    _$TwitterStatusSchema._$name$InReplyToUserId,
    _$TwitterStatusSchema._$name$InReplyToUserIdStr,
    _$TwitterStatusSchema._$name$InReplyToScreenName,
    _$TwitterStatusSchema._$name$User,
    _$TwitterStatusSchema._$name$RetweetCount,
    _$TwitterStatusSchema._$name$FavoriteCount,
    _$TwitterStatusSchema._$name$Entities,
    _$TwitterStatusSchema._$name$Favorited,
    _$TwitterStatusSchema._$name$Retweeted,
    _$TwitterStatusSchema._$name$PossiblySensitive,
    _$TwitterStatusSchema._$name$Lang,
    _$TwitterStatusSchema._$name$RetweetedStatus,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TwitterStatusSchema _$none = _$TwitterStatusSchema(0);
  static const int _$bit$CreatedAt = 1 << 0;
  static const _$TwitterStatusSchema _$flag$CreatedAt = _$TwitterStatusSchema(
    _$bit$CreatedAt,
  );
  static const int _$bit$Id = 1 << 1;
  static const _$TwitterStatusSchema _$flag$Id = _$TwitterStatusSchema(
    _$bit$Id,
  );
  static const int _$bit$IdStr = 1 << 2;
  static const _$TwitterStatusSchema _$flag$IdStr = _$TwitterStatusSchema(
    _$bit$IdStr,
  );
  static const int _$bit$Text = 1 << 3;
  static const _$TwitterStatusSchema _$flag$Text = _$TwitterStatusSchema(
    _$bit$Text,
  );
  static const int _$bit$Source = 1 << 4;
  static const _$TwitterStatusSchema _$flag$Source = _$TwitterStatusSchema(
    _$bit$Source,
  );

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TwitterStatusSchema _$golden = _$TwitterStatusSchema(
    _$bit$CreatedAt | _$bit$Id | _$bit$IdStr | _$bit$Text | _$bit$Source,
  );

  @pragma('vm:prefer-inline')
  _$TwitterStatusSchema operator |(_$TwitterStatusSchema other) =>
      _$TwitterStatusSchema(_value | other._value);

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
    if ((_value & _$bit$CreatedAt) == 0) {
      _$missing.add(_$name$CreatedAt);
    }
    if ((_value & _$bit$Id) == 0) {
      _$missing.add(_$name$Id);
    }
    if ((_value & _$bit$IdStr) == 0) {
      _$missing.add(_$name$IdStr);
    }
    if ((_value & _$bit$Text) == 0) {
      _$missing.add(_$name$Text);
    }
    if ((_value & _$bit$Source) == 0) {
      _$missing.add(_$name$Source);
    }
    throw CodableException(
      'Missing required fields for TwitterStatus: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for TwitterStatus
// =============================================================================
final class TwitterStatusCodable implements KeyedCodable<TwitterStatus> {
  const TwitterStatusCodable();

  @override
  TwitterStatus decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TwitterStatusSchema._$keyOptions,
    );

    TwitterMetadata? _$v$Metadata;
    String? _$v$CreatedAt;
    int? _$v$Id;
    String? _$v$IdStr;
    String? _$v$Text;
    String? _$v$Source;
    bool _$v$Truncated = false;
    int? _$v$InReplyToStatusId;
    String? _$v$InReplyToStatusIdStr;
    int? _$v$InReplyToUserId;
    String? _$v$InReplyToUserIdStr;
    String? _$v$InReplyToScreenName;
    TwitterUser? _$v$User;
    int _$v$RetweetCount = 0;
    int _$v$FavoriteCount = 0;
    TwitterEntities? _$v$Entities;
    bool _$v$Favorited = false;
    bool _$v$Retweeted = false;
    bool? _$v$PossiblySensitive;
    String _$v$Lang = 'en';
    TwitterStatus? _$v$RetweetedStatus;
    var _$seen = _$TwitterStatusSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TwitterStatusSchema._$keyOptions)) {
        case _$TwitterStatusSchema._$key$Metadata:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Metadata = null;
          } else {
            _$v$Metadata = const TwitterMetadataCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        case _$TwitterStatusSchema._$key$CreatedAt:
          if ((_$seen._value & _$TwitterStatusSchema._$bit$CreatedAt) != 0) {
            throw const CodableException('Duplicate field "created_at"');
          }
          _$v$CreatedAt = _$keyed.readString();
          _$seen |= _$TwitterStatusSchema._$flag$CreatedAt;
        case _$TwitterStatusSchema._$key$Id:
          if ((_$seen._value & _$TwitterStatusSchema._$bit$Id) != 0) {
            throw const CodableException('Duplicate field "id"');
          }
          _$v$Id = _$keyed.readInt();
          _$seen |= _$TwitterStatusSchema._$flag$Id;
        case _$TwitterStatusSchema._$key$IdStr:
          if ((_$seen._value & _$TwitterStatusSchema._$bit$IdStr) != 0) {
            throw const CodableException('Duplicate field "id_str"');
          }
          _$v$IdStr = _$keyed.readString();
          _$seen |= _$TwitterStatusSchema._$flag$IdStr;
        case _$TwitterStatusSchema._$key$Text:
          if ((_$seen._value & _$TwitterStatusSchema._$bit$Text) != 0) {
            throw const CodableException('Duplicate field "text"');
          }
          _$v$Text = _$keyed.readString();
          _$seen |= _$TwitterStatusSchema._$flag$Text;
        case _$TwitterStatusSchema._$key$Source:
          if ((_$seen._value & _$TwitterStatusSchema._$bit$Source) != 0) {
            throw const CodableException('Duplicate field "source"');
          }
          _$v$Source = _$keyed.readString();
          _$seen |= _$TwitterStatusSchema._$flag$Source;
        case _$TwitterStatusSchema._$key$Truncated:
          _$v$Truncated = _$keyed.readBool();
        case _$TwitterStatusSchema._$key$InReplyToStatusId:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$InReplyToStatusId = null;
          } else {
            _$v$InReplyToStatusId = _$keyed.readInt();
          }
        case _$TwitterStatusSchema._$key$InReplyToStatusIdStr:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$InReplyToStatusIdStr = null;
          } else {
            _$v$InReplyToStatusIdStr = _$keyed.readString();
          }
        case _$TwitterStatusSchema._$key$InReplyToUserId:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$InReplyToUserId = null;
          } else {
            _$v$InReplyToUserId = _$keyed.readInt();
          }
        case _$TwitterStatusSchema._$key$InReplyToUserIdStr:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$InReplyToUserIdStr = null;
          } else {
            _$v$InReplyToUserIdStr = _$keyed.readString();
          }
        case _$TwitterStatusSchema._$key$InReplyToScreenName:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$InReplyToScreenName = null;
          } else {
            _$v$InReplyToScreenName = _$keyed.readString();
          }
        case _$TwitterStatusSchema._$key$User:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$User = null;
          } else {
            _$v$User = const TwitterUserCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        case _$TwitterStatusSchema._$key$RetweetCount:
          _$v$RetweetCount = _$keyed.readInt();
        case _$TwitterStatusSchema._$key$FavoriteCount:
          _$v$FavoriteCount = _$keyed.readInt();
        case _$TwitterStatusSchema._$key$Entities:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$Entities = null;
          } else {
            _$v$Entities = const TwitterEntitiesCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        case _$TwitterStatusSchema._$key$Favorited:
          _$v$Favorited = _$keyed.readBool();
        case _$TwitterStatusSchema._$key$Retweeted:
          _$v$Retweeted = _$keyed.readBool();
        case _$TwitterStatusSchema._$key$PossiblySensitive:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$PossiblySensitive = null;
          } else {
            _$v$PossiblySensitive = _$keyed.readBool();
          }
        case _$TwitterStatusSchema._$key$Lang:
          _$v$Lang = _$keyed.readString();
        case _$TwitterStatusSchema._$key$RetweetedStatus:
          if (_$keyed.isNextNull()) {
            _$keyed.readNull();
            _$v$RetweetedStatus = null;
          } else {
            _$v$RetweetedStatus = const TwitterStatusCodable().decode(
              _$keyed.nestedDecoder(),
            );
          }
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return TwitterStatus(
      metadata: _$v$Metadata,
      createdAt: _$v$CreatedAt!,
      id: _$v$Id!,
      idStr: _$v$IdStr!,
      text: _$v$Text!,
      source: _$v$Source!,
      truncated: _$v$Truncated,
      inReplyToStatusId: _$v$InReplyToStatusId,
      inReplyToStatusIdStr: _$v$InReplyToStatusIdStr,
      inReplyToUserId: _$v$InReplyToUserId,
      inReplyToUserIdStr: _$v$InReplyToUserIdStr,
      inReplyToScreenName: _$v$InReplyToScreenName,
      user: _$v$User,
      retweetCount: _$v$RetweetCount,
      favoriteCount: _$v$FavoriteCount,
      entities: _$v$Entities,
      favorited: _$v$Favorited,
      retweeted: _$v$Retweeted,
      possiblySensitive: _$v$PossiblySensitive,
      lang: _$v$Lang,
      retweetedStatus: _$v$RetweetedStatus,
    );
  }

  @override
  int encodedFieldCount(TwitterStatus _$instance) {
    var _$count = 11;
    if (_$instance.metadata != null) _$count++;
    if (_$instance.inReplyToStatusId != null) _$count++;
    if (_$instance.inReplyToStatusIdStr != null) _$count++;
    if (_$instance.inReplyToUserId != null) _$count++;
    if (_$instance.inReplyToUserIdStr != null) _$count++;
    if (_$instance.inReplyToScreenName != null) _$count++;
    if (_$instance.user != null) _$count++;
    if (_$instance.entities != null) _$count++;
    if (_$instance.possiblySensitive != null) _$count++;
    if (_$instance.retweetedStatus != null) _$count++;
    return _$count;
  }

  @override
  void encodeFields(TwitterStatus _$instance, KeyedEncoder _$keyed) {
    final _$v$Metadata = _$instance.metadata;
    if (_$v$Metadata != null) {
      _$keyed.encodeValue(
        _$TwitterStatusSchema._$name$Metadata,
        _$v$Metadata,
        const TwitterMetadataCodable(),
      );
    }
    _$keyed.encodeString(
      _$TwitterStatusSchema._$name$CreatedAt,
      _$instance.createdAt,
    );
    _$keyed.encodeInt(_$TwitterStatusSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(_$TwitterStatusSchema._$name$IdStr, _$instance.idStr);
    _$keyed.encodeString(_$TwitterStatusSchema._$name$Text, _$instance.text);
    _$keyed.encodeString(
      _$TwitterStatusSchema._$name$Source,
      _$instance.source,
    );
    _$keyed.encodeBool(
      _$TwitterStatusSchema._$name$Truncated,
      _$instance.truncated,
    );
    final _$v$InReplyToStatusId = _$instance.inReplyToStatusId;
    if (_$v$InReplyToStatusId != null) {
      _$keyed.encodeInt(
        _$TwitterStatusSchema._$name$InReplyToStatusId,
        _$v$InReplyToStatusId,
      );
    }
    final _$v$InReplyToStatusIdStr = _$instance.inReplyToStatusIdStr;
    if (_$v$InReplyToStatusIdStr != null) {
      _$keyed.encodeString(
        _$TwitterStatusSchema._$name$InReplyToStatusIdStr,
        _$v$InReplyToStatusIdStr,
      );
    }
    final _$v$InReplyToUserId = _$instance.inReplyToUserId;
    if (_$v$InReplyToUserId != null) {
      _$keyed.encodeInt(
        _$TwitterStatusSchema._$name$InReplyToUserId,
        _$v$InReplyToUserId,
      );
    }
    final _$v$InReplyToUserIdStr = _$instance.inReplyToUserIdStr;
    if (_$v$InReplyToUserIdStr != null) {
      _$keyed.encodeString(
        _$TwitterStatusSchema._$name$InReplyToUserIdStr,
        _$v$InReplyToUserIdStr,
      );
    }
    final _$v$InReplyToScreenName = _$instance.inReplyToScreenName;
    if (_$v$InReplyToScreenName != null) {
      _$keyed.encodeString(
        _$TwitterStatusSchema._$name$InReplyToScreenName,
        _$v$InReplyToScreenName,
      );
    }
    final _$v$User = _$instance.user;
    if (_$v$User != null) {
      _$keyed.encodeValue(
        _$TwitterStatusSchema._$name$User,
        _$v$User,
        const TwitterUserCodable(),
      );
    }
    _$keyed.encodeInt(
      _$TwitterStatusSchema._$name$RetweetCount,
      _$instance.retweetCount,
    );
    _$keyed.encodeInt(
      _$TwitterStatusSchema._$name$FavoriteCount,
      _$instance.favoriteCount,
    );
    final _$v$Entities = _$instance.entities;
    if (_$v$Entities != null) {
      _$keyed.encodeValue(
        _$TwitterStatusSchema._$name$Entities,
        _$v$Entities,
        const TwitterEntitiesCodable(),
      );
    }
    _$keyed.encodeBool(
      _$TwitterStatusSchema._$name$Favorited,
      _$instance.favorited,
    );
    _$keyed.encodeBool(
      _$TwitterStatusSchema._$name$Retweeted,
      _$instance.retweeted,
    );
    final _$v$PossiblySensitive = _$instance.possiblySensitive;
    if (_$v$PossiblySensitive != null) {
      _$keyed.encodeBool(
        _$TwitterStatusSchema._$name$PossiblySensitive,
        _$v$PossiblySensitive,
      );
    }
    _$keyed.encodeString(_$TwitterStatusSchema._$name$Lang, _$instance.lang);
    final _$v$RetweetedStatus = _$instance.retweetedStatus;
    if (_$v$RetweetedStatus != null) {
      _$keyed.encodeValue(
        _$TwitterStatusSchema._$name$RetweetedStatus,
        _$v$RetweetedStatus,
        const TwitterStatusCodable(),
      );
    }
  }

  @override
  void encode(TwitterStatus _$instance, Encoder _$encoder) {
    var _$count = 11;
    final _$v$Metadata = _$instance.metadata;
    if (_$v$Metadata != null) _$count++;
    final _$v$InReplyToStatusId = _$instance.inReplyToStatusId;
    if (_$v$InReplyToStatusId != null) _$count++;
    final _$v$InReplyToStatusIdStr = _$instance.inReplyToStatusIdStr;
    if (_$v$InReplyToStatusIdStr != null) _$count++;
    final _$v$InReplyToUserId = _$instance.inReplyToUserId;
    if (_$v$InReplyToUserId != null) _$count++;
    final _$v$InReplyToUserIdStr = _$instance.inReplyToUserIdStr;
    if (_$v$InReplyToUserIdStr != null) _$count++;
    final _$v$InReplyToScreenName = _$instance.inReplyToScreenName;
    if (_$v$InReplyToScreenName != null) _$count++;
    final _$v$User = _$instance.user;
    if (_$v$User != null) _$count++;
    final _$v$Entities = _$instance.entities;
    if (_$v$Entities != null) _$count++;
    final _$v$PossiblySensitive = _$instance.possiblySensitive;
    if (_$v$PossiblySensitive != null) _$count++;
    final _$v$RetweetedStatus = _$instance.retweetedStatus;
    if (_$v$RetweetedStatus != null) _$count++;
    final _$keyed = _$encoder.keyed(length: _$count);
    if (_$v$Metadata != null) {
      _$keyed.encodeValue(
        _$TwitterStatusSchema._$name$Metadata,
        _$v$Metadata,
        const TwitterMetadataCodable(),
      );
    }
    _$keyed.encodeString(
      _$TwitterStatusSchema._$name$CreatedAt,
      _$instance.createdAt,
    );
    _$keyed.encodeInt(_$TwitterStatusSchema._$name$Id, _$instance.id);
    _$keyed.encodeString(_$TwitterStatusSchema._$name$IdStr, _$instance.idStr);
    _$keyed.encodeString(_$TwitterStatusSchema._$name$Text, _$instance.text);
    _$keyed.encodeString(
      _$TwitterStatusSchema._$name$Source,
      _$instance.source,
    );
    _$keyed.encodeBool(
      _$TwitterStatusSchema._$name$Truncated,
      _$instance.truncated,
    );
    if (_$v$InReplyToStatusId != null) {
      _$keyed.encodeInt(
        _$TwitterStatusSchema._$name$InReplyToStatusId,
        _$v$InReplyToStatusId,
      );
    }
    if (_$v$InReplyToStatusIdStr != null) {
      _$keyed.encodeString(
        _$TwitterStatusSchema._$name$InReplyToStatusIdStr,
        _$v$InReplyToStatusIdStr,
      );
    }
    if (_$v$InReplyToUserId != null) {
      _$keyed.encodeInt(
        _$TwitterStatusSchema._$name$InReplyToUserId,
        _$v$InReplyToUserId,
      );
    }
    if (_$v$InReplyToUserIdStr != null) {
      _$keyed.encodeString(
        _$TwitterStatusSchema._$name$InReplyToUserIdStr,
        _$v$InReplyToUserIdStr,
      );
    }
    if (_$v$InReplyToScreenName != null) {
      _$keyed.encodeString(
        _$TwitterStatusSchema._$name$InReplyToScreenName,
        _$v$InReplyToScreenName,
      );
    }
    if (_$v$User != null) {
      _$keyed.encodeValue(
        _$TwitterStatusSchema._$name$User,
        _$v$User,
        const TwitterUserCodable(),
      );
    }
    _$keyed.encodeInt(
      _$TwitterStatusSchema._$name$RetweetCount,
      _$instance.retweetCount,
    );
    _$keyed.encodeInt(
      _$TwitterStatusSchema._$name$FavoriteCount,
      _$instance.favoriteCount,
    );
    if (_$v$Entities != null) {
      _$keyed.encodeValue(
        _$TwitterStatusSchema._$name$Entities,
        _$v$Entities,
        const TwitterEntitiesCodable(),
      );
    }
    _$keyed.encodeBool(
      _$TwitterStatusSchema._$name$Favorited,
      _$instance.favorited,
    );
    _$keyed.encodeBool(
      _$TwitterStatusSchema._$name$Retweeted,
      _$instance.retweeted,
    );
    if (_$v$PossiblySensitive != null) {
      _$keyed.encodeBool(
        _$TwitterStatusSchema._$name$PossiblySensitive,
        _$v$PossiblySensitive,
      );
    }
    _$keyed.encodeString(_$TwitterStatusSchema._$name$Lang, _$instance.lang);
    if (_$v$RetweetedStatus != null) {
      _$keyed.encodeValue(
        _$TwitterStatusSchema._$name$RetweetedStatus,
        _$v$RetweetedStatus,
        const TwitterStatusCodable(),
      );
    }
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TwitterSearchMetadata
// =============================================================================
extension type const _$TwitterSearchMetadataSchema(int _value) {
  // String Name Constants
  static const String _$name$CompletedIn = 'completed_in';
  static const String _$name$MaxId = 'max_id';
  static const String _$name$MaxIdStr = 'max_id_str';
  static const String _$name$NextResults = 'next_results';
  static const String _$name$Query = 'query';
  static const String _$name$RefreshUrl = 'refresh_url';
  static const String _$name$Count = 'count';
  static const String _$name$SinceId = 'since_id';
  static const String _$name$SinceIdStr = 'since_id_str';

  // Key Indices for selectKeyIndex()
  static const int _$key$CompletedIn = 0;
  static const int _$key$MaxId = 1;
  static const int _$key$MaxIdStr = 2;
  static const int _$key$NextResults = 3;
  static const int _$key$Query = 4;
  static const int _$key$RefreshUrl = 5;
  static const int _$key$Count = 6;
  static const int _$key$SinceId = 7;
  static const int _$key$SinceIdStr = 8;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TwitterSearchMetadataSchema._$name$CompletedIn,
    _$TwitterSearchMetadataSchema._$name$MaxId,
    _$TwitterSearchMetadataSchema._$name$MaxIdStr,
    _$TwitterSearchMetadataSchema._$name$NextResults,
    _$TwitterSearchMetadataSchema._$name$Query,
    _$TwitterSearchMetadataSchema._$name$RefreshUrl,
    _$TwitterSearchMetadataSchema._$name$Count,
    _$TwitterSearchMetadataSchema._$name$SinceId,
    _$TwitterSearchMetadataSchema._$name$SinceIdStr,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TwitterSearchMetadataSchema _$none =
      _$TwitterSearchMetadataSchema(0);
  static const int _$bit$CompletedIn = 1 << 0;
  static const _$TwitterSearchMetadataSchema _$flag$CompletedIn =
      _$TwitterSearchMetadataSchema(_$bit$CompletedIn);
  static const int _$bit$MaxId = 1 << 1;
  static const _$TwitterSearchMetadataSchema _$flag$MaxId =
      _$TwitterSearchMetadataSchema(_$bit$MaxId);
  static const int _$bit$MaxIdStr = 1 << 2;
  static const _$TwitterSearchMetadataSchema _$flag$MaxIdStr =
      _$TwitterSearchMetadataSchema(_$bit$MaxIdStr);
  static const int _$bit$Query = 1 << 3;
  static const _$TwitterSearchMetadataSchema _$flag$Query =
      _$TwitterSearchMetadataSchema(_$bit$Query);
  static const int _$bit$Count = 1 << 4;
  static const _$TwitterSearchMetadataSchema _$flag$Count =
      _$TwitterSearchMetadataSchema(_$bit$Count);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TwitterSearchMetadataSchema _$golden =
      _$TwitterSearchMetadataSchema(
        _$bit$CompletedIn |
            _$bit$MaxId |
            _$bit$MaxIdStr |
            _$bit$Query |
            _$bit$Count,
      );

  @pragma('vm:prefer-inline')
  _$TwitterSearchMetadataSchema operator |(
    _$TwitterSearchMetadataSchema other,
  ) => _$TwitterSearchMetadataSchema(_value | other._value);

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
    if ((_value & _$bit$CompletedIn) == 0) {
      _$missing.add(_$name$CompletedIn);
    }
    if ((_value & _$bit$MaxId) == 0) {
      _$missing.add(_$name$MaxId);
    }
    if ((_value & _$bit$MaxIdStr) == 0) {
      _$missing.add(_$name$MaxIdStr);
    }
    if ((_value & _$bit$Query) == 0) {
      _$missing.add(_$name$Query);
    }
    if ((_value & _$bit$Count) == 0) {
      _$missing.add(_$name$Count);
    }
    throw CodableException(
      'Missing required fields for TwitterSearchMetadata: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for TwitterSearchMetadata
// =============================================================================
final class TwitterSearchMetadataCodable
    implements KeyedCodable<TwitterSearchMetadata> {
  const TwitterSearchMetadataCodable();

  @override
  TwitterSearchMetadata decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TwitterSearchMetadataSchema._$keyOptions,
    );

    double? _$v$CompletedIn;
    int? _$v$MaxId;
    String? _$v$MaxIdStr;
    String _$v$NextResults = '';
    String? _$v$Query;
    String _$v$RefreshUrl = '';
    int? _$v$Count;
    int _$v$SinceId = 0;
    String _$v$SinceIdStr = '0';
    var _$seen = _$TwitterSearchMetadataSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(
        _$TwitterSearchMetadataSchema._$keyOptions,
      )) {
        case _$TwitterSearchMetadataSchema._$key$CompletedIn:
          if ((_$seen._value &
                  _$TwitterSearchMetadataSchema._$bit$CompletedIn) !=
              0) {
            throw const CodableException('Duplicate field "completed_in"');
          }
          _$v$CompletedIn = _$keyed.readDouble();
          _$seen |= _$TwitterSearchMetadataSchema._$flag$CompletedIn;
        case _$TwitterSearchMetadataSchema._$key$MaxId:
          if ((_$seen._value & _$TwitterSearchMetadataSchema._$bit$MaxId) !=
              0) {
            throw const CodableException('Duplicate field "max_id"');
          }
          _$v$MaxId = _$keyed.readInt();
          _$seen |= _$TwitterSearchMetadataSchema._$flag$MaxId;
        case _$TwitterSearchMetadataSchema._$key$MaxIdStr:
          if ((_$seen._value & _$TwitterSearchMetadataSchema._$bit$MaxIdStr) !=
              0) {
            throw const CodableException('Duplicate field "max_id_str"');
          }
          _$v$MaxIdStr = _$keyed.readString();
          _$seen |= _$TwitterSearchMetadataSchema._$flag$MaxIdStr;
        case _$TwitterSearchMetadataSchema._$key$NextResults:
          _$v$NextResults = _$keyed.readString();
        case _$TwitterSearchMetadataSchema._$key$Query:
          if ((_$seen._value & _$TwitterSearchMetadataSchema._$bit$Query) !=
              0) {
            throw const CodableException('Duplicate field "query"');
          }
          _$v$Query = _$keyed.readString();
          _$seen |= _$TwitterSearchMetadataSchema._$flag$Query;
        case _$TwitterSearchMetadataSchema._$key$RefreshUrl:
          _$v$RefreshUrl = _$keyed.readString();
        case _$TwitterSearchMetadataSchema._$key$Count:
          if ((_$seen._value & _$TwitterSearchMetadataSchema._$bit$Count) !=
              0) {
            throw const CodableException('Duplicate field "count"');
          }
          _$v$Count = _$keyed.readInt();
          _$seen |= _$TwitterSearchMetadataSchema._$flag$Count;
        case _$TwitterSearchMetadataSchema._$key$SinceId:
          _$v$SinceId = _$keyed.readInt();
        case _$TwitterSearchMetadataSchema._$key$SinceIdStr:
          _$v$SinceIdStr = _$keyed.readString();
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return TwitterSearchMetadata(
      completedIn: _$v$CompletedIn!,
      maxId: _$v$MaxId!,
      maxIdStr: _$v$MaxIdStr!,
      nextResults: _$v$NextResults,
      query: _$v$Query!,
      refreshUrl: _$v$RefreshUrl,
      count: _$v$Count!,
      sinceId: _$v$SinceId,
      sinceIdStr: _$v$SinceIdStr,
    );
  }

  @override
  int encodedFieldCount(TwitterSearchMetadata _$instance) => 9;

  @override
  void encodeFields(TwitterSearchMetadata _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeDouble(
      _$TwitterSearchMetadataSchema._$name$CompletedIn,
      _$instance.completedIn,
    );
    _$keyed.encodeInt(
      _$TwitterSearchMetadataSchema._$name$MaxId,
      _$instance.maxId,
    );
    _$keyed.encodeString(
      _$TwitterSearchMetadataSchema._$name$MaxIdStr,
      _$instance.maxIdStr,
    );
    _$keyed.encodeString(
      _$TwitterSearchMetadataSchema._$name$NextResults,
      _$instance.nextResults,
    );
    _$keyed.encodeString(
      _$TwitterSearchMetadataSchema._$name$Query,
      _$instance.query,
    );
    _$keyed.encodeString(
      _$TwitterSearchMetadataSchema._$name$RefreshUrl,
      _$instance.refreshUrl,
    );
    _$keyed.encodeInt(
      _$TwitterSearchMetadataSchema._$name$Count,
      _$instance.count,
    );
    _$keyed.encodeInt(
      _$TwitterSearchMetadataSchema._$name$SinceId,
      _$instance.sinceId,
    );
    _$keyed.encodeString(
      _$TwitterSearchMetadataSchema._$name$SinceIdStr,
      _$instance.sinceIdStr,
    );
  }

  @override
  void encode(TwitterSearchMetadata _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 9));
  }
}

// =============================================================================
// 1. Unified Schema Descriptor for TwitterResponse
// =============================================================================
extension type const _$TwitterResponseSchema(int _value) {
  // String Name Constants
  static const String _$name$Statuses = 'statuses';
  static const String _$name$SearchMetadata = 'search_metadata';

  // Key Indices for selectKeyIndex()
  static const int _$key$Statuses = 0;
  static const int _$key$SearchMetadata = 1;

  // KeyOptions Table
  static final KeyOptions _$keyOptions = KeyOptions.of(const [
    _$TwitterResponseSchema._$name$Statuses,
    _$TwitterResponseSchema._$name$SearchMetadata,
  ]);

  // Bitmask Flags strictly for Required Fields
  static const _$TwitterResponseSchema _$none = _$TwitterResponseSchema(0);
  static const int _$bit$SearchMetadata = 1 << 0;
  static const _$TwitterResponseSchema _$flag$SearchMetadata =
      _$TwitterResponseSchema(_$bit$SearchMetadata);

  // Combined Golden Bitmask for fast single-instruction check
  static const _$TwitterResponseSchema _$golden = _$TwitterResponseSchema(
    _$bit$SearchMetadata,
  );

  @pragma('vm:prefer-inline')
  _$TwitterResponseSchema operator |(_$TwitterResponseSchema other) =>
      _$TwitterResponseSchema(_value | other._value);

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
    if ((_value & _$bit$SearchMetadata) == 0) {
      _$missing.add(_$name$SearchMetadata);
    }
    throw CodableException(
      'Missing required fields for TwitterResponse: ${_$missing.join(", ")}',
    );
  }
}

// =============================================================================
// 2. Companion Codable for TwitterResponse
// =============================================================================
final class TwitterResponseCodable implements KeyedCodable<TwitterResponse> {
  const TwitterResponseCodable();

  @override
  TwitterResponse decode(Decoder _$decoder) {
    final _$keyed = _$decoder.keyed(
      options: _$TwitterResponseSchema._$keyOptions,
    );

    List<TwitterStatus> _$v$Statuses = const [];
    TwitterSearchMetadata? _$v$SearchMetadata;
    var _$seen = _$TwitterResponseSchema._$none;

    while (_$keyed.moveNextKey()) {
      switch (_$keyed.selectKeyIndex(_$TwitterResponseSchema._$keyOptions)) {
        case _$TwitterResponseSchema._$key$Statuses:
          _$v$Statuses = const TwitterStatusCodable().decodeList(
            _$keyed.nestedDecoder(),
          );
        case _$TwitterResponseSchema._$key$SearchMetadata:
          if ((_$seen._value & _$TwitterResponseSchema._$bit$SearchMetadata) !=
              0) {
            throw const CodableException('Duplicate field "search_metadata"');
          }
          _$v$SearchMetadata = const TwitterSearchMetadataCodable().decode(
            _$keyed.nestedDecoder(),
          );
          _$seen |= _$TwitterResponseSchema._$flag$SearchMetadata;
        default:
          _$keyed.skipValue();
      }
    }

    // Inlined fast-path check
    _$seen._$validate();

    return TwitterResponse(
      statuses: _$v$Statuses,
      searchMetadata: _$v$SearchMetadata!,
    );
  }

  @override
  int encodedFieldCount(TwitterResponse _$instance) => 2;

  @override
  void encodeFields(TwitterResponse _$instance, KeyedEncoder _$keyed) {
    _$keyed.encodeList(
      _$TwitterResponseSchema._$name$Statuses,
      _$instance.statuses,
      const TwitterStatusCodable(),
    );
    _$keyed.encodeValue(
      _$TwitterResponseSchema._$name$SearchMetadata,
      _$instance.searchMetadata,
      const TwitterSearchMetadataCodable(),
    );
  }

  @override
  void encode(TwitterResponse _$instance, Encoder _$encoder) {
    encodeFields(_$instance, _$encoder.keyed(length: 2));
  }
}
