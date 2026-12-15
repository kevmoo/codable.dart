// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:codable/codable.dart';
import 'package:source_gen/source_gen.dart';
import 'package:source_helper/source_helper.dart';

import 'field_descriptor.dart';
import 'polymorphic_helper.dart';
import 'type_helper.dart';
import 'utils.dart';

/// Visitor and metadata extractor for [@GenerateCodable] (and [@codable])
/// annotated classes.
final class ModelVisitor {
  final TypeClassifier _typeClassifier;
  final PolymorphicModelVisitor _polymorphicVisitor;

  const ModelVisitor({
    this._typeClassifier = const TypeClassifier(),
    this._polymorphicVisitor = const PolymorphicModelVisitor(),
  });

  /// Inspects [element] and [annotation], returning a validated
  /// [ModelDescriptor].
  ModelDescriptor visitClass(ClassElement element, ConstantReader annotation) {
    final createEncoder = annotation.peek('createEncoder')?.boolValue ?? true;
    final createDecoder = annotation.peek('createDecoder')?.boolValue ?? true;
    final includeIfNull = annotation.peek('includeIfNull')?.boolValue ?? false;
    final fieldRename = _extractFieldRename(annotation);
    final typeParameters = _extractTypeParameters(element);

    if (_polymorphicVisitor.isPolymorphicClass(element, annotation)) {
      return _polymorphicVisitor.visitPolymorphicClass(
        element: element,
        annotation: annotation,
        createEncoder: createEncoder,
        createDecoder: createDecoder,
        fieldRename: fieldRename,
        typeParameters: typeParameters,
        inspectSubtypeKeys: _inspectClassWireKeys,
      );
    }

    final constructor = _selectConstructor(element);
    if (element.isAbstract && !constructor.isFactory) {
      throw InvalidGenerationSourceError(
        'Abstract class "${element.name}" cannot be instantiated directly. '
        'Mark it "sealed" or specify @GenerateCodable(discriminatorKey: ...) '
        'for polymorphic serialization.',
        element: element,
      );
    }

    _validateNoUnmappedFieldsOnZeroArgConstructor(element, constructor);

    final rawCtorName = constructor.name;
    final constructorName =
        (rawCtorName == null || rawCtorName.isEmpty || rawCtorName == 'new')
        ? ''
        : rawCtorName;

    final enclosingTypeParams = {
      for (final tp in element.typeParameters) tp.baseElement,
    };
    final rawFields = [
      for (final param in constructor.formalParameters)
        _visitParameter(
          element,
          param,
          createEncoder: createEncoder,
          createDecoder: createDecoder,
          classIncludeIfNull: includeIfNull,
          fieldRename: fieldRename,
          enclosingTypeParams: enclosingTypeParams,
        ),
    ];

    _validateWireKeysAndAliases(rawFields);

    // Required fields participating in golden mask / required-field tracking.
    final requiredFields = rawFields
        .where(
          (f) =>
              !f.ignore && f.isRequired && !f.isNullable && !f.hasDefaultValue,
        )
        .toList();

    // Assign reqBitIndex strictly to required fields without defaults
    final reqBitMap = <String, int>{
      for (var i = 0; i < requiredFields.length; i++) requiredFields[i].name: i,
    };

    final allOptionsKeys = <String>[];
    final processedFields = _buildFieldDescriptors(
      rawFields,
      reqBitMap,
      allOptionsKeys,
    );

    final processedRequiredFields = processedFields
        .where((f) => f.participatesInGoldenMask)
        .toList();

    return ModelDescriptor(
      element: element,
      className: element.name ?? '',
      createEncoder: createEncoder,
      createDecoder: createDecoder,
      fieldRename: fieldRename,
      includeIfNull: includeIfNull,
      fields: processedFields,
      requiredFields: processedRequiredFields,
      allOptionsKeys: allOptionsKeys,
      isConstConstructor: constructor.isConst,
      constructorName: constructorName,
      typeParameters: typeParameters,
    );
  }

  List<TypeParameterDescriptor> _extractTypeParameters(ClassElement element) {
    final usedNames = <String>{};
    final result = <TypeParameterDescriptor>[];
    for (final tp in element.typeParameters) {
      final tpName = tp.name ?? 'T';
      final rawCamel = toLowerCamelCase(tpName);
      final fieldSuffix = allocateUniqueSuffix(
        rawCamel.isEmpty ? 't' : rawCamel,
        usedNames,
      );
      result.add(
        TypeParameterDescriptor(
          element: tp,
          name: tpName,
          codecFieldName: '_\$$fieldSuffix',
        ),
      );
    }
    return result;
  }

  List<({String name, String wireName, List<String> aliases})>
  _inspectClassWireKeys(ClassElement subElement, FieldRename subRename) {
    if (subElement.isSealed) return const [];
    final constructor = _selectConstructor(subElement);
    final keys = <({String name, String wireName, List<String> aliases})>[];
    for (final param in constructor.formalParameters) {
      final paramName = param.name ?? '';
      final keyReader = _readParameterAnnotation(
        subElement,
        param,
        paramName,
        codableKeyTypeChecker,
      );
      if (keyReader?.peek('ignore')?.boolValue ?? false) continue;
      final customName = keyReader?.peek('name')?.stringValue;
      keys.add((
        name: paramName,
        wireName: customName ?? applyFieldRename(paramName, subRename),
        aliases: _extractAliases(keyReader),
      ));
    }
    return keys;
  }

