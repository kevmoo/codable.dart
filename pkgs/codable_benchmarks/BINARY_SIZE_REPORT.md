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
- **Commit**: `a743f03`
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
| `canada`       |              71,929 B |                             87,212 B |      22,896 B |     27,427 B |   +4,531 B | +19.8% |     1.20x |                        +1,345 B vs. +5,876 B |    4.37x |
| `citm_catalog` |              78,280 B |                             95,482 B |      24,603 B |     29,321 B |   +4,718 B | +19.2% |     1.19x |                        +3,052 B vs. +7,770 B |    2.55x |
| `twitter`      |              80,300 B |                             99,691 B |      25,341 B |     30,726 B |   +5,385 B | +21.3% |     1.21x |                        +3,790 B vs. +9,175 B |    2.42x |
| `all_5_models` |              91,262 B |                            123,426 B |      28,148 B |     36,301 B |   +8,153 B | +29.0% |     1.29x |                       +6,597 B vs. +14,750 B |    2.24x |

### Standalone (Toy-App Baseline: No Other `dart:convert` in App)

Only applies when zero other libraries in the app import `dart:convert`, letting
`package:codable` tree-shake `dart:convert` via browser
`TextDecoder`/`JSON.parse`/`TextEncoder`. Net columns subtract `empty` (**14,446
B** gz9).

| Workload       | Before Raw (`js_ser`) | After Raw (`codable`) | Before Gzip-9 | After Gzip-9 | Gzip Delta | Gzip % | Gzip Mult | Net Above `empty` (Before vs. After) | Net Mult |
| :------------- | --------------------: | --------------------: | ------------: | -----------: | ---------: | -----: | --------: | -----------------------------------: | -------: |
| `coordinate`   |              69,894 B |              67,453 B |      22,328 B |     21,169 B |   -1,159 B |  -5.2% |     0.95x |                +7,882 B vs. +6,723 B |    0.85x |
| `small`        |              72,210 B |              72,808 B |      23,043 B |     22,529 B |     -514 B |  -2.2% |     0.98x |                +8,597 B vs. +8,083 B |    0.94x |
| `canada`       |              71,929 B |              72,445 B |      22,896 B |     22,688 B |     -208 B |  -0.9% |     0.99x |                +8,450 B vs. +8,242 B |    0.98x |
| `citm_catalog` |              78,280 B |              82,063 B |      24,603 B |     24,995 B |     +392 B |  +1.6% |     1.02x |              +10,157 B vs. +10,549 B |    1.04x |
| `twitter`      |              80,300 B |              84,864 B |      25,341 B |     25,818 B |     +477 B |  +1.9% |     1.02x |              +10,895 B vs. +11,372 B |    1.04x |
| `all_5_models` |              91,262 B |             109,978 B |      28,148 B |     31,768 B |   +3,620 B | +12.9% |     1.13x |              +13,702 B vs. +17,322 B |    1.26x |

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
| `canada`       |              69,146 B |                             83,760 B |      22,007 B |     26,409 B |   +4,402 B | +20.0% |     1.20x |                        +1,288 B vs. +5,690 B |    4.42x |
| `citm_catalog` |              75,230 B |                             91,727 B |      23,695 B |     28,256 B |   +4,561 B | +19.2% |     1.19x |                        +2,976 B vs. +7,537 B |    2.53x |
| `twitter`      |              77,508 B |                             95,927 B |      24,481 B |     29,618 B |   +5,137 B | +21.0% |     1.21x |                        +3,762 B vs. +8,899 B |    2.37x |
| `all_5_models` |              88,208 B |                            118,472 B |      27,202 B |     34,908 B |   +7,706 B | +28.3% |     1.28x |                       +6,483 B vs. +14,189 B |    2.19x |

### Standalone (Toy-App Baseline: No Other `dart:convert` in App)

Only applies when zero other libraries in the app import `dart:convert`, letting
`package:codable` tree-shake `dart:convert` via browser
`TextDecoder`/`JSON.parse`/`TextEncoder`. Net columns subtract `empty` (**13,853
B** gz9).

