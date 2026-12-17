## 🌊 Streaming Benchmark Report (`ChunkedConversionSink` / `ByteConversionSink`)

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

> ⚠️ **Streaming Architecture Caveat**:
> `JsonCodableDecoder.startChunkedConversion` currently buffers incoming `32 KB`
> chunks in `ScratchByteAccumulator` (reusing a pooled buffer up to `4 MB`) and
> runs monolithic `decodeBytes` inside `close()`, rather than performing genuine
> incremental chunk-by-chunk parsing like `dart:convert`'s
> `utf8.decoder.fuse(json.decoder).startChunkedConversion`.

### 📊 3-Runtime Summary (Stock Dart: Tier 0 vs Tier 2)

<!-- bench-stream:stream-runtime-summary:start src="benchmark_results.json#benchmarks" -->

| Target Runtime                         | Tier / Configuration                 | 📥 Decode Efficiency<br/>[ Worst / GeoMean / Best ] |    📥 Decode GeoMean<br/>(vs Tier 0)    | 📤 Encode Efficiency<br/>[ Worst / GeoMean / Best ] |    📤 Encode GeoMean<br/>(vs Tier 0)    |
| :------------------------------------- | :----------------------------------- | :-------------------------------------------------: | :-------------------------------------: | :-------------------------------------------------: | :-------------------------------------: |
| **AOT (`dart compile exe`)**           | **Tier 0: `Stock + json_serial`**    |               🟡 `[ 64 / 80 / 100 ]`                |                **1.00x**                |              🔴 `[ 26 / 38 / 54 ]` ⚠️               |                **1.00x**                |
| **AOT (`dart compile exe`)**           | **Tier 2: `Stock + Codable [Mock]`** |               🟡 `[ 79 / 89 / 100 ]`                |                **1.11x**                |             🥇 `[ 100 / 100 / 100 ]` ⚠️             | **2.66x** ⚠️ _(stable: **1.84x**, 1/2)_ |
| **JS (`dart2js` / Node v24.23.0)**     | **Tier 0: `Stock + json_serial`**    |              🔴 `[ 36 / 52 / 77 ]` ⚠️               |                **1.00x**                |              🔴 `[ 48 / 69 / 99 ]` ⚠️               | **1.00x** ⚠️ _(stable: **1.00x**, 1/2)_ |
| **JS (`dart2js` / Node v24.23.0)**     | **Tier 2: `Stock + Codable [Mock]`** |             🥇 `[ 100 / 100 / 100 ]` ⚠️             | **1.91x** ⚠️ _(stable: **1.30x**, 1/2)_ |              🥇 `[ 100 / 100 / 100 ]`               | **1.45x** ⚠️ _(stable: **2.07x**, 1/2)_ |
| **WASM (`dart2wasm` / Node v24.23.0)** | **Tier 0: `Stock + json_serial`**    |              🟡 `[ 74 / 86 / 100 ]` ⚠️              | **1.00x** ⚠️ _(stable: **1.00x**, 1/2)_ |                🔴 `[ 32 / 40 / 50 ]`                |                **1.00x**                |
| **WASM (`dart2wasm` / Node v24.23.0)** | **Tier 2: `Stock + Codable [Mock]`** |               🟡 `[ 63 / 80 / 100 ]`                | **0.93x** ⚠️ _(stable: **0.63x**, 1/2)_ |              🥇 `[ 100 / 100 / 100 ]`               |                **2.48x**                |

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
> **Sample stability**: <span data-live="stream_unstable_cells">4</span> of
> <span data-live="stream_total_cells">24</span> rendered cells
> (<span data-live="stream_unstable_pct">17%</span>) are flagged
> `is_robust_stable: false` by the harness. Ratios involving flagged cells are
> marked ⚠️ in both summary and breakdown tables and must not be quoted as
> standalone measurements; Stable-Only Geometric Means are emitted alongside
> All-Cells Geometric Means whenever any workload in a group is unstable.
>
> **Resolution floor**: Treat latency ratios between `0.90x` and `1.10x` at 45
> trials (3 processes) as within measurement noise.

### 🎯 AOT Target Detailed Breakdown

#### Detailed Breakdown: AOT Decode Stream (32 KB Chunks)

