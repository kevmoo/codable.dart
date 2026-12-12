// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:source_helper/source_helper.dart';

import 'codec_expression_helper.dart';
import 'encoder_helper.dart';
import 'field_descriptor.dart';
import 'type_helper.dart';
import 'utils.dart';

/// Maximum required fields packed into a single golden bitmask word.
///
/// Kept at 30 bits (`1 << 0` .. `1 << 29`) so every bitmask value remains a
/// positive 30-bit Smi across Dart VM32/VM64, Wasm, and `dart2js` (which
/// truncates bitwise operators to signed 32-bit integers).
const _bitsPerMaskChunk = 30;

typedef _DecoderSlot = ({
  String target,
  String? declareType,
  String decoderExpr,
  String indent,
  int depth,
  String tag,
});

/// Emits the unified `_$ModelSchema` extension type and companion
/// `decode` / `decodeList` methods.
final class DecoderGeneratorHelper {
  final ModelDescriptor model;
  late final CodecExpressionHelper _codecHelper = CodecExpressionHelper(
    model,
    decodeBuilder: inlineValueDecodeCode,
    encodeBuilder:
        (type, {required valueExpr, required encoderExpr, required indent}) =>
            EncoderGeneratorHelper(model).inlineValueEncodeCode(
              type,
              valueExpr: valueExpr,
              encoderExpr: encoderExpr,
              indent: indent,
            ),
  );

  DecoderGeneratorHelper(this.model);

  LibraryElement get _library => model.element.library;

  int get _maskChunkCount =>
      (model.requiredFields.length + _bitsPerMaskChunk - 1) ~/
      _bitsPerMaskChunk;

  static String _fieldLocalVar(FieldDescriptor field) =>
      '_\$v\$${field.schemaSuffix}';

  /// Renders inline statements decoding a value of [type] from [decoderExpr]
  /// into a newly declared `final $targetVar` binding.
  String inlineValueDecodeCode(
    DartType type, {
    required String targetVar,
    required String decoderExpr,
    required String indent,
  }) => _decoderValueCode(type, (
    target: targetVar,
    declareType: renderTypeSource(type, _library),
    decoderExpr: decoderExpr,
    indent: indent,
    depth: 0,
    tag: '',
  ));

  /// Generates the schema extension type and decoder methods for [model].
  String generate() {
    final methods = model.createDecoder ? generateMethods() : '';
    final buffer = StringBuffer()..write(generateSchema());
    if (methods.isNotEmpty) {
      buffer
        ..writeln()
        ..write(methods);
    }
    return buffer.toString();
  }

  /// Generates the `extension type const _$ModelSchema` declaration.
  String generateSchema() {
    final buffer = StringBuffer();
    _writeSchema(buffer);
    return buffer.toString();
  }

  /// Generates the `decode` and (for uniform double models) `decodeList`
  /// methods for the companion `*Codable` class.
  String generateMethods() {
    if (!model.createDecoder) return '';
    final raw = StringBuffer();
    _writeDecoder(raw);
    if (model.isUniformDoubleModel) {
      raw.writeln();
      _writeListDecoder(raw);
    }
    return indentLines(raw.toString(), '  ');
  }

  void _writeSchema(StringBuffer buffer) {
    final schemaName = '_\$${model.className}Schema';
    buffer.writeln(
      '// =============================================================================',
    );
    buffer.writeln('// 1. Unified Schema Descriptor for ${model.className}');
    buffer.writeln(
      '// =============================================================================',
    );
    buffer.writeln('extension type const $schemaName(int _value) {');

    final nonIgnoredFields = model.fields.where((f) => !f.ignore).toList();

    _writeSchemaNameConstants(
      buffer,
      nonIgnoredFields,
      includeAliases: model.createDecoder,
    );
    if (model.createDecoder) {
      _writeSchemaIndexConstants(buffer, nonIgnoredFields);
      _writeSchemaKeyOptionsTable(buffer, schemaName, nonIgnoredFields);
      if (model.requiredFields.isNotEmpty && model.useGoldenMask) {
        _writeSchemaBitmaskValidation(buffer, schemaName);
      }
    }
    for (final enumOpt in model.enumKeyOptions) {
      buffer.write(
        _enumKeyOptionsBlock(enumOpt.label, enumOpt.name, enumOpt.constants),
      );
    }
    if (model.closedCodecs.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('  // Cached Closed Codecs');
      for (final codec in model.closedCodecs) {
        buffer.writeln(
          '  static final ${codec.typeCode} ${codec.name} = ${codec.exprCode};',
        );
      }
    }

    buffer.writeln('}');
  }

  static void _writeSchemaNameConstants(
    StringBuffer buffer,
    List<FieldDescriptor> nonIgnoredFields, {
    required bool includeAliases,
  }) {
    if (nonIgnoredFields.isEmpty) return;
    buffer.writeln('  // String Name Constants');
    for (final field in nonIgnoredFields) {
      final suffix = field.schemaSuffix;
      buffer.writeln(
        '  static const String _\$name\$$suffix = '
        '${escapeDartString(field.wireName)};',
      );
      if (includeAliases) {
        for (var i = 0; i < field.aliases.length; i++) {
          final aliasCombo = field.aliasSchemaSuffixes[i];
          buffer.writeln(
            '  static const String _\$alias\$$aliasCombo = '
            '${escapeDartString(field.aliases[i])};',
          );
        }
      }
    }
  }

  static void _writeSchemaIndexConstants(
    StringBuffer buffer,
    List<FieldDescriptor> nonIgnoredFields,
  ) {
    if (nonIgnoredFields.isEmpty) return;
    buffer.writeln();
    buffer.writeln('  // Key Indices for selectKeyIndex()');
    for (final field in nonIgnoredFields) {
      final suffix = field.schemaSuffix;
      buffer.writeln('  static const int _\$key\$$suffix = ${field.keyIndex};');
      for (var i = 0; i < field.aliases.length; i++) {
        final aliasCombo = field.aliasSchemaSuffixes[i];
        buffer.writeln(
          '  static const int _\$aliasKey\$$aliasCombo = '
          '${field.aliasIndices[i]};',
        );
      }
    }
  }

  void _writeSchemaKeyOptionsTable(
    StringBuffer buffer,
    String schemaName,
    List<FieldDescriptor> nonIgnoredFields,
  ) {
    buffer.writeln();
    buffer.writeln('  // KeyOptions Table');
    if (model.allOptionsKeys.isEmpty) {
      buffer.writeln(
        '  static final KeyOptions _\$keyOptions = KeyOptions.of(const []);',
      );
    } else {
      buffer.writeln(
        '  static final KeyOptions _\$keyOptions = KeyOptions.of(const [',
      );
      for (final field in nonIgnoredFields) {
        final suffix = field.schemaSuffix;
        buffer.writeln('    $schemaName._\$name\$$suffix,');
        for (final aliasCombo in field.aliasSchemaSuffixes) {
          buffer.writeln('    $schemaName._\$alias\$$aliasCombo,');
        }
      }
      buffer.writeln('  ]);');
    }
  }

  static String _enumKeyOptionsBlock(
    String label,
    String optionFieldName,
    List<String> constants,
  ) {
    final out = StringBuffer()
      ..writeln()
      ..writeln('  // Enum Options for $label')
      ..writeln(
        '  static final KeyOptions $optionFieldName = KeyOptions.of(const [',
      );
    for (final constant in constants) {
      out.writeln('    ${escapeDartString(constant)},');
    }
    out.writeln('  ]);');
    return out.toString();
  }

  void _writeSchemaBitmaskValidation(StringBuffer buffer, String schemaName) {
    final chunkCount = _maskChunkCount;
    buffer.writeln();
    buffer.writeln('  // Bitmask Flags strictly for Required Fields');
    if (chunkCount == 1) {
      _writeSingleChunkSchemaBitmask(buffer, schemaName);
    } else {
      _writeMultiChunkSchemaBitmask(buffer, chunkCount);
    }
  }