| Workload       | Before Raw (`js_ser`) | After Raw (`codable`) | Before Gzip-9 | After Gzip-9 | Gzip Delta | Gzip % | Gzip Mult | Net Above `empty` (Before vs. After) | Net Mult |
| :------------- | --------------------: | --------------------: | ------------: | -----------: | ---------: | -----: | --------: | -----------------------------------: | -------: |
| `coordinate`   |              67,185 B |              65,872 B |      21,464 B |     20,724 B |     -740 B |  -3.4% |     0.97x |                +7,611 B vs. +6,871 B |    0.90x |
| `small`        |              69,403 B |              71,047 B |      22,167 B |     21,964 B |     -203 B |  -0.9% |     0.99x |                +8,314 B vs. +8,111 B |    0.98x |
| `canada`       |              69,146 B |              70,556 B |      22,007 B |     22,048 B |      +41 B |  +0.2% |     1.00x |                +8,154 B vs. +8,195 B |    1.01x |
| `citm_catalog` |              75,230 B |              79,699 B |      23,695 B |     24,346 B |     +651 B |  +2.7% |     1.03x |               +9,842 B vs. +10,493 B |    1.07x |
| `twitter`      |              77,508 B |              82,687 B |      24,481 B |     25,178 B |     +697 B |  +2.8% |     1.03x |              +10,628 B vs. +11,325 B |    1.07x |
| `all_5_models` |              88,208 B |             106,398 B |      27,202 B |     30,784 B |   +3,582 B | +13.2% |     1.13x |              +13,349 B vs. +16,931 B |    1.27x |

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
| `coordinate`   |        51,931 B / 21,107 B |      135,547 B / 45,811 B |         6,280 B / 2,133 B |        9,936 B / 3,035 B |                 23,240 B -> 48,846 B | +25,606 B (+110.2%) |         2.10x |                         +787 B vs. +26,393 B |   33.54x |
| `small`        |        55,521 B / 22,602 B |      154,378 B / 50,517 B |         6,280 B / 2,133 B |       10,008 B / 3,063 B |                 24,735 B -> 53,580 B | +28,845 B (+116.6%) |         2.17x |                       +2,282 B vs. +31,127 B |   13.64x |
| `canada`       |        55,139 B / 22,599 B |      154,234 B / 51,412 B |         6,280 B / 2,133 B |       10,040 B / 3,067 B |                 24,732 B -> 54,479 B | +29,747 B (+120.3%) |         2.20x |                       +2,279 B vs. +32,026 B |   14.05x |
| `citm_catalog` |        60,415 B / 24,268 B |      164,482 B / 53,440 B |         6,280 B / 2,133 B |       10,071 B / 3,071 B |                 26,401 B -> 56,511 B | +30,110 B (+114.0%) |         2.14x |                       +3,948 B vs. +34,058 B |    8.63x |
| `twitter`      |        63,398 B / 25,094 B |      170,815 B / 55,258 B |         6,280 B / 2,133 B |       10,071 B / 3,069 B |                 27,227 B -> 58,327 B | +31,100 B (+114.2%) |         2.14x |                       +4,774 B vs. +35,874 B |    7.51x |
| `all_5_models` |        72,170 B / 27,870 B |      198,511 B / 62,873 B |         6,280 B / 2,133 B |       10,071 B / 3,074 B |                 30,003 B -> 65,947 B | +35,944 B (+119.8%) |         2.20x |                       +7,550 B vs. +43,494 B |    5.76x |

### Standalone (Toy-App Baseline: No Other `dart:convert` in App)

Total transfer sums `.wasm` gzip-9 + `.mjs` gzip-9. Net columns subtract `empty`
total transfer (**8,122 B** gz9).

| Workload       | Before `.wasm` (Raw / Gz9) | After `.wasm` (Raw / Gz9) | Before `.mjs` (Raw / Gz9) | After `.mjs` (Raw / Gz9) | Total Transfer Gz9 (Before -> After) | Transfer Delta (%) | Transfer Mult | Net Above `empty` (Before vs. After) | Net Mult |
| :------------- | -------------------------: | ------------------------: | ------------------------: | -----------------------: | -----------------------------------: | -----------------: | ------------: | -----------------------------------: | -------: |
| `coordinate`   |        51,931 B / 21,107 B |      114,989 B / 37,887 B |         6,280 B / 2,133 B |        9,864 B / 3,004 B |                 23,240 B -> 40,891 B | +17,651 B (+76.0%) |         1.76x |              +15,118 B vs. +32,769 B |    2.17x |
| `small`        |        55,521 B / 22,602 B |      133,591 B / 42,519 B |         6,280 B / 2,133 B |        9,936 B / 3,034 B |                 24,735 B -> 45,553 B | +20,818 B (+84.2%) |         1.84x |              +16,613 B vs. +37,431 B |    2.25x |
| `canada`       |        55,139 B / 22,599 B |      133,470 B / 43,488 B |         6,280 B / 2,133 B |        9,968 B / 3,045 B |                 24,732 B -> 46,533 B | +21,801 B (+88.1%) |         1.88x |              +16,610 B vs. +38,411 B |    2.31x |
| `citm_catalog` |        60,415 B / 24,268 B |      144,181 B / 45,544 B |         6,280 B / 2,133 B |        9,999 B / 3,046 B |                 26,401 B -> 48,590 B | +22,189 B (+84.0%) |         1.84x |              +18,279 B vs. +40,468 B |    2.21x |
| `twitter`      |        63,398 B / 25,094 B |      149,914 B / 47,182 B |         6,280 B / 2,133 B |        9,999 B / 3,045 B |                 27,227 B -> 50,227 B | +23,000 B (+84.5%) |         1.84x |              +19,105 B vs. +42,105 B |    2.20x |
| `all_5_models` |        72,170 B / 27,870 B |      177,759 B / 54,937 B |         6,280 B / 2,133 B |        9,999 B / 3,043 B |                 30,003 B -> 57,980 B | +27,977 B (+93.2%) |         1.93x |              +21,881 B vs. +49,858 B |    2.28x |