<!-- bench-stream:aot-decode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset            | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :---------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)** |           3.47 ms           |          **4.41 ms**           |              **0.79x**              |
| **canada.json (2.25 MB)**     |          32.39 ms           |          **20.65 ms**          |              **1.57x**              |
| **Geometric Mean**            |              —              |               —                |              **1.11x**              |

<!-- bench-stream:aot-decode-stream:end -->

#### Detailed Breakdown: AOT Encode Stream (BytesBuilder / ByteConversionSink)

<!-- bench-stream:aot-encode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |          10.24 ms           |          **2.65 ms**           |            **3.86x** ⚠️             |
| **canada.json (2.25 MB)**        |          45.66 ms           |          **24.88 ms**          |              **1.84x**              |
| **Geometric Mean**               |              —              |               —                |            **2.66x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **1.84x** (1/2 stable)        |

<!-- bench-stream:aot-encode-stream:end -->

> ⚠️ <span data-live="aot-encode-stream-unstable">1</span> of
> <span data-live="aot-encode-stream-datasets">2</span> workloads in this table
> draw on samples flagged `is_robust_stable: false`. The Geometric Mean includes
> them and inherits their uncertainty.

---

### 🎯 JS Target Detailed Breakdown

#### Detailed Breakdown: JS Decode Stream (32 KB Chunks)

<!-- bench-stream:js-decode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           6.20 ms           |          **4.77 ms**           |              **1.30x**              |
| **canada.json (2.25 MB)**        |          44.57 ms           |          **15.98 ms**          |            **2.79x** ⚠️             |
| **Geometric Mean**               |              —              |               —                |            **1.91x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **1.30x** (1/2 stable)        |

<!-- bench-stream:js-decode-stream:end -->

> ⚠️ <span data-live="js-decode-stream-unstable">1</span> of
> <span data-live="js-decode-stream-datasets">2</span> workloads in this table
> draw on samples flagged `is_robust_stable: false`. The Geometric Mean includes
> them and inherits their uncertainty.

#### Detailed Breakdown: JS Encode Stream (BytesBuilder / ByteConversionSink)

<!-- bench-stream:js-encode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           9.55 ms           |          **4.62 ms**           |              **2.07x**              |
| **canada.json (2.25 MB)**        |          38.29 ms           |          **37.73 ms**          |            **1.01x** ⚠️             |
| **Geometric Mean**               |              —              |               —                |            **1.45x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **2.07x** (1/2 stable)        |

<!-- bench-stream:js-encode-stream:end -->

> ⚠️ <span data-live="js-encode-stream-unstable">1</span> of
> <span data-live="js-encode-stream-datasets">2</span> workloads in this table
> draw on samples flagged `is_robust_stable: false`. The Geometric Mean includes
> them and inherits their uncertainty.

---

### 🎯 WASM Target Detailed Breakdown

#### Detailed Breakdown: WASM Decode Stream (32 KB Chunks)

<!-- bench-stream:wasm-decode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset               | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :------------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)**    |           3.38 ms           |          **5.33 ms**           |              **0.63x**              |
| **canada.json (2.25 MB)**        |          34.69 ms           |          **25.52 ms**          |            **1.36x** ⚠️             |
| **Geometric Mean**               |              —              |               —                |            **0.93x** ⚠️             |
| **Geometric Mean (Stable Only)** |              —              |               —                |       **0.63x** (1/2 stable)        |

<!-- bench-stream:wasm-decode-stream:end -->

> ⚠️ <span data-live="wasm-decode-stream-unstable">1</span> of
> <span data-live="wasm-decode-stream-datasets">2</span> workloads in this table
> draw on samples flagged `is_robust_stable: false`. The Geometric Mean includes
> them and inherits their uncertainty.

#### Detailed Breakdown: WASM Encode Stream (BytesBuilder / ByteConversionSink)

<!-- bench-stream:wasm-encode-stream:start src="benchmark_results.json#benchmarks" -->

| Workload / Dataset            | Tier 0: Stock + json_serial | Tier 2: Stock + Codable [Mock] | Tier 2 vs Tier 0 (Codable on Stock) |
| :---------------------------- | :-------------------------: | :----------------------------: | :---------------------------------: |
| **10k Coordinates (0.42 MB)** |          10.10 ms           |          **3.25 ms**           |              **3.11x**              |
| **canada.json (2.25 MB)**     |          49.01 ms           |          **24.71 ms**          |              **1.98x**              |
| **Geometric Mean**            |              —              |               —                |              **2.48x**              |

