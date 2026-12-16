## 🌊 Streaming Benchmark Report (`ChunkedConversionSink` / `ByteConversionSink`)

### 📝 Provenance

<!-- prettier-ignore-start -->
- **Run Timestamp**: <span data-live="timestamp">2026-12-16T18:48:57.352Z</span>
- **Stock Dart SDK (Tier 0 & Tier 2)**: <span data-live="stock_dart_version">3.15.0-223.0.dev (dev) (Mon Dec 7 00:03:35 2026 -0800) on "linux_x64"</span>
- **Substrate**: `mock` (pure Dart on unmodified Stock Dart; Tier 1 & Tier 3 require the private `dart-sdk-json-utf8-kernels` fork)
- **Repo Commit**: <span data-live="commit">b8610e8e78ad6f50cd4af320de65962184f49176</span>
- **Host OS**: <span data-live="os">linux</span>, Hostname: <span data-live="host">linux-x64</span>
- **Trials**: <span data-live="trial_count">15</span> (reporting `median` latency)
<!-- prettier-ignore-end -->

### 🏛️ Stock Dart Serialization Tiers (Tier 0 vs Tier 2)

- **Tier 0 (`Stock Dart + json_serializable [Chunked Sink]`)**: Status-quo
  baseline on unmodified Stock Dart
  (`utf8.decoder.fuse(json.decoder).startChunkedConversion` on 32 KB input
  chunks, and `json.encoder.fuse(utf8.encoder).startChunkedConversion` for
  output).
- **Tier 2 (`Stock Dart + Codable [Mock Substrate]`)**: `package:codable` on
  unmodified Stock Dart (`JsonCodableDecoder.startChunkedConversion` and
  `JsonCodableEncoder.startChunkedConversion`).
- **Omitted Native Tiers (Tier 1 & Tier 3)**: Require the private
  `dart-sdk-json-utf8-kernels` SDK fork and are not measured in `--stock-only`
  runs.

### 📊 3-Runtime Summary (Stock Dart: Tier 0 vs Tier 2)

<!-- bench-stream:stream-runtime-summary:start src="benchmark_results.json#benchmarks" -->

| Target Runtime                        | Tier / Configuration                 | 📥 Decode Efficiency<br/>[ Worst / GeoMean / Best ] | 📥 Decode GeoMean<br/>(vs Tier 0) | 📤 Encode Efficiency<br/>[ Worst / GeoMean / Best ] | 📤 Encode GeoMean<br/>(vs Tier 0) |
| :------------------------------------ | :----------------------------------- | :-------------------------------------------------: | :-------------------------------: | :-------------------------------------------------: | :-------------------------------: |
| **AOT (`dart compile exe`)**          | **Tier 0: `Stock + json_serial`**    |               🟡 `[ 56 / 75 / 100 ]`                |             **1.00x**             |                🔴 `[ 24 / 32 / 45 ]`                |             **1.00x**             |
| **AOT (`dart compile exe`)**          | **Tier 2: `Stock + Codable [Mock]`** |               🟡 `[ 77 / 88 / 100 ]`                |             **1.17x**             |              🟢 `[ 100 / 100 / 100 ]`               |             **3.09x**             |
| **JS (`dart2js` / Node 24 / V8)**     | **Tier 0: `Stock + json_serial`**    |                🔴 `[ 28 / 44 / 70 ]`                |             **1.00x**             |               🟡 `[ 51 / 71 / 100 ]`                |             **1.00x**             |
| **JS (`dart2js` / Node 24 / V8)**     | **Tier 2: `Stock + Codable [Mock]`** |              🟢 `[ 100 / 100 / 100 ]`               |             **2.26x**             |               🟢 `[ 99 / 100 / 100 ]`               |             **1.39x**             |
| **WASM (`dart2wasm` / Node 24 / V8)** | **Tier 0: `Stock + json_serial`**    |              🟢 `[ 100 / 100 / 100 ]`               |             **1.00x**             |                🔴 `[ 31 / 43 / 60 ]`                |             **1.00x**             |
| **WASM (`dart2wasm` / Node 24 / V8)** | **Tier 2: `Stock + Codable [Mock]`** |                🔴 `[ 24 / 34 / 47 ]`                |             **0.34x**             |              🟢 `[ 100 / 100 / 100 ]`               |             **2.33x**             |