## `dart compile exe` (AOT Raw & Stripped `-S`, Before vs. After)

Empty Dart AOT VM baseline: **6,783,216 B** (6.47 MiB) raw / **6,489,144 B**
(6.19 MiB) stripped (`dart compile exe -S`). Because the empty VM accounts
for >93% of total executable size, always compare **marginal bytes and marginal
multipliers above the empty VM** rather than raw total-binary ratios.

| Workload       |  Before Raw |   After Raw | Marginal Raw (`js_ser` vs. `codable`) | Marginal Raw Mult | Before Stripped (`-S`) | After Stripped (`-S`) | Marginal Stripped (`js_ser` vs. `codable`) | Marginal Stripped Mult |
| :------------- | ----------: | ----------: | ------------------------------------: | ----------------: | ---------------------: | --------------------: | -----------------------------------------: | ---------------------: |
| `coordinate`   | 6,828,640 B | 6,987,560 B |              +45,424 B vs. +204,344 B |         **4.50x** |            6,521,912 B |           6,636,600 B |                   +32,768 B vs. +147,456 B |              **4.50x** |
| `small`        | 6,851,528 B | 7,031,880 B |              +68,312 B vs. +248,664 B |         **3.64x** |            6,538,296 B |           6,669,368 B |                   +49,152 B vs. +180,224 B |              **3.67x** |
| `canada`       | 6,852,296 B | 7,032,232 B |              +69,080 B vs. +249,016 B |         **3.60x** |            6,538,296 B |           6,669,368 B |                   +49,152 B vs. +180,224 B |              **3.67x** |
| `citm_catalog` | 6,872,576 B | 7,073,576 B |              +89,360 B vs. +290,360 B |         **3.25x** |            6,554,680 B |           6,685,752 B |                   +65,536 B vs. +196,608 B |              **3.00x** |
| `twitter`      | 6,873,128 B | 7,111,744 B |              +89,912 B vs. +328,528 B |         **3.65x** |            6,554,680 B |           6,734,904 B |                   +65,536 B vs. +245,760 B |              **3.75x** |
| `all_5_models` | 6,919,608 B | 7,224,416 B |             +136,392 B vs. +441,200 B |         **3.23x** |            6,571,064 B |           6,800,440 B |                   +81,920 B vs. +311,296 B |              **3.80x** |

## Incremental Per-Model Growth (`coordinate` -> `all_5_models`)

Subtracting `coordinate` (1 class, 2 fields) from `all_5_models` (24 classes,
149 fields) cancels fixed driver/runtime floors and isolates per-model scaling
for 23 added classes.

| Target                                      | `json_serializable` Growth | `package:codable` Growth | Growth Delta | Growth Mult |
| :------------------------------------------ | -------------------------: | -----------------------: | -----------: | ----------: |
| `dart2js -O2` Real App (gz9)                |                   +5,820 B |                +10,291 B |     +4,471 B |   **1.77x** |
| `dart2js -O2` Standalone (gz9)              |                   +5,820 B |                +10,599 B |     +4,779 B |   **1.82x** |
| `dart2js -O4` Real App (gz9)                |                   +5,738 B |                 +9,807 B |     +4,069 B |   **1.71x** |
| `dart2wasm -O2` Real App (`wasm+mjs` gz9)   |                   +6,763 B |                +17,101 B |    +10,338 B |   **2.53x** |
| `dart2wasm -O2` Standalone (`wasm+mjs` gz9) |                   +6,763 B |                +17,089 B |    +10,326 B |   **2.53x** |
| AOT `exe` Raw                               |                  +90,968 B |               +236,856 B |   +145,888 B |   **2.60x** |
| AOT `exe -S` Stripped                       |                  +49,152 B |               +163,840 B |   +114,688 B |   **3.33x** |

## Generated `.g.dart` Source vs. Compiled Output Ratio

Contrasts generated `.g.dart` source growth (including `encodeFields`
deduplication) against Real-App web transfer ratios and marginal AOT multipliers
above the empty Dart VM.

