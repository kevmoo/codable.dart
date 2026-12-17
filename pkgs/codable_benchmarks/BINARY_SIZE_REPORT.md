# Compiled Binary Size Audit: `json_serializable` vs. `package:codable`

Apples-to-apples compiled output sizes for single-entrypoint Dart programs
performing UTF-8 JSON round-trip decode and encode across all five canonical
benchmark models (`coordinate`, `small`, `canada`, `citm_catalog`, `twitter`),
their combined `all_5_models` bundle, an empty-app baseline (`empty`), and a
realistic `+dart:convert` baseline (`empty_convert`). All byte summaries use
exact bytes (`B`) and binary IEC units (`KiB` = 1,024 B, `MiB` = 1,048,576 B).

## Provenance

- **Dart SDK**:
  `3.15.0-223.0.dev (dev) (Mon Dec 7 00:03:35 2026 -0800) on "linux_x64"`
- **Commit**: `322ffda`
- **Platform**: `linux-x64`
- **Active substrate**: mock (pure-Dart `JsonTokenReader` / `JsonTokenWriter`)
- **Gzip compression**: `GZipCodec(level: 9)` (deterministic, no filename/mtime
  header)
- **Reproduce**: `dart run tool/measure_binary_size.dart --write`
- **`twitter` on `dart2js` caveat**: `twitter.json` contains 64-bit Snowflake
  IDs exceeding JS safe integers (`2^53 - 1`); at runtime on `dart2js`,
  `package:codable` rejects them with `CodableException` to prevent silent
  precision loss whereas `json_serializable` accepts the rounded double.
  `twitter` is retained here to measure its 10-class / 88-field compiled schema
  footprint.

## `dart compile js -O2` (Before vs. After)

Baselines: `empty` = **46,016 B** raw / **14,446 B** gz9; `empty_convert`
(`dart:convert` UTF-8 + JSON) = **67,644 B** raw / **21,551 B** gz9 (+7,105 B
gz9 floor for `dart:convert`).

### Real App (`dart:convert` Already Present via `utf8`/`json`)

Measures the realistic incremental footprint when any other code or dependency
in the app already uses `dart:convert`. Net columns subtract `empty_convert`
(**21,551 B** gz9).

| Workload       | Before Raw (`js_ser`) | After Raw (`codable + dart:convert`) | Before Gzip-9 | After Gzip-9 | Gzip Delta | Gzip % | Gzip Mult | Net Above `empty_convert` (Before vs. After) | Net Mult |
| :------------- | --------------------: | -----------------------------------: | ------------: | -----------: | ---------: | -----: | --------: | -------------------------------------------: | -------: |
| `coordinate`   |              69,894 B |                             82,257 B |      22,328 B |     26,010 B |   +3,682 B | +16.5% |     1.16x |                          +777 B vs. +4,459 B |    5.74x |
| `small`        |              72,210 B |                             87,641 B |      23,043 B |     27,350 B |   +4,307 B | +18.7% |     1.19x |                        +1,492 B vs. +5,799 B |    3.89x |
| `canada`       |              71,929 B |                             88,473 B |      22,896 B |     27,770 B |   +4,874 B | +21.3% |     1.21x |                        +1,345 B vs. +6,219 B |    4.62x |
| `citm_catalog` |              78,280 B |                             95,482 B |      24,603 B |     29,321 B |   +4,718 B | +19.2% |     1.19x |                        +3,052 B vs. +7,770 B |    2.55x |
| `twitter`      |              80,300 B |                             99,691 B |      25,341 B |     30,726 B |   +5,385 B | +21.3% |     1.21x |                        +3,790 B vs. +9,175 B |    2.42x |
| `all_5_models` |              91,262 B |                            124,959 B |      28,148 B |     36,735 B |   +8,587 B | +30.5% |     1.31x |                       +6,597 B vs. +15,184 B |    2.30x |

### Standalone (Toy-App Baseline: No Other `dart:convert` in App)

Only applies when zero other libraries in the app import `dart:convert`, letting
`package:codable` tree-shake `dart:convert` via browser
`TextDecoder`/`JSON.parse`/`TextEncoder`. Net columns subtract `empty` (**14,446
B** gz9).

