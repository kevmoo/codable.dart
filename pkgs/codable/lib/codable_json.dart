// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// JSON serialization driver for package:codable.
library;

import 'dart:typed_data';

import 'src/contracts/codable.dart';
import 'src/json/driver/json_codable_driver.dart';

export 'package:codable/codable.dart';

export 'src/json/driver/json_codable_driver.dart'
    show JsonCodableDecoder, JsonCodableEncoder;

/// JSON decoding convenience extensions on [Decodable].
extension JsonDecodableExtension<T> on Decodable<T> {
  /// Decodes a JSON [json] string into [T] using this [Decodable].
  T decodeJson(String json, {Map<Object, Object?> userInfo = const {}}) =>
      JsonCodableDecoder.decode(json, this, userInfo: userInfo);

  /// Decodes UTF-8 JSON [bytes] into [T] using this [Decodable].
  T decodeJsonBytes(
    Uint8List bytes, {
    Map<Object, Object?> userInfo = const {},
  }) => JsonCodableDecoder.decodeBytes(bytes, this, userInfo: userInfo);
}

/// JSON encoding convenience extensions on [Encodable].
extension JsonEncodableExtension<T> on Encodable<T> {
  /// Encodes [value] into a JSON string using this [Encodable].
  String encodeJson(T value, {Map<Object, Object?> userInfo = const {}}) =>
      JsonCodableEncoder.encode(value, this, userInfo: userInfo);

  /// Encodes [value] into UTF-8 JSON bytes using this [Encodable].
  Uint8List encodeJsonBytes(
    T value, {
    int? capacityHint,
    Map<Object, Object?> userInfo = const {},
  }) => JsonCodableEncoder.encodeBytes(
    value,
    this,
    userInfo: userInfo,
    capacityHint: capacityHint,
  );
}
