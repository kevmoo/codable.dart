### 📝 Provenance

<!-- prettier-ignore-start -->
- **Run Timestamp**: <span data-live="timestamp">2026-12-17T05:23:29.071Z</span>
- **Stock Dart SDK (Tier 0 & Tier 2)**: <span data-live="stock_dart_version">3.15.0-223.0.dev (dev) (Mon Dec 7 00:03:35 2026 -0800) on "linux_x64"</span>
- **Substrate**: `mock` (pure Dart on unmodified Stock Dart; Tier 1 & Tier 3 require the private `dart-sdk-json-utf8-kernels` fork)
- **Repo Commit**: <span data-live="commit">fe5088c0796738f20e1f4c72381deef95b9d0deb</span>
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
  Stock Dart can incur per-field dispatch overhead compared to SDK-internal
  `dart:convert` (`_ChunkedJsonParser` / `_JsonUtf8Parser`) decoding on
  key-heavy flat payloads like `twitter.json`.

### 📊 3-Runtime Summary (Stock Dart: Tier 0 vs Tier 2)

<!-- bench:runtime-summary:start src="benchmark_results.json#benchmarks" -->

| Target Runtime                         | Tier / Configuration                 | 📥 Decode Efficiency<br/>[ Worst / GeoMean / Best ] |    📥 Decode GeoMean<br/>(vs Tier 0)    | 📤 Encode Efficiency<br/>[ Worst / GeoMean / Best ] |    📤 Encode GeoMean<br/>(vs Tier 0)    |
| :------------------------------------- | :----------------------------------- | :-------------------------------------------------: | :-------------------------------------: | :-------------------------------------------------: | :-------------------------------------: |
| **AOT (`dart compile exe`)**           | **Tier 0: `Stock + json_serial`**    |               🟢 `[ 64 / 91 / 100 ]`                |                **1.00x**                |              🔴 `[ 28 / 35 / 57 ]` ⚠️               |                **1.00x**                |
| **AOT (`dart compile exe`)**           | **Tier 2: `Stock + Codable [Mock]`** |               🟡 `[ 68 / 83 / 100 ]`                |                **0.91x**                |             🥇 `[ 100 / 100 / 100 ]` ⚠️             | **2.87x** ⚠️ _(stable: **2.78x**, 3/5)_ |
| **JS (`dart2js` / Node v24.23.0)**     | **Tier 0: `Stock + json_serial`**    |              🟡 `[ 48 / 77 / 100 ]` ⚠️              | **1.00x** ⚠️ _(stable: **1.00x**, 3/4)_ |              🔴 `[ 35 / 40 / 52 ]` ⚠️               | **1.00x** ⚠️ _(stable: **1.00x**, 3/4)_ |
| **JS (`dart2js` / Node v24.23.0)**     | **Tier 2: `Stock + Codable [Mock]`** |              🟢 `[ 88 / 97 / 100 ]` ⚠️              | **1.26x** ⚠️ _(stable: **1.07x**, 3/4)_ |              🥇 `[ 100 / 100 / 100 ]`               | **2.50x** ⚠️ _(stable: **2.44x**, 3/4)_ |
| **WASM (`dart2wasm` / Node v24.23.0)** | **Tier 0: `Stock + json_serial`**    |              🟡 `[ 49 / 87 / 100 ]` ⚠️              | **1.00x** ⚠️ _(stable: **1.00x**, 4/5)_ |              🔴 `[ 34 / 43 / 53 ]` ⚠️               |                **1.00x**                |
| **WASM (`dart2wasm` / Node v24.23.0)** | **Tier 2: `Stock + Codable [Mock]`** |               🟡 `[ 73 / 80 / 100 ]`                | **0.92x** ⚠️ _(stable: **0.75x**, 4/5)_ |             🥇 `[ 100 / 100 / 100 ]` ⚠️             | **2.34x** ⚠️ _(stable: **2.46x**, 4/5)_ |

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
> **Sample stability**: <span data-live="unstable_cells">7</span> of
> <span data-live="total_cells">56</span> rendered cells
> (<span data-live="unstable_pct">13%</span>) are flagged
> `is_robust_stable: false` by the harness. Ratios involving flagged cells are
> marked ⚠️ in both summary and breakdown tables and must not be quoted as
> standalone measurements; Stable-Only Geometric Means are emitted alongside
> All-Cells Geometric Means whenever any workload in a group is unstable.
>
> **Resolution floor**: Treat latency ratios between `0.90x` and `1.10x` at 45
> trials (3 processes) as within measurement noise.

