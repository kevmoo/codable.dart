> [!NOTE]
>
> `package:codable_msgpack` is an in-repo exploratory proof-of-extensibility
> prototype validating that `package:codable`'s Layer 2 contracts generalize
> beyond JSON. It is not part of the initial Dart Labs publish scope.

Zero-dependency single-pass MessagePack serialization driver for
`package:codable`, streaming directly between `Uint8List` buffers and `@codable`
companions without intermediate `Map` or AST allocations.

`package:codable_msgpack` depends exclusively on `package:codable` and the Dart
SDK (`dart:convert` and `dart:typed_data`), compiling cleanly across the Dart
VM, AOT, `dart2wasm`, and `dart2js`.

## Architecture & Wire Guarantees

- **Single-pass container headers (`requireKnownLength`)**: Writes exact
  `fixmap`/`map16`/`map32` and `fixarray`/`array16`/`array32` headers upfront in
  one pass whenever container `length` is provided, with optional
  `requireKnownLength: true` enforcement and automatic 1-byte reservation
  backpatching (`count >= 16` shift) for dynamic hand-written `Encodable`s.
- **Zero-copy `Uint8List` binary slices (`ValueKind.bytes`)**: Encodes
  `Uint8List` values as native MessagePack `bin 8`/`bin 16`/`bin 32` frames and
  decodes binary slices via `Uint8List.sublistView` directly over the input
  buffer without copying bytes (with automatic fallback for `[0..255]` integer
  arrays).
- **Canonical smallest-width integers & web-safe 64-bit arithmetic**: Emits the
  smallest fitting MessagePack integer representation (`fixint`, `uint 8..64`,
  `int 8..64`) using 32-bit arithmetic halves without `ByteData.getInt64` or
  64-bit bitwise shifts, enforcing JavaScript's 53-bit safe integer bounds on
  `dart2js`.
- **Typed & composite `Map<K, V>` keys (`MapDecoder` / `MapEncoder`)**:
  Preserves native integer, boolean, enum, tuple, and nested `@codable` struct
  keys in MessagePack maps without stringifying keys, while `Map<String, V>`
  stays on the zero-closure `KeyedDecoder` / `KeyedEncoder` fast path.
- **Binary format adaptation (`isHumanReadable == false`)**: Both
  `MsgPackCodableDecoder` and `MsgPackCodableEncoder` report
  `isHumanReadable == false`, allowing format-adaptive `Codable<T>` companions
  (such as 16-byte binary `Uuid` or integer epoch `DateTime` codecs) to switch
  automatically between compact binary MessagePack and human-readable JSON/YAML.
- **Compiled `KeyOptions` UTF-8 key matching**: Pre-compiles expected field
  names into UTF-8 byte hash/span tables once per `KeyOptions` via
  `KeyOptions.compiled<T>` and matches incoming MessagePack string keys directly
  against raw payload bytes without allocating Dart `String` instances per
  field.

## Quickstart

```dart @example example/codable_msgpack_example.dart#quickstart
import 'dart:typed_data';

import 'package:codable/codable.dart';
import 'package:codable_msgpack/codable_msgpack.dart';

part 'codable_msgpack_example.g.dart';

@codable
final class TelemetryCoordinate {
  final int rack;
  final int slot;

  const TelemetryCoordinate(this.rack, this.slot);

  @override
  bool operator ==(Object other) =>
      other is TelemetryCoordinate && other.rack == rack && other.slot == slot;

  @override
  int get hashCode => Object.hash(rack, slot);
}

@codable
final class TelemetryBatch {
  final int batchId;
  final Uint8List rawSample;
  final Float64List readings;
  final Map<TelemetryCoordinate, double> calibrationOffsets;

  const TelemetryBatch({
    required this.batchId,
    required this.rawSample,
    required this.readings,
    this.calibrationOffsets = const {},
  });
}

void main() {
  final batch = TelemetryBatch(
    batchId: 1001,
    rawSample: Uint8List.fromList([0xca, 0xfe, 0xba, 0xbe]),
    readings: Float64List.fromList([21.5, 22.0, 21.875]),
    calibrationOffsets: {
      const TelemetryCoordinate(1, 0): -0.125,
      const TelemetryCoordinate(1, 1): 0.25,
    },
  );

  final msgpackBytes = MsgPackCodableEncoder.encode(
    batch,
    const TelemetryBatchCodable(),
    requireKnownLength: true,
  );
  final decoded = MsgPackCodableDecoder.decode(
    msgpackBytes,
    const TelemetryBatchCodable(),
  );

  print(
    'Encoded MessagePack (${msgpackBytes.length} bytes) -> '
    'batchId=${decoded.batchId}, sample=${decoded.rawSample}',
  );
}
```