  _RawFieldData _visitParameter(
    ClassElement element,
    FormalParameterElement param, {
    required bool createEncoder,
    required bool createDecoder,
    required bool classIncludeIfNull,
    required FieldRename fieldRename,
    required Set<Element> enclosingTypeParams,
  }) {
    final paramName = param.name ?? '';
    final keyElementAnnotation = _findParameterElementAnnotation(
      element,
      param,
      paramName,
      codableKeyTypeChecker,
    );
    final keyReader =
        _readerFromElementAnnotation(keyElementAnnotation) ??
        _readParameterAnnotation(
          element,
          param,
          paramName,
          codableKeyTypeChecker,
        );

    final customName = keyReader?.peek('name')?.stringValue;
    final aliases = _extractAliases(keyReader);
    final ignore = keyReader?.peek('ignore')?.boolValue ?? false;
    final fieldIncludeIfNull = keyReader?.peek('includeIfNull')?.boolValue;
    final codableSpec = _extractCodecSpec(
      keyReader,
      'codable',
      element.library,
      param,
    );
    final customDecoderSpec = _extractCodecSpec(
      keyReader,
      'customDecoder',
      element.library,
      param,
    );
    final customEncoderSpec = _extractCodecSpec(
      keyReader,
      'customEncoder',
      element.library,
      param,
    );
    final customDefaultValue = _extractDefaultValue(
      keyElementAnnotation,
      keyReader,
      param,
      element.library,
    );

    if (!ignore) {
      _validateActiveParameter(
        element: element,
        param: param,
        paramName: paramName,
        createDecoder: createDecoder,
        createEncoder: createEncoder,
        codableSpec: codableSpec,
        customDecoderSpec: customDecoderSpec,
        customEncoderSpec: customEncoderSpec,
      );
    }

    final customDecoderCode = customDecoderSpec?.code ?? codableSpec?.code;
    final customEncoderCode = _resolveCustomEncoderCode(
      codableSpec: codableSpec,
      customDecoderSpec: customDecoderSpec,
      customEncoderSpec: customEncoderSpec,
    );

    final defaultValueCode =
        customDefaultValue ??
        (param.hasDefaultValue ? param.defaultValueCode : null);
    final hasDefaultValue = customDefaultValue != null || param.hasDefaultValue;
    final isRequired = param.isRequired;

    // P1.4 Ignored Required Field Validation
    if (ignore && isRequired && !hasDefaultValue) {
      throw InvalidGenerationSourceError(
        'The parameter "${param.name}" is required but marked with '
        '@CodableKey(ignore: true). Ignored parameters must have a default '
        'value or be optional.',
        element: param,
      );
    }

    final classified = _typeClassifier.classify(
      param.type,
      customDecoderCode: customDecoderCode,
      customEncoderCode: customEncoderCode,
    );

    if (!ignore) {
      _validateFieldTypeSupport(
        element: element,
        param: param,
        classified: classified,
        createEncoder: createEncoder,
        createDecoder: createDecoder,
        customEncoderCode: customEncoderCode,
        customDecoderCode: customDecoderCode,
        enclosingTypeParams: enclosingTypeParams,
      );
    }

    final isNullable = param.type.isNullableType;
    final isPotentiallyNullable =
        isNullable ||
        element.library.typeSystem.isPotentiallyNullable(param.type);
    final hasNonNullDefault = _hasNonNullDefault(
      keyReader: keyReader,
      customDefaultValue: customDefaultValue,
      param: param,
    );
    final effectiveIncludeIfNull =
        fieldIncludeIfNull ??
        (isNullable && hasNonNullDefault ? true : classIncludeIfNull);
    final isStoredFinalField =
        !ignore && _isStoredFinalField(element, paramName);

    return _RawFieldData(
      param: param,
      name: paramName,
      wireName: customName ?? applyFieldRename(paramName, fieldRename),
      aliases: aliases,
      type: param.type,
      category: classified.category,
      nativeCategory: classified.nativeCategory,
      isPositional: param.isPositional,
      isNamed: param.isNamed,
      isRequired: isRequired,
      isNullable: isNullable,
      isPotentiallyNullable: isPotentiallyNullable,
      hasDefaultValue: hasDefaultValue,
      defaultValueCode: defaultValueCode,
      ignore: ignore,
      includeIfNull: effectiveIncludeIfNull,
      isStoredFinalField: isStoredFinalField,
      customDecoderCode: customDecoderCode,
      customEncoderCode: customEncoderCode,
      elementType: classified.elementType,
      mapKeyType: classified.mapKeyType,
      mapValueType: classified.mapValueType,
      enumConstants: classified.enumConstants,
    );
  }

  static ConstantReader? _readerFromElementAnnotation(
    ElementAnnotation? annotation,
  ) {
    final value = annotation?.computeConstantValue();
    return value != null ? ConstantReader(value) : null;
  }

  static ElementAnnotation? _matchingElementAnnotation(
    Element target,
    TypeChecker checker,
  ) {
    for (final meta in target.metadata.annotations) {
      final type = meta.computeConstantValue()?.type;
      if (type != null && checker.isAssignableFromType(type)) {
        return meta;
      }
    }
    return null;
  }

  static ElementAnnotation? _findParameterElementAnnotation(
    ClassElement element,
    FormalParameterElement param,
    String paramName,
    TypeChecker checker,
  ) {
    final direct = _matchingElementAnnotation(param, checker);
    if (direct != null) return direct;
    final fields = createSortedFieldSet(element, includeSetterOnly: true);
    final primary = fields.where((f) => f.name == paramName).firstOrNull;
    if (primary == null) return null;
    for (final candidate in fieldOverrideChain(element, primary)) {
      final match =
          _matchingElementAnnotation(candidate, checker) ??
          (candidate.getter != null
              ? _matchingElementAnnotation(candidate.getter!, checker)
              : null);
      if (match != null) return match;
    }
    return null;
  }