### 🎯 AOT Target Detailed Breakdown

#### Detailed Breakdown: AOT Decode

<!-- bench:aot-decode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset              | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------ | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**   |           3.53 ms           |          **4.74 ms**           |              **0.74x**              |
| **canada.json (2.25 MB)**       |          31.05 ms           |          **20.00 ms**          |              **1.55x**              |
| **citm_catalog.json (1.73 MB)** |           5.72 ms           |          **5.48 ms**           |              **1.04x**              |
| **small.json (0.55 KB)**        |           2.6 µs            |           **3.4 µs**           |              **0.77x**              |
| **twitter.json (0.63 MB)**      |           2.72 ms           |          **4.01 ms**           |              **0.68x**              |
| **Geometric Mean**              |              —              |               —                |              **0.91x**              |

<!-- bench:aot-decode:end -->

#### Detailed Breakdown: AOT Encode

<!-- bench:aot-encode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           9.43 ms           |          **2.66 ms**           |              **3.55x**              |
| **canada.json (2.25 MB)**        |          44.29 ms           |          **25.24 ms**          |              **1.75x**              |
| **citm_catalog.json (1.73 MB)**  |           9.17 ms           |          **2.85 ms**           |            **3.21x** ⚠️             |
| **small.json (0.55 KB)**         |           4.5 µs            |           **1.3 µs**           |              **3.45x**              |
| **twitter.json (0.63 MB)**       |           4.64 ms           |          **1.63 ms**           |            **2.84x** ⚠️             |
| **Geometric Mean**               |              —              |               —                |            **2.87x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **2.78x** (3/5 stable)        |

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
| **10k Coordinates (0.42 MB)**    |           4.11 ms           |          **4.65 ms**           |              **0.88x**              |
| **canada.json (2.25 MB)**        |          29.40 ms           |          **13.99 ms**          |            **2.10x** ⚠️             |
| **citm_catalog.json (1.73 MB)**  |           8.57 ms           |          **7.53 ms**           |              **1.14x**              |
| **small.json (0.55 KB)**         |           4.5 µs            |           **3.8 µs**           |              **1.20x**              |
| **twitter.json (0.63 MB)**       |             N/A             |              N/A               |                 N/A                 |
| **Geometric Mean (4/5)**         |              —              |               —                |            **1.26x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **1.07x** (3/4 stable)        |

<!-- bench:js-decode:end -->

> ⚠️ <span data-live="js-decode-unstable">1</span> of
> <span data-live="js-decode-datasets">4</span> workloads in this table draw on
> samples flagged `is_robust_stable: false`. The Geometric Mean includes them
> and inherits their uncertainty.

#### Detailed Breakdown: JS Encode

<!-- bench:js-encode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           8.98 ms           |          **3.14 ms**           |              **2.86x**              |
| **canada.json (2.25 MB)**        |          36.40 ms           |          **18.89 ms**          |              **1.93x**              |
| **citm_catalog.json (1.73 MB)**  |          11.12 ms           |          **4.22 ms**           |              **2.64x**              |
| **small.json (0.55 KB)**         |           8.9 µs            |           **3.3 µs**           |            **2.67x** ⚠️             |
| **twitter.json (0.63 MB)**       |             N/A             |              N/A               |                 N/A                 |
| **Geometric Mean (4/5)**         |              —              |               —                |            **2.50x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **2.44x** (3/4 stable)        |

<!-- bench:js-encode:end -->

