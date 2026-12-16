# Compiled Binary Size Audit: `json_serializable` vs. `package:codable`

Apples-to-apples compiled output sizes for single-entrypoint Dart programs
performing UTF-8 JSON round-trip decode and encode across all five canonical
benchmark models (`coordinate`, `small`, `canada`, `citm_catalog`, `twitter`),
their combined `all_5_models` bundle, and a minimal empty-app baseline.

## Provenance

- **Dart SDK**:
  `3.15.0-223.0.dev (dev) (Mon Dec 7 00:03:35 2026 -0800) on "linux_x64"`
- **Commit**: `b8610e8`
- **Active substrate**: mock (pure-Dart `JsonTokenReader` / `JsonTokenWriter`)
- **Gzip compression**: `GZipCodec(level: 9)` (deterministic, no filename/mtime
  header)
- **Reproduce**: `dart run tool/measure_binary_size.dart --write`

## `dart compile js -O2` (Before vs. After)

Minimal empty-app baseline: **46,016 B** raw / **14,446 B** gzip-9.

| Workload       | Before Raw (`json_serializable`) | After Raw (`codable`) | Raw Delta |  Raw % | Before Gzip-9 | After Gzip-9 | Gzip Delta | Gzip % | Gzip Mult |
| :------------- | -------------------------------: | --------------------: | --------: | -----: | ------------: | -----------: | ---------: | -----: | --------: |
| `coordinate`   |                         70,220 B |              67,424 B |  -2,796 B |  -4.0% |      22,388 B |     21,147 B |   -1,241 B |  -5.5% |     0.94x |
| `small`        |                         72,172 B |              72,778 B |    +606 B |  +0.8% |      23,034 B |     22,515 B |     -519 B |  -2.3% |     0.98x |
| `canada`       |                         71,899 B |              73,329 B |  +1,430 B |  +2.0% |      22,891 B |     22,851 B |      -40 B |  -0.2% |     1.00x |
| `citm_catalog` |                         78,034 B |              82,025 B |  +3,991 B |  +5.1% |      24,517 B |     24,967 B |     +450 B |  +1.8% |     1.02x |
| `twitter`      |                         79,502 B |              84,826 B |  +5,324 B |  +6.7% |      25,123 B |     25,806 B |     +683 B |  +2.7% |     1.03x |
| `all_5_models` |                         90,635 B |             111,260 B | +20,625 B | +22.8% |      27,949 B |     31,989 B |   +4,040 B | +14.5% |     1.14x |

## `dart compile js -O4` (Before vs. After)

Minimal empty-app baseline: **44,473 B** raw / **13,853 B** gzip-9.

| Workload       | Before Raw (`json_serializable`) | After Raw (`codable`) | Raw Delta |  Raw % | Before Gzip-9 | After Gzip-9 | Gzip Delta | Gzip % | Gzip Mult |
| :------------- | -------------------------------: | --------------------: | --------: | -----: | ------------: | -----------: | ---------: | -----: | --------: |
| `coordinate`   |                         67,509 B |              65,843 B |  -1,666 B |  -2.5% |      21,564 B |     20,707 B |     -857 B |  -4.0% |     0.96x |
| `small`        |                         69,365 B |              71,017 B |  +1,652 B |  +2.4% |      22,146 B |     21,954 B |     -192 B |  -0.9% |     0.99x |
| `canada`       |                         69,116 B |              71,025 B |  +1,909 B |  +2.8% |      21,990 B |     22,084 B |      +94 B |  +0.4% |     1.00x |
| `citm_catalog` |                         74,984 B |              79,661 B |  +4,677 B |  +6.2% |      23,577 B |     24,329 B |     +752 B |  +3.2% |     1.03x |
| `twitter`      |                         76,710 B |              82,649 B |  +5,939 B |  +7.7% |      24,267 B |     25,156 B |     +889 B |  +3.7% |     1.04x |
| `all_5_models` |                         87,581 B |             106,921 B | +19,340 B | +22.1% |      27,031 B |     30,836 B |   +3,805 B | +14.1% |     1.14x |

## `dart compile wasm -O2` (Before vs. After)

Minimal empty-app baseline: **16,240 B** `.wasm` raw / **6,209 B** `.wasm`
gzip-9 / **5,756 B** `.mjs`.