  void _writeSingleChunkSchemaBitmask(StringBuffer buffer, String schemaName) {
    buffer.writeln('  static const $schemaName _\$none = $schemaName(0);');
    for (final reqField in model.requiredFields) {
      final suffix = reqField.schemaSuffix;
      buffer.writeln(
        '  static const int _\$bit\$$suffix = 1 << ${reqField.reqBitIndex};',
      );
      buffer.writeln(
        '  static const $schemaName _\$flag\$$suffix = '
        '$schemaName(_\$bit\$$suffix);',
      );
    }

    buffer.writeln();
    buffer.writeln(
      '  // Combined Golden Bitmask for fast single-instruction check',
    );
    final goldenExpr = model.requiredFields
        .map((f) => '_\$bit\$${f.schemaSuffix}')
        .join(' | ');
    buffer.writeln(
      '  static const $schemaName _\$golden = $schemaName($goldenExpr);',
    );

    buffer.writeln();
    buffer.writeln("  @pragma('vm:prefer-inline')");
    buffer.writeln('  $schemaName operator |($schemaName other) =>');
    buffer.writeln('      $schemaName(_value | other._value);');

    buffer.writeln();
    buffer.writeln(
      '  /// Validates required fields in 1 CPU test instruction on the fast path.',
    );
    buffer.writeln("  @pragma('vm:prefer-inline')");
    buffer.writeln('  void _\$validate() {');
    buffer.writeln(
      '    if ((_value & _\$golden._value) != _\$golden._value) {',
    );
    buffer.writeln('      _\$throwMissingFields();');
    buffer.writeln('    }');
    buffer.writeln('  }');

    buffer.writeln();
    buffer.writeln('  /// Out-of-line cold diagnostic reporting');
    buffer.writeln('  Never _\$throwMissingFields() {');
    buffer.writeln('    final _\$missing = <String>[];');
    for (final reqField in model.requiredFields) {
      final suffix = reqField.schemaSuffix;
      buffer.writeln('    if ((_value & _\$bit\$$suffix) == 0) {');
      buffer.writeln('      _\$missing.add(_\$name\$$suffix);');
      buffer.writeln('    }');
    }
    buffer.writeln(
      "    throw CodableException('Missing required fields for "
      "${model.className}: \${_\$missing.join(\", \")}');",
    );
    buffer.writeln('  }');
  }

  void _writeMultiChunkSchemaBitmask(StringBuffer buffer, int chunkCount) {
    for (final reqField in model.requiredFields) {
      final suffix = reqField.schemaSuffix;
      final localBit = reqField.reqBitIndex! % _bitsPerMaskChunk;
      buffer.writeln('  static const int _\$bit\$$suffix = 1 << $localBit;');
    }

    buffer.writeln();
    buffer.writeln(
      '  // Chunked 30-bit Golden Bitmasks (Smi-safe across VM, Wasm, and JS)',
    );
    for (var c = 0; c < chunkCount; c++) {
      final chunkFields = model.requiredFields.where(
        (f) => f.reqBitIndex! ~/ _bitsPerMaskChunk == c,
      );
      final goldenExpr = chunkFields
          .map((f) => '_\$bit\$${f.schemaSuffix}')
          .join(' | ');
      buffer.writeln('  static const int _\$golden$c = $goldenExpr;');
    }

    final params = [for (var c = 0; c < chunkCount; c++) 'int _\$seen$c']
        .join(', ');
    final args = [for (var c = 0; c < chunkCount; c++) '_\$seen$c'].join(', ');
    final checks = [
      for (var c = 0; c < chunkCount; c++)
        '(_\$seen$c & _\$golden$c) != _\$golden$c',
    ].join(' ||\n        ');

    buffer.writeln();
    buffer.writeln("  @pragma('vm:prefer-inline')");
    buffer.writeln('  static void _\$validateChunks($params) {');
    buffer.writeln('    if ($checks) {');
    buffer.writeln('      _\$throwMissingFields($args);');
    buffer.writeln('    }');
    buffer.writeln('  }');

    buffer.writeln();
    buffer.writeln('  /// Out-of-line cold diagnostic reporting');
    buffer.writeln('  static Never _\$throwMissingFields($params) {');
    buffer.writeln('    final _\$missing = <String>[];');
    for (final reqField in model.requiredFields) {
      final chunk = reqField.reqBitIndex! ~/ _bitsPerMaskChunk;
      final suffix = reqField.schemaSuffix;
      buffer.writeln('    if ((_\$seen$chunk & _\$bit\$$suffix) == 0) {');
      buffer.writeln('      _\$missing.add(_\$name\$$suffix);');
      buffer.writeln('    }');
    }
    buffer.writeln(
      "    throw CodableException('Missing required fields for "
      "${model.className}: \${_\$missing.join(\", \")}');",
    );
    buffer.writeln('  }');
  }

  void _writeDecoder(StringBuffer buffer) {
    final schemaName = '_\$${model.className}Schema';

    buffer.writeln('@override');
    buffer.writeln(
      '${model.instantiatedClassName} decode(Decoder _\$decoder) {',
    );
    buffer.writeln(
      '  final _\$keyed = _\$decoder.keyed(options: $schemaName._\$keyOptions);',
    );
    buffer.writeln();
    _writeLocalVarDeclarations(buffer);
    _writeKeyedSelectLoop(buffer, schemaName);
    _writeDecoderReturn(buffer);
  }

  void _writeLocalVarDeclarations(StringBuffer buffer) {
    for (final field in model.fields) {
      final localVar = _fieldLocalVar(field);
      if (field.hasDefaultValue && field.defaultValueCode != null) {
        final typeStr = renderTypeSource(field.type, _library);
        _writeDefaultVarDeclaration(buffer, field, typeStr, localVar);
      } else if (field.isNullable) {
        final typeStr = renderTypeSource(field.type, _library);
        buffer.writeln('  $typeStr $localVar;');
      } else {
        final typeStr = renderTypeSource(field.type, _library, nullable: true);
        buffer.writeln('  $typeStr $localVar;');
      }
    }
  }

  void _writeDefaultVarDeclaration(
    StringBuffer buffer,
    FieldDescriptor field,
    String typeStr,
    String localVar,
  ) {
    var defaultCode = field.defaultValueCode!;
    if (defaultCode.endsWith(';')) {
      defaultCode = defaultCode.substring(0, defaultCode.length - 1);
    }
    if (field.isNullable && defaultCode == 'null') {
      buffer.writeln('  $typeStr $localVar;');
      return;
    }
    buffer.writeln('  $typeStr $localVar = $defaultCode;');
  }

  void _writeKeyedSelectLoop(StringBuffer buffer, String schemaName) {
    final hasRequired = model.requiredFields.isNotEmpty;
    final useGolden = hasRequired && model.useGoldenMask;
    final chunkCount = useGolden ? _maskChunkCount : 0;

    if (hasRequired) {
      _writeSeenVarDeclarations(
        buffer,
        schemaName,
        useGolden: useGolden,
        chunkCount: chunkCount,
      );
      buffer.writeln();
    }

    buffer.writeln('  while (_\$keyed.moveNextKey()) {');
    buffer.writeln(
      '    switch (_\$keyed.selectKeyIndex($schemaName._\$keyOptions)) {',
    );

    final nonIgnoredFields = model.fields.where((f) => !f.ignore).toList();
    for (final field in nonIgnoredFields) {
      _writeKeyedFieldCase(buffer, field, schemaName, chunkCount: chunkCount);
    }

    buffer.writeln('      default:');
    buffer.writeln('        _\$keyed.skipValue();');
    buffer.writeln('    }');
    buffer.writeln('  }');
    buffer.writeln();

    if (hasRequired) {
      _writeRequiredFieldValidation(
        buffer,
        schemaName,
        useGolden: useGolden,
        chunkCount: chunkCount,
      );
      buffer.writeln();
    }
  }

  void _writeSeenVarDeclarations(
    StringBuffer buffer,
    String schemaName, {
    required bool useGolden,
    required int chunkCount,
  }) {
    if (useGolden && chunkCount == 1) {
      buffer.writeln('  var _\$seen = $schemaName._\$none;');
    } else if (useGolden) {
      for (var c = 0; c < chunkCount; c++) {
        buffer.writeln('  var _\$seen$c = 0;');
      }
    } else {
      for (final reqField in model.requiredFields) {
        buffer.writeln('  var _\$seen\$${reqField.schemaSuffix} = false;');
      }
    }
  }