> ⚠️ <span data-live="js-encode-unstable">1</span> of
> <span data-live="js-encode-datasets">4</span> workloads in this table draw on
> samples flagged `is_robust_stable: false`. The Geometric Mean includes them
> and inherits their uncertainty.

---

### 🎯 WASM Target Detailed Breakdown

#### Detailed Breakdown: WASM Decode

<!-- bench:wasm-decode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           4.16 ms           |          **5.46 ms**           |              **0.76x**              |
| **canada.json (2.25 MB)**        |          51.32 ms           |          **25.19 ms**          |            **2.04x** ⚠️             |
| **citm_catalog.json (1.73 MB)**  |           5.78 ms           |          **7.94 ms**           |              **0.73x**              |
| **small.json (0.55 KB)**         |           3.3 µs            |           **4.2 µs**           |              **0.80x**              |
| **twitter.json (0.63 MB)**       |           3.01 ms           |          **4.12 ms**           |              **0.73x**              |
| **Geometric Mean**               |              —              |               —                |            **0.92x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **0.75x** (4/5 stable)        |

<!-- bench:wasm-decode:end -->

> ⚠️ <span data-live="wasm-decode-unstable">1</span> of
> <span data-live="wasm-decode-datasets">5</span> workloads in this table draw
> on samples flagged `is_robust_stable: false`. The Geometric Mean includes them
> and inherits their uncertainty.

#### Detailed Breakdown: WASM Encode

<!-- bench:wasm-encode:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           9.96 ms           |          **3.37 ms**           |              **2.96x**              |
| **canada.json (2.25 MB)**        |          51.13 ms           |          **27.05 ms**          |            **1.89x** ⚠️             |
| **citm_catalog.json (1.73 MB)**  |           8.54 ms           |          **3.69 ms**           |              **2.31x**              |
| **small.json (0.55 KB)**         |           5.3 µs            |           **2.3 µs**           |              **2.33x**              |
| **twitter.json (0.63 MB)**       |           5.45 ms           |          **2.36 ms**           |              **2.31x**              |
| **Geometric Mean**               |              —              |               —                |            **2.34x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **2.46x** (4/5 stable)        |

<!-- bench:wasm-encode:end -->

> ⚠️ <span data-live="wasm-encode-unstable">1</span> of
> <span data-live="wasm-encode-datasets">5</span> workloads in this table draw
> on samples flagged `is_robust_stable: false`. The Geometric Mean includes them
> and inherits their uncertainty.

---

<!-- codable-supplementary-start -->

### 🧠 Peak RSS Memory Comparison (AOT Isolated Processes)

- **Dart SDK**:
  `3.15.0-223.0.dev (dev) (Mon Dec 7 00:03:35 2026 -0800) on "linux_x64"`
- **Commit**: `a743f03`
- **Platform**: `linux-x64`
- **Measurement**: `/usr/bin/time -f %M (OS ru_maxrss)` — median of `5` isolated
  AOT process launches × `5` iterations each (`_sink = null` cleared between
  iterations to avoid 2× concurrent graph retention)
- **Entrypoints**: `JsonCodableDecoder.decodeBytes` /
  `JsonCodableEncoder.encodeBytes` (mock substrate) vs `dart:convert` +
  `json_serializable` (encode hydrates `json_serializable` models by mirroring
  `codable`-decoded objects with zero JSON DOM allocation and drops the raw
  input buffer before encoding)
- **Reproduce**:
  `dart run tool/measure_rss.dart --trials 5 --iterations 5 --require-clean`

#### 📥 Decode Peak RSS

