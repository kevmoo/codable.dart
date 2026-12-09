// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

// ignore_for_file: library_private_types_in_public_api

import 'dart:typed_data' as td;

import 'package:codable/codable.dart';

import 'prefixed_types.dart'
    as p
    show
        HiddenEnumAlias,
        NullablePrefixedNestedAlias,
        PrefixedBound,
        PrefixedBox,
        PrefixedDurationCodable,
        PrefixedEnum,
        PrefixedNested,
        PrefixedNestedAlias,
        PrefixedStaticCodable,
        PrefixedSub,
        PrivateNestedBase,
        UnimportedAliasBase,
        UnimportedNestedBase,
        kDefaultNested,
        prefixedDurationCodable;
import 'prefixed_types.dart' as alt show PrefixedBound;

typedef IdentityAlias<T> = T;

@Codable()
class PrefixedHost {
  final p.PrefixedNested nested;
  final p.PrefixedNested? optionalNested;
  final p.PrefixedNestedAlias aliasedNested;
  final p.NullablePrefixedNestedAlias nullableAliasedNested;
  @CodableKey(defaultValue: p.kDefaultNested)
  final p.PrefixedNested defaultNested;
  final p.PrefixedBox<p.PrefixedNested> boxed;
  @CodableKey(defaultValue: p.PrefixedEnum.beta)
  final p.PrefixedEnum kind;
  @CodableKey(defaultValue: p.HiddenEnumAlias.one)
  final p.HiddenEnumAlias hiddenKind;
  final IdentityAlias<p.PrefixedEnum> identityKind;
  final List<p.PrefixedEnum> kinds;
  final Set<p.PrefixedEnum> kindSet;
  final Map<String, p.PrefixedEnum> kindByName;
  final Map<int, p.PrefixedEnum> kindById;
  @CodableKey(codable: p.PrefixedDurationCodable())
  final Duration duration;
  @CodableKey(codable: p.prefixedDurationCodable)
  final Duration topLevelCodecDuration;
  @CodableKey(codable: p.PrefixedStaticCodable.instance)
  final Duration staticCodecDuration;
  @CodableKey(codable: p.PrefixedStaticCodable())
  final Duration canonicalizedStaticCodecDuration;
  final td.Float32List floats;
  final td.Int32List ints;
  final List<td.Int32List> nestedInts;
  final Map<String, td.Float32List> floatMap;

  const PrefixedHost({
    required this.nested,
    this.optionalNested,
    required this.aliasedNested,
    this.nullableAliasedNested,
    this.defaultNested = p.kDefaultNested,
    required this.boxed,
    this.kind = p.PrefixedEnum.beta,
    this.hiddenKind = p.HiddenEnumAlias.one,
    required this.identityKind,
    required this.kinds,
    required this.kindSet,
    required this.kindByName,
    required this.kindById,
    required this.duration,
    required this.topLevelCodecDuration,
    required this.staticCodecDuration,
    required this.canonicalizedStaticCodecDuration,
    required this.floats,
    required this.ints,
    required this.nestedInts,
    required this.floatMap,
  });
}

@Codable()
class BoundedPrefixedBox<T extends p.PrefixedBound> {
  final T item;

  const BoundedPrefixedBox(this.item);
}

@Codable()
class ShadowedPrefixBox<p extends alt.PrefixedBound> {
  final p item;

  const ShadowedPrefixBox(this.item);
}

@Codable(discriminatorKey: 'kind', subtypes: [p.PrefixedSub])
abstract class PrefixedPolymorphicHost {
  const PrefixedPolymorphicHost();
}

@Codable()
class ExpandedUnimportedAliasHost extends p.UnimportedAliasBase {
  const ExpandedUnimportedAliasHost(super.label);
}

@Codable()
class UnresolvableNestedHost extends p.UnimportedNestedBase {
  const UnresolvableNestedHost(super.nested);
}

@Codable()
class UnresolvablePrivateNestedHost extends p.PrivateNestedBase {
  const UnresolvablePrivateNestedHost(super.nested);
}