| Workload       | Before Raw (`js_ser`) | After Raw (`codable`) | Before Gzip-9 | After Gzip-9 | Gzip Delta | Gzip % | Gzip Mult | Net Above `empty` (Before vs. After) | Net Mult |
| :------------- | --------------------: | --------------------: | ------------: | -----------: | ---------: | -----: | --------: | -----------------------------------: | -------: |
| `coordinate`   |              69,894 B |              67,453 B |      22,328 B |     21,169 B |   -1,159 B |  -5.2% |     0.95x |                +7,882 B vs. +6,723 B |    0.85x |
| `small`        |              72,210 B |              72,808 B |      23,043 B |     22,529 B |     -514 B |  -2.2% |     0.98x |                +8,597 B vs. +8,083 B |    0.94x |
| `canada`       |              71,929 B |              73,703 B |      22,896 B |     23,067 B |     +171 B |  +0.7% |     1.01x |                +8,450 B vs. +8,621 B |    1.02x |
| `citm_catalog` |              78,280 B |              82,063 B |      24,603 B |     24,995 B |     +392 B |  +1.6% |     1.02x |              +10,157 B vs. +10,549 B |    1.04x |
| `twitter`      |              80,300 B |              84,864 B |      25,341 B |     25,818 B |     +477 B |  +1.9% |     1.02x |              +10,895 B vs. +11,372 B |    1.04x |
| `all_5_models` |              91,262 B |             111,511 B |      28,148 B |     32,217 B |   +4,069 B | +14.5% |     1.14x |              +13,702 B vs. +17,771 B |    1.30x |

## `dart compile js -O4` (Before vs. After)

Baselines: `empty` = **44,473 B** raw / **13,853 B** gz9; `empty_convert`
(`dart:convert` UTF-8 + JSON) = **65,102 B** raw / **20,719 B** gz9 (+6,866 B
gz9 floor for `dart:convert`).

### Real App (`dart:convert` Already Present via `utf8`/`json`)

Measures the realistic incremental footprint when any other code or dependency
in the app already uses `dart:convert`. Net columns subtract `empty_convert`
(**20,719 B** gz9).

| Workload       | Before Raw (`js_ser`) | After Raw (`codable + dart:convert`) | Before Gzip-9 | After Gzip-9 | Gzip Delta | Gzip % | Gzip Mult | Net Above `empty_convert` (Before vs. After) | Net Mult |
| :------------- | --------------------: | -----------------------------------: | ------------: | -----------: | ---------: | -----: | --------: | -------------------------------------------: | -------: |
| `coordinate`   |              67,185 B |                             79,080 B |      21,464 B |     25,101 B |   +3,637 B | +16.9% |     1.17x |                          +745 B vs. +4,382 B |    5.88x |
| `small`        |              69,403 B |                             84,277 B |      22,167 B |     26,342 B |   +4,175 B | +18.8% |     1.19x |                        +1,448 B vs. +5,623 B |    3.88x |
| `canada`       |              69,146 B |                             84,850 B |      22,007 B |     26,680 B |   +4,673 B | +21.2% |     1.21x |                        +1,288 B vs. +5,961 B |    4.63x |
| `citm_catalog` |              75,230 B |                             91,727 B |      23,695 B |     28,256 B |   +4,561 B | +19.2% |     1.19x |                        +2,976 B vs. +7,537 B |    2.53x |
| `twitter`      |              77,508 B |                             95,927 B |      24,481 B |     29,618 B |   +5,137 B | +21.0% |     1.21x |                        +3,762 B vs. +8,899 B |    2.37x |
| `all_5_models` |              88,208 B |                            119,470 B |      27,202 B |     35,223 B |   +8,021 B | +29.5% |     1.29x |                       +6,483 B vs. +14,504 B |    2.24x |

### Standalone (Toy-App Baseline: No Other `dart:convert` in App)

Only applies when zero other libraries in the app import `dart:convert`, letting
`package:codable` tree-shake `dart:convert` via browser
`TextDecoder`/`JSON.parse`/`TextEncoder`. Net columns subtract `empty` (**13,853
B** gz9).

