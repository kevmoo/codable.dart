# Project: `package:codable` Architecture & Package Layout

For user-facing documentation, see:

- [`README.md`](README.md) — Package scope (Core Labs packages vs. exploratory
  in-repo prototypes), Quickstart, and Future Dart Evolution.
- [`pkgs/codable/README.md`](pkgs/codable/README.md) — General `Codable` model,
  all four public barrels, built-in stdlib codecs, `JsonCodableDecoder` /
  `JsonCodableEncoder`, `DartObjectDecoder` / `DartObjectEncoder`, and authoring
  custom `Codable<T>` companions.
- [`pkgs/codable_builder/README.md`](pkgs/codable_builder/README.md) —
  `@codable` / `@GenerateCodable` code generation setup, `includeIfNull`, native
  stdlib codegen, and `json_serializable` migration notes.

## Architecture

`package:codable` uses a strict three-layer architecture with a sealed Layer 1
boundary:

1. **Layer 1: Internal JSON Streaming Substrate
   (`pkgs/codable/lib/src/json/substrate/`)**:
   - **Sealed internal implementation** (never exported from
     `package:codable/codable_json.dart` or any other public barrel), allowing
     future SDK, FFI, or native-asset acceleration without breaking Layer 2
     contracts or user code.
   - Pure standalone Dart mock substrate (`mock/`) plus conditional native SDK
     bridge (`substrate_native.dart`, toggled via `tool/switch_substrate.dart`).
   - Enforces a **1,000-level nesting depth limit** in `JsonTokenReader`
     (`FormatException`) and a **1,024-level nesting depth limit** in
     `JsonTokenWriter` / `AdaptiveJsonTokenWriter` (`StateError`).
2. **Layer 2: Pure Format-Agnostic Contracts (`pkgs/codable/lib/codable.dart`,
   `pkgs/codable/lib/codable_driver.dart`, and
   `pkgs/codable/lib/src/contracts/`)**:
   - Companion contracts decoupled from domain classes and wire representations:
     `Codable<T>`, `KeyedCodable<T>`, `Decodable<T>`, `Encodable<T>`,
     `KeyedEncodable<T>`, `SuperCodable<T>`, `SuperDecodable<T>`,
     `PolymorphicSubtype<Base>`, and `SubtypeCodable<Base, Sub>`.
   - Ephemeral single-pass cursor contracts: `Decoder`, `Encoder`,
     `KeyedDecoder`, `MappedDecoder`, `MapDecoder`, `UnkeyedDecoder`,
     `SingleValueDecoder`, `KeyedEncoder`, `MapEncoder`, `UnkeyedEncoder`,
     `SingleValueEncoder`, `ValueKind`, and duplicate-rejecting `KeyOptions`
     (with nominal-type `compiled<T>` driver caching).
   - Structured diagnostics: `CodableException` with `CodableErrorKind`,
     hierarchical `path` / `formattedPath`, `actualValue`, `underlyingError`,
     and overridable `copyWithPath`.
   - Metadata annotations: `@GenerateCodable` (`const codable`, supporting
     `includeIfNull`), `@CodableKey` (supporting `includeIfNull`), and
     `FieldRename`.
   - Built-in `const` stdlib codecs (`std_codables.dart`): primitives
     (`intCodable`..`bytesCodable`), combinators (`ListCodable`, `SetCodable`,
     `MapCodable`, `NullableCodable`), stdlib types (`DateTimeCodable`,
     `UriCodable`, `DurationCodable`, `BigIntCodable`), and dynamic trees
     (`JsonValueCodable`, enforcing a **64-level encode nesting limit** with
     `CodableErrorKind.invalidValue` to catch cyclic graphs).
   - Reusable driver mixins (`base_mixins.dart`, exported via
     `codable_driver.dart`): `BaseDecoderMixin`, `BaseEncoderMixin`,
     `Base*DecoderMixin`, `Base*EncoderMixin`, `BaseStringMapKeyEncoderMixin`,
     `StringMapKeyDecoder`, and `enrichCodableException`.
