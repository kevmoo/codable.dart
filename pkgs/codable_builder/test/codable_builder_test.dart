// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

@TestOn('vm')
library;

import 'dart:io';

import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:checks/checks.dart';
import 'package:codable_builder/src/codable_builder_base.dart';
import 'package:codable_builder/src/decoder_helper.dart';
import 'package:codable_builder/src/encoder_helper.dart';
import 'package:codable_builder/src/field_descriptor.dart';
import 'package:codable_builder/src/model_visitor.dart';
import 'package:codable_builder/src/type_helper.dart';
import 'package:source_gen/source_gen.dart';
import 'package:test/test.dart';

void main() {
  late AnalysisContextCollection collection;
  late String fixturePath;
  late CompilationUnit unit;

  setUpAll(() async {
    final candidate1 = File(
      'pkgs/codable_builder/test/fixtures/test_models.dart',
    );
    final candidate2 = File('test/fixtures/test_models.dart');
    final fixtureFile = candidate1.existsSync() ? candidate1 : candidate2;
    fixturePath = fixtureFile.absolute.path;
    collection = AnalysisContextCollection(includedPaths: [fixturePath]);
    final context = collection.contextFor(fixturePath);
    final session = context.currentSession;
    final resolved =
        await session.getResolvedUnit(fixturePath) as ResolvedUnitResult;
    unit = resolved.unit;
  });

  ClassElement? findClass(String className) {
    for (final decl in unit.declarations) {
      if (decl is ClassDeclaration &&
          decl.declaredFragment?.element.name == className) {
        return decl.declaredFragment?.element;
      }
    }
    return null;
  }

  String runGeneratorFor(String className) {
    final element = findClass(className);
    if (element == null) throw StateError('Class $className not found');
    final annotation = codableTypeChecker.firstAnnotationOf(element);
    if (annotation == null) {
      throw StateError('No @GenerateCodable annotation on $className');
    }
    final model = const ModelVisitor().visitClass(
      element,
      ConstantReader(annotation),
    );
    return generateForModel(model);
  }

  group('CodableGenerator Code Synthesis & Validation Tests', () {
    test(
      'generates schema, decoder, and encoder for positional Point model',
      () {
        final output = runGeneratorFor('Point');

        // Verify schema extension type
        check(output)
            .contains('extension type const _\$PointSchema(int _value)');
        check(output).contains("static const String _\$name\$X = 'x';");
        check(output).contains("static const String _\$name\$Y = 'y';");
        check(output).contains('static const int _\$key\$X = 0;');
        check(output).contains('static const int _\$key\$Y = 1;');
        check(output).contains(
          'static final KeyOptions _\$keyOptions = KeyOptions(const [',
        );
        check(output).contains('_\$name\$X,');
        check(output).contains('_\$name\$Y,');
        check(output).contains('static const int _\$bit\$X = 1 << 0;');
        check(output).contains('static const int _\$bit\$Y = 1 << 1;');
        check(output)
            .contains('static const int _\$golden0 = _\$bit\$X | _\$bit\$Y;');
        check(output).not(.it()..contains('_\$flag\$'));
        check(output).not(.it()..contains('_\$none'));
        check(output).not(.it()..contains('operator |'));

        check(output).contains('static void _\$validate(int _\$seen0)');
        check(output).contains('_\$throwMissingFields(int _\$seen0)');
        check(output).contains('kind: CodableErrorKind.missingKey');
        check(output).contains('kind: CodableErrorKind.duplicateKey');
        check(output).not(.it()..contains('decodeUniformDoubleList'));
        check(output).not(.it()..contains('decodeList('));

        // Verify companion class and universal decoder
        check(
          output,
        ).contains('final class PointCodable implements KeyedCodable<Point>');
        check(output).contains('const PointCodable();');
        check(output)
            .contains('int encodedFieldCount(Point _\$instance) => 2;');
        check(output).contains(
          'void encodeFields(Point _\$instance, KeyedEncoder _\$keyed)',
        );
        check(output).contains('Point decode(Decoder _\$decoder)');
        check(output).contains(
          'final _\$keyed = _\$decoder.keyed(options: _\$PointSchema._\$keyOptions);',
        );
        check(output).contains('var _\$seen0 = 0;');
        check(output).contains('while (_\$keyed.moveNextKey())');
        check(output).contains(
          'switch (_\$keyed.selectKeyIndex(_\$PointSchema._\$keyOptions))',
        );
        check(output).contains('case _\$PointSchema._\$key\$X:');
        check(output).contains('_\$v\$X = _\$keyed.readDouble();');
        check(output).contains('_\$seen0 |= _\$PointSchema._\$bit\$X;');
        check(output).contains('case _\$PointSchema._\$key\$Y:');
        check(output).contains('_\$v\$Y = _\$keyed.readDouble();');
        check(output).contains('_\$seen0 |= _\$PointSchema._\$bit\$Y;');
        check(output).contains('_\$PointSchema._\$validate(_\$seen0);');
        // No redundant `break;` in switch cases
        check(output).not(.it()..contains('break;'));
        // Positional constructor call
        check(
          output,
        ).contains('return Point(\n      _\$v\$X!,\n      _\$v\$Y!,\n    );');

        // Verify universal encoder delegating to encodeFields on non-nullable model
        check(output)
            .contains('void encode(Point _\$instance, Encoder _\$encoder)');
        check(
          output,
        ).contains('encodeFields(_\$instance, _\$encoder.keyed(length: 2));');
        check(output).contains(
          '_\$keyed.encodeDouble(_\$PointSchema._\$name\$X, _\$instance.x);',
        );
        check(output).contains(
          '_\$keyed.encodeDouble(_\$PointSchema._\$name\$Y, _\$instance.y);',
        );
      },
    );

    test('generates schema and handlers for enums, aliases, Float64List, and field renaming', () {
      final output = runGeneratorFor('UserAccount');

      // FieldRename.snake
      check(output).contains(
        "static const String _\$name\$EmailAddress = 'email_address';",
      );
      // Aliases in lowerCamelCase
      check(
        output,
      ).contains("static const String _\$alias\$EmailAddressEmail = 'email';");
      check(output).contains(
        "static const String _\$alias\$EmailAddressContactEmail = 'contact_email';",
      );
      // Options referencing constants
      check(output).contains('_\$name\$EmailAddress,');
      check(output).contains('_\$alias\$EmailAddressEmail,');
      check(output).contains('_\$alias\$EmailAddressContactEmail,');
      // Zero-allocation enum options (deduplicated by EnumElement)
      check(output).contains(
        'static final KeyOptions _\$enum\$UserRole = KeyOptions(const [',
      );
      check(output).contains("'admin',");
      check(output).contains("'member',");
      check(output).contains("'guest',");
      // Keyed selectStringIndex for enums with structured error kind
      check(output).contains(
        'final _\$enumIndex = _\$keyed.selectStringIndex(_\$UserAccountSchema._\$enum\$UserRole);',
      );
      check(output).contains('kind: CodableErrorKind.invalidValue');
      // Float64List decode & encode
      check(output).contains('_\$v\$Location = _\$keyed.decodeFloat64List();');
      check(output).contains('final _\$v\$Location = _\$instance.location;');
      check(output).contains(
        '_\$keyed.encodeDoubleList(_\$UserAccountSchema._\$name\$Location, _\$v\$Location);',
      );
      // Ignored field internalId not in schema options
      check(output).not(.it()..contains('_\$name\$InternalId'));
      // Named constructor invocation with defaults
      check(output).contains('id: _\$v\$Id!,');
      check(output).contains('emailAddress: _\$v\$EmailAddress!,');
      check(output).contains('role: _\$v\$Role!,');
      check(output).contains('tags: _\$v\$Tags,');
      check(output).contains('location: _\$v\$Location,');
      check(output).contains('internalId: _\$v\$InternalId,');
    });

    test('throws InvalidGenerationSourceError when ignored parameter is required without default', () {
      check(() => runGeneratorFor('InvalidIgnoredField'))
          .throws<InvalidGenerationSourceError>();
    });

    test(
      'supports nested @GenerateCodable domain classes and collection generics',
      () {
        final output = runGeneratorFor('Enterprise');

        // Nested decoder call
        check(output).contains(
          '_\$v\$Headquarter = const AddressCodable().decode(_\$keyed.nestedDecoder());',
        );
        // List of nested codable
        check(output).contains(
          '_\$v\$Branches = const AddressCodable().decodeList(_\$keyed.nestedDecoder());',
        );
        // Set of string
        check(
          output,
        ).contains('_\$v\$Categories = _\$keyed.decodeStringList().toSet();');
        // Map<String, int> via 1-hop KeyedDecoder + zero-closure KeyedEncoder
        check(output)
            .contains('final _\$k = _\$keyed.nestedDecoder().keyed();');
        check(output).contains('_\$m[_\$key] = _\$k.readInt();');
        check(output).contains(
          'final _\$k = _\$keyed.nestedEncoder(_\$EnterpriseSchema._\$name\$HeadcountByDept).keyed(length: _\$instance.headcountByDept.length);',
        );
        check(output).contains('_\$k.encodeInt(_\$entry.key, _\$entry.value);');
        check(output).not(.it()..contains('.map('));
        // Nested encoder call
        check(output).contains(
          '_\$keyed.encodeValue(_\$EnterpriseSchema._\$name\$Headquarter, _\$instance.headquarter, const AddressCodable());',
        );
      },
    );

    test('generates code for custom decoders via UserProfileCustom', () {
      final output = runGeneratorFor('UserProfileCustom');

      check(
        output,
      ).contains('_\$v\$Zip = _\$keyed.decodeValue(const ZipCodeDecoder());');
      check(output).contains(
        '_\$keyed.encodeValue(_\$UserProfileCustomSchema._\$name\$Zip, _\$instance.zip, const ZipCodeDecoder());',
      );
    });

    test(
      'generates code for enum collections and nullable collections in Team',
      () {
        final output = runGeneratorFor('Team');

        check(output).not(.it()..contains('.byName('));
        check(output)
            .contains('_\$TeamSchema._\$enum\$UserRole.indexOf(_\$raw)');
        check(output).contains('kind: CodableErrorKind.invalidValue');
        check(output).contains('actualValue: _\$raw');
        check(output)
            .contains('_\$v\$NullableTags = _\$keyed.decodeList<String?>');
        check(output)
            .contains('final _\$k = _\$keyed.nestedDecoder().keyed();');
        check(output).contains('_\$m[_\$key] = _\$k.readNullableInt();');
        check(output).contains(
          'final _\$k = _\$keyed.nestedEncoder(_\$TeamSchema._\$name\$Scores).keyed(length: _\$instance.scores.length);',
        );
        check(output).contains('_\$k.encodeNull(_\$entry.key);');
        check(output).not(.it()..contains('.map('));
        check(output).contains(
          '_\$keyed.encodeList(_\$TeamSchema._\$name\$Roles, _\$instance.roles, Encodable.fromFunction((UserRole _\$item, _\$e) {',
        );
      },
    );

    test(
      'generates specialized list decoders for PrimitiveCollectionsModel',
      () {
        final output = runGeneratorFor('PrimitiveCollectionsModel');

        check(output).contains('_\$v\$Ints = _\$keyed.decodeIntList();');
        check(output).contains('_\$v\$Doubles = _\$keyed.decodeDoubleList();');
        check(output).contains('_\$v\$Strings = _\$keyed.decodeStringList();');
        check(output).contains('_\$v\$Bools = _\$keyed.decodeBoolList();');
        check(output)
            .contains('_\$v\$Float64s = _\$keyed.decodeFloat64List();');
        check(output).contains('_\$l.add(_\$u.decodeDoubleList());');
        check(output).contains('_\$v\$Matrix = _\$l;');
        check(output).contains('_\$l.add(_\$u.decodeFloat64List());');
        check(output).contains('_\$v\$NestedFloats = _\$l;');
      },
    );

    test(
      'generates 30-bit Smi-safe chunked golden masks for >30 required fields',
      () {
        final out35 = runGeneratorFor('WideModel35');
        check(out35).contains('static const int _\$bit\$F29 = 1 << 29;');
        check(out35).contains('static const int _\$bit\$F30 = 1 << 0;');
        check(out35).contains('static const int _\$bit\$F34 = 1 << 4;');
        check(out35).contains('static const int _\$golden0 =');
        check(out35).contains('static const int _\$golden1 =');
        check(out35).contains('_\$validate(_\$seen0, _\$seen1)');
        check(out35).not(.it()..contains('1 << 30'));
        check(out35).not(.it()..contains('operator |'));

        final out63 = runGeneratorFor('HugeModel63');
        check(out63).contains('static const int _\$golden0 =');
        check(out63).contains('static const int _\$golden1 =');
        check(out63).contains('static const int _\$golden2 =');
        check(out63).contains('_\$validate(_\$seen0, _\$seen1, _\$seen2)');
        check(out63).not(.it()..contains('1 << 30'));

        // Zero-arg generic const constructor must omit `const` (invalid with type params)
        final emptyGenOut = runGeneratorFor('EmptyGeneric');
        check(emptyGenOut).contains('return EmptyGeneric<T>();');
        check(emptyGenOut).not(.it()..contains('const EmptyGeneric<T>()'));
      },
    );

    test('omits dead bitmask scaffolding on 0-required models', () {
      final emptyOut = runGeneratorFor('EmptyRecord');
      check(emptyOut).not(.it()..contains('operator |'));
      check(emptyOut).not(.it()..contains('_\$seen'));
      check(emptyOut).not(.it()..contains('_\$validate'));

      final allNullOut = runGeneratorFor('AllNullableModel');
      check(allNullOut).not(.it()..contains('operator |'));
      check(allNullOut).not(.it()..contains('_\$seen'));
      check(allNullOut).not(.it()..contains('_\$validate'));
    });

    test('omits isNextNull() for non-nullable fields and retains it for nullable fields', () {
      final pointOutput = runGeneratorFor('Point');
      check(pointOutput).not(.it()..contains('isNextNull()'));

      final userAccountOutput = runGeneratorFor('UserAccount');
      // UserAccount has 1 nullable field (`location`) and 4 non-nullable fields
      check('isNextNull()'.allMatches(userAccountOutput).length).equals(1);
    });

    test('generates readNum / readNullableNum and int-preserving num collection codecs for NumericMeasurement', () {
      final output = runGeneratorFor('NumericMeasurement');

      check(output).contains('_\$v\$Score = _\$keyed.readNum();');
      check(output).contains('_\$v\$OptionalScore = _\$keyed.readNum();');
      check(output).contains(
        '_\$v\$Samples = _\$keyed.decodeList<num>(Decodable.fromFunction((_\$d) => _\$d.singleValue().readNum()));',
      );
      check(output).contains(
        '_\$v\$NullableSamples = _\$keyed.decodeList<num?>(Decodable.fromFunction((_\$d) => _\$d.singleValue().readNullableNum()));',
      );
      check(output).contains(
        '_\$v\$DistinctValues = _\$keyed.decodeList<num>(Decodable.fromFunction((_\$d) => _\$d.singleValue().readNum())).toSet();',
      );
      check(output).contains('_\$m[_\$key] = _\$k.readNum();');
      check(output).contains('_\$m[_\$key] = _\$k.readNullableNum();');
      check(output).not(.it()..contains('.map('));
      check(output).not(.it()..contains('decodeUniformDoubleList'));
    });

    test('generates asymmetric and symmetric codec calls for CodableKeyVariantsModel', () {
      final output = runGeneratorFor('CodableKeyVariantsModel');

      check(
        output,
      ).contains('_\$v\$Zip = _\$keyed.decodeValue(const ZipCodeDecoder());');
      check(output).contains(
        '_\$keyed.encodeValue(_\$CodableKeyVariantsModelSchema._\$name\$Zip, _\$instance.zip, const ZipCodeDecoder());',
      );
      // decode-only falls back to native encodeString
      check(output).contains(
        '_\$v\$DecodeOnlyZip = _\$keyed.decodeValue(const ZipDecodeOnly());',
      );
      check(output).contains(
        '_\$keyed.encodeString(_\$CodableKeyVariantsModelSchema._\$name\$DecodeOnlyZip, _\$instance.decodeOnlyZip);',
      );
      // encode-only falls back to native readString
      check(output).contains('_\$v\$UpperCode = _\$keyed.readString();');
      check(output).contains(
        '_\$keyed.encodeValue(_\$CodableKeyVariantsModelSchema._\$name\$UpperCode, _\$instance.upperCode, const UpperCaseStringEncoder());',
      );
      // paired customDecoder + customEncoder
      check(output).contains(
        '_\$v\$CreatedAt = _\$keyed.decodeValue(const EpochMsDateTimeDecoder());',
      );
      check(output).contains(
        '_\$keyed.encodeValue(_\$CodableKeyVariantsModelSchema._\$name\$CreatedAt, _\$instance.createdAt, const EpochMsDateTimeEncoder());',
      );
    });

    test(
      'emits readBytes and encodeBytes for Uint8List fields and collections',
      () {
        final output = runGeneratorFor('BinaryPayloadModel');

        // Stored final nullable field delegates encode -> encodedFieldCount + encodeFields
        check(output).contains('var _\$count = 4;');
        check(output)
            .contains('if (_\$instance.signature != null) _\$count++;');
        check(output).contains(
          'encodeFields(_\$instance, _\$encoder.keyed(length: encodedFieldCount(_\$instance)));',
        );
        // Top-level Uint8List decode & encode
        check(output).contains('_\$v\$Payload = _\$keyed.readBytes();');
        check(output).contains(
          '_\$keyed.encodeBytes(_\$BinaryPayloadModelSchema._\$name\$Payload, _\$instance.payload);',
        );
        check(output).contains(
          '_\$keyed.encodeBytes(_\$BinaryPayloadModelSchema._\$name\$Signature, _\$v\$Signature);',
        );
        // List<Uint8List> & List<Uint8List?>
        check(output).contains('_\$l.add(_\$u.readBytes());');
        check(output).contains('_\$e.singleValue().encodeBytes(_\$item);');
        check(output).contains('_\$d.singleValue().readNullableBytes()');
        check(output)
            .contains('_\$e.singleValue().encodeNullableBytes(_\$item);');
        // Map<String, Uint8List> via 1-hop KeyedDecoder / KeyedEncoder
        check(output)
            .contains('final _\$k = _\$keyed.nestedDecoder().keyed();');
        check(output).contains('_\$m[_\$key] = _\$k.readBytes();');
        check(output)
            .contains('_\$k.encodeBytes(_\$entry.key, _\$entry.value);');
        check(output).not(.it()..contains('.map('));
        check(output).not(.it()..contains('decodeIntList'));
        check(output).not(.it()..contains('encodeIntList'));
      },
    );

    test('emits Map<int/UserRole, V> via map() and Map<String, List<int>> via keyed()', () {
      final output = runGeneratorFor('TypedKeyMapModel');

      // Explicit context-typed const {} defaults (not hardcoded to String)
      check(output)
          .contains('Map<int, String> _\$v\$StatusMessages = const {};');
      check(output).contains('Map<UserRole, int> _\$v\$RoleCounts = const {};');
      check(output).contains('Map<bool, double> _\$v\$FlagWeights = const {};');

      // Constant length hint across 4 non-nullable fields
      check(output)
          .contains('encodeFields(_\$instance, _\$encoder.keyed(length: 4));');

      // Zero closures across both decode and encode
      check(output).not(.it()..contains('fromFunction'));

      // Map<int, String> uses MapDecoder / MapEncoder
      check(output)
          .contains('final _\$mDecoder = _\$keyed.nestedDecoder().map();');
      check(output).contains(
        'final _\$m = _\$keyed.nestedEncoder(_\$TypedKeyMapModelSchema._\$name\$StatusMessages).map(length: _\$instance.statusMessages.length);',
      );
      check(output).contains(
        'final _\$key = _\$mDecoder.keyDecoder().singleValue().readInt();',
      );
      check(output)
          .contains('_\$m.keyEncoder().singleValue().encodeInt(_\$entry.key);');

      // Map<UserRole, int> uses MapDecoder / MapEncoder with schema KeyOptions
      check(output).contains(
        'static final KeyOptions _\$enum\$UserRole = KeyOptions(const [',
      );
      check(output).contains(
        'final _\$m = _\$keyed.nestedEncoder(_\$TypedKeyMapModelSchema._\$name\$RoleCounts).map(length: _\$instance.roleCounts.length);',
      );
      check(output)
          .contains('_\$TypedKeyMapModelSchema._\$enum\$UserRole.indexOf(');
      check(output).contains(
        '_\$m.keyEncoder().singleValue().encodeString(_\$entry.key.name);',
      );

      // Map<String, List<int>> buckets uses 1-hop KeyedDecoder / KeyedEncoder
      check(output).contains('final _\$k = _\$keyed.nestedDecoder().keyed();');
      check(output).contains('_\$m[_\$key] = _\$k.decodeIntList();');
      check(output).contains(
        'final _\$k = _\$keyed.nestedEncoder(_\$TypedKeyMapModelSchema._\$name\$Buckets).keyed(length: _\$instance.buckets.length);',
      );
      check(output)
          .contains('_\$k.encodeIntList(_\$entry.key, _\$entry.value);');
    });

    test('emits 1-hop KeyedDecoder / KeyedEncoder for enum, nullable @GenerateCodable, and nested String maps', () {
      final output = runGeneratorFor('StringKeyedNestedMapModel');

      check(output).not(.it()..contains('.map('));
      check(output).not(.it()..contains('fromFunction'));

      // Map<String, UserRole> via 1-hop KeyedDecoder + KeyOptions.indexOf + actualValue
      check(output).contains('= _\$k.readString();');
      check(output).contains(
        '_\$StringKeyedNestedMapModelSchema._\$enum\$UserRole.indexOf(',
      );
      check(output).contains('kind: CodableErrorKind.invalidValue');
      check(output).contains('actualValue:');
      check(output)
          .contains('_\$k.encodeString(_\$entry.key, _\$entry.value.name);');

      // Map<String, Address?> via isNextNull + nestedDecoder / nestedEncoder
      check(output).contains('if (_\$k.isNextNull()) {');
      check(output).contains(
        '_\$m[_\$key] = const AddressCodable().decode(_\$k.nestedDecoder());',
      );
      check(output).contains(
        'const AddressCodable().encode(_\$val1, _\$k.nestedEncoder(_\$entry.key));',
      );
      check(output).contains('_\$k.encodeNull(_\$entry.key);');

      // Map<String, Map<String, int>> via nested KeyedDecoder / KeyedEncoder
      check(output).contains('final _\$k1 = _\$k.nestedDecoder().keyed();');
      check(output).contains(
        'final _\$k1 = _\$k.nestedEncoder(_\$entry.key).keyed(length: _\$entry.value.length);',
      );
    });

    test('supports @GenerateCodable composite map keys and length: 0 on empty models', () {
      final compositeOutput = runGeneratorFor('CompositeKeyMapModel');
      check(compositeOutput)
          .contains('Map<Point, String> _\$v\$LabelsByPoint = const {};');
      check(compositeOutput)
          .contains('encodeFields(_\$instance, _\$encoder.keyed(length: 1));');
      check(compositeOutput)
          .contains('final _\$mDecoder = _\$keyed.nestedDecoder().map();');
      check(compositeOutput).contains(
        'final _\$m = _\$keyed.nestedEncoder(_\$CompositeKeyMapModelSchema._\$name\$LabelsByPoint).map(length: _\$instance.labelsByPoint.length);',
      );
      check(compositeOutput).contains(
        'final _\$key = const PointCodable().decode(_\$mDecoder.keyDecoder());',
      );
      check(compositeOutput).contains(
        'const PointCodable().encode(_\$entry.key, _\$m.keyEncoder());',
      );

      final emptyOutput = runGeneratorFor('EmptyRecord');
      check(emptyOutput).contains('_\$encoder.keyed(length: 0);');
      check(emptyOutput).contains('return const EmptyRecord();');

      // UserAccount has 4 fixed fields + stored final nullable `location` (+ 1 ignored)
      final userOutput = runGeneratorFor('UserAccount');
      check(userOutput).contains('var _\$count = 4;');
      check(userOutput)
          .contains('if (_\$instance.location != null) _\$count++;');
      check(userOutput).contains(
        'encodeFields(_\$instance, _\$encoder.keyed(length: encodedFieldCount(_\$instance)));',
      );
    });

    test('pre-counts nullable fields with single-read promoted locals and zero ! in encode', () {
      final telemetryOutput = runGeneratorFor('NullableGetterTelemetry');
      final encodeSection = telemetryOutput.substring(
        telemetryOutput.indexOf('void encode('),
      );

      check(encodeSection).contains('var _\$count = 1;');
      check(encodeSection).contains('final _\$v\$Tag = _\$instance.tag;');
      check(encodeSection).contains('if (_\$v\$Tag != null) _\$count++;');
      check(encodeSection).contains('final _\$v\$Score = _\$instance.score;');
      check(encodeSection).contains('if (_\$v\$Score != null) _\$count++;');
      check(encodeSection)
          .contains('final _\$v\$Location = _\$instance.location;');
      check(encodeSection).contains('if (_\$v\$Location != null) _\$count++;');
      check(encodeSection)
          .contains('final _\$keyed = _\$encoder.keyed(length: _\$count);');
      check(encodeSection).not(.it()..contains('_\$encoder.keyed()'));

      // Each nullable getter is read from `_$instance.` exactly once in encode
      check('_\$instance.tag'.allMatches(encodeSection).length).equals(1);
      check('_\$instance.score'.allMatches(encodeSection).length).equals(1);
      check('_\$instance.location'.allMatches(encodeSection).length).equals(1);
      // Promoted locals eliminate `!` null-assertions inside encode
      check(encodeSection).not(.it()..contains('!;'));
      check(encodeSection).not(.it()..contains('!,'));
      check(encodeSection).not(.it()..contains('!)'));

      // All-nullable stored final model delegates encode to encodeFields
      final allNullOutput = runGeneratorFor('AllNullableModel');
      check(allNullOutput).contains('var _\$count = 0;');
      final allNullEncode = allNullOutput.substring(
        allNullOutput.indexOf('void encode('),
      );
      check(allNullEncode).contains(
        'encodeFields(_\$instance, _\$encoder.keyed(length: encodedFieldCount(_\$instance)));',
      );
      check(allNullEncode).not(.it()..contains('final _\$v\$'));

      // Mutable nullable `var` keeps single-read hoisting in encode
      final mutableOutput = runGeneratorFor('MutableNullableModel');
      final mutableEncode = mutableOutput.substring(
        mutableOutput.indexOf('void encode('),
      );
      check(mutableEncode).contains('final _\$v\$Note = _\$instance.note;');
      check(mutableEncode).contains(
        '_\$keyed.encodeNull(_\$MutableNullableModelSchema._\$name\$AlwaysEmit);',
      );
      check(mutableEncode)
          .not(.it()..contains('encodedFieldCount(_\$instance)'));
    });

    test('emits UnkeyedDecoder.decodeList and decodeNullableList for 2D/3D @GenerateCodable lists', () {
      final output = runGeneratorFor('NestedModelGrid');

      check(output)
          .contains('_\$l.add(_\$u.decodeList(const PointCodable()));');
      check(output)
          .contains('_\$l.add(_\$u.decodeNullableList(const PointCodable()));');
      check(output)
          .contains('_\$l.add(_\$u.decodeList((const PointCodable()).list));');
    });

    test('synthesizes all 11 dart:typed_data list codecs', () {
      final portable = runGeneratorFor('PortableTypedDataModel');
      check(portable).not(.it()..contains('as dynamic'));
      check(portable).not(.it()..contains('.toString()'));
      check(portable).contains('_\$v\$Uint8 = _\$keyed.readBytes();');
      check(portable).contains(
        '_\$v\$Uint8Clamped = Uint8ClampedList.fromList(_\$keyed.decodeIntList());',
      );
      check(portable).contains(
        '_\$v\$Uint16 = Uint16List.fromList(_\$keyed.decodeIntList());',
      );
      check(portable).contains(
        '_\$v\$Uint32 = Uint32List.fromList(_\$keyed.decodeIntList());',
      );
      check(
        portable,
      ).contains('_\$v\$Int8 = Int8List.fromList(_\$keyed.decodeIntList());');
      check(
        portable,
      ).contains('_\$v\$Int16 = Int16List.fromList(_\$keyed.decodeIntList());');
      check(
        portable,
      ).contains('_\$v\$Int32 = Int32List.fromList(_\$keyed.decodeIntList());');
      check(portable).contains(
        '_\$v\$Float32 = Float32List.fromList(_\$keyed.decodeDoubleList());',
      );
      check(portable).contains('_\$v\$Float64 = _\$keyed.decodeFloat64List();');
      check(portable).contains('_\$keyed.encodeIntList(');
      check(portable).contains('_\$keyed.encodeDoubleList(');

      final vm64 = runGeneratorFor('Vm64BitTypedDataModel');
      check(vm64).not(.it()..contains('as dynamic'));
      check(
        vm64,
      ).contains('_\$v\$Int64 = Int64List.fromList(_\$keyed.decodeIntList());');
      check(vm64).contains(
        '_\$v\$Uint64 = Uint64List.fromList(_\$keyed.decodeIntList());',
      );
    });

    test('synthesizes @CodableKey(defaultValue:), disambiguated aliases, and StateError guards', () {
      final defaults = runGeneratorFor('DefaultValuesModel');
      check(defaults).contains("= 'guest';");
      check(defaults).contains('= UserRole.guest;');
      check(defaults).contains("= const ['alpha', 'beta'];");
      check(defaults).contains("= const {'env': 1};");
      check(defaults).contains('= const Point(1.5, -2.5);');
      check(defaults).contains('String? _\$v\$NullableOverride;');
      check(
        defaults,
      ).contains("String? _\$v\$OmittedDefaultKeepCtor = 'kept_ctor_default';");
      check(defaults).contains('List<double> _\$v\$Weights = const [1, 2];');
      check(defaults).contains('double _\$v\$HexDouble = 0x10;');
      check(defaults).contains('double _\$v\$ZeroDouble = 0;');
      check(defaults).contains('num _\$v\$CountNum = 1;');
      check(
        defaults,
      ).contains('List<List<int>> _\$v\$NestedIntRows = const [<int>[], [1]];');
      check(defaults).contains(
        'List<Map<String, int>> _\$v\$NestedStringIntMaps = const [<String, int>{}];',
      );
      check(defaults).not(.it()..contains('0x10.0'));

      final aliases = runGeneratorFor('EnumCollectionsAndAliasesModel');
      check(aliases)
          .contains("static const String _\$alias\$SlugFooBar = 'foo-bar';");
      check(aliases)
          .contains("static const String _\$alias\$SlugFooBar\$2 = 'foo_bar';");
      check(aliases).contains('static const int _\$aliasKey\$SlugFooBar = ');
      check(aliases).contains('static const int _\$aliasKey\$SlugFooBar\$2 = ');
      check(aliases)
          .contains('_\$mDecoder.keyDecoder().singleValue().readString()');
      check(aliases)
          .contains('_\$mDecoder.valueDecoder().singleValue().readString()');
      check(aliases).contains(
        '_\$mDecoder.valueDecoder().singleValue().readNullableString()',
      );

      // StateError guard when a synthetic unknown descriptor reaches helpers
      final pointEl = findClass('Point')!;
      final syntheticUnknown = ModelDescriptor(
        element: pointEl,
        className: 'SyntheticUnknown',
        createEncoder: true,
        createDecoder: true,
        fieldRename: const ModelVisitor()
            .visitClass(
              pointEl,
              ConstantReader(codableTypeChecker.firstAnnotationOf(pointEl)),
            )
            .fieldRename,
        fields: [
          FieldDescriptor(
            name: 'mystery',
            wireName: 'mystery',
            aliases: const [],
            type: pointEl.thisType,
            category: TypeCategory.unknown,
            isPositional: false,
            isNamed: true,
            isRequired: true,
            isNullable: false,
            hasDefaultValue: false,
            ignore: false,
            keyIndex: 0,
            aliasIndices: const [],
          ),
        ],
        requiredFields: const [],
        allOptionsKeys: const ['mystery'],
      );
      check(() => DecoderGeneratorHelper(syntheticUnknown).generateMethods())
          .throws<StateError>();
      check(() => EncoderGeneratorHelper(syntheticUnknown).generateMethod())
          .throws<StateError>();
    });

    test(
      'synthesizes generic, asymmetric, and polymorphic sealed companions',
      () {
        final envOut = runGeneratorFor('Envelope');
        check(envOut).contains(
          'final class EnvelopeCodable<T> implements KeyedCodable<Envelope<T>>',
        );
        check(envOut).contains('const EnvelopeCodable(');
        check(envOut).contains('if (null is T)');

        final dashOut = runGeneratorFor('GenericDashboard');
        check(dashOut)
            .contains('const EnvelopeCodable<Address>(AddressCodable())');
        check(dashOut).contains('static final EnvelopeCodable<Address?>');
        check(dashOut).contains('static final EnvelopeCodable<List<Point>>');
        check(dashOut)
            .contains('encodeFields(_\$instance, _\$encoder.keyed(length:');

        final outerOut = runGeneratorFor('OuterGenericWrapper');
        check(outerOut).not(.it()..contains('const EnvelopeCodable<U>'));

        final encodeOnlyOut = runGeneratorFor('EncodeOnlyBox');
        check(encodeOnlyOut).contains(
          'final class EncodeOnlyBoxCodable<T> implements KeyedEncodable<EncodeOnlyBox<T>>',
        );
        check(encodeOnlyOut).not(.it()..contains('_\$keyOptions'));
        check(encodeOnlyOut).not(.it()..contains('_\$key\$Item'));

        final encodeOnlyEnumOut = runGeneratorFor(
          'EncodeOnlyEnumEnvelopeModel',
        );
        check(encodeOnlyEnumOut).contains(
          'static final KeyOptions _\$enum\$UserRole = KeyOptions(const [',
        );
        check(encodeOnlyEnumOut).not(.it()..contains('_\$keyOptions'));

        final customDecEnumOut = runGeneratorFor(
          'CustomDecodedEnumEnvelopeModel',
        );
        check(customDecEnumOut).contains(
          'static final KeyOptions _\$enum\$UserRole = KeyOptions(const [',
        );

        final dualEnumOut = runGeneratorFor('DualEnumCollisionModel');
        check(dualEnumOut).contains(
          'static final KeyOptions _\$enum\$Status = KeyOptions(const [',
        );
        check(dualEnumOut).contains(
          'static final KeyOptions _\$enum\$Status\$2 = KeyOptions(const [',
        );

        final paymentOut = runGeneratorFor('PaymentMethod');
        check(paymentOut).contains(
          'final class PaymentMethodCodable implements KeyedCodable<PaymentMethod>',
        );
        check(paymentOut).not(.it()..contains('default:'));
        check(paymentOut).not(.it()..contains('final _\$subCodec = const'));

        final pluginOut = runGeneratorFor('PluginAction');
        check(pluginOut).contains('default:');
        check(pluginOut).contains('No registered subtype for');
        check(pluginOut).contains('kind: CodableErrorKind.unknownSubtype');

        final outcomeOut = runGeneratorFor('ApiOutcome');
        check(outcomeOut).contains(
          'final class ApiOutcomeCodable<T> implements KeyedCodable<ApiOutcome<T>>',
        );
        check(outcomeOut).contains('const ApiFailureCodable()');
      },
    );

    test('generated fixtures omit redundant switch breaks and use type=lint header', () {
      final candidate1 = File(
        'pkgs/codable_builder/test/fixtures/test_models.g.dart',
      );
      final candidate2 = File('test/fixtures/test_models.g.dart');
      final gFile = candidate1.existsSync() ? candidate1 : candidate2;
      final content = gFile.readAsStringSync();
      check(content).contains('// ignore_for_file: type=lint');
      check(content).not(.it()..contains('break;'));
    });

    _registerPrBCodegenTests(runGeneratorFor);
  });
}

