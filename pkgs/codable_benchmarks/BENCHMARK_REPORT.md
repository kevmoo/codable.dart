### 📝 Provenance

<!-- prettier-ignore-start -->
- **Run Timestamp**: <span data-live="timestamp">2026-12-17T01:23:56.054Z</span>
- **Stock Dart SDK (Tier 0 & Tier 2)**: <span data-live="stock_dart_version">3.15.0-223.0.dev (dev) (Mon Dec 7 00:03:35 2026 -0800) on "linux_x64"</span>
- **Substrate**: `mock` (pure Dart on unmodified Stock Dart; Tier 1 & Tier 3 require the private `dart-sdk-json-utf8-kernels` fork)
- **Repo Commit**: <span data-live="commit">58eb97c2ed21c0614ff0f3494a3182af07a9b211</span>
- **Host OS**: <span data-live="os">linux</span>, Hostname: <span data-live="host">linux-x64</span>
- **JS/Wasm Engine**: Node <span data-live="node_version">v24.23.0</span>
- **Compiler Flags**: <span data-live="compiler_flags">aot: default, wasm: -O2, js: -O4 (bench_press#93)</span>
- **Trials**: <span data-live="trial_count">45</span> (processes: <span data-live="process_count">3</span>, reporting `median` latency)
<!-- prettier-ignore-end -->

### 🏛️ Stock Dart Serialization Tiers (Tier 0 vs Tier 2)

- **Tier 0 (`Stock Dart + json_serializable`)**: Out-of-the-box status-quo
  baseline compiled & executed on unmodified Stock Dart (`dart:convert` UTF-8 +
  DOM + `json_serializable`).
- **Tier 2 (`Stock Dart + Codable [Mock Substrate]`)**: `package:codable`
  running on unmodified Stock Dart using the pure-Dart mock substrate
  (`JsonCodableDecoder.decodeBytes` / `JsonCodableEncoder.encodeBytes`).
  Measures what `package:codable` delivers on Stock Dart today with zero SDK
  changes.
- **Omitted Native Tiers (Tier 1 & Tier 3)**: Native SDK kernel tiers
  (`New Dart + json_serializable` and `New Dart + Codable [Native]`) require the
  private `dart-sdk-json-utf8-kernels` SDK fork and are omitted from
  Stock-SDK-only runs.
- **Stock-SDK Trade-offs**: Even without native SDK kernels, `package:codable`
  avoids intermediate DOM `Map`/`List` allocations (lower AOT peak RSS), speeds
  up AOT/JS/Wasm encoding, and provides a format-agnostic `Codable` abstraction
  across JSON, CBOR, MessagePack, TOML, and YAML. Pure-Dart pull decoding on
  Stock Dart can incur per-field dispatch overhead compared to C++-backed
  `dart:convert` decoding on key-heavy flat payloads like `twitter.json`.

### 📊 3-Runtime Summary (Stock Dart: Tier 0 vs Tier 2)

<!-- bench:runtime-summary:start src="benchmark_results.json#benchmarks" -->

| Target Runtime                         | Tier / Configuration                 | 📥 Decode Efficiency<br/>[ Worst / GeoMean / Best ] |    📥 Decode GeoMean<br/>(vs Tier 0)    | 📤 Encode Efficiency<br/>[ Worst / GeoMean / Best ] |    📤 Encode GeoMean<br/>(vs Tier 0)    |
| :------------------------------------- | :----------------------------------- | :-------------------------------------------------: | :-------------------------------------: | :-------------------------------------------------: | :-------------------------------------: |
| **AOT (`dart compile exe`)**           | **Tier 0: `Stock + json_serial`**    |              🟢 `[ 95 / 98 / 100 ]` ⚠️              |                **1.00x**                |              🔴 `[ 28 / 35 / 58 ]` ⚠️               |                **1.00x**                |
| **AOT (`dart compile exe`)**           | **Tier 2: `Stock + Codable [Mock]`** |              🟡 `[ 70 / 83 / 100 ]` ⚠️              | **0.84x** ⚠️ _(stable: **0.81x**, 3/5)_ |             🥇 `[ 100 / 100 / 100 ]` ⚠️             | **2.84x** ⚠️ _(stable: **2.58x**, 3/5)_ |
| **JS (`dart2js` / Node v24.23.0)**     | **Tier 0: `Stock + json_serial`**    |              🟢 `[ 83 / 92 / 100 ]` ⚠️              | **1.00x** ⚠️ _(stable: **1.00x**, 3/4)_ |              🔴 `[ 33 / 38 / 48 ]` ⚠️               | **1.00x** ⚠️ _(stable: **1.00x**, 2/4)_ |
| **JS (`dart2js` / Node v24.23.0)**     | **Tier 2: `Stock + Codable [Mock]`** |               🟢 `[ 88 / 94 / 100 ]`                | **1.02x** ⚠️ _(stable: **0.98x**, 3/4)_ |             🥇 `[ 100 / 100 / 100 ]` ⚠️             | **2.61x** ⚠️ _(stable: **2.82x**, 2/4)_ |
| **WASM (`dart2wasm` / Node v24.23.0)** | **Tier 0: `Stock + json_serial`**    |              🟢 `[ 66 / 92 / 100 ]` ⚠️              | **1.00x** ⚠️ _(stable: **1.00x**, 4/5)_ |                🔴 `[ 33 / 42 / 53 ]`                |                **1.00x**                |
| **WASM (`dart2wasm` / Node v24.23.0)** | **Tier 2: `Stock + Codable [Mock]`** |               🟡 `[ 73 / 79 / 100 ]`                | **0.86x** ⚠️ _(stable: **0.74x**, 4/5)_ |              🥇 `[ 100 / 100 / 100 ]`               |                **2.38x**                |

<!-- bench:runtime-summary:end -->

> **JS (`dart2js`) Scope (`4/5` datasets)**: `twitter.json` is excluded on
> `dart2js` because its 64-bit Snowflake IDs (e.g.
> `505874924095815700 > 2^53 - 1`, already rounded by IEEE-754 from
> `id_str: "505874924095815681"`) intentionally throw `CodableException` in JS
> DOM `readInt()`'s 53-bit safe-integer guard. AOT and `dart2wasm` streaming
> UTF-8 decode all `5/5` datasets with lossless 64-bit `int` precision.

> **Scoring Metric**: **Relative Throughput Efficiency** (`100` = Peak Speed
> across all measured tiers). Calculated as
> `round((MinLatency / Latency) * 100)` per workload, aggregated across
> benchmarks using the **Geometric Mean** (Fleming & Wallace 1986).
>
> - **`[ Worst / GeoMean / Best ]`**: Range from lowest score (worst workload)
>   to the geometric mean and peak dataset score across the active canonical
>   benchmarks.
> - **Badges**: 🥇 Peak across all workloads (`100`) • 🟢 `≥ 90` (Within 10% of
>   peak) • 🟡 `70–89` (Good / moderate) • 🔴 `< 70` (Significant performance
>   gap).

---

### 🎛️ Measurement Stability & Resolution Floor

> **Same-pass comparison (no cross-SDK build drift).** Tier 0
> (`Stock + json_serializable`) and Tier 2 (`Stock + Codable [Mock]`) compile
> and execute in the same unmodified Stock Dart pass. Cross-SDK Tier 1 / Tier 0
> control drift tables do not apply and are omitted.
>
> **Sample stability**: <span data-live="unstable_cells">9</span> of
> <span data-live="total_cells">56</span> rendered cells
> (<span data-live="unstable_pct">16%</span>) are flagged
> `is_robust_stable: false` by the harness. Ratios involving flagged cells are
> marked ⚠️ in both summary and breakdown tables and must not be quoted as
> standalone measurements; Stable-Only Geometric Means are emitted alongside
> All-Cells Geometric Means whenever any workload in a group is unstable.
>
> **Resolution floor**: Treat latency ratios between `0.90x` and `1.10x` at
> 10–15 trials as within measurement noise.

### 🎯 AOT Target Detailed Breakdown

#### Detailed Breakdown: AOT Decode

<!-- bench:aot-decode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           3.61 ms           |          **4.70 ms**           |            **0.77x** ⚠️             |
| **canada.json (2.25 MB)**        |          32.14 ms           |          **31.13 ms**          |            **1.03x** ⚠️             |
| **citm_catalog.json (1.73 MB)**  |           5.79 ms           |          **5.50 ms**           |              **1.05x**              |
| **small.json (0.55 KB)**         |           2.7 µs            |           **3.7 µs**           |              **0.72x**              |
| **twitter.json (0.63 MB)**       |           2.78 ms           |          **3.98 ms**           |              **0.70x**              |
| **Geometric Mean**               |              —              |               —                |            **0.84x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **0.81x** (3/5 stable)        |

<!-- bench:aot-decode:end -->

> ⚠️ <span data-live="aot-decode-unstable">2</span> of
> <span data-live="aot-decode-datasets">5</span> workloads in this table draw on
> samples flagged `is_robust_stable: false`. The Geometric Mean includes them
> and inherits their uncertainty.

#### Detailed Breakdown: AOT Encode

<!-- bench:aot-encode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           9.67 ms           |          **2.70 ms**           |            **3.58x** ⚠️             |
| **canada.json (2.25 MB)**        |          44.03 ms           |          **25.75 ms**          |              **1.71x**              |
| **citm_catalog.json (1.73 MB)**  |           8.87 ms           |          **2.92 ms**           |            **3.04x** ⚠️             |
| **small.json (0.55 KB)**         |           4.7 µs            |           **1.3 µs**           |              **3.50x**              |
| **twitter.json (0.63 MB)**       |           4.60 ms           |          **1.61 ms**           |              **2.85x**              |
| **Geometric Mean**               |              —              |               —                |            **2.84x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **2.58x** (3/5 stable)        |

<!-- bench:aot-encode:end -->

> ⚠️ <span data-live="aot-encode-unstable">2</span> of
> <span data-live="aot-encode-datasets">5</span> workloads in this table draw on
> samples flagged `is_robust_stable: false`. The Geometric Mean includes them
> and inherits their uncertainty.

---

### 🎯 JS Target Detailed Breakdown

> **Note (`4/5` datasets)**: `twitter.json` is `N/A` on `dart2js` because 64-bit
> Snowflake IDs (`> 2^53 - 1`) trigger `CodableException` in JS DOM `readInt()`.
> JS Geometric Mean aggregates the 4 valid datasets.

#### Detailed Breakdown: JS Decode

<!-- bench:js-decode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           4.06 ms           |          **4.61 ms**           |              **0.88x**              |
| **canada.json (2.25 MB)**        |          30.71 ms           |          **34.67 ms**          |              **0.89x**              |
| **citm_catalog.json (1.73 MB)**  |           8.83 ms           |          **7.73 ms**           |            **1.14x** ⚠️             |
| **small.json (0.55 KB)**         |           4.6 µs            |           **3.8 µs**           |              **1.20x**              |
| **twitter.json (0.63 MB)**       |             N/A             |              N/A               |                 N/A                 |
| **Geometric Mean (4/5)**         |              —              |               —                |            **1.02x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **0.98x** (3/4 stable)        |

<!-- bench:js-decode:end -->

> ⚠️ <span data-live="js-decode-unstable">1</span> of
> <span data-live="js-decode-datasets">4</span> workloads in this table draw on
> samples flagged `is_robust_stable: false`. The Geometric Mean includes them
> and inherits their uncertainty.

#### Detailed Breakdown: JS Encode

<!-- bench:js-encode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           9.05 ms           |          **3.01 ms**           |              **3.01x**              |
| **canada.json (2.25 MB)**        |          39.64 ms           |          **19.09 ms**          |            **2.08x** ⚠️             |
| **citm_catalog.json (1.73 MB)**  |          11.28 ms           |          **4.27 ms**           |              **2.64x**              |
| **small.json (0.55 KB)**         |           9.6 µs            |           **3.4 µs**           |            **2.83x** ⚠️             |
| **twitter.json (0.63 MB)**       |             N/A             |              N/A               |                 N/A                 |
| **Geometric Mean (4/5)**         |              —              |               —                |            **2.61x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **2.82x** (2/4 stable)        |

<!-- bench:js-encode:end -->

> ⚠️ <span data-live="js-encode-unstable">2</span> of
> <span data-live="js-encode-datasets">4</span> workloads in this table draw on
> samples flagged `is_robust_stable: false`. The Geometric Mean includes them
> and inherits their uncertainty.

---

### 🎯 WASM Target Detailed Breakdown

#### Detailed Breakdown: WASM Decode

<!-- bench:wasm-decode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           4.10 ms           |          **5.64 ms**           |              **0.73x**              |
| **canada.json (2.25 MB)**        |          52.20 ms           |          **34.23 ms**          |            **1.52x** ⚠️             |
| **citm_catalog.json (1.73 MB)**  |           5.89 ms           |          **8.07 ms**           |              **0.73x**              |
| **small.json (0.55 KB)**         |           3.4 µs            |           **4.4 µs**           |              **0.77x**              |
| **twitter.json (0.63 MB)**       |           3.10 ms           |          **4.10 ms**           |              **0.75x**              |
| **Geometric Mean**               |              —              |               —                |            **0.86x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **0.74x** (4/5 stable)        |

<!-- bench:wasm-decode:end -->

> ⚠️ <span data-live="wasm-decode-unstable">1</span> of
> <span data-live="wasm-decode-datasets">5</span> workloads in this table draw
> on samples flagged `is_robust_stable: false`. The Geometric Mean includes them
> and inherits their uncertainty.

#### Detailed Breakdown: WASM Encode

<!-- bench:wasm-encode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset              | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------ | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**   |          10.08 ms           |          **3.31 ms**           |              **3.04x**              |
| **canada.json (2.25 MB)**       |          53.45 ms           |          **28.29 ms**          |              **1.89x**              |
| **citm_catalog.json (1.73 MB)** |           8.98 ms           |          **3.75 ms**           |              **2.40x**              |
| **small.json (0.55 KB)**        |           5.4 µs            |           **2.3 µs**           |              **2.36x**              |
| **twitter.json (0.63 MB)**      |           5.41 ms           |          **2.32 ms**           |              **2.33x**              |
| **Geometric Mean**              |              —              |               —                |              **2.38x**              |

<!-- bench:wasm-encode:end -->

---

<!-- codable-supplementary-start -->

### 🧠 Peak RSS Memory Comparison (AOT Isolated Processes)

- **Dart SDK**:
  `3.15.0-223.0.dev (dev) (Mon Dec 7 00:03:35 2026 -0800) on "linux_x64"`
- **Measurement**: `/usr/bin/time -f %M (OS ru_maxrss)` — median of `5` isolated
  AOT process launches × `5` iterations each
- **Entrypoints**: `JsonCodableDecoder.decodeBytes` /
  `JsonCodableEncoder.encodeBytes` (mock substrate) vs `dart:convert` +
  `json_serializable`
- **Reproduce**: `dart run tool/measure_rss.dart --trials 5 --iterations 5`

#### 📥 Decode Peak RSS

| Workload / Dataset              | Pre-Change (`json_serializable`) | Post-Change (`package:codable`) | Absolute Delta | Delta (%) | RSS Ratio |
| :------------------------------ | :------------------------------: | :-----------------------------: | :------------: | :-------: | :-------: |
| **10k Coordinates (0.39 MB)**   |            33.06 MiB             |          **20.86 MiB**          |   -12.20 MiB   |  -36.9%   | **0.63x** |
| **canada.json (2.25 MB)**       |            81.76 MiB             |          **61.81 MiB**          |   -19.95 MiB   |  -24.4%   | **0.76x** |
| **citm_catalog.json (1.73 MB)** |            36.25 MiB             |          **19.82 MiB**          |   -16.43 MiB   |  -45.3%   | **0.55x** |
| **small.json (0.55 KB)**        |            10.29 MiB             |          **10.20 MiB**          |   -0.09 MiB    |   -0.9%   | **0.99x** |
| **twitter.json (0.62 MB)**      |            19.14 MiB             |          **18.86 MiB**          |   -0.28 MiB    |   -1.5%   | **0.99x** |
| **Geometric Mean**              |                —                 |                —                |       —        |  -23.9%   | **0.76x** |

#### 📤 Encode Peak RSS

| Workload / Dataset              | Pre-Change (`json_serializable`) | Post-Change (`package:codable`) | Absolute Delta | Delta (%) | RSS Ratio |
| :------------------------------ | :------------------------------: | :-----------------------------: | :------------: | :-------: | :-------: |
| **10k Coordinates (0.39 MB)**   |            35.01 MiB             |          **20.92 MiB**          |   -14.09 MiB   |  -40.2%   | **0.60x** |
| **canada.json (2.25 MB)**       |            66.90 MiB             |          **62.43 MiB**          |   -4.47 MiB    |   -6.7%   | **0.93x** |
| **citm_catalog.json (1.73 MB)** |            35.77 MiB             |          **20.11 MiB**          |   -15.66 MiB   |  -43.8%   | **0.56x** |
| **small.json (0.55 KB)**        |            10.30 MiB             |          **10.48 MiB**          |   +0.18 MiB    |   +1.7%   | **1.02x** |
| **twitter.json (0.62 MB)**      |            20.85 MiB             |          **17.00 MiB**          |   -3.84 MiB    |  -18.4%   | **0.82x** |
| **Geometric Mean**              |                —                 |                —                |       —        |  -23.6%   | **0.76x** |

> **Reading this table**: Lower RSS is better (`RSS Ratio < 1.00x` and negative
> delta mean `package:codable` uses less peak resident memory than
> `json_serializable`). Encode peak RSS captures the full process high-water
> mark, including one-time model hydration via each library's decoder followed
> by `5` encode iterations.

### 📦 Compiled Binary Size Highlights

Full per-model measurements and root-cause analysis live in
[`BINARY_SIZE_REPORT.md`](BINARY_SIZE_REPORT.md) (reproduce with
`dart run tool/measure_binary_size.dart --write`; deterministic
`GZipCodec(level: 9)` on Stock Dart `3.15.0-223.0.dev`, mock substrate):

- **`dart compile js -O2` (`all_5_models` / 24 classes)**: `27,949 B` ->
  `31,989 B` gzip (`+4,040 B` / `+14.5%` / `1.14x`); smaller single-model apps
  are **smaller** than `json_serializable` (`coordinate` `-5.5%` / `0.94x`,
  `small` `-2.3%` / `0.98x`, `canada` `-0.2%` / `1.00x`) because `dart2js`
  tree-shakes the streaming engine and `dart:convert` UTF-8/JSON runtime.
- **`dart compile js -O4` (`all_5_models`)**: `27,031 B` -> `30,836 B` gzip
  (`+3,805 B` / `+14.1%` / `1.14x`; `coordinate` `-4.0%` / `0.96x`).
- **`dart compile wasm -O2` (`all_5_models`)**: `27,416 B` -> `71,736 B` `.wasm`
  gzip (`+44,320 B` / `+161.7%` / `2.62x`; `.mjs` `6,280 B` -> `9,999 B`),
  driven primarily by the fixed pure-Dart mock substrate floor
  (`eisel_lemire.dart` power-of-10 tables, `StreamingPathTracker`,
  `DartObjectDecoder`, and JS-interop DOM fallback).
- **`dart compile exe` AOT (`all_5_models`)**: `6,919,400 B` -> `7,259,184 B`
  raw (`+339,784 B` / `+4.9%` / `1.05x`).
- **Source-to-binary compression**: `6.53x` generated `.g.dart` LOC (`661` ->
  `4,318`) compresses down to `1.14x` JS gzip, `2.62x` Wasm gzip, and `1.05x`
  AOT raw.

<!-- codable-supplementary-end -->

---

### 🔬 Methodology & Caveats (Stock Dart SDK)

- Every cell is the **median** of the trial count listed in the provenance
  header.
  - **Tier 0 (`Stock Dart + json_serializable`)** and **Tier 2
    (`Stock Dart + Codable [Mock]`)** are compiled and executed in the same
    unmodified Stock Dart pass with `substrate.dart` switched to `mock`.
  - **Tier 1 (`New Dart + json_serializable`)** and **Tier 3
    (`New Dart + Codable [Native]`)** require the private
    `dart-sdk-json-utf8-kernels` fork and are omitted from Stock-SDK-only runs.
- **Canonical entrypoints**: Codable decode benchmarks measure
  `JsonCodableDecoder.decodeBytes` (including `StreamingPathTracker` and EOF
  validation), and encode benchmarks measure `JsonCodableEncoder.encodeBytes`.
- **Workload parity & pure codegen**: All 5 canonical models compare 100% pure
  generated `@codable` (`codable_builder`) against 100% pure generated
  `@JsonSerializable(includeIfNull: false)` (`json_serializable`) with verified
  `0 B` UTF-8 encode wire-byte diff across all 5 datasets
  (`test/model_parity_test.dart`).
- **Scalar `no-retain` sink policy (`kevmoo/bench_press#95`)**: Every benchmark
  variant returns a cheap scalar `int` (element count or encoded byte length)
  consumed by `Blackhole` rather than pinning full decoded object graphs across
  batch iterations.
- **Harness & platform caveats (`bench_press 0.4.2`)**: `bench_press` compiles
  `dart2js` at `-O4` and `dart2wasm` at `-O2` (`kevmoo/bench_press#93`), and
  Node `dart2js` timing is subject to 1 ms timer quantization
  (`kevmoo/bench_press#92`).
- **Use `median`, not `min`.** `min` reports whichever configuration drew the
  single luckiest trial; `--metric median` is the default.
- **Stability gate**: cells the harness flagged `is_robust_stable: false` have
  their derived ratios marked ⚠️ in both summary and breakdown tables and must
  not be quoted as standalone measurements; Stable-Only Geometric Means are
  reported alongside All-Cells Geometric Means whenever any cell is flagged.
- **Resolution limit**: at 10–15 trials this harness cannot reliably resolve
  latency deltas below roughly **10%**. Treat any ratio between `0.90x` and
  `1.10x` as _no measured difference_.
- **Multi-process launches**: aggregated across **3** independent OS process
  launches per target (`bench_press` `ABBA BAAB` interleaving).
