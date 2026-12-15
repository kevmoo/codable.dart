// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:codable/codable_json.dart';

part 'tuple_example.g.dart';

/// Demonstrates unboxed [Float64List] decoding and encoding.
@codable
class CoordinatePair {
  final Float64List? location;

  const CoordinatePair({this.location});
}

void main() {
  final json = Uint8List.fromList(
    utf8.encode('{"location": [37.7749, -122.4194]}'),
  );
  final decoder = JsonCodableDecoder.fromBytes(json);
  final pair = const CoordinatePairCodable().decode(decoder);

  print('Location: ${pair.location?[0]}, ${pair.location?[1]}');

  final outBytes = JsonCodableEncoder.encodeBytes(
    pair,
    const CoordinatePairCodable(),
  );
  print('Serialized tuple: ${utf8.decode(outBytes)}');
}
