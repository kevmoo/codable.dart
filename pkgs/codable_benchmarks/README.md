# `package:codable_benchmarks` — Stock Dart SDK Summary

Multi-runtime (`AOT`, `JS`, `Wasm`) throughput, streaming, AOT peak RSS, and
compiled binary-size benchmark suite comparing pure generated
`@JsonSerializable(includeIfNull: false)` (Tier 0) against pure generated
`@codable` (Tier 2) on unmodified Stock Dart (`3.15.0-223.0.dev`, pure-Dart mock
substrate, `linux-x64`, Node `v24.23.0`) at verified `0 B` UTF-8 encode
wire-byte parity using canonical `JsonCodableDecoder.decodeBytes` /
`JsonCodableEncoder.encodeBytes` and scalar `no-retain` sinks (`3` processes ×
`15` trials = `45` trials, median).

- **Full latency & stability report (commit `fe5088c`)**:
  [`BENCHMARK_REPORT.md`](BENCHMARK_REPORT.md)
- **Chunked streaming report (commit `fe5088c`, 32 KiB chunks)**:
  [`STREAMING_BENCHMARK_REPORT.md`](STREAMING_BENCHMARK_REPORT.md)
- **Compiled binary size audit (commit `a743f03`, `dart2js`, `dart2wasm`,
  AOT)**: [`BINARY_SIZE_REPORT.md`](BINARY_SIZE_REPORT.md)

## 🔴 Regressions & Honest Caveats

- **Stock-SDK pure-Dart pull decoding trails SDK-internal `dart:convert` on AOT
  and `dart2wasm`.**
  - AOT monolithic decode GeoMean is **0.91x** (5/5 all stable): `canada.json`
    reaches **1.55x** and `citm_catalog.json` reaches **1.04x**, while key-heavy
    flat payloads trail (`twitter.json` `0.68x`, `10k Coordinates` `0.74x`,
    `small.json` `0.77x`).
  - Wasm monolithic decode GeoMean is **0.92x ⚠️** (`0.75x` stable, 4/5); all 4
    stable workloads sit at `0.73x–0.80x` (`canada.json` `2.04x` ⚠️ is flagged
    unstable).
- **Chunked streaming decode still buffers incoming chunks in memory before
  decoding at end-of-stream.**
  - Across all runtimes, `JsonCodableDecoder.startChunkedConversion` buffers
    incoming `32 KiB` chunks in `ScratchByteAccumulator` (reusing a pooled
    buffer up to `4 MiB`) and executes monolithic `decodeBytes` in `close()`,
    rather than parsing incrementally like `dart:convert`.
  - On `dart2wasm`, streaming decode matches monolithic latency (`0.97x–1.01x`
    Stream/Mono) at **0.93x ⚠️** (`0.63x` stable, 1/2) vs. `json_serializable`,
    while JS streaming encode incurs `1.47x–2.00x` Stream/Mono overhead (**1.45x
    ⚠️**, stable `2.07x`, 1/2).
- **Real-App `dart2js` bundles grow by `+16.5%–+29.0%` gzipped once
  `dart:convert` is already in the app.**
  - On `dart compile js -O2`, adding `package:codable` to an app that already
    imports `dart:convert` (`empty_convert`) increases gzip-9 size by `+3,682 B`
    (`+16.5%`, `5.74x` net above `empty_convert`) on `coordinate` and `+8,153 B`
    (`+29.0%`, `2.24x` net) on `all_5_models`.
  - Standalone `dart2js` wins (`-5.2%` on `coordinate`, `-2.2%` on `small`,
    `-0.9%` on `canada`) only occur in toy apps with zero other `dart:convert`
    imports.