| Workload       | Before Raw (`js_ser`) | After Raw (`codable`) | Before Gzip-9 | After Gzip-9 | Gzip Delta | Gzip % | Gzip Mult | Net Above `empty` (Before vs. After) | Net Mult |
| :------------- | --------------------: | --------------------: | ------------: | -----------: | ---------: | -----: | --------: | -----------------------------------: | -------: |
| `coordinate`   |              67,185 B |              65,872 B |      21,464 B |     20,724 B |     -740 B |  -3.4% |     0.97x |                +7,611 B vs. +6,871 B |    0.90x |
| `small`        |              69,403 B |              71,047 B |      22,167 B |     21,964 B |     -203 B |  -0.9% |     0.99x |                +8,314 B vs. +8,111 B |    0.98x |
| `canada`       |              69,146 B |              71,630 B |      22,007 B |     22,304 B |     +297 B |  +1.3% |     1.01x |                +8,154 B vs. +8,451 B |    1.04x |
| `citm_catalog` |              75,230 B |              79,699 B |      23,695 B |     24,346 B |     +651 B |  +2.7% |     1.03x |               +9,842 B vs. +10,493 B |    1.07x |
| `twitter`      |              77,508 B |              82,687 B |      24,481 B |     25,178 B |     +697 B |  +2.8% |     1.03x |              +10,628 B vs. +11,325 B |    1.07x |
| `all_5_models` |              88,208 B |             107,381 B |      27,202 B |     31,115 B |   +3,913 B | +14.4% |     1.14x |              +13,349 B vs. +17,262 B |    1.29x |

## `dart compile wasm -O2` (Before vs. After)

Baselines: `empty` = **16,240 B** `.wasm` (6,209 B gz9) + **5,756 B** `.mjs`
(1,913 B gz9) = **8,122 B** total transfer gz9; `empty_convert` = **50,852 B**
`.wasm` (20,320 B gz9) + **6,280 B** `.mjs` (2,133 B gz9) = **22,453 B** total
transfer gz9.

### Real App (`dart:convert` Already Present via `utf8`/`json`)

Total transfer sums `.wasm` gzip-9 + `.mjs` gzip-9. Net columns subtract
`empty_convert` total transfer (**22,453 B** gz9).

| Workload       | Before `.wasm` (Raw / Gz9) | After `.wasm` (Raw / Gz9) | Before `.mjs` (Raw / Gz9) | After `.mjs` (Raw / Gz9) | Total Transfer Gz9 (Before -> After) |  Transfer Delta (%) | Transfer Mult | Net Above `empty_convert` (Before vs. After) | Net Mult |
| :------------- | -------------------------: | ------------------------: | ------------------------: | -----------------------: | -----------------------------------: | ------------------: | ------------: | -------------------------------------------: | -------: |
| `coordinate`   |        51,931 B / 21,107 B |      171,830 B / 62,481 B |         6,280 B / 2,133 B |        9,936 B / 3,035 B |                 23,240 B -> 65,516 B | +42,276 B (+181.9%) |         2.82x |                         +787 B vs. +43,063 B |   54.72x |
| `small`        |        55,521 B / 22,602 B |      190,668 B / 67,349 B |         6,280 B / 2,133 B |       10,008 B / 3,063 B |                 24,735 B -> 70,412 B | +45,677 B (+184.7%) |         2.85x |                       +2,282 B vs. +47,959 B |   21.02x |
| `canada`       |        55,139 B / 22,599 B |      185,868 B / 67,964 B |         6,280 B / 2,133 B |       10,040 B / 3,064 B |                 24,732 B -> 71,028 B | +46,296 B (+187.2%) |         2.87x |                       +2,279 B vs. +48,575 B |   21.31x |
| `citm_catalog` |        60,415 B / 24,268 B |      200,773 B / 70,228 B |         6,280 B / 2,133 B |       10,071 B / 3,071 B |                 26,401 B -> 73,299 B | +46,898 B (+177.6%) |         2.78x |                       +3,948 B vs. +50,846 B |   12.88x |
| `twitter`      |        63,398 B / 25,094 B |      207,106 B / 72,114 B |         6,280 B / 2,133 B |       10,071 B / 3,069 B |                 27,227 B -> 75,183 B | +47,956 B (+176.1%) |         2.76x |                       +4,774 B vs. +52,730 B |   11.05x |
| `all_5_models` |        72,170 B / 27,870 B |      237,162 B / 80,365 B |         6,280 B / 2,133 B |       10,071 B / 3,074 B |                 30,003 B -> 83,439 B | +53,436 B (+178.1%) |         2.78x |                       +7,550 B vs. +60,986 B |    8.08x |

### Standalone (Toy-App Baseline: No Other `dart:convert` in App)

Total transfer sums `.wasm` gzip-9 + `.mjs` gzip-9. Net columns subtract `empty`
total transfer (**8,122 B** gz9).