3. **Layer 3: Target-Aware & In-Memory Format Drivers**:
   - **JSON (`pkgs/codable/lib/codable_json.dart` &
     `pkgs/codable/lib/src/json/driver/`)**: `JsonCodableDecoder` and
     `JsonCodableEncoder` (sealed constructors; symmetric `decode` /
     `decodeBytes` and `encode` / `encodeBytes`, plus `toSink` and chunked
     conversions) alongside format-scoped JSON extensions (`decodeJson`,
     `decodeJsonBytes`, `encodeJson`, `encodeJsonBytes`). Automatically selects
     UTF-8 streaming (`driver_streaming.dart` + `streaming_cursors.dart` with
     nested early-exit `drain()`) on VM/AOT/`dart2wasm`, and `JSON.parse` /
     `JSObject` interop (`driver_js.dart`, enforcing 53-bit JS safe-integer
     bounds in `readInt()`) on `dart2js` / `ddc`. Non-finite doubles (`NaN`,
     `Infinity`) throw `CodableException` (`CodableErrorKind.invalidValue`)
     across all targets.
   - **Dart Object Trees (`pkgs/codable/lib/codable_object.dart` &
     `pkgs/codable/lib/src/object/`)**: `DartObjectDecoder` and
     `DartObjectEncoder` (enforcing a **64-level nesting limit** with
     `CodableErrorKind.invalidValue`) plus format-scoped object extensions
     (`decodeObject`, `encodeObject`), with zero dependency on the JSON
     substrate.
   - **Exploratory In-Repo Drivers (`pkgs/codable_{yaml,cbor,msgpack,toml}/`)**:
     Proof-of-extensibility prototypes validating that Layer 2 generalizes
     across text and binary formats beyond JSON.

## Authoritative Public API Surface

Rather than duplicating interface declarations in prose, the exact, CI-verified
public API of every package is tracked in its `api.txt` snapshot (verified by
each package's `test/api_test.dart`):

- [`pkgs/codable/api.txt`](pkgs/codable/api.txt) — `codable.dart`,
  `codable_driver.dart`, `codable_json.dart`, and `codable_object.dart`.
- [`pkgs/codable_builder/api.txt`](pkgs/codable_builder/api.txt) —
  `codable_builder.dart`.
- Exploratory prototypes:
  [`pkgs/codable_yaml/api.txt`](pkgs/codable_yaml/api.txt),
  [`pkgs/codable_cbor/api.txt`](pkgs/codable_cbor/api.txt),
  [`pkgs/codable_msgpack/api.txt`](pkgs/codable_msgpack/api.txt), and
  [`pkgs/codable_toml/api.txt`](pkgs/codable_toml/api.txt).

## Code Layout

- `pkgs/codable/lib/codable.dart`: Pure format-agnostic contracts and `const`
  stdlib codecs barrel.
- `pkgs/codable/lib/codable_json.dart`: Target-aware JSON driver and
  format-scoped JSON extensions barrel (Layer 1 substrate stays private).
- `pkgs/codable/lib/codable_object.dart`: In-memory `DartObjectDecoder` /
  `DartObjectEncoder` and format-scoped object extensions barrel.
- `pkgs/codable/lib/codable_driver.dart`: Driver author base mixins and
  `enrichCodableException` barrel.
- `pkgs/codable/lib/src/contracts/`: Abstract contracts (`annotations.dart`,
  `base_mixins.dart`, `codable.dart`, `custom_decoder.dart`, `decoder.dart`,
  `encoder.dart`, `exceptions.dart`, `static_key.dart`, `std_codables.dart`).
- `pkgs/codable/lib/src/json/substrate/`: Sealed internal JSON streaming
  primitives (`mock/` + `substrate_native.dart`).
- `pkgs/codable/lib/src/json/driver/`: Target-aware JSON drivers
  (`json_codable_driver.dart`, `driver_streaming.dart`, `driver_js.dart`,
  `streaming_cursors.dart`, `adaptive_writer.dart`,
  `scratch_byte_accumulator.dart`).
- `pkgs/codable/lib/src/object/`: In-memory Dart object-tree drivers
  (`dart_object_decoder.dart`, `dart_object_encoder.dart`).
- `pkgs/codable_builder/`: `build_runner` code generator for `@codable` /
  `@GenerateCodable`.
- `pkgs/codable_yaml/`, `pkgs/codable_cbor/`, `pkgs/codable_msgpack/`,
  `pkgs/codable_toml/`: Exploratory in-repo format driver prototypes.
- `pkgs/codable_benchmarks/`: Multi-runtime (`AOT`, `JS`, `Wasm`) benchmark
  suite.
