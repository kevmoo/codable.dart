// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:codable/codable.dart';
import 'package:source_helper/source_helper.dart';

import 'utils.dart';

/// Categories of types supported by `package:codable_builder`.
enum TypeCategory {
  primitiveInt,
  primitiveDouble,
  primitiveNum,
  primitiveString,
  primitiveBool,
  dateTime,
  uri,
  jsonValue,
  enumType,
  list,
  set,
  map,
  nestedCodable,
  typeParameter,
  custom,
  unknown,
}

/// Metadata descriptor for a constructor parameter and class field.
final class FieldDescriptor {
  /// The parameter identifier in Dart.
  final String name;

  /// The JSON wire name.
  final String wireName;

  /// Alternative JSON wire names accepted during decoding.
  final List<String> aliases;

  /// The analyzer DartType of this field.
  final DartType type;

  /// The classified high-level type category.
  final TypeCategory category;

  /// The underlying native type category (ignoring custom codecs).
  final TypeCategory nativeCategory;

  /// Whether this parameter is positional in the primary constructor.
  final bool isPositional;

  /// Whether this parameter is named in the primary constructor.
  final bool isNamed;

  /// Whether this parameter is required (non-optional positional or required
  /// named).
  final bool isRequired;

  /// Whether the field is nullable (`T?` or `dynamic`).
  final bool isNullable;

  /// Whether the field type may evaluate to `null` at runtime (either
  /// explicitly nullable `T?` or an unbounded/nullable-bounded type parameter
  /// `T`).
  final bool isPotentiallyNullable;

  /// Whether a default value is defined.
  final bool hasDefaultValue;

  /// The source code representation of the default value.
  final String? defaultValueCode;

  /// Whether this field is ignored during serialization/deserialization.
  final bool ignore;

  /// Effective `includeIfNull` policy for encoding `null` values on this field.
  ///
  /// Resolved in priority order:
  /// 1. Explicit `@CodableKey(includeIfNull: ...)`.
  /// 2. `true` when nullable with a non-null default value (preserving `null`
  ///    on roundtrip instead of resurrecting the default).
  /// 3. Class-level `@GenerateCodable(includeIfNull: ...)` (default `false`).
  final bool includeIfNull;

  /// Whether this field is backed by a stored `final` instance field (not a
  /// mutable `var`, `late`, `external`, `abstract`, or computed getter),
  /// allowing `encode` to delegate to `encodedFieldCount` + `encodeFields`
  /// without double-invoking side-effecting or mutating getters.
  final bool isStoredFinalField;

  /// Revived custom decoder expression (e.g. `const ZipCodeDecoder()`).
  final String? customDecoderCode;

  /// Revived custom encoder expression (e.g. `const ZipCodeDecoder()`).
  final String? customEncoderCode;

  /// Element type for collections (`List<T>`, `Set<T>`).
  final DartType? elementType;

  /// Key type for maps (`Map<K, V>`).
  final DartType? mapKeyType;

  /// Value type for maps (`Map<K, V>`).
  final DartType? mapValueType;

  /// Known enum constant names if this field is an enum.
  final List<String>? enumConstants;

  /// Bitmask bit index for required-field golden mask validation.
  final int? reqBitIndex;

  /// Index in the static `KeyOptions` table.
  final int keyIndex;

  /// Indices of aliases in the static `KeyOptions` table.
  final List<int> aliasIndices;

  /// Disambiguated PascalCase identifier suffix for `_$Schema` field constants.
  final String schemaSuffix;

  /// Disambiguated PascalCase identifier suffixes for `_$Schema` alias
  /// constants.
  final List<String> aliasSchemaSuffixes;

  FieldDescriptor({
    required this.name,
    required this.wireName,
    required this.aliases,
    required this.type,
    required this.category,
    TypeCategory? nativeCategory,
    required this.isPositional,
    required this.isNamed,
    required this.isRequired,
    required this.isNullable,
    bool? isPotentiallyNullable,
    required this.hasDefaultValue,
    this.defaultValueCode,
    required this.ignore,
    this.includeIfNull = false,
    this.isStoredFinalField = false,
    this.customDecoderCode,
    this.customEncoderCode,
    this.elementType,
    this.mapKeyType,
    this.mapValueType,
    this.enumConstants,
    this.reqBitIndex,
    required this.keyIndex,
    required this.aliasIndices,
    String? schemaSuffix,
    List<String>? aliasSchemaSuffixes,
  }) : nativeCategory = nativeCategory ?? category,
       isPotentiallyNullable = isPotentiallyNullable ?? isNullable,
       schemaSuffix = schemaSuffix ?? toSafeIdentifierSuffix(name),
       aliasSchemaSuffixes =
           aliasSchemaSuffixes ??
           [
             for (final alias in aliases)
               '${schemaSuffix ?? toSafeIdentifierSuffix(name)}'
                   '${toSafeIdentifierSuffix(alias)}',
           ];