<!-- bench-stream:wasm-encode-stream:end -->

---

### 🔄 Streaming vs. Monolithic Single-Buffer Overhead (`Stream / Sink` vs. `Single Buffer`)

Compares the chunked conversion sink latency (`32 KB` slices) against the
in-memory single-buffer latency (`Stream Latency / Monolithic Latency`; `1.00x`
= zero streaming overhead, `< 1.00x` = streaming is faster than monolithic
allocation).

<!-- bench-stream:stream-vs-mono:start src="benchmark_results.json#benchmarks" -->

| Target   | Mode & Dataset                        |   Tier 0 Ratio (Stream / Mono)    |     Tier 2 Ratio (Stream / Mono)      |
| :------- | :------------------------------------ | :-------------------------------: | :-----------------------------------: |
| **AOT**  | 📥 Decode `10k Coordinates (0.42 MB)` |   `0.98x` (3.47 ms vs 3.53 ms)    |   **`0.93x` (4.41 ms vs 4.74 ms)**    |
| **AOT**  | 📥 Decode `canada.json (2.25 MB)`     |  `1.04x` (32.39 ms vs 31.05 ms)   |  **`1.03x` (20.65 ms vs 20.00 ms)**   |
| **AOT**  | 📤 Encode `10k Coordinates (0.42 MB)` |   `1.09x` (10.24 ms vs 9.43 ms)   |  **`1.00x` (2.65 ms vs 2.66 ms) ⚠️**  |
| **AOT**  | 📤 Encode `canada.json (2.25 MB)`     |  `1.03x` (45.66 ms vs 44.29 ms)   |  **`0.99x` (24.88 ms vs 25.24 ms)**   |
| **JS**   | 📥 Decode `10k Coordinates (0.42 MB)` |   `1.51x` (6.20 ms vs 4.11 ms)    |   **`1.02x` (4.77 ms vs 4.65 ms)**    |
| **JS**   | 📥 Decode `canada.json (2.25 MB)`     | `1.52x` (44.57 ms vs 29.40 ms) ⚠️ | **`1.14x` (15.98 ms vs 13.99 ms) ⚠️** |
| **JS**   | 📤 Encode `10k Coordinates (0.42 MB)` |   `1.06x` (9.55 ms vs 8.98 ms)    |   **`1.47x` (4.62 ms vs 3.14 ms)**    |
| **JS**   | 📤 Encode `canada.json (2.25 MB)`     | `1.05x` (38.29 ms vs 36.40 ms) ⚠️ |  **`2.00x` (37.73 ms vs 18.89 ms)**   |
| **WASM** | 📥 Decode `10k Coordinates (0.42 MB)` |   `0.81x` (3.38 ms vs 4.16 ms)    |   **`0.97x` (5.33 ms vs 5.46 ms)**    |
| **WASM** | 📥 Decode `canada.json (2.25 MB)`     | `0.68x` (34.69 ms vs 51.32 ms) ⚠️ |  **`1.01x` (25.52 ms vs 25.19 ms)**   |
| **WASM** | 📤 Encode `10k Coordinates (0.42 MB)` |   `1.01x` (10.10 ms vs 9.96 ms)   |   **`0.96x` (3.25 ms vs 3.37 ms)**    |
| **WASM** | 📤 Encode `canada.json (2.25 MB)`     |  `0.96x` (49.01 ms vs 51.13 ms)   | **`0.91x` (24.71 ms vs 27.05 ms) ⚠️** |

<!-- bench-stream:stream-vs-mono:end -->

> ⚠️ Cells marked ⚠️ draw on a monolithic and/or streaming sample flagged
> `is_robust_stable: false` and must not be quoted as standalone measurements.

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
- **Canonical streaming entrypoints**: Codable streaming decode benchmarks
  measure `JsonCodableDecoder.startChunkedConversion` (buffering `32 KB` chunks
  in `ScratchByteAccumulator` before `decodeBytes` in `close()`), and streaming
  encode benchmarks measure `JsonCodableEncoder.startChunkedConversion`
  (materializing the final `Uint8List` via `BytesBuilder.takeBytes()`).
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