- **`dart2wasm` and marginal AOT binary sizes carry significant fixed runtime
  overhead.**
  - On `dart compile wasm -O2`, standalone `coordinate` adds `+16,780 B`
    (`+16.4 KiB`) `.wasm` gz9 + `+871 B` (`+0.9 KiB`) `.mjs` gz9 (`+17,651 B` /
    `+17.2 KiB` total web transfer, `1.76x`; `2.10x` / `+25,606 B` / `+25.0 KiB`
    Real App with `+dart:convert`). Even after removing WasmGC `$BoxedInt`
    global tables in `eisel_lemire.dart` (now lazily synthesized into unboxed
    `Int64List`), fixed mock-substrate runtime code (`~6.3 KiB` gz9),
    `StreamingPathTracker` + cold error-rescanning diagnostics (`+3.0 KiB` gz9),
    streaming cursors/encoders (`+2.8 KiB` gz9), and `#forceJsDom` fallback
    (`~3.4–3.9 KiB` gz9 + 100% of `.mjs` delta) remain. Across `all_5_models`,
    total transfer grows by `+27,977 B` (`+27.3 KiB`, `1.93x`) standalone and
    `+35,944 B` (`+35.1 KiB`, `2.20x`) in a Real App.
  - On `dart compile exe` AOT, marginal overhead above the empty Dart VM
    (`6.47 MiB` raw / `6.19 MiB` stripped `-S`) is **`4.50x` raw / `4.50x`
    stripped** on `coordinate` and **`3.23x` raw / `3.80x` stripped** on
    `all_5_models` — masked behind the ~6.2–6.5 MiB VM if only total-binary
    ratios are quoted.
- **`twitter.json` is excluded on `dart2js` due to 64-bit Snowflake IDs.**
  - `twitter.json` contains 64-bit IDs exceeding JS safe integers (`> 2^53 - 1`,
    already rounded by IEEE-754 from `id_str`); `package:codable` intentionally
    throws `CodableException` in JS DOM `readInt()` instead of silently
    accepting precision-lost integers. AOT and `dart2wasm` decode all 5/5
    datasets with lossless 64-bit `int`s.

## 🏆 Verified Wins on Stock Dart

- **Direct UTF-8 encoding is `2.34x–2.87x` faster across all three runtimes at
  `0 B` wire-byte parity.**
  - Monolithic encode GeoMeans reach **2.87x ⚠️** (`2.78x` stable, 3/5) on AOT,
    **2.50x ⚠️** (`2.44x` stable, 3/4) on JS, and **2.34x ⚠️** (`2.46x` stable,
    4/5) on Wasm; streaming encode hits **2.48x (2/2 all stable)** on Wasm and
    **2.66x ⚠️** (`1.84x` stable, 1/2) on AOT with full `takeBytes()`
    materialization.
- **Zero-DOM decoding and encoding cut AOT Peak RSS by `36.8%` and `23.7%`
  across non-trivial payloads.**
  - Measured with clean zero-DOM encode hydration, `_sink = null` between
    iterations, and `read_only` VM floor subtraction (`commit a743f03`): Decode
    Peak RSS drops to **0.63x total (`0.41x` net)** across the 4 non-trivial
    datasets (saving `18.26 MiB` on `10k Coordinates`, `17.95 MiB` on
    `citm_catalog.json`, and `11.94 MiB` on `canada.json`), and Encode Peak RSS
    drops to **0.76x total (`0.60x` net)** (saving `11.68 MiB` on
    `10k Coordinates`, `11.84 MiB` on `citm_catalog.json`, and `1.88 MiB` on
    `canada.json`).
- **Chunked streaming decode beats `json_serializable` on AOT and eliminates
  Wasm streaming overhead.**
  - AOT streaming decode reaches **1.11x (2/2 all stable)** (`1.57x` on
    `canada.json`, `0.79x` on `10k Coordinates`), JS streaming decode reaches
    **1.91x ⚠️** (`1.30x` stable, 1/2), and Wasm streaming decode executes at
    **`0.97x–1.01x` Stream/Mono** parity (`0.93x` ⚠️ vs. `json_serializable`,
    `0.63x` stable, 1/2) with zero closure-dispatch deoptimization.
