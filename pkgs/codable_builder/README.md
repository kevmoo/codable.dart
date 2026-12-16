Source generator (`build_runner`) for
[`package:codable`](https://pub.dev/packages/codable).

Generates single-pass streaming `*Codable` companion classes and pre-compiled
`KeyOptions` schemas for classes annotated with `@codable` or
`@GenerateCodable(...)`.

## Setup

Add `codable` to your `dependencies` and `codable_builder` + `build_runner` to
your `dev_dependencies` in `pubspec.yaml`:

```yaml
dependencies:
  codable: ^2.0.0-wip

dev_dependencies:
  build_runner: ^2.4.0
  codable_builder: ^0.1.0-wip
```

## Usage

Annotate your domain class with `@codable` (or `@GenerateCodable(...)` for
options) and include a `part '<file>.g.dart';` directive. Your domain class
stays completely free of serialization boilerplate:

```dart @example example/person_example.dart#model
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
```

Run `build_runner` to generate `person_example.g.dart`:

```bash
dart run build_runner build
```

Then decode and encode using the generated `const PersonCodable()` companion
with the format extensions from `package:codable/codable_json.dart` or
`package:codable/codable_object.dart`:

```dart @example example/person_example.dart#usage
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
```

## Supported Types & Built-In Stdlib Codecs

`codable_builder` generates direct single-pass encoders and decoders for:

- **Primitives & enums**: `int`, `double`, `num`, `String`, `bool`, and Dart
  `enum`s (matched via pre-compiled `KeyOptions` tables).
- **`dart:typed_data`**: `Uint8List` (binary bytes) plus `Float32List`,
  `Float64List`, and all fixed-width integer lists (`Int8List`..`Uint64List`).
- **Stdlib value types**: `DateTime` (ISO-8601 via `dateTimeCodable`) and `Uri`
  (string via `uriCodable`), top-level and inside `List`, `Set`, and `Map`
  values.
- **Dynamic JSON trees**: `Object?`, `dynamic`, `Map<String, Object?>`,
  `List<Object?>`, and non-nullable `Object` (via `jsonValueCodable`;
  non-nullable `Object` rejects wire `null` with `CodableErrorKind.typeMismatch`
  instead of a raw cast error).
- **Opt-in stdlib codecs**: Pass `durationCodable` / `DurationCodable` (int
  microseconds) or `bigIntCodable` / `BigIntCodable` (decimal string) to
  `@CodableKey(codable: ...)`.
- **Nested & generic `@codable` classes**: Nested models, `List<T>`, `Set<T>`,
  and `Map<K, V>` (both `String`-keyed objects and typed non-`String` keys).

## `includeIfNull` Semantics

By default, nullable fields with a `null` value are omitted when encoding keyed
objects (`@GenerateCodable(includeIfNull: false)`). Resolution priority for each
field is:

1. Explicit `@CodableKey(includeIfNull: true)` or `false` on the field.
2. Nullable fields with a **non-null default value** default to emitting
   explicit `null` (`encodeNull`) so `null` roundtrips cleanly instead of
   silently resurrecting the default value on decode (override with
   `@CodableKey(includeIfNull: false)` if omission is desired).
3. Class-level `@GenerateCodable(includeIfNull: true|false)`.

```dart @example example/person_example.dart#include_if_null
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
```

## Generated Output

For each `@codable` / `@GenerateCodable` class `Model`, `codable_builder` emits:

- `_$ModelSchema` (`extension type const _$ModelSchema(int _value)`) — Unified
  schema descriptor containing wire name constants, key index constants, a
  pre-compiled `KeyOptions` lookup table, enum option tables, and 30-bit
  Smi-safe chunked Golden Masks (`_$validate(...)`) for fast required-field
  verification across VM, Wasm, and JS.
- `final class ModelCodable` (`const ModelCodable()`, or
  `const ModelCodable(this._$t)` for generic `Model<T>`) — Stateless companion
  class implementing `KeyedCodable<Model>` (or `Decodable<Model>` /
  `KeyedEncodable<Model>` when `createEncoder: false` or
  `createDecoder: false`):
  - `Model decode(Decoder decoder)` — Universal streaming `Decoder` method (or
    `MappedDecoder` discriminator dispatch for `sealed` / polymorphic bases).
    List decoding (`decodeList` / `.list`) is inherited via
    `DecodableListExtension`.
  - `int encodedFieldCount(Model instance)` &
    `void encodeFields(Model instance, KeyedEncoder keyed)` — Field-splicing
    hooks used by polymorphic envelopes (`SuperCodable` and generated `sealed`
    companions).
  - `void encode(Model instance, Encoder encoder)` — Delegates in one line to
    `encodeFields(instance, encoder.keyed(length: encodedFieldCount(instance)))`
    when dynamically omitted fields are stored `final` fields, and preserves
    single-read local hoisting for mutable `var` fields or computed getters.

## Generic & Polymorphic Models

- **Generic `@codable` classes**: `class BaseResponse<T>` generates
  `BaseResponseCodable<T>(this._$t)` accepting an inner `Codable<T>` (or
  `Decodable<T>` / `Encodable<T>` when `createEncoder: false` /
  `createDecoder: false`), supporting `.list` and `.nullable` composition.
- **Polymorphic `sealed` & `abstract` hierarchies**: Annotating a `sealed` base
  class with `@GenerateCodable(discriminatorKey: 'type')` (or listing explicit
  concrete classes in `@GenerateCodable(subtypes: [...])`) generates exhaustive
  single-pass discriminator decoding and `1 + subCount` container encoding.

## Migrating from `json_serializable`

- **Incremental `Map<String, Object?>` interop**: Import
  `package:codable/codable_object.dart` and call
  `const UserCodable().decodeObject(jsonMap)` /
  `const UserCodable().encodeObject(user)` to interoperate with existing
  `fromJson`/`toJson` models, platform channels, or Firestore maps while
  migrating models one at a time.
- **Explicit `null` on defaulted non-nullable fields**: Unlike
  `json_serializable` (which treats `{"count": null}` identically to an absent
  key and substitutes the default), `codable_builder` distinguishes absent keys
  (uses default) from explicit `null` on a non-nullable field (throws
  `CodableException`).
- **`includeIfNull` default**: `json_serializable` defaults to
  `includeIfNull: true`; `codable_builder` defaults to `includeIfNull: false`
  (omitting `null` keys) except on nullable fields with a non-null default,
  which emit explicit `null` by default to preserve roundtrip fidelity.

## Annotations Reference

| Annotation                      | Target                     | Options                                                                                                                                                                                                               |
| :------------------------------ | :------------------------- | :-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `@codable` / `@GenerateCodable` | Class                      | `createDecoder` (`true`), `createEncoder` (`true`), `fieldRename` (`FieldRename.none`, `snake`, `kebab`, `pascal`, `screamingSnake`), `includeIfNull` (`false`), `discriminatorKey`, `discriminatorValue`, `subtypes` |
| `@CodableKey()`                 | Field / Parameter / Getter | `name`, `aliases`, `ignore` (`false`), `codable` / `customDecoder` / `customEncoder` (`Codable<T>` / `Decodable<T>` / `Encodable<T>` instance or type), `defaultValue`, `includeIfNull`                               |

See the [`package:codable` documentation](https://pub.dev/packages/codable) for
full details on `JsonCodableDecoder`, `JsonCodableEncoder`, `DartObjectDecoder`,
`DartObjectEncoder`, and implementing custom `Codable<T>` / `Decodable<T>` /
`Encodable<T>` companions.
