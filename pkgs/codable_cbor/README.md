> [!NOTE]
>
> `package:codable_cbor` is an in-repo exploratory proof-of-extensibility
> prototype validating that `package:codable`'s Layer 2 contracts generalize
> beyond JSON. It is not part of the initial Dart Labs publish scope.

Zero-dependency definite-length RFC 8949 CBOR serialization driver for
`package:codable`, streaming directly between `Uint8List` buffers and `@codable`
companions without intermediate `Map` or AST allocations.

`package:codable_cbor` depends exclusively on `package:codable` and the Dart SDK
(`dart:convert` and `dart:typed_data`), compiling cleanly across the Dart VM,
AOT, `dart2wasm`, and `dart2js`.

## Architecture & Wire Guarantees

- **Zero-copy `Uint8List` binary slices (`ValueKind.bytes`)**: Encodes
  `Uint8List` values as native CBOR Major Type 2 byte strings (`bstr`) rather
  than Base64 text or integer arrays, and decodes Major Type 2 slices via
  `Uint8List.sublistView` directly over the input buffer without copying bytes
  (with automatic fallback for Major Type 4 `[0..255]` integer arrays).
- **Definite-length Major Type 4 & 5 containers (`length`)**: Always emits
  canonical definite-length CBOR arrays and maps (never indefinite `0x9f`,
  `0xbf`, or `0xff` break markers). Known container sizes (`Encoder.keyed` and
  `Encoder.unkeyed` `length:` hints) write exact headers upfront; dynamic
  containers with omitted nullable fields reserve 1 byte (`count < 24` patched
  in `O(1)`) and shift-patch multi-byte headers only when `count >= 24`. On
  decode, `UnkeyedDecoder.length` and `MapDecoder.length` expose exact upfront
  counts so typed buffers (`Float64List(len)`) pre-allocate in one shot.
- **Typed & composite `Map<K, V>` keys (`MapDecoder` / `MapEncoder`)**:
  Preserves native integer, boolean, enum, tuple, and nested `@codable` struct
  keys in CBOR Major Type 5 maps without stringifying keys, while
  `Map<String, V>` stays on the zero-closure `KeyedDecoder` / `KeyedEncoder`
  fast path.
- **Binary format adaptation (`isHumanReadable == false`)**: Both
  `CborCodableDecoder` and `CborCodableEncoder` report
  `isHumanReadable == false`, allowing format-adaptive `Codable<T>` companions
  (such as 16-byte binary `Uuid` or integer epoch `DateTime` codecs) to switch
  automatically between compact binary CBOR and human-readable JSON/YAML.
- **Compiled `KeyOptions` UTF-8 key matching**: Pre-encodes expected field names
  into UTF-8 byte slices once per `KeyOptions` via `KeyOptions.compiled<T>` and
  matches incoming Major Type 3 text keys directly against raw payload bytes
  without allocating Dart `String` instances per field.

## Quickstart

```dart @example example/codable_cbor_example.dart#quickstart
import 'dart:typed_data';

import 'package:codable/codable.dart';
import 'package:codable_cbor/codable_cbor.dart';

part 'codable_cbor_example.g.dart';

@codable
final class SensorCoordinate {
  final int rack;
  final int slot;

  const SensorCoordinate(this.rack, this.slot);

  @override
  bool operator ==(Object other) =>
      other is SensorCoordinate && other.rack == rack && other.slot == slot;

  @override
  int get hashCode => Object.hash(rack, slot);
}

@codable
final class SensorBatch {
  final int batchId;
  final Uint8List rawSample;
  final Float64List readings;
  final Map<SensorCoordinate, double> calibrationOffsets;

  const SensorBatch({
    required this.batchId,
    required this.rawSample,
    required this.readings,
    this.calibrationOffsets = const {},
  });
}

void main() {
  final batch = SensorBatch(
    batchId: 1001,
    rawSample: Uint8List.fromList([0xca, 0xfe, 0xba, 0xbe]),
    readings: Float64List.fromList([21.5, 22.0, 21.875]),
    calibrationOffsets: {
      const SensorCoordinate(1, 0): -0.125,
      const SensorCoordinate(1, 1): 0.25,
    },
  );

  final cborBytes = CborCodableEncoder.encode(
    batch,
    const SensorBatchCodable(),
  );
  final decoded = CborCodableDecoder.decode(
    cborBytes,
    const SensorBatchCodable(),
  );

  print(
    'Encoded CBOR (${cborBytes.length} bytes) -> '
    'batchId=${decoded.batchId}, sample=${decoded.rawSample}',
  );
}
```