  /// Whether this field is a type parameter without an explicit `?` suffix
  /// whose bound still permits `null` (e.g. `final T data` on `Envelope<T>`).
  bool get isUnboundedTypeParameter =>
      !isNullable &&
      isPotentiallyNullable &&
      (category == TypeCategory.typeParameter ||
          (category == TypeCategory.custom &&
              nativeCategory == TypeCategory.typeParameter));

  /// Whether this field participates in golden mask validation.
  bool get participatesInGoldenMask =>
      !ignore &&
      isRequired &&
      !isNullable &&
      !hasDefaultValue &&
      reqBitIndex != null;
}

/// Metadata descriptor for a class type parameter on a generic
/// `@GenerateCodable` model.
final class TypeParameterDescriptor {
  /// The analyzer [TypeParameterElement].
  final TypeParameterElement element;

  /// The type parameter identifier (e.g. `T`).
  final String name;

  /// Private codec field identifier on the generated companion class (e.g.
  /// `_$t`).
  final String codecFieldName;

  const TypeParameterDescriptor({
    required this.element,
    required this.name,
    required this.codecFieldName,
  });
}

/// Metadata descriptor for a concrete subtype of a polymorphic
/// `@GenerateCodable` base class.
final class PolymorphicSubtypeDescriptor {
  /// The concrete subtype's [ClassElement].
  final ClassElement element;

  /// The concrete subtype's simple class name (e.g. `Car`).
  final String className;

  /// Wire string value written/matched under `discriminatorKey` (e.g. `'car'`).
  final String discriminatorValue;

  /// Disambiguated PascalCase identifier suffix for `_$Schema` constants.
  final String schemaSuffix;

  /// Type arguments passed to [className] in terms of the polymorphic base
  /// class's type parameters (e.g. `[T]` for `Ok<T> extends Result<T>`, or
  /// empty for `Err extends Result<Never>`).
  final List<DartType> typeArguments;

  final String? _renderedTypeCode;

  const PolymorphicSubtypeDescriptor({
    required this.element,
    required this.className,
    required this.discriminatorValue,
    required this.schemaSuffix,
    this.typeArguments = const [],
    String? instantiatedTypeCode,
  }) : _renderedTypeCode = instantiatedTypeCode;

  /// Type application suffix (`''` or `'<T>'`).
  String get typeArgsCode => typeArguments.isEmpty
      ? ''
      : '<${typeArguments.map((t) => t.getDisplayString()).join(', ')}>';

  /// Instantiated Dart type name valid in the polymorphic base's library
  /// (e.g. `Car`, `models.Car`, or `Ok<T>`).
  String get instantiatedTypeCode =>
      _renderedTypeCode ?? '$className$typeArgsCode';
}

/// Metadata descriptor for a `@GenerateCodable` annotated class.
final class ModelDescriptor {
  /// The analyzer [ClassElement].
  final ClassElement element;

  /// The Dart class name (without type parameters).
  final String className;

  /// Whether to generate encoder method.
  final bool createEncoder;

  /// Whether to generate decoder method.
  final bool createDecoder;

  /// Field renaming convention.
  final FieldRename fieldRename;

  /// Class-level default for encoding nullable fields with explicit `null`
  /// entries instead of omitting them.
  final bool includeIfNull;

  /// Descriptors for all constructor parameters.
  final List<FieldDescriptor> fields;

  /// Descriptors for required fields participating in golden mask.
  final List<FieldDescriptor> requiredFields;

  /// All registered keys in the pre-compiled `KeyOptions` table.
  final List<String> allOptionsKeys;

  /// Whether the selected primary constructor is `const`.
  final bool isConstConstructor;

  /// Selected constructor name (`''` for the unnamed constructor, or the
  /// named identifier such as `'create'` for `MyClass.create`).
  final String constructorName;

  /// Declared type parameters on a generic `@GenerateCodable` model.
  final List<TypeParameterDescriptor> typeParameters;

  /// Wire property name used as subtype discriminator when this model is a
  /// polymorphic base class, or `null` for concrete models.
  final String? discriminatorKey;

