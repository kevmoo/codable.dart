// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

@TestOn('vm')
library;

import 'dart:io';

import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:checks/checks.dart';
import 'package:codable_builder/src/codable_builder_base.dart';
import 'package:codable_builder/src/model_visitor.dart';
import 'package:codable_builder/src/type_helper.dart';
import 'package:source_gen/source_gen.dart';
import 'package:test/test.dart';

void main() {
  late AnalysisContextCollection collection;
  late CompilationUnit unit;

  setUpAll(() async {
    final candidate1 = File(
      'pkgs/codable_builder/test/fixtures/prefixed_models.dart',
    );
    final candidate2 = File('test/fixtures/prefixed_models.dart');
    final fixtureFile = candidate1.existsSync() ? candidate1 : candidate2;
    final fixturePath = fixtureFile.absolute.path;
    collection = AnalysisContextCollection(includedPaths: [fixturePath]);
    final context = collection.contextFor(fixturePath);
    final resolved = await context.currentSession.getResolvedUnit(
      fixturePath,
    ) as ResolvedUnitResult;
    unit = resolved.unit;
  });

  ClassElement findClass(String className) {
    for (final decl in unit.declarations) {
      if (decl is ClassDeclaration &&
          decl.declaredFragment?.element.name == className) {
        return decl.declaredFragment!.element;
      }
    }
    throw StateError('Class $className not found');
  }

  String runGeneratorFor(String className) {
    final element = findClass(className);
    final annotation = codableTypeChecker.firstAnnotationOf(element);
    if (annotation == null) {
      throw StateError('No @Codable annotation on $className');
    }
    final model = const ModelVisitor().visitClass(
      element,
      ConstantReader(annotation),
    );
    return generateForModel(model);
  }

  group('Library-scoped typeToSource rendering', () {
    test('qualifies prefixed nested models, enums, aliases, custom codecs, and '
        'typed_data', () {
      final output = runGeneratorFor('PrefixedHost');

      // Ensure generated Dart parses cleanly.
      parseString(content: output, throwIfDiagnostics: true);

      // Local variable declarations preserve import prefixes and visible
      // aliases.
      check(output).contains('  p.PrefixedNested? nested;');
      check(output).contains('  p.PrefixedNested? optionalNested;');
      check(output).contains('  p.PrefixedNestedAlias? aliasedNested;');
      check(output)
          .contains('  p.NullablePrefixedNestedAlias nullableAliasedNested;');
      check(output).not(.it()..contains('p.NullablePrefixedNestedAlias?'));
      check(output)
          .contains('  p.PrefixedNested defaultNested = p.kDefaultNested;');
      check(output).contains('  p.PrefixedBox<p.PrefixedNested>? boxed;');
      check(output).contains('  p.PrefixedEnum kind = p.PrefixedEnum.beta;');
      check(output)
          .contains('  p.HiddenEnumAlias hiddenKind = p.HiddenEnumAlias.one;');
      check(output).contains('  IdentityAlias<p.PrefixedEnum>? identityKind;');
      check(output).contains('  td.Float32List? floats;');
      check(output).contains('  td.Int32List? ints;');

      // Companion codec references carry the declaring class's import prefix.
      check(output).contains('const p.PrefixedNestedCodable()');
      check(output).contains(
        'const p.PrefixedBoxCodable<p.PrefixedNested>('
        'p.PrefixedNestedCodable())',
      );

      // Enum static member access qualifies the enum (or visible alias for
      // hidden enums) and unwraps identity type-parameter aliases.
      check(output).contains('p.PrefixedEnum.values[enumIndex]');
      check(output).contains('p.HiddenEnumAlias.values[enumIndex]');
      check(output).not(.it()..contains('IdentityAlias.values'));
      check(output).not(.it()..contains('_HiddenEnum.values'));
      check(output).contains('return p.PrefixedEnum.values[idx];');
      check(output).contains('<String, p.PrefixedEnum>{}');
      check(output).contains('<int, p.PrefixedEnum>{}');

      // Custom codec expressions qualify prefixed classes, top-level consts,
      // and static const fields (including constructor calls canonicalized to
      // a static const field by revive()).
      check(output).contains('const p.PrefixedDurationCodable()');
      check(output).contains('keyed.decodeValue(p.prefixedDurationCodable)');
      check(output)
          .contains('keyed.decodeValue(p.PrefixedStaticCodable.instance)');
      check(output).not(.it()..contains(' PrefixedStaticCodable.instance'));

      // Prefixed dart:typed_data uses prefixed static .fromList calls and
      // list element types.
      check(output)
          .contains('td.Float32List.fromList(keyed.decodeDoubleList())');
      check(output).contains('td.Int32List.fromList(keyed.decodeIntList())');
      check(output).contains('final l = <td.Int32List>[];');
      check(output).contains('td.Int32List.fromList(u.decodeIntList())');
      check(output).contains('td.Float32List.fromList(k.decodeDoubleList())');
    });

    test('qualifies prefixed type parameter bounds on generic models', () {
      final output = runGeneratorFor('BoundedPrefixedBox');

      parseString(content: output, throwIfDiagnostics: true);
      check(output).contains(
        'final class BoundedPrefixedBoxCodable<T extends p.PrefixedBound> '
        'implements KeyedCodable<BoundedPrefixedBox<T>>',
      );
    });

    test(
      'skips shadowed import prefix when formatting type parameter bounds',
      () {
        final output = runGeneratorFor('ShadowedPrefixBox');

        parseString(content: output, throwIfDiagnostics: true);
        check(output).contains(
          'final class ShadowedPrefixBoxCodable<p extends alt.PrefixedBound> '
          'implements KeyedCodable<ShadowedPrefixBox<p>>',
        );
      },
    );

    test('qualifies prefixed polymorphic subtypes and companion codecs', () {
      final output = runGeneratorFor('PrefixedPolymorphicHost');

      parseString(content: output, throwIfDiagnostics: true);
      check(output).contains('const p.PrefixedSubCodable().decode(decoder)');
      check(output).contains('final p.PrefixedSub sub =>');
      check(output).contains('case final p.PrefixedSub sub:');
      check(output).contains('const p.PrefixedSubCodable().encodeFields(');
    });

    test('expands unimported type alias when aliased type is in scope', () {
      final output = runGeneratorFor('ExpandedUnimportedAliasHost');

      parseString(content: output, throwIfDiagnostics: true);
      check(output).contains('  String? label;');
      check(output).not(.it()..contains('UnimportedStringAlias'));
    });

    test(
      'throws InvalidGenerationSourceError for unimported inherited type',
      () {
        check(() => runGeneratorFor('UnresolvableNestedHost'))
            .throws<InvalidGenerationSourceError>()
            .has('message', (e) => e.message)
            .which(
              .it()
                ..contains('Cannot refer to `UnimportedNested`')
                ..contains('Add an import for `UnimportedNested`.'),
            );
      },
    );

    test('throws InvalidGenerationSourceError for private type from another '
        'library', () {
      check(() => runGeneratorFor('UnresolvablePrivateNestedHost'))
          .throws<InvalidGenerationSourceError>()
          .has('message', (e) => e.message)
          .which(
            .it()
              ..contains('Cannot refer to `_PrivateNested`')
              ..contains(
                '`_PrivateNested` is private to its declaring library.',
              ),
          );
    });
  });
}