| Workload       | Before `.wasm` (Raw / Gz9) | After `.wasm` (Raw / Gz9) | Before `.mjs` (Raw / Gz9) | After `.mjs` (Raw / Gz9) | Total Transfer Gz9 (Before -> After) |  Transfer Delta (%) | Transfer Mult | Net Above `empty` (Before vs. After) | Net Mult |
| :------------- | -------------------------: | ------------------------: | ------------------------: | -----------------------: | -----------------------------------: | ------------------: | ------------: | -----------------------------------: | -------: |
| `coordinate`   |        51,931 B / 21,107 B |      151,187 B / 54,182 B |         6,280 B / 2,133 B |        9,864 B / 3,004 B |                 23,240 B -> 57,186 B | +33,946 B (+146.1%) |         2.46x |              +15,118 B vs. +49,064 B |    3.25x |
| `small`        |        55,521 B / 22,602 B |      169,783 B / 58,908 B |         6,280 B / 2,133 B |        9,936 B / 3,034 B |                 24,735 B -> 61,942 B | +37,207 B (+150.4%) |         2.50x |              +16,613 B vs. +53,820 B |    3.24x |
| `canada`       |        55,139 B / 22,599 B |      164,921 B / 59,596 B |         6,280 B / 2,133 B |        9,968 B / 3,045 B |                 24,732 B -> 62,641 B | +37,909 B (+153.3%) |         2.53x |              +16,610 B vs. +54,519 B |    3.28x |
| `citm_catalog` |        60,415 B / 24,268 B |      180,378 B / 61,961 B |         6,280 B / 2,133 B |        9,999 B / 3,046 B |                 26,401 B -> 65,007 B | +38,606 B (+146.2%) |         2.46x |              +18,279 B vs. +56,885 B |    3.11x |
| `twitter`      |        63,398 B / 25,094 B |      186,121 B / 63,678 B |         6,280 B / 2,133 B |        9,999 B / 3,045 B |                 27,227 B -> 66,723 B | +39,496 B (+145.1%) |         2.45x |              +19,105 B vs. +58,601 B |    3.07x |
| `all_5_models` |        72,170 B / 27,870 B |      216,577 B / 72,172 B |         6,280 B / 2,133 B |        9,999 B / 3,045 B |                 30,003 B -> 75,217 B | +45,214 B (+150.7%) |         2.51x |              +21,881 B vs. +67,095 B |    3.07x |

## `dart compile exe` (AOT Raw & Stripped `-S`, Before vs. After)

Empty Dart AOT VM baseline: **6,783,216 B** (6.47 MiB) raw / **6,489,144 B**
(6.19 MiB) stripped (`dart compile exe -S`). Because the empty VM accounts
for >93% of total executable size, always compare **marginal bytes and marginal
multipliers above the empty VM** rather than raw total-binary ratios.

| Workload       |  Before Raw |   After Raw | Marginal Raw (`js_ser` vs. `codable`) | Marginal Raw Mult | Before Stripped (`-S`) | After Stripped (`-S`) | Marginal Stripped (`js_ser` vs. `codable`) | Marginal Stripped Mult |
| :------------- | ----------: | ----------: | ------------------------------------: | ----------------: | ---------------------: | --------------------: | -----------------------------------------: | ---------------------: |
| `coordinate`   | 6,828,640 B | 7,004,216 B |              +45,424 B vs. +221,000 B |         **4.87x** |            6,521,912 B |           6,652,984 B |                   +32,768 B vs. +163,840 B |              **5.00x** |
| `small`        | 6,851,528 B | 7,064,912 B |              +68,312 B vs. +281,696 B |         **4.12x** |            6,538,296 B |           6,685,752 B |                   +49,152 B vs. +196,608 B |              **4.00x** |
| `canada`       | 6,852,296 B | 7,049,136 B |              +69,080 B vs. +265,920 B |         **3.85x** |            6,538,296 B |           6,669,368 B |                   +49,152 B vs. +180,224 B |              **3.67x** |
| `citm_catalog` | 6,872,576 B | 7,090,240 B |              +89,360 B vs. +307,024 B |         **3.44x** |            6,554,680 B |           6,702,136 B |                   +65,536 B vs. +212,992 B |              **3.25x** |
| `twitter`      | 6,873,128 B | 7,144,784 B |              +89,912 B vs. +361,568 B |         **4.02x** |            6,554,680 B |           6,751,288 B |                   +65,536 B vs. +262,144 B |              **4.00x** |
| `all_5_models` | 6,919,608 B | 7,259,224 B |             +136,392 B vs. +476,008 B |         **3.49x** |            6,571,064 B |           6,816,824 B |                   +81,920 B vs. +327,680 B |              **4.00x** |

