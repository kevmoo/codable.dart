# Stock Dart SDK Benchmark Summary (`json_serializable` vs. `package:codable`)

Concise summary of unmodified Stock Dart SDK (`3.15.0-223.0.dev`, mock
substrate, commit `b8610e8`) measurements comparing `json_serializable` (Tier 0)
against `package:codable` (Tier 2) using canonical
`JsonCodableDecoder.decodeBytes` and `JsonCodableEncoder.encodeBytes`.

- **Full latency & stability report (15 trials, median)**:
  [`BENCHMARK_REPORT.md`](BENCHMARK_REPORT.md)
- **Chunked streaming report (32 KB sinks)**:
  [`STREAMING_BENCHMARK_REPORT.md`](STREAMING_BENCHMARK_REPORT.md)
- **Compiled binary size audit (`dart2js`, `dart2wasm`, AOT)**:
  [`BINARY_SIZE_REPORT.md`](BINARY_SIZE_REPORT.md)

## 3-Runtime Throughput GeoMean (Tier 2 vs. Tier 0)

| Target Runtime                        | Datasets |      📥 Decode GeoMean      |      📤 Encode GeoMean      |
| :------------------------------------ | :------: | :-------------------------: | :-------------------------: |
| **AOT (`dart compile exe`)**          |   5/5    | **1.01x** (`0.73x`–`1.71x`) | **3.02x** (`1.81x`–`3.64x`) |
| **JS (`dart2js` / Node 24 / V8)**     |  4/5\*   | **1.32x** (`0.92x`–`2.22x`) | **2.51x** (`1.82x`–`2.97x`) |
| **WASM (`dart2wasm` / Node 24 / V8)** |   5/5    | **1.05x** (`0.75x`–`3.18x`) | **2.29x** (`1.76x`–`2.80x`) |

> \* `twitter.json` is excluded on `dart2js` because its 64-bit Snowflake IDs
> (`505874924095815700 > 2^53 - 1`, already rounded from
> `id_str: "505874924095815681"`) intentionally throw `CodableException` in JS
> DOM `readInt()`'s 53-bit safe-integer guard. AOT and `dart2wasm` streaming
> UTF-8 decode all 5/5 datasets with lossless 64-bit `int` precision.
>
> Native SDK kernel tiers (Tier 1 & Tier 3) require the private
> `dart-sdk-json-utf8-kernels` fork and are omitted from Stock-SDK runs.

## AOT Peak RSS & Binary Size Summary

| Metric (`package:codable` vs. `json_serializable`) | Result                                                                                |
| :------------------------------------------------- | :------------------------------------------------------------------------------------ |
| **AOT Decode Peak RSS (GeoMean, 5 datasets)**      | **0.76x** (`-23.9%`; up to `-45.3%` on `citm_catalog.json`)                           |
| **AOT Encode Peak RSS (GeoMean, 5 datasets)**      | **0.76x** (`-23.6%`; up to `-43.8%` on `citm_catalog.json`)                           |
| **`dart compile js -O2` gzip (`all_5_models`)**    | **1.14x** (`+4.0 KB`; `0.94x`–`1.00x` on single models `coordinate`/`small`/`canada`) |
| **`dart compile wasm -O2` gzip (`all_5_models`)**  | **2.62x** (`+44.3 KB` fixed pure-Dart mock substrate floor)                           |
| **`dart compile exe` AOT raw (`all_5_models`)**    | **1.05x** (`+339.8 KB` over `6.92 MB` baseline)                                       |