- **Typed nested primitive-list decoding accelerates numeric payloads across all
  three runtimes.**
  - Monolithic `canada.json` decoding reaches **1.55x** on AOT (stable), **2.10x
    ⚠️** on JS, and **2.04x ⚠️** on Wasm, while generalized recursive
    primitive-list codegen keeps incremental per-model growth to `1.77x`
    (Real-App `js -O2` gz9) and `2.53x` (Real-App `wasm -O2` transfer gz9).

## 3-Runtime Throughput GeoMean (Tier 2 vs. Tier 0)

| Workload Suite              | Target Runtime (`compiler`)                  | Datasets | 📥 Decode GeoMean (All / Stable-Only)   | 📤 Encode GeoMean (All / Stable-Only)   |
| :-------------------------- | :------------------------------------------- | :------: | :-------------------------------------- | :-------------------------------------- |
| **Monolithic**              | **AOT (`dart compile exe`)**                 |   5/5    | **0.91x** _(5/5 all stable)_            | **2.87x** ⚠️ _(stable: **2.78x**, 3/5)_ |
| **Monolithic**              | **JS (`dart2js -O4` / Node `v24.23.0`)**     |  4/5\*   | **1.26x** ⚠️ _(stable: **1.07x**, 3/4)_ | **2.50x** ⚠️ _(stable: **2.44x**, 3/4)_ |
| **Monolithic**              | **WASM (`dart2wasm -O2` / Node `v24.23.0`)** |   5/5    | **0.92x** ⚠️ _(stable: **0.75x**, 4/5)_ | **2.34x** ⚠️ _(stable: **2.46x**, 4/5)_ |
| **Streaming (32 KiB/sink)** | **AOT (`dart compile exe`)**                 |   2/2    | **1.11x** _(2/2 all stable)_            | **2.66x** ⚠️ _(stable: **1.84x**, 1/2)_ |
| **Streaming (32 KiB/sink)** | **JS (`dart2js -O4` / Node `v24.23.0`)**     |   2/2    | **1.91x** ⚠️ _(stable: **1.30x**, 1/2)_ | **1.45x** ⚠️ _(stable: **2.07x**, 1/2)_ |
| **Streaming (32 KiB/sink)** | **WASM (`dart2wasm -O2` / Node `v24.23.0`)** |   2/2    | **0.93x** ⚠️ _(stable: **0.63x**, 1/2)_ | **2.48x** _(2/2 all stable)_            |

> \* `twitter.json` is excluded on `dart2js` (64-bit Snowflake IDs
> `> 2^53 - 1`). Ratios marked ⚠️ include cells flagged
> `is_robust_stable: false` (`7/56 = 13%` monolithic, `4/24 = 17%` streaming)
> and must not be quoted as standalone measurements; see Stable-Only GeoMeans
> alongside each cell. Harness notes (`bench_press 0.4.2`): `dart2js` compiles
> at `-O4` vs. `dart2wasm` at `-O2`, and Node `dart2js` timing is subject to 1
> ms timer quantization. Native SDK kernel tiers (Tier 1 & Tier 3) require the
> private `dart-sdk-json-utf8-kernels` fork and are omitted from Stock-SDK runs.

## AOT Peak RSS & Binary Size Summary (Commit `a743f03`)

