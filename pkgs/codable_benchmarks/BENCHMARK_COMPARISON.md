# Stock Dart SDK Benchmark Summary (`json_serializable` vs. `package:codable`)

Concise summary of unmodified Stock Dart SDK (`3.15.0-223.0.dev`, pure-Dart mock
substrate, `linux-x64`, Node `v24.23.0`) measurements comparing pure generated
`@JsonSerializable(includeIfNull: false)` (Tier 0) against pure generated
`@codable` (Tier 2) at verified `0 B` UTF-8 encode wire-byte parity using
canonical `JsonCodableDecoder.decodeBytes` / `JsonCodableEncoder.encodeBytes`
and scalar `no-retain` sinks (`3` processes × `15` trials = `45` trials,
median).

- **Full latency & stability report (commit `58eb97c`)**:
  [`BENCHMARK_REPORT.md`](BENCHMARK_REPORT.md)
- **Chunked streaming report (commit `58eb97c`, 32 KiB chunks)**:
  [`STREAMING_BENCHMARK_REPORT.md`](STREAMING_BENCHMARK_REPORT.md)
- **Compiled binary size audit (commit `322ffda`, `dart2js`, `dart2wasm`,
  AOT)**: [`BINARY_SIZE_REPORT.md`](BINARY_SIZE_REPORT.md)

## 🔴 Regressions & Honest Caveats

- **Stock-SDK pure-Dart pull decoding trails C++-backed `dart:convert` on AOT
  and `dart2wasm`.**
  - AOT monolithic decode GeoMean is **0.84x ⚠️** (`0.81x` stable, 3/5), led by
    `twitter.json` (`0.70x`), `small.json` (`0.72x`), and `10k Coordinates`
    (`0.77x` ⚠️).
  - Wasm monolithic decode GeoMean is **0.86x ⚠️** (`0.74x` stable, 4/5); all 4
    stable workloads sit at `0.73x–0.77x` (`canada.json` `1.52x` ⚠️ is flagged
    unstable).
- **Wasm streaming decode regresses sharply due to closure TFA deoptimization
  and chunk buffering.**
  - Wasm `startChunkedConversion` decode is **0.25x ⚠️** (`0.20x` stable, 1/2),
    roughly `3.03x–3.14x` slower than monolithic `decodeBytes`, because
    `ScratchByteAccumulator`'s closure field
    (`scratch_byte_accumulator.dart:72`) prevents TFA monomorphization.
  - Across all runtimes, `JsonCodableDecoder.startChunkedConversion` currently
    buffers incoming chunks into `ScratchByteAccumulator` before executing
    monolithic `decodeBytes` in `close()`, rather than parsing incrementally
    like `dart:convert`.
- **Real-App `dart2js` bundles grow by `+16.5%–+30.5%` gzipped once
  `dart:convert` is already in the app.**
  - On `dart compile js -O2`, adding `package:codable` to an app that already
    imports `dart:convert` (`empty_convert`) increases gzip-9 size by `+3,682 B`
    (`+16.5%`, `5.74x` net above `empty_convert`) on `coordinate` and `+8,587 B`
    (`+30.5%`, `2.30x` net) on `all_5_models`.
  - Standalone `dart2js` wins (`-5.2%` on `coordinate`) only occur in toy apps
    with zero other `dart:convert` imports.
- **`dart2wasm` and marginal AOT binary sizes carry significant fixed runtime
  overhead.**
  - On `dart compile wasm -O2`, standalone `coordinate` adds `+33,075 B`
    (`+32.3 KiB`) `.wasm` gz9 + `+871 B` `.mjs` gz9 (`2.46x` total web transfer;
    `2.82x` Real App with `+dart:convert`), ~49% of which (`35.4 KiB` raw /
    `+15.7 KiB` gz9) is WasmGC `$BoxedInt` global-init boxing of
    `eisel_lemire.dart`'s 3 `const List<int>` tables (`3,255` entries / `3,164`
    `struct.new $BoxedInt` ops). Across `all_5_models`, total transfer grows by
    `+45,214 B` (`+44.2 KiB`, `2.51x`) standalone and `+53,436 B` (`+52.2 KiB`,
    `2.78x`) in a Real App.
  - On `dart compile exe` AOT, marginal overhead above the empty Dart VM
    (`6.47 MiB` raw / `6.19 MiB` stripped `-S`) is **`4.87x` raw / `5.00x`
    stripped** on `coordinate` and **`3.49x` raw / `4.00x` stripped** on
    `all_5_models` — masked behind the ~6.2–6.5 MiB VM if only total-binary
    ratios are quoted.
- **`twitter.json` is excluded on `dart2js` due to 64-bit Snowflake IDs.**
  - `twitter.json` contains 64-bit IDs exceeding JS safe integers (`> 2^53 - 1`,
    already rounded by IEEE-754 from `id_str`); `package:codable` intentionally
    throws `CodableException` in JS DOM `readInt()` instead of silently
    accepting precision-lost integers. AOT and `dart2wasm` decode all 5/5
    datasets with lossless 64-bit `int`s.

## 🏆 Verified Wins on Stock Dart

- **Direct UTF-8 encoding is `2.38x–2.84x` faster across all three runtimes at
  `0 B` wire-byte parity.**
  - Monolithic encode GeoMeans reach **2.84x ⚠️** (`2.58x` stable, 3/5) on AOT,
    **2.61x ⚠️** (`2.82x` stable, 2/4) on JS, and **2.38x (5/5 all stable)** on
    Wasm; AOT streaming encode hits **2.69x (2/2 all stable)** with full
    `takeBytes()` materialization.