## Incremental Per-Model Growth (`coordinate` -> `all_5_models`)

Subtracting `coordinate` (1 class, 2 fields) from `all_5_models` (24 classes,
149 fields) cancels fixed driver/runtime floors and isolates per-model scaling
for 23 added classes.

| Target                                      | `json_serializable` Growth | `package:codable` Growth | Growth Delta | Growth Mult |
| :------------------------------------------ | -------------------------: | -----------------------: | -----------: | ----------: |
| `dart2js -O2` Real App (gz9)                |                   +5,820 B |                +10,725 B |     +4,905 B |   **1.84x** |
| `dart2js -O2` Standalone (gz9)              |                   +5,820 B |                +11,048 B |     +5,228 B |   **1.90x** |
| `dart2js -O4` Real App (gz9)                |                   +5,738 B |                +10,122 B |     +4,384 B |   **1.76x** |
| `dart2wasm -O2` Real App (`wasm+mjs` gz9)   |                   +6,763 B |                +17,923 B |    +11,160 B |   **2.65x** |
| `dart2wasm -O2` Standalone (`wasm+mjs` gz9) |                   +6,763 B |                +18,031 B |    +11,268 B |   **2.67x** |
| AOT `exe` Raw                               |                  +90,968 B |               +255,008 B |   +164,040 B |   **2.80x** |
| AOT `exe -S` Stripped                       |                  +49,152 B |               +163,840 B |   +114,688 B |   **3.33x** |

## Generated `.g.dart` Source vs. Compiled Output Ratio

Contrasts generated `.g.dart` source growth (including `encodeFields`
deduplication) against Real-App web transfer ratios and marginal AOT multipliers
above the empty Dart VM.

| Workload       | Before LOC (`js_ser`) | After LOC (`codable`) | LOC Mult | Before Bytes | After Bytes | Source Mult | Real-App `js -O2` Gz Mult | Real-App `js -O2` Net Mult | Real-App `wasm -O2` Transfer Mult | AOT Marginal Raw Mult | AOT Marginal `-S` Mult |
| :------------- | --------------------: | --------------------: | -------: | -----------: | ----------: | ----------: | ------------------------: | -------------------------: | --------------------------------: | --------------------: | ---------------------: |
| `coordinate`   |                    15 |                   133 |    8.87x |        535 B |     4,458 B |       8.33x |                     1.16x |                      5.74x |                             2.82x |                 4.87x |                  5.00x |
| `small`        |                    71 |                   610 |    8.59x |      2,443 B |    20,475 B |       8.38x |                     1.19x |                      3.89x |                             2.85x |                 4.12x |                  4.00x |
| `canada`       |                    68 |                   449 |    6.60x |      2,278 B |    14,617 B |       6.42x |                     1.21x |                      4.62x |                             2.87x |                 3.85x |                  3.67x |
| `citm_catalog` |                   186 |                 1,090 |    5.86x |      6,178 B |    37,184 B |       6.02x |                     1.19x |                      2.55x |                             2.78x |                 3.44x |                  3.25x |
| `twitter`      |                   316 |                 2,059 |    6.52x |     12,527 B |    73,286 B |       5.85x |                     1.21x |                      2.42x |                             2.76x |                 4.02x |                  4.00x |
| `all_5_models` |                   656 |                 4,341 |    6.62x |     23,961 B |   150,020 B |       6.26x |                     1.31x |                      2.30x |                             2.78x |                 3.49x |                  4.00x |

## Key Drivers of the Size Delta

- **Standalone `dart2js` size wins disappear once an app already imports
  `dart:convert`.**
  - In standalone harnesses with zero other `dart:convert` usage,
    `const bool _isWasm` folds to `false`, allowing `dart2js` to tree-shake
    `dart:convert` UTF-8/JSON (6.9 KiB gz9 floor) in favor of browser
    `TextDecoder`/`JSON.parse`/`TextEncoder` — making `coordinate` -1,159 B
    (-5.2%) and `all_5_models` +4,069 B (+14.5%).
  - In a realistic app where `dart:convert` is already present
    (`empty_convert`), every workload is larger with `package:codable`:
    `coordinate` flips to +3,682 B (+16.5%, 5.74x net above `empty_convert`) and
    `all_5_models` doubles to +8,587 B (+30.5%, 2.30x net above
    `empty_convert`).