| Metric (`package:codable` vs. `json_serializable`)    | Result                                                                                                                             |
| :---------------------------------------------------- | :--------------------------------------------------------------------------------------------------------------------------------- |
| **AOT Decode Peak RSS (4 non-trivial GeoMean)**       | **0.63x total (`-36.8%`) / 0.41x net** above `read_only` (`10k Coordinates` `0.44x` / `0.19x` net; `canada` `0.82x` / `0.78x` net) |
| **AOT Encode Peak RSS (4 non-trivial GeoMean)**       | **0.76x total (`-23.7%`) / 0.60x net** above `read_only` (`10k Coordinates` `0.61x` / `0.42x` net; `canada` `0.97x` / `0.96x` net) |
| **`dart2js -O2` Real App (`+dart:convert`, gz9)**     | **1.16x (`+16.5%`, `5.74x` net)** `coordinate`; **1.29x (`+29.0%`, `2.24x` net)** `all_5_models`                                   |
| **`dart2js -O2` Standalone (no `dart:convert`)**      | **0.95x (`-5.2%`)** `coordinate` (toy baseline only); **1.13x (`+12.9%`)** `all_5_models`                                          |
| **`dart2wasm -O2` Real App (`wasm+mjs` gz9)**         | **2.10x (`+25.0 KiB`)** `coordinate`; **2.20x (`+35.1 KiB`)** `all_5_models`                                                       |
| **`dart2wasm -O2` Standalone (`wasm+mjs` gz9)**       | **1.76x (`+17.2 KiB`)** `coordinate` (`+16.4 KiB` `.wasm` + `+0.9 KiB` `.mjs`); **1.93x (`+27.3 KiB`)** `all_5_models`             |
| **AOT `exe` Marginal Raw (above `6.47 MiB` VM)**      | **4.50x** (`+199.6 KiB` vs. `+44.4 KiB`) `coordinate`; **3.23x** (`+430.9 KiB` vs. `+133.2 KiB`) `all_5_models`                    |
| **AOT `exe -S` Marginal Stripped (above `6.19 MiB`)** | **4.50x** (`+144.0 KiB` vs. `+32.0 KiB`) `coordinate`; **3.80x** (`+304.0 KiB` vs. `+80.0 KiB`) `all_5_models`                     |

## Directory Layout & How to Reproduce

- `benchmark/`: `bench_press` entrypoints for monolithic (`decode_*`,
  `encode_*`) and 32 KiB chunked streaming (`decode_stream_*`,
  `encode_stream_*`) workloads.
- `lib/src/benchmarks/`: Shared decode/encode harness implementations
  (`decode_cases.dart`, `encode_cases.dart`, `decode_stream_cases.dart`,
  `encode_stream_cases.dart`).
- `lib/src/data/`: Canonical JSON payloads (`canada.json`, `citm_catalog.json`,
  `small.json`, `twitter.json`, plus generated `10k Coordinates` in
  `embedded_datasets.dart`).
- `lib/src/models/`: Equivalent pure-generated model pairs under `codable/`
  (`@codable`) and `json_serializable/`
  (`@JsonSerializable(includeIfNull: false)`).
- `tool/`: Measurement and report scripts (`run_benchmarks.dart`,
  `generate_report.dart`, `measure_rss.dart`, `measure_binary_size.dart`,
  `profile_benchmark.dart`).
- `test/`: Wire-byte parity, harness, and `md_live` report-freshness checks.

Run commands from the repository root after bootstrapping dependencies and the
Stock-SDK mock substrate:

```bash
dart pub get
dart run tool/switch_substrate.dart mock

# Verify model/wire-byte parity and md_live report freshness:
dart test pkgs/codable_benchmarks

# Stock Dart throughput (monolithic and 32 KiB streaming):
dart run pkgs/codable_benchmarks/tool/run_benchmarks.dart --stock-only
dart run pkgs/codable_benchmarks/tool/run_benchmarks.dart --stock-only --streaming-only

# Re-render BENCHMARK_REPORT.md from saved benchmark_results.json:
dart run pkgs/codable_benchmarks/tool/generate_report.dart \
  --input pkgs/codable_benchmarks/benchmark_results.json \
  --output-report pkgs/codable_benchmarks/BENCHMARK_REPORT.md \
  --output-unified pkgs/codable_benchmarks/benchmark_results_unified.json \
  --stock-only

# Isolated AOT Peak RSS and compiled binary-size audits:
dart run pkgs/codable_benchmarks/tool/measure_rss.dart --require-clean
dart run pkgs/codable_benchmarks/tool/measure_binary_size.dart --write --require-clean
```