<!-- bench-stream:stream-runtime-summary:end -->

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
> **Sample stability**: <span data-live="stream_unstable_cells">14</span> of
> <span data-live="stream_total_cells">36</span> measured cells
> (<span data-live="stream_unstable_pct">39%</span>) are flagged
> `is_robust_stable: false` by the harness. Ratios involving flagged cells are
> marked ⚠️ in the breakdowns below.
>
> **Resolution floor**: Treat latency ratios between `0.90x` and `1.10x` at
> 10–15 trials as within measurement noise.

### 🎯 AOT Target Detailed Breakdown

#### Detailed Breakdown: AOT Decode Stream (32 KB Chunks)

<!-- bench-stream:aot-decode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset            | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :---------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.39 MB)** |           3.71 ms           |          **4.81 ms**           |              **0.77x**              |
| **canada.json (2.25 MB)**     |          37.84 ms           |          **21.21 ms**          |              **1.78x**              |
| **Geometric Mean**            |              —              |               —                |              **1.17x**              |

<!-- bench-stream:aot-decode-stream:end -->

#### Detailed Breakdown: AOT Encode Stream (BytesBuilder / ByteConversionSink)

<!-- bench-stream:aot-encode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset            | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :---------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.39 MB)** |           8.03 ms           |          **1.89 ms**           |              **4.25x**              |
| **canada.json (2.25 MB)**     |          41.46 ms           |          **18.47 ms**          |              **2.24x**              |
| **Geometric Mean**            |              —              |               —                |              **3.09x**              |

<!-- bench-stream:aot-encode-stream:end -->

---

### 🎯 JS Target Detailed Breakdown

#### Detailed Breakdown: JS Decode Stream (32 KB Chunks)

<!-- bench-stream:js-decode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset            | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :---------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.39 MB)** |           6.67 ms           |          **4.68 ms**           |            **1.42x** ⚠️             |
| **canada.json (2.25 MB)**     |          51.50 ms           |          **14.33 ms**          |            **3.59x** ⚠️             |
| **Geometric Mean**            |              —              |               —                |              **2.26x**              |

<!-- bench-stream:js-decode-stream:end -->

> ⚠️ <span data-live="js-decode-stream-unstable">2</span> of
> <span data-live="js-decode-stream-datasets">2</span> workloads in this table
> draw on samples flagged `is_robust_stable: false`. The Geometric Mean includes
> them and inherits their uncertainty.

#### Detailed Breakdown: JS Encode Stream (BytesBuilder / ByteConversionSink)

<!-- bench-stream:js-encode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset            | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :---------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.39 MB)** |           9.70 ms           |          **4.95 ms**           |            **1.96x** ⚠️             |
| **canada.json (2.25 MB)**     |          39.33 ms           |          **39.67 ms**          |            **0.99x** ⚠️             |
| **Geometric Mean**            |              —              |               —                |              **1.39x**              |

<!-- bench-stream:js-encode-stream:end -->

> ⚠️ <span data-live="js-encode-stream-unstable">2</span> of
> <span data-live="js-encode-stream-datasets">2</span> workloads in this table
> draw on samples flagged `is_robust_stable: false`. The Geometric Mean includes
> them and inherits their uncertainty.

---

### 🎯 WASM Target Detailed Breakdown

#### Detailed Breakdown: WASM Decode Stream (32 KB Chunks)

<!-- bench-stream:wasm-decode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset            | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :---------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.39 MB)** |           4.04 ms           |          **16.75 ms**          |              **0.24x**              |
| **canada.json (2.25 MB)**     |          58.53 ms           |         **124.30 ms**          |            **0.47x** ⚠️             |
| **Geometric Mean**            |              —              |               —                |              **0.34x**              |

<!-- bench-stream:wasm-decode-stream:end -->

> ⚠️ <span data-live="wasm-decode-stream-unstable">1</span> of
> <span data-live="wasm-decode-stream-datasets">2</span> workloads in this table
> draw on samples flagged `is_robust_stable: false`. The Geometric Mean includes
> them and inherits their uncertainty.

#### Detailed Breakdown: WASM Encode Stream (BytesBuilder / ByteConversionSink)

<!-- bench-stream:wasm-encode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset            | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :---------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.39 MB)** |           9.81 ms           |          **3.03 ms**           |              **3.23x**              |
| **canada.json (2.25 MB)**     |          50.04 ms           |          **29.78 ms**          |            **1.68x** ⚠️             |
| **Geometric Mean**            |              —              |               —                |              **2.33x**              |