  ConstantReader? _readParameterAnnotation(
    ClassElement element,
    FormalParameterElement param,
    String paramName,
    TypeChecker checker,
  ) {
    final annotation =
        checker.firstAnnotationOf(param) ??
        firstAnnotationOnProperty(element, paramName, checker);
    return annotation != null ? ConstantReader(annotation) : null;
  }

  String? _extractDefaultValue(
    ElementAnnotation? keyAnnotation,
    ConstantReader? keyReader,
    FormalParameterElement param,
    LibraryElement library,
  ) {
    if (keyReader == null) return null;
    final valueReader = keyReader.peek('defaultValue');
    if (valueReader != null) {
      return _ConstantFormatter(library, param).formatReader(valueReader);
    }
    if (!_hasAnnotationArgument(keyAnnotation, 'defaultValue')) {
      return null;
    }
    if (!param.type.isNullableType) {
      throw InvalidGenerationSourceError(
        'Parameter "${param.name}" of non-nullable type '
        '"${param.type.getDisplayString()}" cannot specify '
        '@CodableKey(defaultValue: null).',
        element: param,
      );
    }
    return 'null';
  }

  static bool _hasAnnotationArgument(
    ElementAnnotation? annotation,
    String argumentName,
  ) {
    if (annotation == null) return false;
    final source = annotation.toSource();
    final parsed = parseString(
      content: '$source var x;',
      throwIfDiagnostics: false,
    );
    final args =
        parsed.unit.declarations.firstOrNull?.metadata.firstOrNull?.arguments;
    if (args == null) return false;
    for (final arg in args.arguments) {
      if (arg.beginToken.lexeme == argumentName &&
          arg.beginToken.next?.lexeme == ':') {
        return true;
      }
    }
    return false;
  }

  List<String> _extractAliases(ConstantReader? keyReader) =>
      keyReader
          ?.peek('aliases')
          ?.listValue
          .map((o) => o.toStringValue())
          .whereType<String>()
          .toList() ??
      const <String>[];

  static void _validateWireKeysAndAliases(List<_RawFieldData> rawFields) {
    final ownerByWireKey = <String, String>{};
    for (final raw in rawFields) {
      if (raw.ignore) continue;
      final existingOwner = ownerByWireKey[raw.wireName];
      if (existingOwner != null) {
        throw InvalidGenerationSourceError(
          'Wire key "${raw.wireName}" on parameter "${raw.name}" collides '
          'with parameter "$existingOwner".',
          element: raw.param,
        );
      }
      ownerByWireKey[raw.wireName] = raw.name;
    }
    for (final raw in rawFields) {
      if (!raw.ignore) _validateFieldAliases(raw, ownerByWireKey);
    }
  }

  static void _validateFieldAliases(
    _RawFieldData raw,
    Map<String, String> ownerByWireKey,
  ) {
    final seenInField = <String>{};
    for (final alias in raw.aliases) {
      if (alias == raw.wireName) {
        throw InvalidGenerationSourceError(
          'Alias "$alias" on parameter "${raw.name}" duplicates its own wire '
          'key "${raw.wireName}".',
          element: raw.param,
        );
      }
      if (!seenInField.add(alias)) {
        throw InvalidGenerationSourceError(
          'Duplicate alias "$alias" on parameter "${raw.name}".',
          element: raw.param,
        );
      }
      final existingOwner = ownerByWireKey[alias];
      if (existingOwner != null) {
        throw InvalidGenerationSourceError(
          'Alias "$alias" on parameter "${raw.name}" collides with wire key '
          'or alias on parameter "$existingOwner".',
          element: raw.param,
        );
      }
      ownerByWireKey[alias] = raw.name;
    }
  }

  String? _resolveCustomEncoderCode({
    required _CodecSpec? codableSpec,
    required _CodecSpec? customDecoderSpec,
    required _CodecSpec? customEncoderSpec,
  }) {
    if (customEncoderSpec != null) return customEncoderSpec.code;
    if (codableSpec != null) return codableSpec.code;
    final decoderType = customDecoderSpec?.type;
    if (decoderType != null &&
        encodableTypeChecker.isAssignableFromType(decoderType)) {
      return customDecoderSpec!.code;
    }
    return null;
  }

  void _validateFieldTypeSupport({
    required ClassElement element,
    required FormalParameterElement param,
    required TypeClassification classified,
    required bool createEncoder,
    required bool createDecoder,
    required String? customEncoderCode,
    required String? customDecoderCode,
    required Set<Element> enclosingTypeParams,
  }) {
    if (classified.category == TypeCategory.custom) {
      _validateCustomNativeFallback(
        param: param,
        classified: classified,
        createEncoder: createEncoder,
        createDecoder: createDecoder,
        customEncoderCode: customEncoderCode,
        customDecoderCode: customDecoderCode,
      );
    }
    final needsNativeDecode = createDecoder && customDecoderCode == null;
    final needsNativeEncode = createEncoder && customEncoderCode == null;
    if (needsNativeDecode || needsNativeEncode) {
      _validateNativeTypeSupport(param.type, (
        enclosingClass: element,
        param: param,
        enclosingTypeParams: enclosingTypeParams,
        needsDecode: needsNativeDecode,
        needsEncode: needsNativeEncode,
      ));
    }
  }