| Workload       | Before LOC (`js_ser`) | After LOC (`codable`) | LOC Mult | Before Bytes | After Bytes | Source Mult | Real-App `js -O2` Gz Mult | Real-App `js -O2` Net Mult | Real-App `wasm -O2` Transfer Mult | AOT Marginal Raw Mult | AOT Marginal `-S` Mult |
| :------------- | --------------------: | --------------------: | -------: | -----------: | ----------: | ----------: | ------------------------: | -------------------------: | --------------------------------: | --------------------: | ---------------------: |
| `coordinate`   |                    15 |                   133 |    8.87x |        535 B |     4,458 B |       8.33x |                     1.16x |                      5.74x |                             2.10x |                 4.50x |                  4.50x |
| `small`        |                    71 |                   610 |    8.59x |      2,443 B |    20,475 B |       8.38x |                     1.19x |                      3.89x |                             2.17x |                 3.64x |                  3.67x |
| `canada`       |                    68 |                   448 |    6.59x |      2,278 B |    14,634 B |       6.42x |                     1.20x |                      4.37x |                             2.20x |                 3.60x |                  3.67x |
| `citm_catalog` |                   186 |                 1,090 |    5.86x |      6,178 B |    37,184 B |       6.02x |                     1.19x |                      2.55x |                             2.14x |                 3.25x |                  3.00x |
| `twitter`      |                   316 |                 2,059 |    6.52x |     12,527 B |    73,286 B |       5.85x |                     1.21x |                      2.42x |                             2.14x |                 3.65x |                  3.75x |
| `all_5_models` |                   656 |                 4,340 |    6.62x |     23,961 B |   150,037 B |       6.26x |                     1.29x |                      2.24x |                             2.20x |                 3.23x |                  3.80x |

## Key Drivers of the Size Delta

- **Standalone `dart2js` size wins disappear once an app already imports
  `dart:convert`.**
  - In standalone harnesses with zero other `dart:convert` usage,
    `const bool _isWasm` folds to `false`, allowing `dart2js` to tree-shake
    `dart:convert` UTF-8/JSON (6.9 KiB gz9 floor) in favor of browser
    `TextDecoder`/`JSON.parse`/`TextEncoder` — making `coordinate` -1,159 B
    (-5.2%) and `all_5_models` +3,620 B (+12.9%).
  - In a realistic app where `dart:convert` is already present
    (`empty_convert`), every workload is larger with `package:codable`:
    `coordinate` flips to +3,682 B (+16.5%, 5.74x net above `empty_convert`) and
    `all_5_models` doubles to +8,153 B (+29.0%, 2.24x net above
    `empty_convert`).
- **Fixed mock-substrate runtime code, streaming diagnostics, and dual-path
  retention drive the remaining `dart2wasm` and marginal AOT overhead.**
  - On `dart2wasm -O2`, standalone `coordinate` adds +16,780 B `.wasm` gz9 plus
    +871 B `.mjs` gz9 (+17,651 B total transfer, 1.76x), and Real App
    (`+dart:convert`) rises to 2.10x because `codable` cannot share
    `dart:convert`'s JSON parser. `eisel_lemire.dart` synthesizes its unboxed
    `Int64List` power-of-10 table lazily in code with zero boxed WasmGC globals,
    leaving the remaining fixed `.wasm` floor driven by: pure-Dart mock
    substrate (`skipValue`, `parseDoubleUtf8`, `JsonKeyOptions.of`: ~23.0 KiB
    raw / ~6.3 KiB gz9); `StreamingPathTracker` + cold error-rescanning
    diagnostics (20,238 B / 19.8 KiB raw, +3,071 B / +3.0 KiB gz9); streaming
    cursors/encoders (9,475 B / 9.3 KiB raw, +2,870 B / +2.8 KiB gz9);
    `#forceJsDom` fallback (~9.4 KiB raw / ~3.4–3.9 KiB gz9 in `.wasm` + 100% of
    the `.mjs` glue delta); and `DartObjectDecoder` (991 B / 1.0 KiB raw, 491 B
    / 0.5 KiB gz9).
  - On AOT (`dart compile exe`), marginal overhead above the empty Dart VM is
    **4.50x** stripped (`-S`) on `coordinate` and **3.80x** stripped (3.23x raw)
    on `all_5_models` — hidden behind the ~6.5 MiB VM runtime if only
    total-binary ratios are quoted.
- **Incremental per-model compiled growth stays roughly 2–3× even when generated
  `.g.dart` source is 6× larger.**
  - Across the 23 added model classes from `coordinate` to `all_5_models`,
    `.g.dart` LOC grows 6.62x (4,340 vs. 656 LOC), while incremental compiled
    growth is 10,291 B vs. 5,820 B (**1.77x**) on Real-App `js -O2` gz9, 17,101
    B vs. 6,763 B (**2.53x**) on Real-App `wasm -O2` transfer gz9, and 163,840 B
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
