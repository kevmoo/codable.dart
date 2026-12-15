// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:typed_data';

import 'package:codable/codable_json.dart';

/// Demonstrates extracting flattened collections out of deeply nested JSON
/// structures using streaming [Decoder] and [Encoder] cursors without
/// intermediate `Map` allocations.
class NestedValueExample {
  final List<String> nestedValues;

  const NestedValueExample(this.nestedValues);
}

final class NestedValueExampleCodable implements Codable<NestedValueExample> {
  const NestedValueExampleCodable();

  @override
  NestedValueExample decode(Decoder decoder) {
    final values = <String>[];
    final root = decoder.keyed();
    while (root.moveNextKey()) {
      if (root.nextKey() == 'root_items') {
        _readRootItems(root.nestedDecoder(), values);
      } else {
        root.skipValue();
      }
    }
    return NestedValueExample(values);
  }

  void _readRootItems(Decoder decoder, List<String> values) {
    final container = decoder.keyed();
    while (container.moveNextKey()) {
      if (container.nextKey() == 'items') {
        _readItemsArray(container.nestedDecoder(), values);
      } else {
        container.skipValue();
      }
    }
  }

  void _readItemsArray(Decoder decoder, List<String> values) {
    final array = decoder.unkeyed();
    while (array.moveNext()) {
      final item = array.nestedDecoder().keyed();
      while (item.moveNextKey()) {
        if (item.nextKey() == 'name') {
          values.add(item.readString());
        } else {
          item.skipValue();
        }
      }
    }
  }

  @override
  void encode(NestedValueExample value, Encoder encoder) {
    final items = encoder
        .keyed(length: 1)
        .nestedEncoder('root_items')
        .keyed(length: 1)
        .nestedEncoder('items')
        .unkeyed(length: value.nestedValues.length);
    for (final name in value.nestedValues) {
      items.nestedEncoder().keyed(length: 1).encodeString('name', name);
    }
  }
}

void main() {
  const json = '''
  {
    "root_items": {
      "items": [
        {"name": "alpha"},
        {"name": "beta"},
        {"name": "gamma"}
      ]
    }
  }
  ''';

  final bytes = Uint8List.fromList(utf8.encode(json));
  final example = JsonCodableDecoder.decodeBytes(
    bytes,
    const NestedValueExampleCodable(),
  );

  print('Extracted items: ${example.nestedValues.join(', ')}');

  final encoded = JsonCodableEncoder.encodeBytes(
    example,
    const NestedValueExampleCodable(),
  );
  print('Serialized root_items: ${utf8.decode(encoded)}');
}