  void _writeRequiredFieldValidation(
    StringBuffer buffer,
    String schemaName, {
    required bool useGolden,
    required int chunkCount,
  }) {
    if (useGolden) {
      _writeUnboundedTypeParamMaskMarks(
        buffer,
        schemaName,
        chunkCount: chunkCount,
      );
      if (chunkCount == 1) {
        buffer.writeln('  // Inlined fast-path check');
        buffer.writeln('  _\$seen._\$validate();');
      } else {
        final args = [for (var c = 0; c < chunkCount; c++) '_\$seen$c']
            .join(', ');
        buffer.writeln('  // Inlined chunked fast-path check');
        buffer.writeln('  $schemaName._\$validateChunks($args);');
      }
      return;
    }
    for (final reqField in model.requiredFields) {
      final suffix = reqField.schemaSuffix;
      if (reqField.isUnboundedTypeParameter) {
        final typeStr = renderTypeSource(reqField.type, _library);
        buffer.writeln('  if (!_\$seen\$$suffix && null is! $typeStr) {');
      } else {
        buffer.writeln('  if (!_\$seen\$$suffix) {');
      }
      buffer.writeln(
        '    throw CodableException.missingKey($schemaName._\$name\$$suffix);',
      );
      buffer.writeln('  }');
    }
  }

  void _writeUnboundedTypeParamMaskMarks(
    StringBuffer buffer,
    String schemaName, {
    required int chunkCount,
  }) {
    for (final reqField in model.requiredFields) {
      if (!reqField.isUnboundedTypeParameter) continue;
      final typeStr = renderTypeSource(reqField.type, _library);
      buffer.writeln('  if (null is $typeStr) {');
      if (chunkCount == 1) {
        buffer.writeln(
          '    _\$seen |= $schemaName._\$flag\$${reqField.schemaSuffix};',
        );
      } else {
        final chunk = reqField.reqBitIndex! ~/ _bitsPerMaskChunk;
        buffer.writeln(
          '    _\$seen$chunk |= $schemaName._\$bit\$${reqField.schemaSuffix};',
        );
      }
      buffer.writeln('  }');
    }
  }

  void _writeKeyedFieldCase(
    StringBuffer buffer,
    FieldDescriptor field,
    String schemaName, {
    required int chunkCount,
  }) {
    final suffix = field.schemaSuffix;
    final localVar = _fieldLocalVar(field);
    buffer.writeln('      case $schemaName._\$key\$$suffix:');
    for (final aliasCombo in field.aliasSchemaSuffixes) {
      buffer.writeln('      case $schemaName._\$aliasKey\$$aliasCombo:');
    }

    if (field.participatesInGoldenMask) {
      final dupMsg = escapeDartString('Duplicate field "${field.wireName}"');
      if (model.useGoldenMask && chunkCount == 1) {
        buffer.writeln(
          '        if ((_\$seen._value & $schemaName._\$bit\$$suffix) != 0) {',
        );
      } else if (model.useGoldenMask) {
        final chunk = field.reqBitIndex! ~/ _bitsPerMaskChunk;
        buffer.writeln(
          '        if ((_\$seen$chunk & $schemaName._\$bit\$$suffix) != 0) {',
        );
      } else {
        buffer.writeln('        if (_\$seen\$$suffix) {');
      }
      buffer.writeln('          throw const CodableException($dupMsg);');
      buffer.writeln('        }');
    }

    if (field.isNullable) {
      buffer.writeln('        if (_\$keyed.isNextNull()) {');
      buffer.writeln('          _\$keyed.readNull();');
      buffer.writeln('          $localVar = null;');
      buffer.writeln('        } else {');
      _writeKeyedFieldRead(buffer, field, indent: '          ');
      buffer.writeln('        }');
    } else if (field.isUnboundedTypeParameter) {
      final typeStr = renderTypeSource(field.type, _library);
      buffer.writeln(
        '        if (_\$keyed.isNextNull() && null is $typeStr) {',
      );
      buffer.writeln('          _\$keyed.readNull();');
      buffer.writeln('          $localVar = null as $typeStr;');
      buffer.writeln('        } else {');
      _writeKeyedFieldRead(buffer, field, indent: '          ');
      buffer.writeln('        }');
      if (field.participatesInGoldenMask) {
        _writeMarkFieldSeen(buffer, field, schemaName, chunkCount: chunkCount);
      }
    } else {
      _writeKeyedFieldRead(buffer, field, indent: '        ');
      if (field.participatesInGoldenMask) {
        _writeMarkFieldSeen(buffer, field, schemaName, chunkCount: chunkCount);
      }
    }
  }

  void _writeMarkFieldSeen(
    StringBuffer buffer,
    FieldDescriptor field,
    String schemaName, {
    required int chunkCount,
  }) {
    final suffix = field.schemaSuffix;
    if (model.useGoldenMask && chunkCount == 1) {
      buffer.writeln('        _\$seen |= $schemaName._\$flag\$$suffix;');
    } else if (model.useGoldenMask) {
      final chunk = field.reqBitIndex! ~/ _bitsPerMaskChunk;
      buffer.writeln('        _\$seen$chunk |= $schemaName._\$bit\$$suffix;');
    } else {
      buffer.writeln('        _\$seen\$$suffix = true;');
    }
  }

  void _writeKeyedFieldRead(
    StringBuffer buffer,
    FieldDescriptor field, {
    required String indent,
    TypeCategory? categoryOverride,
  }) {
    final localVar = _fieldLocalVar(field);
    switch (categoryOverride ?? field.category) {
      case TypeCategory.primitiveInt:
        buffer.writeln('$indent$localVar = _\$keyed.readInt();');
      case TypeCategory.primitiveDouble:
        buffer.writeln('$indent$localVar = _\$keyed.readDouble();');
      case TypeCategory.primitiveNum:
        buffer.writeln('$indent$localVar = _\$keyed.readNum();');
      case TypeCategory.primitiveString:
        buffer.writeln('$indent$localVar = _\$keyed.readString();');
      case TypeCategory.primitiveBool:
        buffer.writeln('$indent$localVar = _\$keyed.readBool();');
      case TypeCategory.enumType:
        _writeKeyedEnumFieldRead(buffer, field, indent: indent);
      case TypeCategory.custom:
        if (field.customDecoderCode != null) {
          buffer.writeln(
            '$indent$localVar = '
            '_\$keyed.decodeValue(${field.customDecoderCode});',
          );
        } else {
          _writeKeyedFieldRead(
            buffer,
            field,
            indent: indent,
            categoryOverride: field.nativeCategory,
          );
        }
      case TypeCategory.tuple:
        _writeKeyedTupleRead(buffer, field, indent: indent);
      case TypeCategory.list:
        _writeKeyedListRead(buffer, field, indent: indent);
      case TypeCategory.set:
        _writeKeyedSetRead(buffer, field, indent: indent);
      case TypeCategory.map:
        _writeKeyedMapRead(buffer, field, indent: indent);
      case TypeCategory.nestedCodable:
        final nonNullType = field.isNullable
            ? model.element.library.typeSystem.promoteToNonNull(field.type)
            : field.type;
        final codecExpr = _codecHelper.forType(
          nonNullType,
          CodecMode.decodable,
        );
        buffer.writeln(
          '$indent$localVar = $codecExpr.decode(_\$keyed.nestedDecoder());',
        );
      case TypeCategory.typeParameter:
        final nonNullType = field.isNullable
            ? model.element.library.typeSystem.promoteToNonNull(field.type)
            : field.type;
        final codecExpr = _codecHelper.forType(
          nonNullType,
          CodecMode.decodable,
        );
        buffer.writeln('$indent$localVar = _\$keyed.decodeValue($codecExpr);');
      case TypeCategory.unknown:
        throw StateError(
          'Unsupported unknown field type '
          '"${field.type.getDisplayString()}" for "${field.name}".',
        );
    }
  }

  void _writeKeyedTupleRead(
    StringBuffer buffer,
    FieldDescriptor field, {
    required String indent,
  }) {
    final localVar = _fieldLocalVar(field);
    final decodeExpr = _tupleDecodeExpr(field.type);
    final expectedLen = field.tupleLength!;
    final prefix = escapeDartString(
      'Expected tuple of length $expectedLen for "${field.wireName}", got ',
    );
    final prefixBody = prefix.substring(1, prefix.length - 1);
    buffer.writeln('$indent$localVar = $decodeExpr;');
    buffer.writeln('${indent}if ($localVar.length != $expectedLen) {');
    buffer.writeln(
      "$indent  throw CodableException('$prefixBody\${$localVar.length}', "
      'actualValue: $localVar.length);',
    );
    buffer.writeln('$indent}');
  }

