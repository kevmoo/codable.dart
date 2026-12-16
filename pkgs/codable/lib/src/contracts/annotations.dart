/// Metadata annotations for code generation and schema customization.
library;

import 'package:meta/meta_meta.dart';

/// Metadata annotation designating a class for `codable_builder` code
/// generation.
@Target({TargetKind.classType})
final class GenerateCodable {
  /// Whether to generate an `encode` implementation on `<Model>Codable`.
  final bool createEncoder;

  /// Whether to generate a `decode` implementation on `<Model>Codable`.
  final bool createDecoder;

  /// Field naming convention for wire keys.
  final FieldRename fieldRename;

  /// Whether nullable fields with a `null` value are encoded as explicit `null`
  /// entries instead of being omitted (defaults to `false`).
  ///
  /// Individual fields can override this default via
  /// [CodableKey.includeIfNull]. Nullable fields with a non-null default value
  /// emit an explicit `null` by default unless `@CodableKey(includeIfNull: false)`
  /// explicitly overrides it.
  final bool includeIfNull;

  /// Wire property name used as the subtype discriminator when annotating a
  /// polymorphic `sealed` or `abstract` base class (defaults to `'type'` on
  /// `sealed` classes or whenever [subtypes] is provided).
  final String? discriminatorKey;

  /// Explicit wire value identifying this concrete subtype under an enclosing
  /// polymorphic base class's [discriminatorKey].
  final String? discriminatorValue;

  /// Explicit list of concrete `@GenerateCodable()` subtype [Type]s for a
  /// polymorphic non-`sealed` `abstract` base class.
  final List<Type>? subtypes;

  /// Creates a [GenerateCodable] annotation instance.
  const GenerateCodable({
    this.createEncoder = true,
    this.createDecoder = true,
    this.fieldRename = FieldRename.none,
    this.includeIfNull = false,
    this.discriminatorKey,
    this.discriminatorValue,
    this.subtypes,
  });
}

/// Global const instance for `@GenerateCodable()`.
const codable = GenerateCodable();

/// Custom configuration for an individual class field or constructor parameter.
@Target({TargetKind.field, TargetKind.parameter, TargetKind.getter})
final class CodableKey {
  /// Explicit wire name override for this key.
  final String? name;

  /// Alternative wire names accepted during deserialization.
  final List<String>? aliases;

  /// Whether to ignore this field during serialization and deserialization.
  final bool ignore;

  /// Custom `Codable` codec instance or type for bidirectional value
  /// conversion.
  final Object? codable;

  /// Custom `Decodable` or `Codable` class instance or type for custom value
  /// conversion.
  final Object? customDecoder;

  /// Custom `Encodable` or `Codable` class instance or type for custom value
  /// serialization.
  final Object? customEncoder;

  /// Default value expression / constant if missing from payload.
  final Object? defaultValue;

  /// Whether this field encodes an explicit `null` entry when its value is
  /// `null`, overriding [GenerateCodable.includeIfNull].
  ///
  /// When `null` (the default), inherits [GenerateCodable.includeIfNull].
  /// Nullable fields with a non-null default value encode explicit `null` by
  /// default unless `@CodableKey(includeIfNull: false)` explicitly overrides it.
  final bool? includeIfNull;

  /// Creates a [CodableKey] annotation instance.
  const CodableKey({
    this.name,
    this.aliases,
    this.ignore = false,
    this.codable,
    this.customDecoder,
    this.customEncoder,
    this.defaultValue,
    this.includeIfNull,
  });
}

/// Field naming conventions for wire keys.
enum FieldRename { none, snake, kebab, pascal, screamingSnake }