void _registerPrBCodegenTests(String Function(String) runGeneratorFor) {
  test('emits native DateTime, Uri, Object?/dynamic/Object, and includeIfNull codegen', () {
    final std = runGeneratorFor('StdlibNativeModel');
    check(std).contains('_\$keyed.decodeValue(dateTimeCodable)');
    check(std).contains('_\$keyed.decodeValue(uriCodable)');
    check(std).contains('_\$keyed.decodeValue(jsonValueCodable)');
    check(std).contains('expectedType: Object,');
    check(std).contains('dateTimeCodable.decodeList(_\$keyed.nestedDecoder())');
    check(std)
        .contains('jsonValueCodable.decodeList(_\$keyed.nestedDecoder())');
    check(std).contains('_\$keyed.decodeList<dynamic>(jsonValueCodable)');
    check(std).contains('const EnvelopeCodable<DateTime>(dateTimeCodable)');
    check(std).contains('const EnvelopeCodable<Object?>(jsonValueCodable)');
    check(std).contains('_\$keyed.decodeValue(durationCodable)');
    check(std).contains('_\$keyed.decodeValue(const DurationCodable())');
    check(std).contains('_\$keyed.decodeValue(bigIntCodable)');
    check(std).contains('_\$keyed.decodeValue(const BigIntCodable())');
    check(std).contains(
      'encodeFields(_\$instance, _\$encoder.keyed(length: encodedFieldCount(_\$instance)));',
    );

    final incClass = runGeneratorFor('IncludeIfNullClassModel');
    check(incClass).contains('var _\$count = 4;');
    check(incClass).contains(
      '_\$keyed.encodeNull(_\$IncludeIfNullClassModelSchema._\$name\$Nickname);',
    );
    check(incClass).contains(
      '_\$keyed.encodeNull(_\$IncludeIfNullClassModelSchema._\$name\$DeletedAt);',
    );
    check(incClass).contains(
      '_\$keyed.encodeNull(_\$IncludeIfNullClassModelSchema._\$name\$Metadata);',
    );
    check(incClass).not(
      .it()..contains(
        '_\$keyed.encodeNull(_\$IncludeIfNullClassModelSchema._\$name\$OmittedWhenNull);',
      ),
    );

    final incDef = runGeneratorFor('IncludeIfNullDefaultsModel');
    check(incDef).contains('var _\$count = 3;');
    check(incDef).contains(
      '_\$keyed.encodeNull(_\$IncludeIfNullDefaultsModelSchema._\$name\$Label);',
    );
    check(incDef).contains(
      '_\$keyed.encodeNull(_\$IncludeIfNullDefaultsModelSchema._\$name\$ExplicitInclude);',
    );
    check(incDef).contains(
      '_\$keyed.encodeNull(_\$IncludeIfNullDefaultsModelSchema._\$name\$AnnDefaultNullable);',
    );
    check(incDef).not(
      .it()..contains(
        '_\$keyed.encodeNull(_\$IncludeIfNullDefaultsModelSchema._\$name\$OptOutLabel);',
      ),
    );
    check(incDef).not(
      .it()..contains(
        '_\$keyed.encodeNull(_\$IncludeIfNullDefaultsModelSchema._\$name\$NullOverrideDefault);',
      ),
    );

    final incGen = runGeneratorFor('IncludeIfNullGeneric');
    check(incGen).contains(
      'int encodedFieldCount(IncludeIfNullGeneric<T> _\$instance) => 2;',
    );
    check(incGen).contains(
      '_\$keyed.encodeNull(_\$IncludeIfNullGenericSchema._\$name\$Data);',
    );
  });

  test('generalizes recursive fast primitive list decoding to 2D/3D/4D, nullable inner lists, and nullable leaves', () {
    final out = runGeneratorFor('NestedPrimitiveListsModel');
    final decodeBody = out.substring(0, out.indexOf('int encodedFieldCount'));

    check(decodeBody).not(.it()..contains('Decodable.fromFunction'));
    check(decodeBody).contains('_\$l1.add(_\$u1.decodeDoubleList());');
    check(decodeBody).contains('_\$l.add(_\$u.decodeIntList());');
    check(decodeBody).contains('_\$l1.add(_\$u1.decodeIntList());');
    check(decodeBody).contains('_\$l2.add(_\$u2.decodeIntList());');
    check(decodeBody).contains('_\$l.add(_\$u.decodeStringList());');
    check(decodeBody).contains('_\$l1.add(_\$u1.decodeStringList());');
    check(decodeBody).contains('_\$l.add(_\$u.decodeBoolList());');
    check(decodeBody).contains('_\$l1.add(_\$u1.decodeBoolList());');
    check(decodeBody).contains('if (_\$u.isNextNull()) {');
    check(decodeBody).contains('if (_\$u1.isNextNull()) {');
    check(decodeBody).contains('_\$l1.add(_\$u1.readNullableDouble());');
    check(decodeBody).contains('_\$l2.add(_\$u2.readNullableString());');
    check(decodeBody).contains('_\$l2.add(_\$u2.readNullableBool());');

    // Nullable-element lists must never emit non-null bulk primitive list reads.
    final nullableElemSection = decodeBody.substring(
      decodeBody.indexOf('_\$key\$NullableElementDoubles'),
      decodeBody.indexOf('_\$key\$OptionalDoubles3d'),
    );
    check(nullableElemSection).not(.it()..contains('decodeDoubleList'));
    check(nullableElemSection).not(.it()..contains('decodeStringList'));
    check(nullableElemSection).not(.it()..contains('decodeBoolList'));

    // NestedCollectionMatrix upgrades 3D Float64List and Set<List<int>> too.
    final matrix = runGeneratorFor('NestedCollectionMatrix');
    check(matrix).contains('_\$l1.add(_\$u1.decodeFloat64List());');
    check(matrix).contains('_\$s.add(_\$u.decodeIntList());');
  });
}