  String _tupleDecodeExpr(DartType type) {
    final tdKind = classifyTypedDataKind(type);
    if (tdKind == TypedDataKind.float64) return '_\$keyed.decodeFloat64List()';
    if (tdKind == TypedDataKind.float32) {
      final target = renderStaticTargetSource(type, _library);
      return '$target.fromList(_\$keyed.decodeDoubleList())';
    }
    if (tdKind != null) {
      final target = renderStaticTargetSource(type, _library);
      return '$target.fromList(_\$keyed.decodeIntList())';
    }
    if (isIntegerTupleTargetType(type)) return '_\$keyed.decodeIntList()';
    return '_\$keyed.decodeDoubleList()';
  }

  void _writeKeyedEnumFieldRead(
    StringBuffer buffer,
    FieldDescriptor field, {
    required String indent,
  }) {
    final localVar = _fieldLocalVar(field);
    final typeStr = renderStaticTargetSource(field.type, _library);
    final optRef = model.registerEnumKeyOptions(
      field.type.element as EnumElement,
    );
    buffer.writeln(
      '${indent}final _\$enumIndex = _\$keyed.selectStringIndex($optRef);',
    );
    buffer.writeln(
      '${indent}if (_\$enumIndex >= 0 && _\$enumIndex < $typeStr.values.length) {',
    );
    buffer.writeln('$indent  $localVar = $typeStr.values[_\$enumIndex];');
    buffer.writeln('$indent} else {');
    buffer.writeln(
      "$indent  throw const CodableException('Unknown $typeStr value');",
    );
    buffer.writeln('$indent}');
  }

  void _writeKeyedListRead(
    StringBuffer buffer,
    FieldDescriptor field, {
    required String indent,
  }) {
    if (_tryWriteTypedDataListRead(buffer, field, indent: indent)) {
      return;
    }

    final elemType = field.elementType;
    if (elemType == null) {
      throw StateError(
        'Missing element type for List field "${field.name}" '
        '(${field.type.getDisplayString()}).',
      );
    }

    final isNullable = elemType.isNullableType;
    if (!isNullable &&
        _tryWriteNonNullFastListRead(buffer, field, elemType, indent: indent)) {
      return;
    }
    if (elemType.isDartCoreList) {
      _writeNestedListRead(buffer, field, elemType, indent: indent);
      return;
    }
    if (_isMapSetOrTypedList(elemType)) {
      buffer.write(
        _inlineCollectionDecodeCode(elemType, (
          target: _fieldLocalVar(field),
          declareType: null,
          decoderExpr: '_\$keyed.nestedDecoder()',
          indent: indent,
          depth: 0,
          tag: '',
        ), isSet: false),
      );
      return;
    }
    if (elemType.element is EnumElement) {
      _writeEnumListRead(buffer, field, elemType, indent: indent);
      return;
    }
    if (elemType is TypeParameterType ||
        (elemType.element != null &&
            const TypeClassifier().isCodableElement(elemType.element!))) {
      _writeDecodableCollectionRead(
        buffer,
        field,
        elemType,
        indent: indent,
        isSet: false,
      );
      return;
    }
    if (isNullable &&
        _tryWriteNullablePrimitiveListRead(
          buffer,
          field,
          elemType,
          indent: indent,
        )) {
      return;
    }
    throw StateError(
      'Unsupported List element type "${elemType.getDisplayString()}" for '
      'field "${field.name}".',
    );
  }

  bool _tryWriteTypedDataListRead(
    StringBuffer buffer,
    FieldDescriptor field, {
    required String indent,
  }) {
    final kind = classifyTypedDataKind(field.type);
    if (kind == null) return false;
    final expr = switch (kind) {
      TypedDataKind.uint8Bytes => '_\$keyed.readBytes()',
      TypedDataKind.float64 => '_\$keyed.decodeFloat64List()',
      TypedDataKind.float32 =>
        '${renderStaticTargetSource(field.type, _library)}'
            '.fromList(_\$keyed.decodeDoubleList())',
      TypedDataKind.intList =>
        '${renderStaticTargetSource(field.type, _library)}'
            '.fromList(_\$keyed.decodeIntList())',
    };
    buffer.writeln('$indent${_fieldLocalVar(field)} = $expr;');
    return true;
  }

  static String? _fastPrimitiveListCall(DartType type) {
    if (type.isNullableType) return null;
    if (type.isDartCoreInt) return 'decodeIntList()';
    if (type.isDartCoreDouble) return 'decodeDoubleList()';
    if (type.isDartCoreString) return 'decodeStringList()';
    if (type.isDartCoreBool) return 'decodeBoolList()';
    return null;
  }

  bool _tryWriteNonNullFastListRead(
    StringBuffer buffer,
    FieldDescriptor field,
    DartType elemType, {
    required String indent,
  }) {
    final localVar = _fieldLocalVar(field);
    final fastCall = _fastPrimitiveListCall(elemType);
    if (fastCall != null) {
      buffer.writeln('$indent$localVar = _\$keyed.$fastCall;');
      return true;
    }
    if (elemType.isDartCoreNum) {
      buffer.writeln(
        '$indent$localVar = _\$keyed.decodeList<num>('
        'Decodable.fromFunction((_\$d) => _\$d.singleValue().readNum()));',
      );
      return true;
    }
    final loopSpec = _unkeyedTypedLoopSpec(elemType);
    if (loopSpec != null) {
      _writeUnkeyedLoopListRead(
        buffer,
        localVar,
        loopSpec.$1,
        loopSpec.$2,
        indent: indent,
      );
      return true;
    }
    return false;
  }

  (String, String)? _unkeyedTypedLoopSpec(DartType elemType) {
    final kind = classifyTypedDataKind(elemType);
    if (kind == null) return null;
    final typeStr = renderTypeSource(elemType, _library);
    return switch (kind) {
      TypedDataKind.uint8Bytes => (typeStr, '_\$u.readBytes()'),
      TypedDataKind.float64 => (typeStr, '_\$u.decodeFloat64List()'),
      TypedDataKind.float32 => (
        typeStr,
        '${renderStaticTargetSource(elemType, _library)}'
            '.fromList(_\$u.decodeDoubleList())',
      ),
      TypedDataKind.intList => (
        typeStr,
        '${renderStaticTargetSource(elemType, _library)}'
            '.fromList(_\$u.decodeIntList())',
      ),
    };
  }

  void _writeNestedListRead(
    StringBuffer buffer,
    FieldDescriptor field,
    DartType elemType, {
    required String indent,
  }) {
    final localVar = _fieldLocalVar(field);
    final inner = elemType is InterfaceType && elemType.typeArguments.isNotEmpty
        ? elemType.typeArguments.first
        : null;
    if (inner == null) {
      throw StateError(
        'Missing element type for nested List "${elemType.getDisplayString()}" '
        'in "${field.name}".',
      );
    }
    if (!elemType.isNullableType) {
      final fastSpec = _nestedFastListSpec(inner);
      if (fastSpec != null) {
        _writeUnkeyedLoopListRead(
          buffer,
          localVar,
          fastSpec.$1,
          fastSpec.$2,
          indent: indent,
        );
        return;
      }
    }
    final innerExpr = _generateUnkeyedElementExpr(inner);
    final decodeExpr = elemType.isNullableType
        ? '_\$u.decodeNullableList($innerExpr)'
        : '_\$u.decodeList($innerExpr)';
    _writeUnkeyedLoopListRead(
      buffer,
      localVar,
      renderTypeSource(elemType, _library),
      decodeExpr,
      indent: indent,
    );
  }

  (String, String)? _nestedFastListSpec(DartType inner) {
    final fastCall = _fastPrimitiveListCall(inner);
    if (fastCall != null) {
      return ('List<${renderTypeSource(inner, _library)}>', '_\$u.$fastCall');
    }
    return null;
  }

  static bool _isMapOrSetType(DartType type) =>
      type.isDartCoreMap || type.isDartCoreSet;

  static bool _isMapSetOrTypedList(DartType type) {
    if (_isMapOrSetType(type)) return true;
    final tdKind = classifyTypedDataKind(type);
    return tdKind != null && tdKind != TypedDataKind.uint8Bytes;
  }

  static bool _isNestedSetElementCollection(DartType type) =>
      _isMapSetOrTypedList(type) ||
      type.isDartCoreList ||
      classifyTypedDataKind(type) == TypedDataKind.uint8Bytes;

  void _writeUnkeyedLoopListRead(
    StringBuffer buffer,
    String targetVar,
    String listElementType,
    String decodeExpr, {
    required String indent,
  }) {
    buffer.writeln(
      '$indent{\n'
      '$indent  final _\$u = _\$keyed.nestedDecoder().unkeyed();\n'
      '$indent  final _\$l = <$listElementType>[];\n'
      '$indent  while (_\$u.moveNext()) {\n'
      '$indent    _\$l.add($decodeExpr);\n'
      '$indent  }\n'
      '$indent  $targetVar = _\$l;\n'
      '$indent}',
    );
  }