  void _validateCustomNativeFallback({
    required FormalParameterElement param,
    required TypeClassification classified,
    required bool createEncoder,
    required bool createDecoder,
    required String? customEncoderCode,
    required String? customDecoderCode,
  }) {
    if (classified.nativeCategory != TypeCategory.unknown) return;
    if (createEncoder && customEncoderCode == null) {
      throw InvalidGenerationSourceError(
        'Parameter "${param.name}" of type '
        '"${param.type.getDisplayString()}" has a decode-only '
        '@CodableKey(customDecoder: ...) on a class with '
        'createEncoder: true, and "${param.type.getDisplayString()}" is '
        'not natively encodable. Implement Codable/Encodable, pass '
        'codable: or customEncoder:, or set '
        '@GenerateCodable(createEncoder: false).',
        element: param,
      );
    }
    if (createDecoder && customDecoderCode == null) {
      throw InvalidGenerationSourceError(
        'Parameter "${param.name}" of type '
        '"${param.type.getDisplayString()}" has an encode-only '
        '@CodableKey(customEncoder: ...) on a class with '
        'createDecoder: true, and "${param.type.getDisplayString()}" is '
        'not natively decodable. Implement Codable/Decodable, pass '
        'codable: or customDecoder:, or set '
        '@GenerateCodable(createDecoder: false).',
        element: param,
      );
    }
  }

  void _validateNativeTypeSupport(DartType type, _TypeValidationCtx ctx) {
    if (_isUnsupportedSpecialType(type)) {
      throw _unsupportedTypeError(ctx.param, type);
    }
    if (type is TypeParameterType) {
      if (!ctx.enclosingTypeParams.contains(type.element.baseElement)) {
        throw _unsupportedTypeError(ctx.param, type);
      }
      return;
    }
    if (_isScalarOrTypedData(type)) return;
    final typeElement = type.element;
    if (typeElement != null && _typeClassifier.isCodableElement(typeElement)) {
      _validateCodableInterfaceType(type, typeElement, ctx);
      return;
    }
    if (_isLinearCollectionType(type)) {
      _validateLinearCollectionType(type, ctx);
      return;
    }
    if (type.isDartCoreMap) {
      _validateMapType(type, ctx);
      return;
    }
    throw _unsupportedTypeError(ctx.param, type);
  }

  void _validateCodableInterfaceType(
    DartType type,
    Element typeElement,
    _TypeValidationCtx ctx,
  ) {
    if (type is! InterfaceType || typeElement is! ClassElement) return;
    if (type.typeArguments.length != typeElement.typeParameters.length) {
      throw _unsupportedTypeError(ctx.param, type);
    }
    final (subDec, subEnc) = readCodableFlags(typeElement);
    _validateNestedCodableDirection(typeElement, subDec, subEnc, ctx);
    final argCtx = (
      enclosingClass: ctx.enclosingClass,
      param: ctx.param,
      enclosingTypeParams: ctx.enclosingTypeParams,
      needsDecode: ctx.needsDecode && subDec,
      needsEncode: ctx.needsEncode && subEnc,
    );
    for (final arg in type.typeArguments) {
      _validateNativeTypeSupport(arg, argCtx);
    }
  }

  static void _validateNestedCodableDirection(
    ClassElement nested,
    bool subDec,
    bool subEnc,
    _TypeValidationCtx ctx,
  ) {
    if (!subDec && !subEnc) {
      throw InvalidGenerationSourceError(
        'Parameter "${ctx.param.name}" references "${nested.name}", which '
        'disables both createDecoder and createEncoder.',
        element: ctx.param,
      );
    }
    if (ctx.needsDecode && !subDec) {
      throw InvalidGenerationSourceError(
        'Parameter "${ctx.param.name}" references "${nested.name}", which '
        'sets createDecoder: false on a class requiring decoding.',
        element: ctx.param,
      );
    }
    if (ctx.needsEncode && !subEnc) {
      throw InvalidGenerationSourceError(
        'Parameter "${ctx.param.name}" references "${nested.name}", which '
        'sets createEncoder: false on a class requiring encoding.',
        element: ctx.param,
      );
    }
  }

  static bool _isLinearCollectionType(DartType type) =>
      type.isDartCoreList || type.isDartCoreSet;

  static bool _isUnsupportedSpecialType(DartType type) =>
      type is VoidType ||
      type is NeverType ||
      type is InvalidType ||
      type is RecordType ||
      type is FunctionType;

  static bool _isScalarOrTypedData(DartType type) {
    if (type.isDartCoreInt ||
        type.isDartCoreDouble ||
        type.isDartCoreNum ||
        type.isDartCoreString ||
        type.isDartCoreBool ||
        isDartCoreDateTime(type) ||
        isDartCoreUri(type) ||
        isDartCoreObjectOrDynamic(type) ||
        type.isEnum) {
      return true;
    }
    return classifyTypedDataKind(type) != null;
  }

  static bool _hasNonNullDefault({
    required ConstantReader? keyReader,
    required String? customDefaultValue,
    required FormalParameterElement param,
  }) {
    if (customDefaultValue != null) {
      return keyReader?.peek('defaultValue') != null;
    }
    if (!param.hasDefaultValue) return false;
    final value = param.computeConstantValue();
    if (value != null) return !value.isNull;
    final code = param.defaultValueCode;
    return code != null && code != 'null';
  }

  static bool _isStoredFinalField(ClassElement element, String paramName) {
    final getter = element.thisType.lookUpGetter(paramName, element.library);
    if (getter == null || !getter.isOriginVariable) return false;
    final variable = getter.variable;
    return variable is FieldElement &&
        !variable.isOriginGetterSetter &&
        variable.isFinal &&
        !variable.isLate &&
        !variable.isExternal &&
        !variable.isAbstract;
  }

  void _validateLinearCollectionType(DartType type, _TypeValidationCtx ctx) {
    final elemType = type is InterfaceType && type.typeArguments.length == 1
        ? type.typeArguments.first
        : null;
    if (elemType == null) throw _unsupportedTypeError(ctx.param, type);
    _validateNativeTypeSupport(elemType, ctx);
  }

