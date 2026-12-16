// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

// #region model
import 'package:codable/codable_json.dart';
import 'package:codable/codable_object.dart';

part 'person_example.g.dart';

@GenerateCodable(fieldRename: FieldRename.snake)
final class Person {
  final String firstName;
  final String lastName;

  @CodableKey(name: 'dob', aliases: ['date_of_birth'])
  final DateTime? dateOfBirth;

  final Uri? homepage;

  @CodableKey(codable: durationCodable)
  final Duration sessionTimeout;

  final Map<String, Object?> metadata;

  @CodableKey(defaultValue: 0)
  final int orderCount;

  @CodableKey(ignore: true)
  final bool isTransient;

  const Person({
    required this.firstName,
    required this.lastName,
    this.dateOfBirth,
    this.homepage,
    this.sessionTimeout = const Duration(minutes: 30),
    this.metadata = const {},
    this.orderCount = 0,
    this.isTransient = false,
  });
}
// #endregion model

// #region include_if_null
@GenerateCodable(includeIfNull: true)
final class PatchProfile {
  final String id;
  final String? nickname; // Encodes `"nickname":null` when null.

  @CodableKey(includeIfNull: false)
  final String? omittedWhenNull; // Omitted when null.

  const PatchProfile({required this.id, this.nickname, this.omittedWhenNull});
}

@codable
final class Preferences {
  // Nullable with a non-null default: emits `"theme":null` when explicitly
  // null so decoding does not resurrect `'system'`.
  final String? theme;

  const Preferences({this.theme = 'system'});
}
// #endregion include_if_null

void main() {
  // #region usage
  final person = Person(
    firstName: 'Ada',
    lastName: 'Lovelace',
    dateOfBirth: DateTime.utc(1815, 12, 10),
    homepage: Uri.parse('https://dart.dev'),
    metadata: const {'role': 'pioneer', 'verified': true},
  );

  // JSON String or UTF-8 bytes via package:codable/codable_json.dart
  final json = const PersonCodable().encodeJson(person);
  final fromJson = const PersonCodable().decodeJson(json);
  final utf8Bytes = const PersonCodable().encodeJsonBytes(person);
  final fromBytes = const PersonCodable().decodeJsonBytes(utf8Bytes);

  // Map<String, Object?> interop via package:codable/codable_object.dart
  final map = const PersonCodable().encodeObject(person);
  final fromMap = const PersonCodable().decodeObject(map);
  // #endregion usage

  print(
    '${fromJson.firstName} ${fromBytes.lastName} '
    '(${fromMap.homepage}, transient: ${fromJson.isTransient})',
  );
  print(const PatchProfileCodable().encodeJson(const PatchProfile(id: 'u1')));
  print(const PreferencesCodable().encodeJson(const Preferences(theme: null)));
}
