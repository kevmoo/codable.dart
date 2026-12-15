// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/nullability_suffix.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:source_gen/source_gen.dart';
import 'package:source_helper/source_helper.dart';

import 'field_descriptor.dart';

/// Reads `(createDecoder, createEncoder)` flags from `@GenerateCodable(...)` on
/// [element], defaulting both to `true`.
(bool createDecoder, bool createEncoder) readCodableFlags(
  ClassElement element,
) {
  final annotation = codableTypeChecker.firstAnnotationOf(element);
  if (annotation == null) return (true, true);
  final reader = ConstantReader(annotation);
  final dec = reader.peek('createDecoder')?.boolValue ?? true;
  final enc = reader.peek('createEncoder')?.boolValue ?? true;
  return (dec, enc);
}

/// Whether [keyType] is a non-nullable `dart:core.String` map key.
bool isStringMapKey(DartType? keyType) =>
    keyType != null &&
    keyType.isDartCoreString &&
    keyType.nullabilitySuffix == NullabilitySuffix.none;

/// Whether [type] is `dart:core.DateTime` (nullable or non-nullable).
bool isDartCoreDateTime(DartType type) =>
    type is InterfaceType &&
    type.element.name == 'DateTime' &&
    type.element.library.isDartCore;

/// Whether [type] is `dart:core.Uri` (nullable or non-nullable).
bool isDartCoreUri(DartType type) =>
    type is InterfaceType &&
    type.element.name == 'Uri' &&
    type.element.library.isDartCore;

/// Whether [type] is `dart:core.Object` (nullable or non-nullable) or
/// `dynamic`.
bool isDartCoreObjectOrDynamic(DartType type) =>
    type is DynamicType || type.isDartCoreObject;

/// Whether [type] is nullable `Object?` or `dynamic` (handled directly by
/// `jsonValueCodable` without a non-null rejection check).
bool isNullableObjectOrDynamic(DartType type) =>
    type is DynamicType ||
    (type.isDartCoreObject &&
        type.nullabilitySuffix == NullabilitySuffix.question);

/// Built-in top-level `Codable` singleton identifier for natively supported
/// stdlib types (`DateTime`, `Uri`, `Object`/`Object?`/`dynamic`), or `null`
/// for other types.
String? stdlibCodableSingleton(DartType type) {
  if (isDartCoreDateTime(type)) return 'dateTimeCodable';
  if (isDartCoreUri(type)) return 'uriCodable';
  if (isDartCoreObjectOrDynamic(type)) return 'jsonValueCodable';
  return null;
}

/// Returns the [index]-th type argument of [type] when it is an [InterfaceType]
/// with sufficient arguments, or `null` otherwise.
DartType? typeArgAt(DartType type, int index) =>
    type is InterfaceType && type.typeArguments.length > index
    ? type.typeArguments[index]
    : null;

/// Renders Dart source for [type] that is valid in [library] (including its
/// `part` files), throwing [InvalidGenerationSourceError] if a referenced
/// declaration cannot be referred to in [library].
String renderTypeSource(
  DartType type,
  LibraryElement library, {
  bool? nullable,
}) => typeToSource(
  type,
  library: library,
  nullable: nullable,
  onUnresolvable: (element) => throwUnresolvableElement(element, library),
);

/// Renders a library-scoped constructor target for [type] (preserving type
/// arguments and unwrapping type-parameter aliases).
String renderConstructorTargetSource(DartType type, LibraryElement library) =>
    constructorTargetToSource(
      type,
      library: library,
      onUnresolvable: (element) => throwUnresolvableElement(element, library),
    );

/// Renders a library-scoped static member target for [type] (omitting type
/// arguments and unwrapping type-parameter aliases).
String renderStaticTargetSource(DartType type, LibraryElement library) =>
    staticTargetToSource(
      type,
      library: library,
      onUnresolvable: (element) => throwUnresolvableElement(element, library),
    );

/// Renders the library-scoped source reference for [element] (such as a
/// top-level constant or static member).
String renderElementSource(Element element, LibraryElement library) =>
    elementToSource(
      element,
      library: library,
      onUnresolvable: (e) => throwUnresolvableElement(e, library),
    );