  void _validateMapType(DartType type, _TypeValidationCtx ctx) {
    if (type is! InterfaceType || type.typeArguments.length != 2) {
      throw _unsupportedTypeError(ctx.param, type);
    }
    final keyType = type.typeArguments[0];
    final valType = type.typeArguments[1];
    if (!_isValidMapKeyType(
      ctx.enclosingClass,
      keyType,
      ctx.enclosingTypeParams,
    )) {
      throw _unsupportedMapKeyError(ctx.param, keyType);
    }
    _validateNativeTypeSupport(keyType, ctx);
    _validateNativeTypeSupport(valType, ctx);
  }

  bool _isValidMapKeyType(
    ClassElement enclosingClass,
    DartType keyType,
    Set<Element> enclosingTypeParams,
  ) {
    if (_isUnsupportedSpecialType(keyType) || keyType.isNullableType) {
      return false;
    }
    if (keyType is TypeParameterType) {
      return enclosingTypeParams.contains(keyType.element.baseElement) &&
          !enclosingClass.library.typeSystem.isPotentiallyNullable(keyType);
    }
    if (keyType.isDartCoreString ||
        keyType.isDartCoreInt ||
        keyType.isDartCoreDouble ||
        keyType.isDartCoreNum ||
        keyType.isDartCoreBool ||
        keyType.isEnum) {
      return true;
    }
    final element = keyType.element;
    return element != null && _typeClassifier.isCodableElement(element);
  }

  static InvalidGenerationSourceError _unsupportedTypeError(
    FormalParameterElement param,
    DartType unsupportedType,
  ) {
    final typeStr = unsupportedType.getDisplayString();
    return InvalidGenerationSourceError(
      'Unsupported type "$typeStr" on parameter "${param.name}" '
      '(${param.type.getDisplayString()}) is not natively codable. '
      'Annotate "$typeStr" with @codable / @GenerateCodable() or provide '
      '@CodableKey(codable: ...), customDecoder:, or customEncoder: on the '
      'field.',
      element: param,
    );
  }

  static InvalidGenerationSourceError _unsupportedMapKeyError(
    FormalParameterElement param,
    DartType keyType,
  ) {
    final keyStr = keyType.getDisplayString();
    return InvalidGenerationSourceError(
      'Unsupported Map key type "$keyStr" on parameter "${param.name}" '
      '(${param.type.getDisplayString()}). Map keys must be non-nullable '
      'String, int, double, num, bool, an enum, or a @GenerateCodable class, '
      'or provide @CodableKey(codable: ...), customDecoder:, or customEncoder: '
      'on the field.',
      element: param,
    );
  }

  List<FieldDescriptor> _buildFieldDescriptors(
    List<_RawFieldData> rawFields,
    Map<String, int> reqBitMap,
    List<String> allOptionsKeys,
  ) {
    final usedFieldSuffixes = <String>{};
    final usedAliasSuffixes = <String>{};
    final processedFields = <FieldDescriptor>[];
    for (final raw in rawFields) {
      var keyIndex = -1;
      var aliasIndices = const <int>[];
      var fieldSuffix = allocateUniqueSuffix(
        toSafeIdentifierSuffix(raw.name),
        usedFieldSuffixes,
      );
      var aliasSuffixes = const <String>[];
      int? reqBitIndex;
      if (!raw.ignore) {
        keyIndex = allOptionsKeys.length;
        allOptionsKeys.add(raw.wireName);
        aliasIndices = [
          for (final alias in raw.aliases) _addOptionKey(allOptionsKeys, alias),
        ];
        aliasSuffixes = [
          for (final alias in raw.aliases)
            allocateUniqueSuffix(
              '$fieldSuffix${toSafeIdentifierSuffix(alias)}',
              usedAliasSuffixes,
            ),
        ];
        reqBitIndex = reqBitMap[raw.name];
      }
      processedFields.add(
        FieldDescriptor(
          name: raw.name,
          wireName: raw.wireName,
          aliases: raw.aliases,
          type: raw.type,
          category: raw.category,
          nativeCategory: raw.nativeCategory,
          isPositional: raw.isPositional,
          isNamed: raw.isNamed,
          isRequired: raw.isRequired,
          isNullable: raw.isNullable,
          isPotentiallyNullable: raw.isPotentiallyNullable,
          hasDefaultValue: raw.hasDefaultValue,
          defaultValueCode: raw.defaultValueCode,
          ignore: raw.ignore,
          includeIfNull: raw.includeIfNull,
          isStoredFinalField: raw.isStoredFinalField,
          customDecoderCode: raw.customDecoderCode,
          customEncoderCode: raw.customEncoderCode,
          elementType: raw.elementType,
          mapKeyType: raw.mapKeyType,
          mapValueType: raw.mapValueType,
          enumConstants: raw.enumConstants,
          reqBitIndex: reqBitIndex,
          keyIndex: keyIndex,
          aliasIndices: aliasIndices,
          schemaSuffix: fieldSuffix,
          aliasSchemaSuffixes: aliasSuffixes,
        ),
      );
    }
    return processedFields;
  }

  int _addOptionKey(List<String> allOptionsKeys, String key) {
    final index = allOptionsKeys.length;
    allOptionsKeys.add(key);
    return index;
  }

  static void _validateNoUnmappedFieldsOnZeroArgConstructor(
    ClassElement element,
    ConstructorElement constructor,
  ) {
    if (constructor.formalParameters.isNotEmpty) return;
    final unmapped = [
      for (final field in element.fields)
        if (_isUnmappedDeclaredField(field)) field.name!,
    ];
    if (unmapped.isNotEmpty) {
      throw InvalidGenerationSourceError(
        'Class "${element.name}" uses a zero-argument constructor but declares '
        'instance field(s) [${unmapped.join(', ')}] that would be silently '
        'dropped. Bind serialized fields as constructor parameters or mark '
        'non-serialized fields with @CodableKey(ignore: true).',
        element: element,
      );
    }
  }