  void _writeEnumListRead(
    StringBuffer buffer,
    FieldDescriptor field,
    DartType elemType, {
    required String indent,
  }) {
    buffer.writeln(
      '$indent${_fieldLocalVar(field)} = _\$keyed.decodeList('
      '${_enumDecodableExpr(elemType)});',
    );
  }

  String _enumDecodableExpr(DartType enumType) {
    final enumCode = renderStaticTargetSource(enumType, _library);
    final optRef = model.registerEnumKeyOptions(
      enumType.element as EnumElement,
    );
    if (enumType.isNullableType) {
      return 'Decodable.fromFunction((_\$d) { '
          'final _\$raw = _\$d.singleValue().readNullableString(); '
          'if (_\$raw == null) return null; '
          'final _\$idx = $optRef.indexOf(_\$raw); '
          'if (_\$idx < 0) { '
          "throw CodableException('Unknown $enumCode value: \"\${_\$raw}\"', "
          'actualValue: _\$raw); '
          '} '
          'return $enumCode.values[_\$idx]; })';
    }
    return 'Decodable.fromFunction((_\$d) { '
        'final _\$raw = _\$d.singleValue().readString(); '
        'final _\$idx = $optRef.indexOf(_\$raw); '
        'if (_\$idx < 0) { '
        "throw CodableException('Unknown $enumCode value: \"\${_\$raw}\"', "
        'actualValue: _\$raw); '
        '} '
        'return $enumCode.values[_\$idx]; })';
  }

  void _writeDecodableCollectionRead(
    StringBuffer buffer,
    FieldDescriptor field,
    DartType elemType, {
    required String indent,
    required bool isSet,
  }) {
    final localVar = _fieldLocalVar(field);
    final typeSystem = model.element.library.typeSystem;
    final elemDisplay = renderTypeSource(elemType, _library);
    if (elemType.isNullableType) {
      final nonNull = typeSystem.promoteToNonNull(elemType);
      final codecExpr = _codecHelper.forType(nonNull, CodecMode.decodable);
      buffer.writeln(
        _conditionalNullUnkeyedBlock(
          localVar,
          elemDisplay,
          codecExpr,
          nullGuard: '_\$u.isNextNull()',
          nullExpr: 'null',
          indent: indent,
          isSet: isSet,
        ),
      );
      return;
    }
    final codecExpr = _codecHelper.forType(elemType, CodecMode.decodable);
    if (elemType is TypeParameterType &&
        typeSystem.isPotentiallyNullable(elemType)) {
      buffer.writeln(
        _conditionalNullUnkeyedBlock(
          localVar,
          elemDisplay,
          codecExpr,
          nullGuard: 'null is $elemDisplay && _\$u.isNextNull()',
          nullExpr: 'null as $elemDisplay',
          indent: indent,
          isSet: isSet,
        ),
      );
      return;
    }
    final suffix = isSet ? '.toSet()' : '';
    buffer.writeln(
      '$indent$localVar = $codecExpr.decodeList(_\$keyed.nestedDecoder())$suffix;',
    );
  }

  static String _conditionalNullUnkeyedBlock(
    String targetVar,
    String elemTypeDisplay,
    String codecExpr, {
    required String nullGuard,
    required String nullExpr,
    required String indent,
    required bool isSet,
  }) {
    final varName = isSet ? '_\$s' : '_\$l';
    final literal = isSet ? '<$elemTypeDisplay>{}' : '<$elemTypeDisplay>[]';
    return '$indent{\n'
        '$indent  final _\$u = _\$keyed.nestedDecoder().unkeyed();\n'
        '$indent  final $varName = $literal;\n'
        '$indent  while (_\$u.moveNext()) {\n'
        '$indent    if ($nullGuard) {\n'
        '$indent      _\$u.readNull();\n'
        '$indent      $varName.add($nullExpr);\n'
        '$indent    } else {\n'
        '$indent      $varName.add($codecExpr.decode(_\$u.nestedDecoder()));\n'
        '$indent    }\n'
        '$indent  }\n'
        '$indent  $targetVar = $varName;\n'
        '$indent}';
  }

  bool _tryWriteNullablePrimitiveListRead(
    StringBuffer buffer,
    FieldDescriptor field,
    DartType elemType, {
    required String indent,
  }) {
    final methods = _primitiveSingleValueMethods(elemType);
    if (methods == null) return false;
    final typeStr = renderTypeSource(elemType, _library);
    buffer.writeln(
      '$indent${_fieldLocalVar(field)} = _\$keyed.decodeList<$typeStr>('
      'Decodable.fromFunction((_\$d) => _\$d.singleValue().${methods.$2}()));',
    );
    return true;
  }

  String _generateUnkeyedElementExpr(DartType type) {
    if (type.isDartCoreList) {
      return _generateUnkeyedListElementExpr(type);
    }
    if (_isMapSetOrTypedList(type)) {
      final body = _decoderValueCode(type, (
        target: '_\$res',
        declareType: renderTypeSource(type, _library),
        decoderExpr: '_\$d',
        indent: '  ',
        depth: 0,
        tag: '',
      ));
      return 'Decodable.fromFunction((_\$d) {\n$body  return _\$res;\n})';
    }
    if (type is TypeParameterType ||
        (type.element != null &&
            const TypeClassifier().isCodableElement(type.element!))) {
      return _unkeyedDecodableElementExpr(type);
    }
    if (type.element is EnumElement) {
      return _enumDecodableExpr(type);
    }
    return _generatePrimitiveUnkeyedElementExpr(type);
  }

  String _unkeyedDecodableElementExpr(DartType type) {
    final typeSystem = model.element.library.typeSystem;
    if (type.isNullableType) {
      final nonNull = typeSystem.promoteToNonNull(type);
      final codecExpr = _codecHelper.forType(nonNull, CodecMode.decodable);
      return 'Decodable.fromFunction((_\$d) { final _\$sv = _\$d.singleValue(); '
          'if (_\$sv.isNull()) { _\$sv.readNull(); return null; } '
          'return $codecExpr.decode(_\$d); })';
    }
    final codecExpr = _codecHelper.forType(type, CodecMode.decodable);
    if (type is TypeParameterType && typeSystem.isPotentiallyNullable(type)) {
      final typeStr = renderTypeSource(type, _library);
      return 'Decodable.fromFunction((_\$d) { '
          'if (null is $typeStr) { final _\$sv = _\$d.singleValue(); '
          'if (_\$sv.isNull()) { _\$sv.readNull(); return null as $typeStr; } } '
          'return $codecExpr.decode(_\$d); })';
    }
    return codecExpr;
  }

  String _generateUnkeyedListElementExpr(DartType type) {
    final inner = type is InterfaceType && type.typeArguments.isNotEmpty
        ? type.typeArguments.first
        : null;
    if (inner == null) {
      throw StateError(
        'Missing element type for nested List "${type.getDisplayString()}".',
      );
    }
    final innerExpr = _generateUnkeyedElementExpr(inner);
    if (type.isNullableType) {
      return 'Decodable.fromFunction((_\$d) { final _\$sv = _\$d.singleValue(); if (_\$sv.isNull()) { _\$sv.readNull(); return null; } return ($innerExpr).decodeList(_\$d); })';
    }
    return '($innerExpr).list';
  }

  static String _generatePrimitiveUnkeyedElementExpr(DartType type) {
    final method = _primitiveSingleValueReadMethod(type);
    if (method != null) {
      return 'Decodable.fromFunction((_\$d) => _\$d.singleValue().$method())';
    }
    throw StateError(
      'Unsupported unkeyed element type "${type.getDisplayString()}".',
    );
  }

  static (String, String)? _primitiveSingleValueMethods(DartType type) {
    if (type.isDartCoreInt) return ('readInt', 'readNullableInt');
    if (type.isDartCoreDouble) return ('readDouble', 'readNullableDouble');
    if (type.isDartCoreNum) return ('readNum', 'readNullableNum');
    if (type.isDartCoreString) return ('readString', 'readNullableString');
    if (type.isDartCoreBool) return ('readBool', 'readNullableBool');
    if (classifyTypedDataKind(type) == TypedDataKind.uint8Bytes) {
      return ('readBytes', 'readNullableBytes');
    }
    return null;
  }