| Workload       | Before `.wasm` | After `.wasm` |  Raw Delta |   Raw % | Before Gzip-9 | After Gzip-9 | Gzip Delta |  Gzip % | Gzip Mult | Before `.mjs` | After `.mjs` | `.mjs` Delta |
| :------------- | -------------: | ------------: | ---------: | ------: | ------------: | -----------: | ---------: | ------: | --------: | ------------: | -----------: | -----------: |
| `coordinate`   |       51,929 B |     150,977 B |  +99,048 B | +190.7% |      20,942 B |     54,085 B |  +33,143 B | +158.3% |     2.58x |       6,280 B |      9,864 B |     +3,584 B |
| `small`        |       55,389 B |     169,718 B | +114,329 B | +206.4% |      22,447 B |     58,866 B |  +36,419 B | +162.2% |     2.62x |       6,280 B |      9,936 B |     +3,656 B |
| `canada`       |       55,102 B |     170,798 B | +115,696 B | +210.0% |      22,500 B |     60,186 B |  +37,686 B | +167.5% |     2.67x |       6,280 B |      9,968 B |     +3,688 B |
| `citm_catalog` |       60,090 B |     180,314 B | +120,224 B | +200.1% |      24,099 B |     61,900 B |  +37,801 B | +156.9% |     2.57x |       6,280 B |      9,999 B |     +3,719 B |
| `twitter`      |       62,793 B |     186,056 B | +123,263 B | +196.3% |      24,832 B |     63,638 B |  +38,806 B | +156.3% |     2.56x |       6,280 B |      9,999 B |     +3,719 B |
| `all_5_models` |       71,041 B |     215,489 B | +144,448 B | +203.3% |      27,416 B |     71,736 B |  +44,320 B | +161.7% |     2.62x |       6,280 B |      9,999 B |     +3,719 B |

## `dart compile exe` (AOT Raw Binary, Before vs. After)

Minimal empty-app baseline: **6,783,216 B** raw.

| Workload       | Before (`json_serializable`) | After (`codable`) | Absolute Delta | Delta % | Multiplier |
| :------------- | ---------------------------: | ----------------: | -------------: | ------: | ---------: |
| `coordinate`   |                  6,828,880 B |       7,004,248 B |     +175,368 B |   +2.6% |      1.03x |
| `small`        |                  6,851,560 B |       7,064,944 B |     +213,384 B |   +3.1% |      1.03x |
| `canada`       |                  6,852,328 B |       7,066,808 B |     +214,480 B |   +3.1% |      1.03x |
| `citm_catalog` |                  6,872,512 B |       7,090,272 B |     +217,760 B |   +3.2% |      1.03x |
| `twitter`      |                  6,872,808 B |       7,144,816 B |     +272,008 B |   +4.0% |      1.04x |
| `all_5_models` |                  6,919,400 B |       7,259,184 B |     +339,784 B |   +4.9% |      1.05x |

## Marginal Serialization Overhead Above Empty App

Subtracting the minimal empty-app baseline isolates the net byte cost of each
serialization stack (runtime driver + generated codecs).

| Workload       | `js -O2` Gzip (`js_ser` vs. `codable`) | `js -O4` Gzip (`js_ser` vs. `codable`) | `wasm -O2` Gzip (`js_ser` vs. `codable`) | AOT Raw (`js_ser` vs. `codable`) |
| :------------- | -------------------------------------: | -------------------------------------: | ---------------------------------------: | -------------------------------: |
| `coordinate`   |                  +7,942 B vs. +6,701 B |                  +7,711 B vs. +6,854 B |                  +14,733 B vs. +47,876 B |         +45,664 B vs. +221,032 B |
| `small`        |                  +8,588 B vs. +8,069 B |                  +8,293 B vs. +8,101 B |                  +16,238 B vs. +52,657 B |         +68,344 B vs. +281,728 B |
| `canada`       |                  +8,445 B vs. +8,405 B |                  +8,137 B vs. +8,231 B |                  +16,291 B vs. +53,977 B |         +69,112 B vs. +283,592 B |
| `citm_catalog` |                +10,071 B vs. +10,521 B |                 +9,724 B vs. +10,476 B |                  +17,890 B vs. +55,691 B |         +89,296 B vs. +307,056 B |
| `twitter`      |                +10,677 B vs. +11,360 B |                +10,414 B vs. +11,303 B |                  +18,623 B vs. +57,429 B |         +89,592 B vs. +361,600 B |
| `all_5_models` |                +13,503 B vs. +17,543 B |                +13,178 B vs. +16,983 B |                  +21,207 B vs. +65,527 B |        +136,184 B vs. +475,968 B |

## Generated `.g.dart` Source vs. Compiled Output Ratio

Contrasts generated `.g.dart` source growth (including `encodeFields`
deduplication) against the actual compiled/gzipped multipliers.