  static bool _isUnmappedDeclaredField(FieldElement field) {
    if (field.isStatic || field.isOriginGetterSetter || field.isAbstract) {
      return false;
    }
    if (field.name == null || field.isPrivate) return false;
    final ann =
        codableKeyTypeChecker.firstAnnotationOf(field) ??
        (field.getter != null
            ? codableKeyTypeChecker.firstAnnotationOf(field.getter!)
            : null);
    return !(ann != null &&
        (ConstantReader(ann).peek('ignore')?.boolValue ?? false));
  }

  void _validateActiveParameter({
    required ClassElement element,
    required FormalParameterElement param,
    required String paramName,
    required bool createDecoder,
    required bool createEncoder,
    required _CodecSpec? codableSpec,
    required _CodecSpec? customDecoderSpec,
    required _CodecSpec? customEncoderSpec,
  }) {
    if (createEncoder) {
      _validateReadableGetter(element, param, paramName);
    }
    _validateCodecSpecs(
      library: element.library,
      param: param,
      createDecoder: createDecoder,
      createEncoder: createEncoder,
      codableSpec: codableSpec,
      customDecoderSpec: customDecoderSpec,
      customEncoderSpec: customEncoderSpec,
    );
  }

  static void _validateReadableGetter(
    ClassElement element,
    FormalParameterElement param,
    String paramName,
  ) {
    final getter = element.thisType.lookUpGetter(paramName, element.library);
    if (getter == null) {
      throw InvalidGenerationSourceError(
        'Parameter "$paramName" on "${element.name}" has no matching '
        'readable getter for encoding. Add a field or getter named '
        '"$paramName", mark it @CodableKey(ignore: true), or set '
        '@GenerateCodable(createEncoder: false).',
        element: param,
      );
    }
    if (!element.library.typeSystem.isAssignableTo(
      getter.returnType,
      param.type,
    )) {
      throw InvalidGenerationSourceError(
        'Getter "$paramName" on "${element.name}" has type '
        '"${getter.returnType.getDisplayString()}", which is not assignable '
        'to parameter type "${param.type.getDisplayString()}".',
        element: param,
      );
    }
  }

  ConstructorElement _selectConstructor(ClassElement element) {
    try {
      return constructorByName(element, '');
    } on InvalidGenerationSourceError {
      final fallback =
          element.constructors.where((c) => !c.isPrivate).firstOrNull ??
          element.constructors.firstOrNull;
      if (fallback != null) {
        return fallback;
      }
      throw InvalidGenerationSourceError(
        'Class "${element.name}" does not have any constructors.',
        element: element,
      );
    }
  }

  FieldRename _extractFieldRename(ConstantReader annotation) {
    final reader = annotation.peek('fieldRename');
    if (reader == null || reader.isNull) return FieldRename.none;
    final index = reader.peek('index')?.intValue;
    if (index != null && index >= 0 && index < FieldRename.values.length) {
      return FieldRename.values[index];
    }
    return FieldRename.none;
  }

  void _validateCodecSpecs({
    required LibraryElement library,
    required FormalParameterElement param,
    required bool createDecoder,
    required bool createEncoder,
    required _CodecSpec? codableSpec,
    required _CodecSpec? customDecoderSpec,
    required _CodecSpec? customEncoderSpec,
  }) {
    _validateSpec(
      library: library,
      param: param,
      spec: codableSpec,
      annotationField: 'codable',
      checkDecode: createDecoder,
      checkEncode: createEncoder,
    );
    _validateSpec(
      library: library,
      param: param,
      spec: customDecoderSpec,
      annotationField: 'customDecoder',
      checkDecode: createDecoder,
      checkEncode: _usesDecoderAsEncoderFallback(
        createEncoder: createEncoder,
        codableSpec: codableSpec,
        customDecoderSpec: customDecoderSpec,
        customEncoderSpec: customEncoderSpec,
      ),
    );
    _validateSpec(
      library: library,
      param: param,
      spec: customEncoderSpec,
      annotationField: 'customEncoder',
      checkDecode: false,
      checkEncode: createEncoder,
    );
  }

  static bool _usesDecoderAsEncoderFallback({
    required bool createEncoder,
    required _CodecSpec? codableSpec,
    required _CodecSpec? customDecoderSpec,
    required _CodecSpec? customEncoderSpec,
  }) {
    final type = customDecoderSpec?.type;
    return createEncoder &&
        customEncoderSpec == null &&
        codableSpec == null &&
        type != null &&
        encodableTypeChecker.isAssignableFromType(type);
  }

  static void _validateSpec({
    required LibraryElement library,
    required FormalParameterElement param,
    required _CodecSpec? spec,
    required String annotationField,
    required bool checkDecode,
    required bool checkEncode,
  }) {
    final type = spec?.type;
    if (type == null) return;
    if (checkDecode) {
      _validateDecodableSpec(
        library: library,
        param: param,
        codecType: type,
        annotationField: annotationField,
      );
    }
    if (checkEncode) {
      _validateEncodableSpec(
        library: library,
        param: param,
        codecType: type,
        annotationField: annotationField,
      );
    }
  }

  static void _validateDecodableSpec({
    required LibraryElement library,
    required FormalParameterElement param,
    required DartType codecType,
    required String annotationField,
  }) {
    if (!decodableTypeChecker.isAssignableFromType(codecType)) {
      throw InvalidGenerationSourceError(
        'The @CodableKey($annotationField: ...) on "${param.name}" '
        '(${codecType.getDisplayString()}) must implement Decodable.',
        element: param,
      );
    }
    final decodedType = _extractCodecValueType(codecType, decodableTypeChecker);
    if (decodedType != null &&
        !library.typeSystem.isAssignableTo(decodedType, param.type)) {
      throw InvalidGenerationSourceError(
        'The @CodableKey($annotationField: ...) on "${param.name}" decodes '
        '"${decodedType.getDisplayString()}", which is not assignable to '
        'parameter type "${param.type.getDisplayString()}".',
        element: param,
      );
    }
  }