  static String? _primitiveSingleValueReadMethod(DartType type) {
    final methods = _primitiveSingleValueMethods(type);
    if (methods == null) return null;
    return type.isNullableType ? methods.$2 : methods.$1;
  }

  void _writeKeyedSetRead(
    StringBuffer buffer,
    FieldDescriptor field, {
    required String indent,
  }) {
    final localVar = _fieldLocalVar(field);
    final elemType = field.elementType;
    if (elemType == null) {
      throw StateError(
        'Missing element type for Set field "${field.name}" '
        '(${field.type.getDisplayString()}).',
      );
    }
    final fastSet = _tryFastOrPrimitiveSetLine(localVar, elemType, indent);
    if (fastSet != null) {
      buffer.writeln(fastSet);
      return;
    }
    if (_isNestedSetElementCollection(elemType)) {
      buffer.write(
        _inlineCollectionDecodeCode(elemType, (
          target: localVar,
          declareType: null,
          decoderExpr: '_\$keyed.nestedDecoder()',
          indent: indent,
          depth: 0,
          tag: '',
        ), isSet: true),
      );
      return;
    }
    if (elemType.element is EnumElement) {
      final decExpr = _enumDecodableExpr(elemType);
      buffer.writeln(
        '$indent$localVar = _\$keyed.decodeList($decExpr).toSet();',
      );
      return;
    }
    if (elemType is TypeParameterType ||
        (elemType.element != null &&
            const TypeClassifier().isCodableElement(elemType.element!))) {
      _writeDecodableCollectionRead(
        buffer,
        field,
        elemType,
        indent: indent,
        isSet: true,
      );
      return;
    }
    throw StateError(
      'Unsupported Set element type "${elemType.getDisplayString()}" for '
      'field "${field.name}".',
    );
  }

  String? _tryFastOrPrimitiveSetLine(
    String targetVar,
    DartType elemType,
    String indent,
  ) {
    final fastCall = _fastPrimitiveListCall(elemType);
    if (fastCall != null) {
      return '$indent$targetVar = _\$keyed.$fastCall.toSet();';
    }
    final svMethod = _primitiveSingleValueReadMethod(elemType);
    if (svMethod != null) {
      final elemTypeStr = renderTypeSource(elemType, _library);
      return '$indent$targetVar = _\$keyed.decodeList<$elemTypeStr>('
          'Decodable.fromFunction((_\$d) => _\$d.singleValue().$svMethod())).toSet();';
    }
    return null;
  }

  void _writeKeyedMapRead(
    StringBuffer buffer,
    FieldDescriptor field, {
    required String indent,
  }) {
    buffer.write(
      _inlineMapDecodeCode(field.mapKeyType, field.mapValueType, (
        target: _fieldLocalVar(field),
        declareType: null,
        decoderExpr: '_\$keyed.nestedDecoder()',
        indent: indent,
        depth: 0,
        tag: '',
      )),
    );
  }

  static String _slotSuffix(_DecoderSlot slot, {bool emptyAtZero = false}) =>
      emptyAtZero && slot.depth == 0 && slot.tag.isEmpty
      ? ''
      : '${slot.depth}${slot.tag}';

  String _inlineMapDecodeCode(
    DartType? keyType,
    DartType? valType,
    _DecoderSlot slot,
  ) {
    if (isStringMapKey(keyType)) {
      return _inlineStringMapDecodeCode(valType, slot);
    }
    return _inlineGenericMapDecodeCode(keyType, valType, slot);
  }

  String _inlineStringMapDecodeCode(DartType? valType, _DecoderSlot slot) {
    if (valType == null) {
      throw StateError('Missing value type for String-keyed Map.');
    }
    final sfx = _slotSuffix(slot, emptyAtZero: true);
    final kVar = '_\$k$sfx';
    final mapVar = '_\$m$sfx';
    final keyVar = '_\$key$sfx';
    final valTypeStr = renderTypeSource(valType, _library);
    final indent = slot.indent;
    final out = StringBuffer();
    if (slot.declareType != null) {
      out.writeln('$indent${slot.declareType} ${slot.target};');
    }
    out
      ..writeln('$indent{')
      ..writeln('$indent  final $kVar = ${slot.decoderExpr}.keyed();')
      ..writeln('$indent  final $mapVar = <String, $valTypeStr>{};')
      ..writeln('$indent  while ($kVar.moveNextKey()) {')
      ..writeln('$indent    final $keyVar = $kVar.nextKey();')
      ..write(
        _keyedMapValueDecodeCode(valType, kVar, (
          target: '$mapVar[$keyVar]',
          declareType: null,
          decoderExpr: '$kVar.nestedDecoder()',
          indent: '$indent    ',
          depth: slot.depth + 1,
          tag: slot.tag,
        )),
      )
      ..writeln('$indent  }')
      ..writeln('$indent  ${slot.target} = $mapVar;')
      ..writeln('$indent}');
    return out.toString();
  }

  String _keyedMapValueDecodeCode(
    DartType? type,
    String kVar,
    _DecoderSlot slot,
  ) {
    if (type == null) {
      throw StateError('Missing Map value type.');
    }
    final scalarMethod = _primitiveSingleValueReadMethod(type);
    if (scalarMethod != null) {
      return '${slot.indent}${slot.target} = $kVar.$scalarMethod();\n';
    }
    if (!type.isNullableType) {
      if (type is TypeParameterType &&
          model.element.library.typeSystem.isPotentiallyNullable(type)) {
        final typeStr = renderTypeSource(type, _library);
        final indent = slot.indent;
        final out = StringBuffer()
          ..writeln('${indent}if (null is $typeStr && $kVar.isNextNull()) {')
          ..writeln('$indent  $kVar.readNull();')
          ..writeln('$indent  ${slot.target} = null as $typeStr;')
          ..writeln('$indent} else {')
          ..write(
            _nonNullKeyedMapValueDecodeCode(type, kVar, (
              target: slot.target,
              declareType: null,
              decoderExpr: '$kVar.nestedDecoder()',
              indent: '$indent  ',
              depth: slot.depth + 1,
              tag: slot.tag,
            )),
          )
          ..writeln('$indent}');
        return out.toString();
      }
      return _nonNullKeyedMapValueDecodeCode(type, kVar, slot);
    }
    final indent = slot.indent;
    final out = StringBuffer()
      ..writeln('${indent}if ($kVar.isNextNull()) {')
      ..writeln('$indent  $kVar.readNull();')
      ..writeln('$indent  ${slot.target} = null;')
      ..writeln('$indent} else {')
      ..write(
        _nonNullKeyedMapValueDecodeCode(type, kVar, (
          target: slot.target,
          declareType: null,
          decoderExpr: '$kVar.nestedDecoder()',
          indent: '$indent  ',
          depth: slot.depth + 1,
          tag: slot.tag,
        )),
      )
      ..writeln('$indent}');
    return out.toString();
  }

  String _nonNullKeyedMapValueDecodeCode(
    DartType type,
    String kVar,
    _DecoderSlot slot,
  ) {
    if (type.element is EnumElement) {
      return _keyedEnumValueDecodeCode(type, kVar, slot);
    }
    final fastExpr = _keyedDirectCollectionDecodeExpr(type, kVar);
    if (fastExpr != null) {
      return '${slot.indent}${slot.target} = $fastExpr;\n';
    }
    return _nonNullComplexDecoderValueCode(type, slot);
  }

  String _keyedEnumValueDecodeCode(
    DartType type,
    String kVar,
    _DecoderSlot slot,
  ) {
    final enumCode = renderStaticTargetSource(type, _library);
    final optRef = model.registerEnumKeyOptions(type.element as EnumElement);
    final indent = slot.indent;
    final sfx = _slotSuffix(slot);
    final rawVar = '_\$rawEnum$sfx';
    final idxVar = '_\$enumIdx$sfx';
    return '${indent}final $rawVar = $kVar.readString();\n'
        '${indent}final $idxVar = $optRef.indexOf($rawVar);\n'
        '${indent}if ($idxVar < 0) {\n'
        "$indent  throw CodableException('Unknown $enumCode value: \"\${$rawVar}\"', actualValue: $rawVar);\n"
        '$indent}\n'
        '$indent${slot.target} = $enumCode.values[$idxVar];\n';
  }