- **Fixed WasmGC boxing bloat, mock-substrate runtime code, and dual-path
  retention drive the `dart2wasm` and marginal AOT overhead.**
  - On `dart2wasm -O2`, standalone `coordinate` adds +33,075 B `.wasm` gz9 plus
    +871 B `.mjs` gz9 (+33,946 B total transfer, 2.46x), and Real App
    (`+dart:convert`) rises to 2.82x because `codable` cannot share
    `dart:convert`'s JSON parser. `wasm-tools objdump` + ablation on standalone
    `coordinate` attributes that `.wasm` floor to: `eisel_lemire.dart`'s 3
    `const List<int>` tables (`_power10H32`, `_power10L32`, `_power10Exp` =
    3,255 entries emitting 3,164 WasmGC `struct.new $BoxedInt` global-init ops:
    36,227 B / 35.4 KiB raw, +16,080 B / +15.7 KiB gz9, ~49% of floor);
    pure-Dart mock substrate (`skipValue`, `parseDoubleUtf8`,
    `JsonKeyOptions.of`: ~23.0 KiB raw / ~6.3 KiB gz9); `StreamingPathTracker` +
    cold error-rescanning diagnostics (20,238 B / 19.8 KiB raw, +3,071 B / +3.0
    KiB gz9); streaming cursors/encoders (9,475 B / 9.3 KiB raw, +2,870 B / +2.8
    KiB gz9); `#forceJsDom` fallback (~9.4 KiB raw / ~3.4–3.9 KiB gz9 in
    `.wasm` + 100% of the `.mjs` glue delta); and `DartObjectDecoder` (only 991
    B / 1.0 KiB raw, 491 B / 0.5 KiB gz9, ~1.5%).
  - On AOT (`dart compile exe`), marginal overhead above the empty Dart VM is
    **5.00x** stripped (`-S`) on `coordinate` and **4.00x** stripped (3.49x raw)
    on `all_5_models` — hidden behind the ~6.5 MiB VM runtime if only
    total-binary ratios are quoted.
- **Incremental per-model compiled growth stays roughly 2–3× even when generated
  `.g.dart` source is 6× larger.**
  - Across the 23 added model classes from `coordinate` to `all_5_models`,
    `.g.dart` LOC grows 6.62x (4,341 vs. 656 LOC), while incremental compiled
    growth is 10,725 B vs. 5,820 B (**1.84x**) on Real-App `js -O2` gz9, 17,923
    B vs. 6,763 B (**2.65x**) on Real-App `wasm -O2` transfer gz9, and 163,840 B
    vs. 49,152 B (**3.33x**) on stripped AOT.
  - Constant `extension type` schema descriptors erase at compile time,
    `encodeFields` deduplication avoids duplicating encode bodies, and
    repetitive `switch`/duplicate-key/missing-field checks compress well under
    gzip.

## Methodology

Each measurement compiles a minimal standalone entrypoint in a temporary
directory under `Directory.systemTemp` using the workspace
`.dart_tool/package_config.json` and deletes all temporary build artifacts
before exit. Runtime `args` feed the input `Uint8List`, the decoded root object
escapes via a top-level `Object? _escapedRoot` field (preventing scalar
replacement of top-level structs on `dart2wasm`), and
`print('${encoded.length}:${_escapedRoot.hashCode}')` observes both decoded and
encoded results.

- **Empty baseline (`empty`)**:
  `Uint8List.fromList((args.isEmpty ? '{}' : args.first).codeUnits)` +
  `print(input.length)` with no `dart:convert` or `package:codable` imports.
- **Convert baseline (`empty_convert`)**: Same shell plus
  `utf8.decoder.fuse(json.decoder)` and `utf8.encode(jsonEncode(raw))` with zero
  model classes.
- **`json_serializable` harness**: `utf8.decoder.fuse(json.decoder)` +
  `<Model>.fromJson(...)` + `utf8.encode(jsonEncode(decoded.toJson()))`.
- **`package:codable` standalone vs. Real-App (`+dart:convert`)**: Standalone
  calls `JsonCodableDecoder.decodeBytes` + `JsonCodableEncoder.encodeBytes`
  only; Real-App retains a runtime `args`-guarded
  `utf8.decoder.fuse(json.decoder)` + `utf8.encode(jsonEncode(raw))` branch
  matching `empty_convert`.
- **Compiler flags**: `dart compile js -O2 --no-source-maps`,
  `dart compile js -O4 --no-source-maps`,
  `dart compile wasm -O2 --no-source-maps`, `dart compile exe`, and
  `dart compile exe -S <debug>` (stripped).