  static void _validateEncodableSpec({
    required LibraryElement library,
    required FormalParameterElement param,
    required DartType codecType,
    required String annotationField,
  }) {
    if (!encodableTypeChecker.isAssignableFromType(codecType)) {
      throw InvalidGenerationSourceError(
        'The @CodableKey($annotationField: ...) on "${param.name}" '
        '(${codecType.getDisplayString()}) must implement Encodable.',
        element: param,
      );
    }
    final encodedType = _extractCodecValueType(codecType, encodableTypeChecker);
    final nonNullParamType = library.typeSystem.promoteToNonNull(param.type);
    if (encodedType != null &&
        !library.typeSystem.isAssignableTo(nonNullParamType, encodedType)) {
      throw InvalidGenerationSourceError(
        'The @CodableKey($annotationField: ...) on "${param.name}" encodes '
        '"${encodedType.getDisplayString()}", which cannot accept parameter '
        'type "${param.type.getDisplayString()}".',
        element: param,
      );
    }
  }

  static DartType? _extractCodecValueType(
    DartType codecType,
    TypeChecker contractChecker,
  ) {
    if (codecType is! InterfaceType) return null;
    if (contractChecker.isExactlyType(codecType)) {
      return codecType.typeArguments.firstOrNull;
    }
    for (final supertype in codecType.allSupertypes) {
      if (contractChecker.isExactlyType(supertype)) {
        return supertype.typeArguments.firstOrNull;
      }
    }
    return null;
  }

  _CodecSpec? _extractCodecSpec(
    ConstantReader? reader,
    String fieldName,
    LibraryElement library,
    FormalParameterElement param,
  ) {
    if (reader == null) return null;
    final argReader = reader.peek(fieldName);
    if (argReader == null || argReader.isNull) return null;

    if (argReader.isType) {
      final type = argReader.typeValue;
      _validateTypeLiteralCodec(type, fieldName, param, library);
      return (
        code: 'const ${renderConstructorTargetSource(type, library)}()',
        type: type,
      );
    }

    final code = _ConstantFormatter(
      library,
      param,
      annotationField: fieldName,
    ).formatReader(argReader);
    return (code: code, type: argReader.objectValue.type);
  }

  static void _validateTypeLiteralCodec(
    DartType type,
    String fieldName,
    FormalParameterElement param,
    LibraryElement library,
  ) {
    final cls = type.element;
    final ctor = cls is ClassElement ? cls.unnamedConstructor : null;
    final isValid =
        cls is ClassElement &&
        !cls.isAbstract &&
        ctor != null &&
        ctor.isConst &&
        (!ctor.isPrivate || cls.library == library) &&
        ctor.formalParameters.every((p) => !p.isRequired);
    if (!isValid) {
      throw InvalidGenerationSourceError(
        'Type literal "${type.getDisplayString()}" in '
        '@CodableKey($fieldName: ...) on "${param.name}" must be a concrete '
        'class with an accessible zero-argument const unnamed constructor. '
        'Pass a const instance instead.',
        element: param,
      );
    }
  }
}

typedef _CodecSpec = ({String code, DartType? type});

final class _ConstantFormatter {
  final LibraryElement library;
  final FormalParameterElement param;
  final String annotationField;

  const _ConstantFormatter(
    this.library,
    this.param, {
    this.annotationField = 'defaultValue',
  });

  String formatObject(DartObject object, {bool nested = true}) =>
      formatReader(ConstantReader(object), nested: nested);

  String formatReader(ConstantReader reader, {bool nested = false}) =>
      _tryScalar(reader) ??
      _tryCollection(reader, nested: nested) ??
      _tryRecord(reader.objectValue, nested: nested) ??
      _tryFunctionTearOff(reader.objectValue) ??
      _tryDirectVariable(reader.objectValue) ??
      _formatRevivable(reader, nested: nested);

  String? _tryScalar(ConstantReader reader) {
    if (reader.isNull) return 'null';
    if (reader.isBool) return '${reader.boolValue}';
    if (reader.isInt) return '${reader.intValue}';
    if (reader.isDouble) return _formatDouble(reader.doubleValue);
    if (reader.isString) return escapeDartString(reader.stringValue);
    if (reader.isSymbol) return '#${reader.objectValue.toSymbolValue()}';
    if (reader.isType) return renderTypeSource(reader.typeValue, library);
    return null;
  }

  static String _formatDouble(double value) {
    if (value.isNaN) return 'double.nan';
    if (value.isInfinite) {
      return value.isNegative ? 'double.negativeInfinity' : 'double.infinity';
    }
    return '$value';
  }

  String _typeArgAt(DartType? type, int index) =>
      type is InterfaceType && type.typeArguments.length > index
      ? renderTypeSource(type.typeArguments[index], library)
      : 'dynamic';

  String? _tryCollection(ConstantReader reader, {required bool nested}) {
    if (reader.isList) return _formatList(reader, nested: nested);
    if (reader.isSet) return _formatSet(reader, nested: nested);
    if (reader.isMap) return _formatMap(reader, nested: nested);
    return null;
  }

  String _formatList(ConstantReader reader, {required bool nested}) {
    final items = [for (final item in reader.listValue) formatObject(item)];
    if (items.isEmpty && nested) {
      return '<${_typeArgAt(reader.objectValue.type, 0)}>[]';
    }
    return '${nested ? '' : 'const '}[${items.join(', ')}]';
  }