/// Renders the library-scoped `*Codable` companion class name for
/// [targetClass] (e.g. `AddressCodable` or `models.AddressCodable`).
String renderCompanionClassSource(
  ClassElement targetClass,
  LibraryElement library,
) =>
    '${elementToSource(targetClass, library: library, onUnresolvable: (element) => throwUnresolvableElement(element, library))}Codable';

/// TypeChecker for [@GenerateCodable] (including [@codable]).
const codableTypeChecker = TypeChecker.fromUrl(
  'package:codable/src/contracts/annotations.dart#GenerateCodable',
);

/// TypeChecker for `Decodable`.
const decodableTypeChecker = TypeChecker.fromUrl(
  'package:codable/src/contracts/codable.dart#Decodable',
);

/// TypeChecker for `Encodable`.
const encodableTypeChecker = TypeChecker.fromUrl(
  'package:codable/src/contracts/codable.dart#Encodable',
);

/// TypeChecker for [@CodableKey].
const codableKeyTypeChecker = TypeChecker.fromUrl(
  'package:codable/src/contracts/annotations.dart#CodableKey',
);

/// Categories of `dart:typed_data` list types supported by `codable_builder`.
enum TypedDataKind {
  /// `Uint8List` binary byte buffers (`readBytes` / `encodeBytes`).
  uint8Bytes,

  /// `Float64List` unboxed 64-bit float lists.
  float64,

  /// `Float32List` 32-bit float lists.
  float32,

  /// Fixed-width integer `TypedData` lists (`Int8List`, `Int16List`,
  /// `Int32List`, `Int64List`, `Uint8ClampedList`, `Uint16List`, `Uint32List`,
  /// `Uint64List`).
  intList,
}

/// Classifies [type] if it is one of the supported `dart:typed_data` list
/// types.
TypedDataKind? classifyTypedDataKind(DartType? type) {
  final element = type?.element;
  if (element == null) return null;
  final libUri = element.library?.uri.toString();
  if (libUri != null && libUri != 'dart:typed_data') return null;
  return switch (element.name) {
    'Uint8List' => TypedDataKind.uint8Bytes,
    'Float64List' => TypedDataKind.float64,
    'Float32List' => TypedDataKind.float32,
    'Int8List' ||
    'Int16List' ||
    'Int32List' ||
    'Int64List' ||
    'Uint8ClampedList' ||
    'Uint16List' ||
    'Uint32List' ||
    'Uint64List' => TypedDataKind.intList,
    _ => null,
  };
}

/// Result record for [TypeClassifier.classify].
typedef TypeClassification = ({
  TypeCategory category,
  TypeCategory nativeCategory,
  DartType? elementType,
  DartType? mapKeyType,
  DartType? mapValueType,
  List<String>? enumConstants,
});

/// Classifies DartTypes into high-level [TypeCategory] for code generation.
final class TypeClassifier {
  const TypeClassifier();

  /// Classifies [type] and returns all nested metadata.
  TypeClassification classify(
    DartType type, {
    String? customDecoderCode,
    String? customEncoderCode,
  }) {
    final native = _classifyNative(type);
    if (customDecoderCode != null || customEncoderCode != null) {
      return (
        category: TypeCategory.custom,
        nativeCategory: native.category,
        elementType: native.elementType,
        mapKeyType: native.mapKeyType,
        mapValueType: native.mapValueType,
        enumConstants: native.enumConstants,
      );
    }
    return native;
  }

  TypeClassification _classifyNative(DartType type) {
    if (type is TypeParameterType) {
      return _emptyClassification(TypeCategory.typeParameter);
    }

    final primitive = _classifyPrimitive(type);
    if (primitive != null) {
      return _emptyClassification(primitive);
    }

    final stdlib = _classifyStdlib(type);
    if (stdlib != null) {
      return _emptyClassification(stdlib);
    }

    final enumClassification = _classifyEnum(type);
    if (enumClassification != null) return enumClassification;

    final element = type.element;
    final collection = _classifyCollection(type);
    if (collection != null) return collection;

    final typedData = _classifyTypedData(type);
    if (typedData != null) return typedData;

    if (element != null && isCodableElement(element)) {
      return _emptyClassification(TypeCategory.nestedCodable);
    }

    return _emptyClassification(TypeCategory.unknown);
  }