  /// Registered concrete subtypes when [isPolymorphic] is `true`.
  final List<PolymorphicSubtypeDescriptor> polymorphicSubtypes;

  /// Whether [element] is an exhaustively sealed Dart class hierarchy.
  final bool isSealed;

  /// Enum `KeyOptions` tables lazily registered by decoder/closure codegen,
  /// keyed by canonical [EnumElement].
  final List<({String name, String label, List<String> constants})>
  enumKeyOptions = [];

  final Map<EnumElement, String> _enumKeyOptionsRefByElement = {};
  final Set<String> _usedEnumOptionSuffixes = {};

  /// Closed non-`const` codec expressions hoisted to `static final` fields on
  /// `_$<Model>Schema`.
  final List<({String name, String typeCode, String exprCode})> closedCodecs =
      [];

  final Map<String, String> _closedCodecRefByKey = {};

  /// Type parameter declaration clause (`''` or `'<T, U extends num>'`).
  final String typeParamsDeclaration;

  /// Type argument application clause (`''` or `'<T, U>'`).
  final String typeArgsApplication;

  ModelDescriptor({
    required this.element,
    required this.className,
    required this.createEncoder,
    required this.createDecoder,
    required this.fieldRename,
    this.includeIfNull = false,
    required this.fields,
    required this.requiredFields,
    required this.allOptionsKeys,
    this.isConstConstructor = false,
    this.constructorName = '',
    this.typeParameters = const [],
    this.discriminatorKey,
    this.polymorphicSubtypes = const [],
    this.isSealed = false,
  }) : typeParamsDeclaration = typeParameters.isEmpty
           ? ''
           : typeParameterListCode(
               element,
               withBounds: true,
               library: element.library,
               onUnresolvable: (e) =>
                   throwUnresolvableElement(e, element.library),
             ),
       typeArgsApplication = typeParameters.isEmpty
           ? ''
           : typeParameterListCode(element, withBounds: false);

  /// Whether this class declares generic type parameters.
  bool get isGeneric => typeParameters.isNotEmpty;

  /// Whether this class is a polymorphic discriminator base class.
  bool get isPolymorphic => discriminatorKey != null;

  /// Instantiated class name (`Point` or `Envelope<T>`).
  String get instantiatedClassName => '$className$typeArgsApplication';

  /// Constructor invocation target (`Point`, `Envelope<T>`, or
  /// `NamedModel.create`).
  String get constructorInvocationTarget => constructorName.isEmpty
      ? instantiatedClassName
      : '$instantiatedClassName.$constructorName';

  /// Looks up the companion codec field name (e.g. `_$t`) for [paramElement].
  String? codecFieldFor(Element? paramElement) {
    if (paramElement == null) return null;
    final target = paramElement.baseElement;
    for (final tp in typeParameters) {
      if (tp.element.baseElement == target) {
        return tp.codecFieldName;
      }
    }
    return null;
  }

  /// Registers or deduplicates a static `KeyOptions` table for [enumElement]
  /// on `_$<Model>Schema` and returns its static field reference.
  String registerEnumKeyOptions(EnumElement enumElement) {
    final canonical = enumElement.baseElement as EnumElement;
    final existing = _enumKeyOptionsRefByElement[canonical];
    if (existing != null) return existing;
    final enumName = canonical.name ?? 'Enum';
    final suffix = allocateUniqueSuffix(
      toSafeIdentifierSuffix(enumName),
      _usedEnumOptionSuffixes,
    );
    final fieldName = '_\$enum\$$suffix';
    final constants = canonical.fields
        .where((f) => f.isEnumConstant)
        .map((f) => f.name)
        .whereType<String>()
        .toList();
    enumKeyOptions.add((
      name: fieldName,
      label: enumName,
      constants: constants,
    ));
    final ref = '_\$${className}Schema.$fieldName';
    _enumKeyOptionsRefByElement[canonical] = ref;
    return ref;
  }

  /// Registers or deduplicates a closed non-`const` codec expression on
  /// `_$<Model>Schema` and returns its static field reference.
  String registerClosedCodec({
    required String typeCode,
    required String exprCode,
  }) {
    final key = '$typeCode::$exprCode';
    final existing = _closedCodecRefByKey[key];
    if (existing != null) return existing;
    final fieldName = '_\$codec\$${closedCodecs.length}';
    closedCodecs.add((name: fieldName, typeCode: typeCode, exprCode: exprCode));
    final ref = '_\$${className}Schema.$fieldName';
    _closedCodecRefByKey[key] = ref;
    return ref;
  }
}