  String? _keyedDirectCollectionDecodeExpr(DartType type, String kVar) {
    final tdKind = classifyTypedDataKind(type);
    if (tdKind != null && tdKind != TypedDataKind.uint8Bytes) {
      return switch (tdKind) {
        TypedDataKind.float64 => '$kVar.decodeFloat64List()',
        TypedDataKind.float32 =>
          '${renderStaticTargetSource(type, _library)}'
              '.fromList($kVar.decodeDoubleList())',
        TypedDataKind.intList =>
          '${renderStaticTargetSource(type, _library)}'
              '.fromList($kVar.decodeIntList())',
        TypedDataKind.uint8Bytes => null,
      };
    }
    final isList = type.isDartCoreList;
    final isSet = type.isDartCoreSet;
    if (!isList && !isSet) return null;
    final inner = typeArgAt(type, 0);
    final fastCall = inner != null ? _fastPrimitiveListCall(inner) : null;
    if (fastCall == null) return null;
    return isSet ? '$kVar.$fastCall.toSet()' : '$kVar.$fastCall';
  }

  String _inlineGenericMapDecodeCode(
    DartType? keyType,
    DartType? valType,
    _DecoderSlot slot,
  ) {
    if (keyType == null || valType == null) {
      throw StateError('Missing key or value type for Map.');
    }
    final sfx = _slotSuffix(slot, emptyAtZero: true);
    final mDecVar = '_\$mDecoder$sfx';
    final mapVar = '_\$m$sfx';
    final keyVar = '_\$key$sfx';
    final keyTypeStr = renderTypeSource(keyType, _library);
    final valTypeStr = renderTypeSource(valType, _library);
    final indent = slot.indent;
    final bodyIndent = '$indent    ';
    final out = StringBuffer();
    if (slot.declareType != null) {
      out.writeln('$indent${slot.declareType} ${slot.target};');
    }
    out
      ..writeln('$indent{')
      ..writeln('$indent  final $mDecVar = ${slot.decoderExpr}.map();')
      ..writeln('$indent  final $mapVar = <$keyTypeStr, $valTypeStr>{};')
      ..writeln('$indent  while ($mDecVar.moveNextEntry()) {')
      ..write(
        _decoderValueCode(keyType, (
          target: keyVar,
          declareType: keyTypeStr,
          decoderExpr: '$mDecVar.keyDecoder()',
          indent: bodyIndent,
          depth: slot.depth + 1,
          tag: '${slot.tag}Key',
        )),
      )
      ..write(
        _decoderValueCode(valType, (
          target: '$mapVar[$keyVar]',
          declareType: null,
          decoderExpr: '$mDecVar.valueDecoder()',
          indent: bodyIndent,
          depth: slot.depth + 1,
          tag: '${slot.tag}Val',
        )),
      )
      ..writeln('$indent  }')
      ..writeln('$indent  ${slot.target} = $mapVar;')
      ..writeln('$indent}');
    return out.toString();
  }

  String _decoderValueCode(DartType? type, _DecoderSlot slot) {
    final assignLhs = slot.declareType != null
        ? 'final ${slot.target}'
        : slot.target;
    if (type == null) {
      throw StateError('Missing nested value type.');
    }
    final scalarMethod = _primitiveSingleValueReadMethod(type);
    if (scalarMethod != null) {
      return '${slot.indent}$assignLhs = '
          '${slot.decoderExpr}.singleValue().$scalarMethod();\n';
    }
    if (type.element is EnumElement) {
      return _enumDecoderValueCode(type, slot);
    }
    if (!type.isNullableType) {
      if (type is TypeParameterType &&
          model.element.library.typeSystem.isPotentiallyNullable(type)) {
        return _potentiallyNullableDecoderValueCode(type, slot);
      }
      return _nonNullComplexDecoderValueCode(type, slot);
    }
    final sfx = _slotSuffix(slot);
    final decVar = '_\$dec$sfx';
    final svVar = '_\$sv$sfx';
    final indent = slot.indent;
    final out = StringBuffer();
    if (slot.declareType != null) {
      out.writeln('$indent${slot.declareType} ${slot.target};');
    }
    out
      ..writeln('${indent}final $decVar = ${slot.decoderExpr};')
      ..writeln('${indent}final $svVar = $decVar.singleValue();')
      ..writeln('${indent}if ($svVar.isNull()) {')
      ..writeln('$indent  $svVar.readNull();')
      ..writeln('$indent  ${slot.target} = null;')
      ..writeln('$indent} else {')
      ..write(
        _nonNullComplexDecoderValueCode(type, (
          target: slot.target,
          declareType: null,
          decoderExpr: decVar,
          indent: '$indent  ',
          depth: slot.depth + 1,
          tag: slot.tag,
        )),
      )
      ..writeln('$indent}');
    return out.toString();
  }

  String _potentiallyNullableDecoderValueCode(
    TypeParameterType type,
    _DecoderSlot slot,
  ) {
    final sfx = _slotSuffix(slot);
    final decVar = '_\$dec$sfx';
    final svVar = '_\$sv$sfx';
    final indent = slot.indent;
    final typeStr = renderTypeSource(type, _library);
    final codecExpr = _codecHelper.forType(type, CodecMode.decodable);
    final out = StringBuffer();
    if (slot.declareType != null) {
      out.writeln('$indent${slot.declareType} ${slot.target};');
    }
    out
      ..writeln('${indent}final $decVar = ${slot.decoderExpr};')
      ..writeln('${indent}if (null is $typeStr) {')
      ..writeln('$indent  final $svVar = $decVar.singleValue();')
      ..writeln('$indent  if ($svVar.isNull()) {')
      ..writeln('$indent    $svVar.readNull();')
      ..writeln('$indent    ${slot.target} = null as $typeStr;')
      ..writeln('$indent  } else {')
      ..writeln('$indent    ${slot.target} = $codecExpr.decode($decVar);')
      ..writeln('$indent  }')
      ..writeln('$indent} else {')
      ..writeln('$indent  ${slot.target} = $codecExpr.decode($decVar);')
      ..writeln('$indent}');
    return out.toString();
  }

  String _enumDecoderValueCode(DartType type, _DecoderSlot slot) {
    final enumCode = renderStaticTargetSource(type, _library);
    final optRef = model.registerEnumKeyOptions(type.element as EnumElement);
    final indent = slot.indent;
    final sfx = _slotSuffix(slot);
    final rawVar = '_\$rawEnum$sfx';
    final idxVar = '_\$enumIdx$sfx';
    if (!type.isNullableType) {
      final assignLhs = slot.declareType != null
          ? 'final ${slot.target}'
          : slot.target;
      return '${indent}final $rawVar = '
          '${slot.decoderExpr}.singleValue().readString();\n'
          '${indent}final $idxVar = $optRef.indexOf($rawVar);\n'
          '${indent}if ($idxVar < 0) {\n'
          "$indent  throw CodableException('Unknown $enumCode value: \"\${$rawVar}\"', actualValue: $rawVar);\n"
          '$indent}\n'
          '$indent$assignLhs = $enumCode.values[$idxVar];\n';
    }
    final out = StringBuffer();
    if (slot.declareType != null) {
      out.writeln('$indent${slot.declareType} ${slot.target};');
    }
    out
      ..writeln(
        '${indent}final $rawVar = '
        '${slot.decoderExpr}.singleValue().readNullableString();',
      )
      ..writeln('${indent}if ($rawVar == null) {')
      ..writeln('$indent  ${slot.target} = null;')
      ..writeln('$indent} else {')
      ..writeln('$indent  final $idxVar = $optRef.indexOf($rawVar);')
      ..writeln('$indent  if ($idxVar < 0) {')
      ..writeln(
        "$indent    throw CodableException('Unknown $enumCode value: \"\${$rawVar}\"', actualValue: $rawVar);",
      )
      ..writeln('$indent  }')
      ..writeln('$indent  ${slot.target} = $enumCode.values[$idxVar];')
      ..writeln('$indent}');
    return out.toString();
  }

  String _nonNullComplexDecoderValueCode(DartType type, _DecoderSlot slot) {
    final singleExpr = _nonNullComplexSingleExpr(type, slot.decoderExpr);
    final assignLhs = slot.declareType != null
        ? 'final ${slot.target}'
        : slot.target;
    if (singleExpr != null) {
      return '${slot.indent}$assignLhs = $singleExpr;\n';
    }
    final typedCode = _tryTypedDataDecodeCode(type, slot);
    if (typedCode != null) return typedCode;
    if (type.isDartCoreMap) {
      return _inlineMapDecodeCode(typeArgAt(type, 0), typeArgAt(type, 1), slot);
    }
    final isSet = type.isDartCoreSet;
    if (isSet || type.isDartCoreList) {
      return _inlineCollectionDecodeCode(
        typeArgAt(type, 0),
        slot,
        isSet: isSet,
      );
    }
    throw StateError(
      'Unsupported nested value type "${type.getDisplayString()}".',
    );
  }