<!-- bench-stream:wasm-encode-stream:end -->

> ⚠️ <span data-live="wasm-encode-stream-unstable">1</span> of
> <span data-live="wasm-encode-stream-datasets">2</span> workloads in this table
> draw on samples flagged `is_robust_stable: false`. The Geometric Mean includes
> them and inherits their uncertainty.

---

### 🔄 Streaming vs. Monolithic Single-Buffer Overhead (`Stream / Sink` vs. `Single Buffer`)

Compares the chunked conversion sink latency (`32 KB` slices) against the
in-memory single-buffer latency (`Stream Latency / Monolithic Latency`; `1.00x`
= zero streaming overhead, `< 1.00x` = streaming is faster than monolithic
allocation).

<!-- bench-stream:stream-vs-mono:start src="benchmark_results.json#benchmarks" -->

| Target   | Mode & Dataset                        |  Tier 0 Ratio (Stream / Mono)  |    Tier 2 Ratio (Stream / Mono)     |
| :------- | :------------------------------------ | :----------------------------: | :---------------------------------: |
| **AOT**  | 📥 Decode `10k Coordinates (0.39 MB)` |  `0.96x` (3.71 ms vs 3.88 ms)  |  **`1.02x` (4.81 ms vs 4.70 ms)**   |
| **AOT**  | 📥 Decode `canada.json (2.25 MB)`     | `1.01x` (37.84 ms vs 37.42 ms) | **`0.97x` (21.21 ms vs 21.85 ms)**  |
| **AOT**  | 📤 Encode `10k Coordinates (0.39 MB)` |  `0.89x` (8.03 ms vs 9.03 ms)  |  **`0.72x` (1.89 ms vs 2.63 ms)**   |
| **AOT**  | 📤 Encode `canada.json (2.25 MB)`     | `0.88x` (41.46 ms vs 47.10 ms) | **`0.71x` (18.47 ms vs 26.06 ms)**  |
| **JS**   | 📥 Decode `10k Coordinates (0.39 MB)` |  `1.44x` (6.67 ms vs 4.62 ms)  |  **`0.94x` (4.68 ms vs 5.00 ms)**   |
| **JS**   | 📥 Decode `canada.json (2.25 MB)`     | `1.56x` (51.50 ms vs 33.00 ms) | **`0.96x` (14.33 ms vs 14.86 ms)**  |
| **JS**   | 📤 Encode `10k Coordinates (0.39 MB)` |  `1.10x` (9.70 ms vs 8.82 ms)  |  **`1.67x` (4.95 ms vs 2.97 ms)**   |
| **JS**   | 📤 Encode `canada.json (2.25 MB)`     | `1.07x` (39.33 ms vs 36.67 ms) | **`1.96x` (39.67 ms vs 20.20 ms)**  |
| **WASM** | 📥 Decode `10k Coordinates (0.39 MB)` |  `0.95x` (4.04 ms vs 4.27 ms)  |  **`2.94x` (16.75 ms vs 5.70 ms)**  |
| **WASM** | 📥 Decode `canada.json (2.25 MB)`     | `0.69x` (58.53 ms vs 84.38 ms) | **`4.68x` (124.30 ms vs 26.55 ms)** |
| **WASM** | 📤 Encode `10k Coordinates (0.39 MB)` | `0.98x` (9.81 ms vs 10.00 ms)  |  **`0.85x` (3.03 ms vs 3.58 ms)**   |
| **WASM** | 📤 Encode `canada.json (2.25 MB)`     | `1.01x` (50.04 ms vs 49.66 ms) | **`1.05x` (29.78 ms vs 28.25 ms)**  |

<!-- bench-stream:stream-vs-mono:end -->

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
- **Use `median`, not `min`.** `min` reports whichever configuration drew the
  single luckiest trial; `--metric median` is the default.
- **Stability gate**: cells the harness flagged `is_robust_stable: false` have
  their derived ratios marked ⚠️.
- **Resolution limit**: at 10–15 trials this harness cannot reliably resolve
  latency deltas below roughly **10%**. Treat any ratio between `0.90x` and
  `1.10x` as _no measured difference_.
- **Single invocation**: every cell comes from one process launch per target.