| Workload / Dataset                        | `read_only` Floor | Before (`json_serializable`) | After (`package:codable`) | Total Delta | Total Ratio | Net Before | Net After | Net Ratio |
| :---------------------------------------- | ----------------: | ---------------------------: | ------------------------: | ----------: | ----------: | ---------: | --------: | --------: |
| **10k Coordinates (414.2 KiB)**           |         10.08 MiB |                    32.74 MiB |             **14.48 MiB** |  -18.26 MiB |   **0.44x** |  22.66 MiB |  4.40 MiB | **0.19x** |
| **canada.json (2.15 MiB)**                |         12.15 MiB |                    66.92 MiB |             **54.98 MiB** |  -11.94 MiB |   **0.82x** |  54.77 MiB | 42.83 MiB | **0.78x** |
| **citm_catalog.json (1.65 MiB)**          |         11.54 MiB |                    35.79 MiB |             **17.84 MiB** |  -17.95 MiB |   **0.50x** |  24.25 MiB |  6.30 MiB | **0.26x** |
| **small.json (0.5 KiB — VM floor check)** |         10.05 MiB |                    10.05 MiB |             **10.04 MiB** |   -0.02 MiB |   **1.00x** |   0.00 MiB |  0.00 MiB |         — |
| **twitter.json (616.7 KiB)**              |         10.52 MiB |                    16.79 MiB |             **14.82 MiB** |   -1.97 MiB |   **0.88x** |   6.27 MiB |  4.30 MiB | **0.69x** |
| **Geometric Mean (4 non-trivial)**        |                 — |                            — |                         — |      -36.8% |   **0.63x** |          — |         — | **0.41x** |

#### 📤 Encode Peak RSS

| Workload / Dataset                        | `read_only` Floor | Before (`json_serializable`) | After (`package:codable`) | Total Delta | Total Ratio | Net Before | Net After | Net Ratio |
| :---------------------------------------- | ----------------: | ---------------------------: | ------------------------: | ----------: | ----------: | ---------: | --------: | --------: |
| **10k Coordinates (414.2 KiB)**           |         10.08 MiB |                    30.24 MiB |             **18.56 MiB** |  -11.68 MiB |   **0.61x** |  20.16 MiB |  8.48 MiB | **0.42x** |
| **canada.json (2.15 MiB)**                |         12.15 MiB |                    62.16 MiB |             **60.28 MiB** |   -1.88 MiB |   **0.97x** |  50.00 MiB | 48.13 MiB | **0.96x** |
| **citm_catalog.json (1.65 MiB)**          |         11.54 MiB |                    31.80 MiB |             **19.96 MiB** |  -11.84 MiB |   **0.63x** |  20.26 MiB |  8.42 MiB | **0.42x** |
| **small.json (0.5 KiB — VM floor check)** |         10.05 MiB |                     9.99 MiB |             **10.17 MiB** |   +0.18 MiB |   **1.02x** |   0.00 MiB |  0.12 MiB |         — |
| **twitter.json (616.7 KiB)**              |         10.52 MiB |                    18.38 MiB |             **16.71 MiB** |   -1.67 MiB |   **0.91x** |   7.87 MiB |  6.20 MiB | **0.79x** |
| **Geometric Mean (4 non-trivial)**        |                 — |                            — |                         — |      -23.7% |   **0.76x** |          — |         — | **0.60x** |

> **Reading this table**: Lower RSS is better (`Ratio < 1.00x` and negative
> delta mean `package:codable` uses less peak resident memory than
> `json_serializable`). `read_only` measures the empty Dart AOT VM + dataset
> file-load floor (~10–12 MiB); **Net RSS** subtracts `read_only` to isolate
> serialization heap overhead. The headline Geometric Mean aggregates the 4
> non-trivial datasets (`coordinates`, `canada`, `citm_catalog`, `twitter`);
> `small.json` (~0.5 KiB) is retained as a static VM floor sanity check.

### 📦 Compiled Binary Size Highlights

Full per-model measurements and root-cause analysis live in
[`BINARY_SIZE_REPORT.md`](BINARY_SIZE_REPORT.md) (commit `a743f03`, `linux-x64`,
Stock Dart `3.15.0-223.0.dev`, mock substrate, deterministic
`GZipCodec(level: 9)`; reproduce with
`dart run tool/measure_binary_size.dart --require-clean --write`):