  String? _nonNullComplexSingleExpr(DartType type, String decExpr) {
    final nonNullType = model.element.library.typeSystem.promoteToNonNull(type);
    if (_isDirectSingleDecodable(nonNullType)) {
      final codecExpr = _codecHelper.forType(nonNullType, CodecMode.decodable);
      return '$codecExpr.decode($decExpr)';
    }
    final isSet = nonNullType.isDartCoreSet;
    final isList = nonNullType.isDartCoreList;
    if (!isList && !isSet) return null;
    final inner = typeArgAt(nonNullType, 0);
    if (inner == null || !_isNonNullListDecodable(inner)) return null;
    final suffix = isSet ? '.toSet()' : '';
    final codecExpr = _codecHelper.forType(inner, CodecMode.decodable);
    return '$codecExpr.decodeList($decExpr)$suffix';
  }

  static bool _isDirectSingleDecodable(DartType nonNullType) =>
      nonNullType is TypeParameterType ||
      (nonNullType.element != null &&
          const TypeClassifier().isCodableElement(nonNullType.element!));

  bool _isNonNullListDecodable(DartType inner) {
    if (inner.isNullableType) return false;
    if (inner is TypeParameterType) {
      return !model.element.library.typeSystem.isPotentiallyNullable(inner);
    }
    return inner.element != null &&
        const TypeClassifier().isCodableElement(inner.element!);
  }

  String? _tryTypedDataDecodeCode(DartType type, _DecoderSlot slot) {
    final tdKind = classifyTypedDataKind(type);
    if (tdKind == null || tdKind == TypedDataKind.uint8Bytes) return null;
    final target = renderStaticTargetSource(type, _library);
    final spec = switch (tdKind) {
      TypedDataKind.float64 ||
      TypedDataKind.float32 => ('double', 'readDouble()'),
      TypedDataKind.intList => ('int', 'readInt()'),
      TypedDataKind.uint8Bytes => throw StateError('Unreachable'),
    };
    final sfx = _slotSuffix(slot, emptyAtZero: true);
    final uVar = '_\$u$sfx';
    final lVar = '_\$l$sfx';
    final indent = slot.indent;
    final out = StringBuffer();
    if (slot.declareType != null) {
      out.writeln('$indent${slot.declareType} ${slot.target};');
    }
    out
      ..writeln('$indent{')
      ..writeln('$indent  final $uVar = ${slot.decoderExpr}.unkeyed();')
      ..writeln('$indent  final $lVar = <${spec.$1}>[];')
      ..writeln('$indent  while ($uVar.moveNext()) {')
      ..writeln('$indent    $lVar.add($uVar.${spec.$2});')
      ..writeln('$indent  }')
      ..writeln('$indent  ${slot.target} = $target.fromList($lVar);')
      ..writeln('$indent}');
    return out.toString();
  }

  static String? _unkeyedDirectReadExpr(DartType? inner, String uVar) {
    if (inner == null || inner.isNullableType) return null;
    if (inner.isDartCoreInt) return '$uVar.readInt()';
    if (inner.isDartCoreDouble) return '$uVar.readDouble()';
    if (inner.isDartCoreNum) return '$uVar.readNum()';
    if (inner.isDartCoreString) return '$uVar.readString()';
    if (inner.isDartCoreBool) return '$uVar.readBool()';
    if (classifyTypedDataKind(inner) == TypedDataKind.uint8Bytes) {
      return '$uVar.readBytes()';
    }
    return null;
  }

  String _inlineCollectionDecodeCode(
    DartType? inner,
    _DecoderSlot slot, {
    required bool isSet,
  }) {
    if (inner == null) {
      throw StateError('Missing element type for nested collection.');
    }
    final sfx = _slotSuffix(slot, emptyAtZero: true);
    final uVar = '_\$u$sfx';
    final colVar = isSet ? '_\$s$sfx' : '_\$l$sfx';
    final innerStr = renderTypeSource(inner, _library);
    final literal = isSet ? '<$innerStr>{}' : '<$innerStr>[]';
    final indent = slot.indent;
    final directExpr = _unkeyedDirectReadExpr(inner, uVar);

    final out = StringBuffer();
    if (slot.declareType != null) {
      out.writeln('$indent${slot.declareType} ${slot.target};');
    }
    out
      ..writeln('$indent{')
      ..writeln('$indent  final $uVar = ${slot.decoderExpr}.unkeyed();')
      ..writeln('$indent  final $colVar = $literal;')
      ..writeln('$indent  while ($uVar.moveNext()) {');
    if (directExpr != null) {
      out.writeln('$indent    $colVar.add($directExpr);');
    } else {
      final itemVar = '_\$item$sfx';
      out
        ..write(
          _decoderValueCode(inner, (
            target: itemVar,
            declareType: innerStr,
            decoderExpr: '$uVar.nestedDecoder()',
            indent: '$indent    ',
            depth: slot.depth + 1,
            tag: slot.tag,
          )),
        )
        ..writeln('$indent    $colVar.add($itemVar);');
    }
    out
      ..writeln('$indent  }')
      ..writeln('$indent  ${slot.target} = $colVar;')
      ..writeln('$indent}');
    return out.toString();
  }

  void _writeDecoderReturn(StringBuffer buffer) {
    final ctorTarget = model.constructorInvocationTarget;
    if (model.fields.isEmpty) {
      final constPrefix = model.isConstConstructor ? 'const ' : '';
      buffer.writeln('  return $constPrefix$ctorTarget();');
      buffer.writeln('}');
      return;
    }
    buffer.writeln('  return $ctorTarget(');
    for (final field in model.fields) {
      final localVar = _fieldLocalVar(field);
      final isNullableOrHasDefault = field.isNullable || field.hasDefaultValue;
      final argValue = isNullableOrHasDefault
          ? localVar
          : (field.isUnboundedTypeParameter
                ? '$localVar as ${renderTypeSource(field.type, _library)}'
                : '$localVar!');

      if (field.isPositional) {
        buffer.writeln('    $argValue,');
      } else {
        buffer.writeln('    ${field.name}: $argValue,');
      }
    }
    buffer.writeln('  );');
    buffer.writeln('}');
  }

  void _writeListDecoder(StringBuffer buffer) {
    final nonIgnoredFields = model.fields.where((f) => !f.ignore).toList();
    final isUniformDouble = model.isUniformDoubleModel;
    final instantiated = model.instantiatedClassName;
    final ctorTarget = model.constructorInvocationTarget;

    buffer.writeln('List<$instantiated> decodeList(Decoder _\$decoder) {');

    if (isUniformDouble) {
      final kCount = nonIgnoredFields.length;
      buffer.writeln(
        '  final _\$flatDoubles = _\$decoder.decodeUniformDoubleList(const [',
      );
      for (final field in nonIgnoredFields) {
        final allAliases = [field.wireName, ...field.aliases];
        final formatted = allAliases.map(escapeDartString).join(', ');
        buffer.writeln('    [$formatted],');
      }
      buffer.writeln('  ]);');
      buffer.writeln('  if (_\$flatDoubles != null) {');
      buffer.writeln('    final _\$count = _\$flatDoubles.length ~/ $kCount;');
      buffer.writeln('    return List<$instantiated>.generate(');
      buffer.writeln('      _\$count,');
      buffer.writeln('      (_\$i) => $ctorTarget(');
      for (var k = 0; k < kCount; k++) {
        final field = nonIgnoredFields[k];
        final access = '_\$flatDoubles[_\$i * $kCount + $k]';
        if (field.isPositional) {
          buffer.writeln('        $access,');
        } else {
          buffer.writeln('        ${field.name}: $access,');
        }
      }
      buffer.writeln('      ),');
      buffer.writeln('      growable: true,');
      buffer.writeln('    );');
      buffer.writeln('  }');
      buffer.writeln();
    }

    buffer.writeln('  final _\$unkeyed = _\$decoder.unkeyed();');
    buffer.writeln('  final _\$list = <$instantiated>[];');
    buffer.writeln('  while (_\$unkeyed.moveNext()) {');
    buffer.writeln('    _\$list.add(decode(_\$unkeyed.nestedDecoder()));');
    buffer.writeln('  }');
    buffer.writeln('  return _\$list;');
    buffer.writeln('}');
  }
}