- **Zero-DOM decoding and encoding cut AOT Peak RSS by `36%` and `23%` across
  non-trivial payloads.**
  - Measured with clean zero-DOM encode hydration, `_sink = null` between
    iterations, and `read_only` VM floor subtraction (`commit 322ffda`): Decode
    Peak RSS drops to **0.64x total (`0.41x` net)** across the 4 non-trivial
    datasets (saving `18.09 MiB` on `10k Coordinates` and `17.93 MiB` on
    `citm_catalog.json`), and Encode Peak RSS drops to **0.77x total (`0.61x`
    net)** (with honest `1.00x` parity on `canada.json`).

## 3-Runtime Throughput GeoMean (Tier 2 vs. Tier 0)

| Workload Suite              | Target Runtime (`compiler`)                  | Datasets | 📥 Decode GeoMean (All / Stable-Only)   | 📤 Encode GeoMean (All / Stable-Only)   |
| :-------------------------- | :------------------------------------------- | :------: | :-------------------------------------- | :-------------------------------------- |
| **Monolithic**              | **AOT (`dart compile exe`)**                 |   5/5    | **0.84x** ⚠️ _(stable: **0.81x**, 3/5)_ | **2.84x** ⚠️ _(stable: **2.58x**, 3/5)_ |
| **Monolithic**              | **JS (`dart2js -O4` / Node `v24.23.0`)**     |  4/5\*   | **1.02x** ⚠️ _(stable: **0.98x**, 3/4)_ | **2.61x** ⚠️ _(stable: **2.82x**, 2/4)_ |
| **Monolithic**              | **WASM (`dart2wasm -O2` / Node `v24.23.0`)** |   5/5    | **0.86x** ⚠️ _(stable: **0.74x**, 4/5)_ | **2.38x** _(5/5 all stable)_            |
| **Streaming (32 KiB/sink)** | **AOT (`dart compile exe`)**                 |   2/2    | **0.90x** ⚠️ _(stable: **0.82x**, 1/2)_ | **2.69x** _(2/2 all stable)_            |
| **Streaming (32 KiB/sink)** | **JS (`dart2js -O4` / Node `v24.23.0`)**     |   2/2    | **1.41x** ⚠️ _(stable: **1.33x**, 1/2)_ | **1.43x** ⚠️ _(0/2 stable)_             |
| **Streaming (32 KiB/sink)** | **WASM (`dart2wasm -O2` / Node `v24.23.0`)** |   2/2    | **0.25x** ⚠️ _(stable: **0.20x**, 1/2)_ | **2.49x** ⚠️ _(stable: **3.01x**, 1/2)_ |

> \* `twitter.json` is excluded on `dart2js` (64-bit Snowflake IDs
> `> 2^53 - 1`). Ratios marked ⚠️ include cells flagged
> `is_robust_stable: false` (`9/56 = 16%` monolithic, `6/24 = 25%` streaming)
> and must not be quoted as standalone measurements; see Stable-Only GeoMeans
> alongside each cell. Harness notes (`bench_press 0.4.2`): `dart2js` compiles
> at `-O4` vs. `dart2wasm` at `-O2`, and Node `dart2js` timing is subject to 1
> ms timer quantization. Native SDK kernel tiers (Tier 1 & Tier 3) require the
> private `dart-sdk-json-utf8-kernels` fork and are omitted from Stock-SDK runs.

## AOT Peak RSS & Binary Size Summary (Commit `322ffda`)

| Metric (`package:codable` vs. `json_serializable`)    | Result                                                                                                            |
| :---------------------------------------------------- | :---------------------------------------------------------------------------------------------------------------- |
| **AOT Decode Peak RSS (4 non-trivial GeoMean)**       | **0.64x total (`-36.2%`) / 0.41x net** above `read_only` (`10k Coordinates` `0.45x` / `0.20x` net)                |
| **AOT Encode Peak RSS (4 non-trivial GeoMean)**       | **0.77x total (`-23.1%`) / 0.61x net** above `read_only` (`citm_catalog` `0.63x` / `0.41x` net; `canada` `1.00x`) |
| **`dart2js -O2` Real App (`+dart:convert`, gz9)**     | **1.16x (`+16.5%`, `5.74x` net)** `coordinate`; **1.31x (`+30.5%`, `2.30x` net)** `all_5_models`                  |
| **`dart2js -O2` Standalone (no `dart:convert`)**      | **0.95x (`-5.2%`)** `coordinate` (toy baseline only); **1.14x (`+14.5%`)** `all_5_models`                         |
| **`dart2wasm -O2` Real App (`wasm+mjs` gz9)**         | **2.82x (`+41.3 KiB`)** `coordinate`; **2.78x (`+52.2 KiB`)** `all_5_models`                                      |
| **`dart2wasm -O2` Standalone (`wasm+mjs` gz9)**       | **2.46x (`+33.2 KiB`)** `coordinate` (`+32.3 KiB` `.wasm` + `+0.9 KiB` `.mjs`); **2.51x (`+44.2 KiB`)** `all_5`   |
| **AOT `exe` Marginal Raw (above `6.47 MiB` VM)**      | **4.87x** (`+215.8 KiB` vs. `+44.4 KiB`) `coordinate`; **3.49x** (`+464.9 KiB` vs. `+133.2 KiB`) `all_5_models`   |
| **AOT `exe -S` Marginal Stripped (above `6.19 MiB`)** | **5.00x** (`+160.0 KiB` vs. `+32.0 KiB`) `coordinate`; **4.00x** (`+320.0 KiB` vs. `+80.0 KiB`) `all_5_models`    |