- **`dart compile js -O2` (Real App `+dart:convert` vs. Standalone)**:
  - **Real App (`dart:convert` already present via `utf8`/`json`)**: every model
    is larger with `package:codable` — `coordinate` `22,328 B -> 26,010 B` gz9
    (`+3,682 B` / `+16.5%` / `1.16x`; **`5.74x`** net above `empty_convert`) up
    to `all_5_models` `28,148 B -> 36,301 B` gz9 (`+8,153 B` / `+29.0%` /
    `1.29x`; **`2.24x`** net above `empty_convert`). `-O4` follows the same
    pattern (`+16.9%` on `coordinate`, `+28.3%` on `all_5_models`).
  - **Standalone (toy-app baseline: zero other `dart:convert` in app)**:
    `coordinate` `-1,159 B` (`-5.2%` / `0.95x`), `small` `-514 B` (`-2.2%` /
    `0.98x`), and `canada` `-208 B` (`-0.9%` / `0.99x`) appear smaller only
    because `dart2js` tree-shakes `dart:convert` (`6.9 KiB` gz9 floor);
    `all_5_models` is `+3,620 B` (`+12.9%` / `1.13x`).
- **`dart compile wasm -O2` total web transfer (`.wasm` gz9 + `.mjs` gz9)**:
  - **Real App (`+dart:convert`)**: `coordinate` `23,240 B -> 48,846 B`
    (`+25,606 B` / `+110.2%` / **`2.10x`**); `all_5_models`
    `30,003 B -> 65,947 B` (`+35,944 B` / `+119.8%` / **`2.20x`**).
  - **Standalone**: `coordinate` `23,240 B -> 40,891 B` (`+17,651 B` / `+76.0%`
    / **`1.76x`**: `+16,780 B` `.wasm` gz9 + `+871 B` `.mjs` gz9);
    `all_5_models` `30,003 B -> 57,980 B` (`+27,977 B` / `+93.2%` /
    **`1.93x`**).
  - **Root cause (`wasm-tools objdump` on standalone `coordinate`)**:
    `eisel_lemire.dart` synthesizes its unboxed `Int64List` power-of-10 table
    lazily in code with zero boxed WasmGC globals, leaving the remaining fixed
    `.wasm` floor driven by pure-Dart mock substrate (`~23.0 KiB` raw /
    `~6.3 KiB` gz9), `StreamingPathTracker` + cold error-rescanning diagnostics
    (`19.8 KiB` raw / `+3.0 KiB` gz9), streaming cursors/encoders (`9.3 KiB` raw
    / `+2.8 KiB` gz9), `#forceJsDom` fallback (`~9.4 KiB` raw / `~3.4–3.9 KiB`
    gz9 + 100% of `.mjs` delta), and `DartObjectDecoder` (`1.0 KiB` raw /
    `0.5 KiB` gz9).
- **`dart compile exe` AOT (marginal above empty VM: `6.47 MiB` raw / `6.19 MiB`
  stripped `-S`)**:
  - `coordinate`: `+45,424 B` vs. `+204,344 B` raw (**`4.50x`** marginal);
    `+32,768 B` vs. `+147,456 B` stripped `-S` (**`4.50x`** marginal).
  - `all_5_models`: `+136,392 B` vs. `+441,200 B` raw (**`3.23x`** marginal);
    `+81,920 B` vs. `+311,296 B` stripped `-S` (**`3.80x`** marginal).
- **Per-model scaling (`coordinate -> all_5_models`, 23 added classes)**:
  `6.62x` generated `.g.dart` LOC (`656 -> 4,340`) yields **`1.77x`**
  incremental Real-App `js -O2` gz9 (`+10,291 B` vs. `+5,820 B`), **`2.53x`**
  Real-App `wasm -O2` transfer gz9 (`+17,101 B` vs. `+6,763 B`), **`2.60x`** AOT
  raw, and **`3.33x`** AOT stripped (`-S`).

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
- **Resolution limit**: at 45 trials (3 processes) this harness cannot reliably
  resolve latency deltas below roughly **10%**. Treat any ratio between `0.90x`
  and `1.10x` as _no measured difference_.
- **Multi-process launches**: aggregated across **3** independent OS process
  launches per target (`bench_press` `ABBA BAAB` interleaving).