  static TypeClassification _emptyClassification(TypeCategory category) => (
    category: category,
    nativeCategory: category,
    elementType: null,
    mapKeyType: null,
    mapValueType: null,
    enumConstants: null,
  );

  static TypeCategory? _classifyPrimitive(DartType type) {
    if (type.isDartCoreInt) return TypeCategory.primitiveInt;
    if (type.isDartCoreDouble) return TypeCategory.primitiveDouble;
    if (type.isDartCoreNum) return TypeCategory.primitiveNum;
    if (type.isDartCoreString) return TypeCategory.primitiveString;
    if (type.isDartCoreBool) return TypeCategory.primitiveBool;
    return null;
  }

  static TypeCategory? _classifyStdlib(DartType type) {
    if (isDartCoreDateTime(type)) return TypeCategory.dateTime;
    if (isDartCoreUri(type)) return TypeCategory.uri;
    if (isDartCoreObjectOrDynamic(type)) return TypeCategory.jsonValue;
    return null;
  }

  static TypeClassification? _classifyEnum(DartType type) {
    if (!type.isEnum) return null;
    final constants = type.enumConstants
        .map((f) => f.name)
        .whereType<String>()
        .toList();
    return (
      category: TypeCategory.enumType,
      nativeCategory: TypeCategory.enumType,
      elementType: null,
      mapKeyType: null,
      mapValueType: null,
      enumConstants: constants,
    );
  }

  static TypeClassification? _classifyCollection(DartType type) =>
      _classifyList(type) ?? _classifySet(type) ?? _classifyMap(type);

  static TypeClassification? _classifyList(DartType type) {
    if (type.isDartCoreList) {
      final elemType = type is InterfaceType && type.typeArguments.isNotEmpty
          ? type.typeArguments.first
          : null;
      return (
        category: TypeCategory.list,
        nativeCategory: TypeCategory.list,
        elementType: elemType,
        mapKeyType: null,
        mapValueType: null,
        enumConstants: null,
      );
    }
    return null;
  }

  static TypeClassification? _classifySet(DartType type) {
    if (type.isDartCoreSet) {
      final elemType = type is InterfaceType && type.typeArguments.isNotEmpty
          ? type.typeArguments.first
          : null;
      return (
        category: TypeCategory.set,
        nativeCategory: TypeCategory.set,
        elementType: elemType,
        mapKeyType: null,
        mapValueType: null,
        enumConstants: null,
      );
    }
    return null;
  }

  static TypeClassification? _classifyMap(DartType type) {
    if (type.isDartCoreMap) {
      final keyType = type is InterfaceType && type.typeArguments.isNotEmpty
          ? type.typeArguments[0]
          : null;
      final valType = type is InterfaceType && type.typeArguments.length > 1
          ? type.typeArguments[1]
          : null;
      return (
        category: TypeCategory.map,
        nativeCategory: TypeCategory.map,
        elementType: null,
        mapKeyType: keyType,
        mapValueType: valType,
        enumConstants: null,
      );
    }
    return null;
  }

  static TypeClassification? _classifyTypedData(DartType type) {
    final tdKind = classifyTypedDataKind(type);
    if (tdKind == null) return null;
    final elemType = type is InterfaceType
        ? type.allSupertypes
              .where((s) => s.isDartCoreList && s.typeArguments.isNotEmpty)
              .map((s) => s.typeArguments.first)
              .firstOrNull
        : null;
    return (
      category: TypeCategory.list,
      nativeCategory: TypeCategory.list,
      elementType: elemType,
      mapKeyType: null,
      mapValueType: null,
      enumConstants: null,
    );
  }

  /// Whether [element] has a `@GenerateCodable` (or `@codable`) annotation.
  bool isCodableElement(Element element) {
    return codableTypeChecker.hasAnnotationOf(element);
  }
}
