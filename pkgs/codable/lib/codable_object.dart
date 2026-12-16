// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// In-memory Dart object-tree serialization driver for `package:codable`.
///
/// Decodes and encodes `Map`, `List`, scalar, and `Uint8List` graphs directly
/// (for example `jsonDecode` output, Flutter platform-channel payloads, or
/// Firestore/SDK maps) without intermediate serialization.
library;

import 'src/contracts/codable.dart';
import 'src/object/dart_object_decoder.dart';
import 'src/object/dart_object_encoder.dart';

export 'package:codable/codable.dart';

export 'src/object/dart_object_decoder.dart' show DartObjectDecoder;
export 'src/object/dart_object_encoder.dart' show DartObjectEncoder;

/// In-memory Dart object decoding convenience extensions on [Decodable].
extension DartObjectDecodableExtension<T> on Decodable<T> {
  /// Decodes an in-memory Dart [object] into [T] using this [Decodable].
  T decodeObject(Object? object, {Map<Object, Object?> userInfo = const {}}) =>
      DartObjectDecoder.decode(object, this, userInfo: userInfo);
}

/// In-memory Dart object encoding convenience extensions on [Encodable].
extension DartObjectEncodableExtension<T> on Encodable<T> {
  /// Encodes [value] into an in-memory Dart object graph using this
  /// [Encodable].
  Object? encodeObject(T value, {Map<Object, Object?> userInfo = const {}}) =>
      DartObjectEncoder.encode(value, this, userInfo: userInfo);
}