| Workload       | Before LOC (`js_ser`) | After LOC (`codable`) | LOC Mult | Before Bytes | After Bytes | Source Bytes Mult | `js -O2` Gzip Mult | `js -O4` Gzip Mult | `wasm -O2` Gzip Mult | AOT Raw Mult |
| :------------- | --------------------: | --------------------: | -------: | -----------: | ----------: | ----------------: | -----------------: | -----------------: | -------------------: | -----------: |
| `coordinate`   |                    20 |                   133 |    6.65x |        715 B |     4,458 B |             6.23x |              0.94x |              0.96x |                2.58x |        1.03x |
| `small`        |                    71 |                   610 |    8.59x |      2,443 B |    20,475 B |             8.38x |              0.98x |              0.99x |                2.62x |        1.03x |
| `canada`       |                    68 |                   426 |    6.26x |      2,278 B |    13,909 B |             6.11x |              1.00x |              1.00x |                2.67x |        1.03x |
| `citm_catalog` |                   186 |                 1,090 |    5.86x |      6,172 B |    37,184 B |             6.02x |              1.02x |              1.03x |                2.57x |        1.03x |
| `twitter`      |                   316 |                 2,059 |    6.52x |     12,510 B |    73,286 B |             5.86x |              1.03x |              1.04x |                2.56x |        1.04x |
| `all_5_models` |                   661 |                 4,318 |    6.53x |     24,118 B |   149,312 B |             6.19x |              1.14x |              1.14x |                2.62x |        1.05x |

## Key Drivers of the Size Delta

- **Tree-shaking keeps `dart2js` competitive despite much larger generated
  `.g.dart` files.**
  - On JS targets, `const bool _isWasm` folds to `false`, allowing `dart2js` to
    eliminate the streaming tokenizer, `DartObjectDecoder` handoff, and
    `dart:convert` UTF-8/JSON runtime in favor of browser-native `TextDecoder`,
    `JSON.parse`, `JSON.stringify`, and `TextEncoder`.
  - On `coordinate`, `package:codable` is -1,241 B (-5.5%) gzip-9 vs.
    `json_serializable` (6,701 B vs. 7,942 B above empty); across all 5 models
    (`all_5_models`), the net gzip-9 delta is +4,040 B (+14.5%).
- **Fixed runtime and dual-path weight dominates `dart2wasm` and AOT binaries.**
  - On `dart2wasm -O2`, `coordinate` alone adds +33,143 B gzip-9 (47,876 B vs.
    14,733 B above empty) and +3,584 B `.mjs` glue because Wasm compiles both
    the pure-Dart mock streaming substrate (`JsonTokenReader` /
    `JsonTokenWriter`, `eisel_lemire.dart`'s 2,604-word high-entropy power-of-10
    double-parsing tables, `StreamingPathTracker`, and `DartObjectDecoder`
    handoff) and the runtime `userInfo[#forceJsDom]` JS-interop DOM fallback.
  - Scaling from `coordinate` (1 class) to `all_5_models` (24 classes) grows the
    Wasm gzip-9 delta only from +33,143 B to +44,320 B (and AOT raw delta from
    +175,368 B to +339,784 B), confirming that fixed one-time driver weight—not
    per-model codegen—accounts for most of the gap; gating `#forceJsDom` behind
    a compile-time flag and sharing double-parsing tables with the runtime would
    directly shrink that fixed floor.
- **Per-model generated `KeyOptions`, bitmask validation, and `switch` codegen
  compresses tightly after minification and gzip.**
  - Although `all_5_models` generates 6.53x more `.g.dart` lines for `codable`
    (4,318 vs. 661 LOC), incremental gzip-9 growth from `coordinate` to
    `all_5_models` is 10,842 B vs. 5,561 B on `dart2js -O2` and 17,651 B vs.
    6,474 B on `dart2wasm -O2`.
  - Constant `extension type` schema descriptors erase at compile time,
    `encodeFields` deduplication avoids duplicating encode bodies, and
    repetitive `switch`/duplicate-key/missing-field checks compress heavily
    under gzip.

## Methodology

Each measurement compiles a minimal standalone entrypoint in a temporary
directory under `Directory.systemTemp` using the workspace
`.dart_tool/package_config.json` and deletes all temporary build artifacts
before exit. Runtime `args` feed the input `Uint8List` and
`print(encoded.length)` observes the round-tripped output so compilers cannot
constant-fold or dead-code-eliminate either decode or encode.

- **Empty baseline (`empty`)**:
  `Uint8List.fromList((args.isEmpty ? '{}' : args.first).codeUnits)` +
  `print(input.length)` with no `dart:convert` or `package:codable` imports.
- **`json_serializable` harness**: `utf8.decoder.fuse(json.decoder)` +
  `<Model>.fromJson(...)` + `utf8.encode(jsonEncode(decoded.toJson()))`.
- **`package:codable` harness**:
  `JsonCodableDecoder.decodeBytes(input, const <Model>Codable())` +
  `JsonCodableEncoder.encodeBytes(decoded, const <Model>Codable())`.
- **Compiler flags**: `dart compile js -O2 --no-source-maps`,
  `dart compile js -O4 --no-source-maps`,
  `dart compile wasm -O2 --no-source-maps`, and `dart compile exe`.