  String _formatSet(ConstantReader reader, {required bool nested}) {
    final items = [for (final item in reader.setValue) formatObject(item)];
    if (items.isEmpty && nested) {
      return '<${_typeArgAt(reader.objectValue.type, 0)}>{}';
    }
    return '${nested ? '' : 'const '}{${items.join(', ')}}';
  }

  String _formatMap(ConstantReader reader, {required bool nested}) {
    final entries = [
      for (final MapEntry(:key, :value) in reader.mapValue.entries)
        if (key != null && value != null)
          '${formatObject(key)}: ${formatObject(value)}',
    ];
    if (entries.isEmpty && nested) {
      final objType = reader.objectValue.type;
      return '<${_typeArgAt(objType, 0)}, ${_typeArgAt(objType, 1)}>{}';
    }
    return '${nested ? '' : 'const '}{${entries.join(', ')}}';
  }

  String? _tryRecord(DartObject object, {required bool nested}) {
    final record = object.toRecordValue();
    if (record == null) return null;
    final pos = [for (final item in record.positional) formatObject(item)];
    final named = [
      for (final entry in record.named.entries)
        '${entry.key}: ${formatObject(entry.value)}',
    ];
    final trailingComma = pos.length == 1 && named.isEmpty ? ',' : '';
    return '${nested ? '' : 'const '}(${[...pos, ...named].join(', ')}$trailingComma)';
  }

  String? _tryFunctionTearOff(DartObject object) {
    final fn = object.toFunctionValue();
    return fn != null ? renderElementSource(fn, library) : null;
  }

  String? _tryDirectVariable(DartObject object) {
    final objType = object.type;
    if (objType != null && objType.isEnum) {
      final enumValueName = object.variable?.name;
      if (enumValueName != null) {
        return '${renderStaticTargetSource(objType, library)}.$enumValueName';
      }
    }
    final variable = object.variable;
    if (variable is TopLevelVariableElement ||
        (variable is FieldElement && variable.isStatic)) {
      return tryElementToSource(variable!, library: library);
    }
    return null;
  }

  String _formatRevivable(ConstantReader reader, {required bool nested}) {
    final revivable = reader.revive();
    if (revivable.isPrivate) {
      final guidance = annotationField == 'defaultValue'
          ? 'Use a constructor default value (${param.name} = ...) or a '
                'constant with a public constructor.'
          : 'Use a constant with a public constructor or top-level const.';
      throw InvalidGenerationSourceError(
        'Cannot revive private constant "$revivable" for '
        '@CodableKey($annotationField:) on parameter "${param.name}". '
        '$guidance',
        element: param,
      );
    }
    if (revivable.source.fragment.isEmpty && revivable.accessor.isNotEmpty) {
      return _resolveValueMatchedAccessor(
        reader.objectValue.type,
        revivable.accessor,
      );
    }
    final objType = reader.objectValue.type;
    final rawType = objType != null
        ? renderConstructorTargetSource(objType, library)
        : revivable.source.fragment;
    final ctor = revivable.accessor.isEmpty ? '' : '.${revivable.accessor}';
    final pos = [
      for (final arg in revivable.positionalArguments) formatObject(arg),
    ];
    final named = [
      for (final entry in revivable.namedArguments.entries)
        '${entry.key}: ${formatObject(entry.value)}',
    ];
    return '${nested ? '' : 'const '}$rawType$ctor(${[...pos, ...named].join(', ')})';
  }

  String _resolveValueMatchedAccessor(DartType? objType, String accessor) {
    final dotIdx = accessor.indexOf('.');
    final origin = objType?.element?.library;
    if (dotIdx > 0) {
      final ownerName = accessor.substring(0, dotIdx);
      final memberName = accessor.substring(dotIdx + 1);
      if (objType != null && objType.element?.name == ownerName) {
        return '${renderStaticTargetSource(objType, library)}.$memberName';
      }
      final field = origin?.getClass(ownerName)?.getField(memberName);
      if (field != null) return renderElementSource(field, library);
      return accessor;
    }
    final topVar = origin?.topLevelVariables
        .where((v) => v.name == accessor)
        .firstOrNull;
    return topVar != null ? renderElementSource(topVar, library) : accessor;
  }
}

typedef _TypeValidationCtx = ({
  ClassElement enclosingClass,
  FormalParameterElement param,
  Set<Element> enclosingTypeParams,
  bool needsDecode,
  bool needsEncode,
});

final class _RawFieldData {
  final FormalParameterElement param;
  final String name;
  final String wireName;
  final List<String> aliases;
  final DartType type;
  final TypeCategory category;
  final TypeCategory nativeCategory;
  final bool isPositional;
  final bool isNamed;
  final bool isRequired;
  final bool isNullable;
  final bool isPotentiallyNullable;
  final bool hasDefaultValue;
  final String? defaultValueCode;
  final bool ignore;
  final bool includeIfNull;
  final bool isStoredFinalField;
  final String? customDecoderCode;
  final String? customEncoderCode;
  final DartType? elementType;
  final DartType? mapKeyType;
  final DartType? mapValueType;
  final List<String>? enumConstants;

  _RawFieldData({
    required this.param,
    required this.name,
    required this.wireName,
    required this.aliases,
    required this.type,
    required this.category,
    required this.nativeCategory,
    required this.isPositional,
    required this.isNamed,
    required this.isRequired,
    required this.isNullable,
    required this.isPotentiallyNullable,
    required this.hasDefaultValue,
    this.defaultValueCode,
    required this.ignore,
    required this.includeIfNull,
    required this.isStoredFinalField,
    this.customDecoderCode,
    this.customEncoderCode,
    this.elementType,
    this.mapKeyType,
    this.mapValueType,
    this.enumConstants,
  });
}
