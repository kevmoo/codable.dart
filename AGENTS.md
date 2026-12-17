# Agent Instructions for `codable.dart`

## ⚡ Active Substrate Verification & Layer Targeting Invariant

When developing, optimizing, or benchmarking `package:codable`, **ALWAYS
VERIFY** that the `native` substrate is active and that your modifications are
targeting the underlying Dart SDK (`dart:convert` layer), not the `mock/`
substrate. The `mock/` substrate is ONLY a compilation stub for unmodified SDKs
and CI; it is a false target for any performance optimizations or architectural
improvements.

**Mandatory Verification Step:** Before generating PRs, writing optimization
code, or running benchmarks, check the substrate state:

1. Ensure `pkgs/codable/lib/src/json/substrate/substrate.dart` (an untracked
   generated file) exists and points to `substrate_native.dart` (generate with
   `dart run tool/switch_substrate.dart native` for native SDK work, or `mock`
   for stock SDK testing).
2. Ensure you are targeting the right codebase. Performance changes should be
   applied to `dart-sdk` (`sdk/lib/convert/...`) rather than
   `pkgs/codable/lib/src/json/substrate/mock/...`.
3. Do not run benchmarks on mock without explicitly providing `--allow-mock`.

## Two substrates, one API

`pkgs/codable/lib/src/json/substrate/substrate.dart` is an **untracked,
gitignored generated file** that selects which implementation of
`JsonTokenReader`/`JsonTokenWriter`/`JsonUtf8Decoder` the package compiles
against:

- **native**: `dart:convert` from the dedicated `dart-sdk-json-next` Dart SDK
  build (`kevmoo/dart-sdk-json-next` `main` branch).
- **mock** (what CI runs): the pure-Dart copy in `substrate/mock/`.

Because `substrate.dart` is untracked, a fresh clone or new worktree must
generate it before running `dart analyze` or `dart test`:

```bash
dart run tool/switch_substrate.dart mock     # Stock Dart SDK / CI
dart run tool/switch_substrate.dart native   # Private json-utf8 Dart SDK
```

The mock exists so the package builds on a stock SDK. It must stay
source-compatible with the SDK API: same names, same positional/named
parameters, same error contracts (e.g. `toBuffer([int initialCapacity])` throws
`RangeError` on non-positive values; `toBytes()` returns a copy). When you add
or change a member in `substrate/mock/`, check the corresponding declaration in
the SDK's `sdk/lib/convert/json_utf8.dart` first.

CI automatically generates `substrate.dart` in `mock` mode in
`.github/workflows/dart.yml`.

## Native-substrate check

`native_sdk_parity_test.dart` automatically runs `tool/native_sdk_check.dart`
whenever `dart test` is invoked in an environment with a private SDK (e.g. local
development on Cloudtop). It dynamically skips on standard SDK / CI
environments.

You can also run the check standalone:

```bash
dart run tool/native_sdk_check.dart
```

It stages the workspace into a hermetic temporary directory, generates the
`native` substrate there, and runs `dart analyze` (errors and warnings fatal,
infos not) with the private SDK—leaving the working tree and active local
`substrate.dart` completely untouched. SDK discovery order:
`$CODABLE_NATIVE_SDK`, `~/.local/share/dart-sdk-json-utf8-kernels/dart-sdk`,
`~/github/dart-sdk/core/agent-json-utf8-kernels/sdk/out/ReleaseX64/dart-sdk`.

- Exit 0: include "native substrate: analyzed clean" in the PR description.
- Exit 3 (no SDK found): say so explicitly in the PR description so a human can
  run it; do not silently skip.
- Exit 1: fix the drift before opening the PR.

## Standard checks

```bash
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
dart test pkgs/codable pkgs/codable_builder pkgs/codable_benchmarks
```

## Benchmarking & Optimization Workflow

Benchmarks: `pkgs/codable_benchmarks/tool/run_benchmarks.dart` and
`pkgs/codable_benchmarks/tool/generate_report.dart` (persisting raw telemetry to
`pkgs/codable_benchmarks/benchmark_results.json`). Numbers labelled "New Dart +
Codable" reflect whichever substrate is active — state which one in any report
you update.

When evaluating performance optimizations, PRs, or commit deltas:

1. **Run Benchmarks (Stock-SDK or Full 4-Tier)**:
   ```bash
   # Stock Dart SDK only (Tier 0 vs Tier 2, mock substrate):
   dart run pkgs/codable_benchmarks/tool/run_benchmarks.dart --stock-only

   # Full 4-tier matrix (requires $CODABLE_NATIVE_SDK):
   dart run pkgs/codable_benchmarks/tool/run_benchmarks.dart
   ```
2. **Regenerate Markdown Reports from Existing JSON (Zero-Token & Instant)**:
   ```bash
   # Regenerate BENCHMARK_REPORT.md without re-running compilations:
   dart run pkgs/codable_benchmarks/tool/generate_report.dart \
     --input pkgs/codable_benchmarks/benchmark_results.json
   ```
3. **Primary Report Invariant**:
   - ALWAYS lead with the isolated **Before vs. After Delta Table** on the
     `New Dart + Codable` target.
   - Multi-tier ecosystem matrices (vs Stock Dart) are strictly secondary.
   - Prominently highlight regressions (🔴) before calling out speedups (🏆).
