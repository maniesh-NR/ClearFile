# WP-03 — scope, acceptance matrix and implementation contract

**Status:** in force from the G-S4-12 gate record (2026-12-13) · **Work package:** WP-03
**Authorization:** owner directive S8-WP03-R2 ("Owner D30 Exception and Development
Continuation", 2026-12-13) + G-S4-12 real four-role panel (unanimous non-BLOCK) ·
**Scope:** TXF export + ClearFile exchange-container write parity in Flutter; NW TXF-import UI.
**Canonical source:** `PROJECT_CHARTER.md` §4.2/§4.3/§4.4; `harness/WORKFLOW.md` §2;
`harness/adversarial/CONSENSUS.md` (G-S4-12 entry, 2026-12-13).

This manifest is the bounded contract the G-S4-12 conditions required **before the first
product-code change**. Anything not named here is outside WP-03 and stops the work and
returns to the owner through the applicable gate.

---

## 1. Authorized operation / surface pairs

| # | Surface | Operation | Artifacts produced / consumed | Canonical anchor |
|---|---|---|---|---|
| OP-1 | Flutter (FW) | **TXF export** | one `.txf` file — published TXF V042 writer profile | `docs/formats/txf.md` §2, §5 |
| OP-2 | Flutter (FW) | **ClearFile exchange-container write** | one `.tax` file — owner-authored STORE-only ZIP with exactly `clearfile.json` then `README.txt` | `docs/formats/tax-exchange-container.md` §2 |
| OP-3 | Next.js web (NW) | **TXF-import UI** | one imported return + honest warnings/unknown-code set | `docs/formats/txf.md` §3, §4 |
| OP-4 | both | **bridge-suite parity** (test-only) | FW-produced vs core/NW-produced artifacts compared byte-for-byte | `G-S4-04`, `AC-03 extended` |

**Menu-entry rule (canonical: "one menu entry per surface").** Each missing operation gets
exactly **one** discoverable menu entry on its own surface — OP-1 and OP-2 in the Flutter
app's existing export menu, OP-3 in the web app's existing file menu. A capability is
never surfaced twice on one surface, and no new top-level navigation is created.

## 2. Format contracts (reused, unchanged)

| Contract | Version / profile | Writer of record | Change allowed in WP-03 |
|---|---|---|---|
| TXF | V042, the documented writer profile (`docs/formats/txf.md` §5) | NEW: Flutter writer (Dart); existing: Rust core (`core/src/txf.rs` `export_txf`), web via WASM | none — no grammar, field, sign, or copy change |
| ClearFile exchange container | STORE-only ZIP, exactly two entries in order (`docs/formats/tax-exchange-container.md` §2) | NEW: Flutter writer (Dart); existing: Rust core (`core/src/tax_inspect.rs`) | none — no entry, order, method, timestamp, or disclosure change |
| ClearFile return envelope | v2 (`docs/formats/clearfile-json.md`) | existing Dart `ReturnFileCodec` + Rust core envelope codec | **none** — no schema, version, or migration change |
| Flat C ABI / WASM adapter | as published (`core-ffi/clearfile.h`, `src/lib/wasm/core.ts`) | existing | **none** — no ABI, signature, or adapter change |

## 3. Implementation route (the smallest adequate change — charter §4.2 item 3)

**Decision: a Dart format-adapter on the Flutter side, constrained to the published
specifications and verified byte-for-byte against the Rust core's reference output.
No new Flutter↔core binding is introduced.**

- Flutter has no `dart:ffi` / WASM binding today, and `clearfile/pubspec.yaml` gains no
  dependency. Binding Flutter to the core is G-T5 work (ADR-009 supersession + the
  unweakened 550×26 corpus + VER-12 proofs) and is **not** authorized here.
- Therefore the two new Flutter writers are *format adapters*, not engine logic: they
  serialize an already-computed `TaxReturnData` through the published profiles. No
  calculation, no tax-family logic, no proprietary-format writer.
- The Rust core remains the live writer for NW (via WASM) and the parity reference. The
  web's frozen TS artifacts (`src/lib/files/txf.ts`, `src/lib/files/taxfile.ts`) are
  **not** revived, edited, or used as a third implementation.
- The NW TXF-import UI calls the **existing** core/WASM importer (`src/lib/wasm/core.ts`).
  No second TXF grammar is written in TypeScript.

**Alternatives rejected.** (a) New Flutter→core FFI/WASM binding — G-T5-class change,
excluded. (b) Reviving the frozen TS `exportTxf`/`exportTaxContainer` — ADR-016 byte-frozen,
excluded. (c) Shipping FW export only, without a byte-level NW comparison — would leave
CAP-006 unproven and could not extend AC-03.

**Compatibility / impacts.** No reader changes, no version planes move, no data-loss path
is introduced (exports are additive files; imports are the existing hardened paths with
their refusal vocabulary intact). Security: exports carry filing data only — no AI keys,
key-named fields, consent state, diagnostics, or unrelated application state; synthetic
fixtures only. Licensing: GPL-3.0-only, SPDX headers on every new file, **no new
dependency**. Maintenance: two small Dart modules plus one Dart writer test file and one
bridge-suite group. Rollback: revert the PR (canonical WP-03 rollback).

**Materiality.** This is an additive, surface-scoped feature implementation inside
already-ratified format contracts: it changes no pinned stack, interface, format grammar,
dependency posture, platform target, or verification contract, and it is reversible by PR
revert. It is **not** a "significant change" requiring a new ADR under charter §4.2 item 6;
the G-S4-12 panel + owner approval recorded in `CONSENSUS.md` is the required independent
review/owner approval for it. If implementation is found to require any of those pinned
changes, the work stops and returns to the owner (see §7).

## 4. GAP-07 / G-S4-04 closure limit (recorded)

The original S3 GAP-07 was "FW lacks TXF export + container write; NW lacks TXF-import UI
+ CSV import" (CAP-006/007/008/011).

**WP-03 closes CAP-006, CAP-007 and CAP-008 only. CAP-011 (NW CSV codec) remains OPEN**
— CSV codec work is canonically WP-04, which is not authorized here. "GAP-07 closed" is
therefore recorded as **"closed per the recorded WP-03 limit"**, never as unconditional
closure of the original four-capability definition. GAP-08 / WP-04, MS-3, and G-S4-04's
full "GAP-07/08" criterion remain **not passed**; G-S4-04's WP-03 half is discharged by
this work package.

## 5. Acceptance matrix (the checkable meaning of "AC-03 extended")

Every row names its test and the command/CI job that runs it. `scripts/txf_taxfile_test.mjs`
is extended with the `wp03` groups; the Flutter side runs in the
`Test suites (flutter analyze + test, tsc, cargo test)` job.

| ID | Acceptance | Test | Where it runs |
|---|---|---|---|
| A1 | Existing AC-03 (EOL-normalized headless byte parity across linux/windows/macos lanes) stays met | existing OS lane jobs | Linux/Android/Windows/macOS jobs |
| A2 | Flutter TXF output matches the core reference byte-for-byte **except one pinned, informational difference**: the `A` line's program label (TXF §2 marks `A <program name>` informational). All header/`D`/record/sign/copy/line/trailing-newline bytes are identical. | `clearfile/test/txf_export_test.dart` (FW golden vs committed core artifact) + `scripts/txf_taxfile_test.mjs` group `wp03-txf-parity` (live core output vs the committed FW artifact) | Flutter test job + Node bridge job |
| A3 | Flutter exchange-container output matches the core reference byte-for-byte (STORE, entry order `clearfile.json` then `README.txt`, DOS timestamp, CRC/size fields, disclosure text) | `clearfile/test/tax_container_export_test.dart` + `scripts/txf_taxfile_test.mjs` group `wp03-container-parity` | Flutter test job + Node bridge job |
| A4 | FW container round-trips: the written container imports through the Flutter inspector and the NW reader | `clearfile/test/tax_container_export_test.dart` (Dart reader round-trip) + bridge group `wp03-container-roundtrip` | Flutter test job + Node bridge job |
| A5 | NW TXF-import UI: a known synthetic TXF yields the expected filing model, warning set/order and unknown-code set; malformed/non-TXF input is refused honestly; cancellation is distinguishable from failure | `scripts/txf_taxfile_test.mjs` group `wp03-nw-import-ui` (import path + honest outcomes) + web UI wiring asserted by the existing tsc/web build lane | Node bridge job + tsc lane |
| A6 | One menu entry per surface: OP-1, OP-2 (FW) and OP-3 (NW) each have exactly one menu entry, each invoking the intended writer/importer | source-level wiring assertions in the existing test suites + PR diff review | Flutter test job + Node bridge job |
| A7 | Export data minimization: no AI key, key-named field, consent state, diagnostic or unrelated state appears in any export | `clearfile/test/txf_export_test.dart`, `clearfile/test/tax_container_export_test.dart`, existing `scripts/store_privacy_test.mjs` and `clearfile/test/privacy_test.dart` | Flutter test job + Node bridge job |
| A8 | Honest refusals preserved: TXF import caps (5 MiB / 10,000 records / 4,096-char line), container reader caps, envelope version guard, unsupported/unknown refnum handling | existing `clearfile/test/txf_import_test.dart` + `clearfile/test/tax_inspect_test.dart` (unchanged) + new writer-side refusal cases | Flutter test job |
| A9 | Disclosures intact: TXF demo-subset scope + "verify the import in the receiving software"; container "not Intuit's proprietary TurboTax .tax format"; demo/non-filing banner | disclosure assertions in the new tests + UI text in the PR diff | Flutter test job + PR review |
| A10 | WP-02 credential protections unchanged (web session-only, native secure storage, no plaintext fallback) | `clearfile/test/privacy_test.dart`, `clearfile/test/cascade_test.dart`, `scripts/store_privacy_test.mjs`, native privacy suites | all lanes |
| A11 | Supply chain / secrets / license posture unchanged | `scripts/check_pub_supply_chain.mjs`, gitleaks full-history, `scripts/scan_hex_guard.sh`, SPDX header check | hygiene jobs |
| A12 | D19 declared-test reconciliation after new Dart tests | `scripts/harness_check.sh` + the README table row, README run-block count and `harness/memory/STATE.md` green count updated together | Harness memory self-check (D19) job |
| A13 | Deterministic clocks: the TXF export date and the envelope `savedAt`/`modified` are injectable in the compared paths, so no artifact comparison depends on wall-clock time | injected-clock assertions inside A2/A3 tests | Flutter test job + Node bridge job |

**Determinism (A13) is a precondition of A2/A3.** The Flutter writer takes an explicit
export date and the envelope writer an explicit `savedAt`; the NW/core comparison path is
driven with the same pinned values. No comparison normalizes away a material field
difference; the single pinned `A`-line label difference is enumerated here, not hidden.

## 6. Required verification before merge

1. `flutter analyze` + `flutter test` (all lanes, via CI) — includes A2, A3, A4, A6–A10.
2. `npx tsc --noEmit` + the web build lane — A5, A6.
3. `node scripts/txf_taxfile_test.mjs` — the `wp03-*` groups plus the pre-existing groups.
4. `node scripts/wasm_parity_test.mjs` — unchanged, must stay green.
5. `cargo test` (core + core-ffi) — unchanged, must stay green.
6. `bash scripts/harness_check.sh` — D19 reconciliation (A12).
7. All eight required hygiene checks green on the final PR head.
8. Independent implementation review of the actual delta (a real isolated panel review),
   every condition applied or rebutted in writing with commit references in `CONSENSUS.md`.
9. **G-S4-02 re-run for WP-03** — a new entry; WP-02's satisfaction is *not* inherited.

## 7. Stop conditions (work halts and returns to the owner)

- The implementation would require a Flutter↔core FFI/WASM binding, a flat-ABI change, an
  envelope/schema change, a new dependency, a platform-role change, or any envelope-v2
  change → **stop**; G-T5 / charter §4.2 / a fresh gate is required first.
- Any file outside the §1 operation/surface pairs (and their tests/docs) is needed → **stop**.
- CSV codec work (CAP-011 / WP-04), any other work package, G-T5, T4 Session 2 research,
  proprietary `.tax` writing/decryption, release/tag/version activity, or any repository
  security-setting change → **stop**; not authorized here.
- The exception's scope or duration would need to widen → **stop**; a new owner exception
  and renewed gate review are required.

## 8. Preserved non-waivers

Release/tag requirements · branch protection · the 8 required CI checks · independent
implementation review · security acceptance criteria · expected-head-SHA merge protection ·
future credential-security requirements (SEC-5, D30) · GPL-3.0-only · demo/non-filing
limitations · T4 Session 2 NOT AUTHORIZED · D4 UNSATISFIED · clean-room limits · the
ratified charter byte-for-byte (SHA-256
`43287AAD0AB36122C3C81E14CDF1E6F3D1C4A960E0714101CF7F1BAEE14A6B7B`) · the original working
tree and all historical evidence.
