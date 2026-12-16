High-performance, zero-intermediate-tree serialization framework for Dart.

## Packages

### Core Packages (Labs Experiment Scope)

| Package                                                     | Description                                                                                                                                                                                                                                                                                                 |
| :---------------------------------------------------------- | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [`package:codable`](pkgs/codable/README.md)                 | Pure format-agnostic serialization contracts (`Codable<T>`, `Decodable<T>`, `Encodable<T>`, `Decoder`, `Encoder`), built-in `const` stdlib codecs, target-aware JSON drivers (`codable_json.dart`), in-memory `DartObject` interop (`codable_object.dart`), and driver base mixins (`codable_driver.dart`). |
| [`package:codable_builder`](pkgs/codable_builder/README.md) | `build_runner` code generator synthesizing single-pass streaming companion `*Codable` classes and pre-compiled `KeyOptions` schemas for `@codable` / `@GenerateCodable` classes.                                                                                                                            |

### Exploratory In-Repo Prototypes

These in-repo packages are proof-of-extensibility prototypes validating that
`package:codable`'s Layer 2 contracts generalize cleanly beyond JSON. They are
not part of the initial Labs publish scope.

| Package                                                                     | Description                                                                                                                                                                                       |
| :-------------------------------------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| [`package:codable_yaml`](pkgs/codable_yaml/README.md)                       | `SourceSpan`-preserving YAML serialization driver (`YamlCodableDecoder`, `YamlCodableEncoder`, `YamlCodableException`) with `checked_yaml`-grade diagnostics.                                     |
| [`package:codable_cbor`](pkgs/codable_cbor/README.md)                       | Zero-dependency definite-length RFC 8949 CBOR serialization driver (`CborCodableDecoder`, `CborCodableEncoder`) with zero-copy `Uint8List` slices and typed map keys.                             |
| [`package:codable_msgpack`](pkgs/codable_msgpack/README.md)                 | Zero-dependency single-pass MessagePack serialization driver (`MsgPackCodableDecoder`, `MsgPackCodableEncoder`) with zero-copy `Uint8List` slices and typed map keys.                             |
| [`package:codable_toml`](pkgs/codable_toml/README.md)                       | Zero-dependency TOML v1.0 serialization driver (`TomlCodableDecoder`, `TomlCodableEncoder`, `TomlDateTimeCodable`, `TomlCodableException`) with line-and-column diagnostics and table reordering. |
| [`package:codable_benchmarks`](pkgs/codable_benchmarks/BENCHMARK_REPORT.md) | Multi-runtime benchmark suite (`AOT`, `JS`, `Wasm`) comparing `package:codable` and `json_serializable` across canonical JSON datasets.                                                           |

## Quick Links

- **[User Guide & Architecture (`pkgs/codable/README.md`)](pkgs/codable/README.md)**:
  1. [The General `Codable` Model](pkgs/codable/README.md#1-the-general-codable-model)
     (barrels, container shapes, built-in stdlib codecs, target-aware execution,
     and JS 53-bit numeric semantics)
  2. [JSON & Dart Object Interop](pkgs/codable/README.md#2-json--dart-object-interop)
     (`decodeJson`/`encodeJson` and `decodeObject`/`encodeObject` extensions,
     chunked streams, `userInfo`, and structured `CodableErrorKind` handling)
  3. [Implementing Your Own `Codable`](pkgs/codable/README.md#3-implementing-your-own-codable)
     (manual `Codable<T>` companions, custom field converters, polymorphic
     hierarchies, and generic envelopes)
- **[Code Generation Guide (`pkgs/codable_builder/README.md`)](pkgs/codable_builder/README.md)**
- **[Architecture Overview (`PROJECT.md`)](PROJECT.md)**
- **[Runnable Examples (`pkgs/codable/example/`)](pkgs/codable/example/)**
- **[Benchmark Reports (`pkgs/codable_benchmarks/BENCHMARK_REPORT.md`)](pkgs/codable_benchmarks/BENCHMARK_REPORT.md)**

## Quickstart

Annotate your domain class with `@codable` (leaving the model free of
serialization methods) and run `build_runner` to synthesize
`const UserCodable()`:

```dart @example pkgs/codable/example/generic_response_example.dart#user_model
@codable
class User {
  final int id;
  final String email;

  const User({required this.id, required this.email});
}
```

Import `package:codable/codable_json.dart` to decode and encode directly over
UTF-8 bytes or JSON strings:

```dart @example pkgs/codable/example/readme_snippets_example.dart#quickstart
final inputBytes = Uint8List.fromList(
  utf8.encode('{"id": 42, "email": "ada@dart.dev"}'),
);

// Decode directly from UTF-8 bytes without intermediate Map allocation:
final user = const UserCodable().decodeJsonBytes(inputBytes);

// Encode directly back to UTF-8 bytes:
final outputBytes = const UserCodable().encodeJsonBytes(user);
print(utf8.decode(outputBytes)); // {"id":42,"email":"ada@dart.dev"}
```

## Future Dart Evolution

`package:codable` uses stateless `const` companion classes
(`final class UserCodable implements Codable<User>`) rather than mixins or
instance methods on domain models. This design works cleanly in Dart today:

- **Decoupled domain models and third-party types**: Models need no base class,
  factory boilerplate, or serialization dependency, and you can author a
  `Codable<T>` for any third-party or standard-library type you do not own.
- **First-class generics**: A generic model `BaseResponse<T>` composes naturally
  as `BaseResponseCodable<T>(Codable<T> dataCodec)` without runtime type
  registries or reflection.
- **Forward-compatible with language evolution**: Because wire formats and
  streaming containers (`Decoder` / `Encoder`) are defined strictly in terms of
  `Codable<T>` companions, future Dart language features—such as class
  augmentations or static companion protocols—can attach or resolve companions
  directly on `User` without changing any container interface, driver, or wire
  encoding.
