// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:codable/codable.dart';

part 'canada.g.dart';

@codable
class CanadaProperties {
  final String name;

  const CanadaProperties({this.name = ''});
}

@codable
class CanadaGeometry {
  final String type;
  final List<List<List<double>>> coordinates;

  const CanadaGeometry({required this.type, this.coordinates = const []});
}

@codable
class CanadaFeature {
  final String type;
  final CanadaProperties properties;
  final CanadaGeometry geometry;

  const CanadaFeature({
    required this.type,
    required this.properties,
    required this.geometry,
  });
}

@codable
class CanadaFeatureCollection {
  final String type;
  final List<CanadaFeature> features;

  const CanadaFeatureCollection({required this.type, this.features = const []});
}
