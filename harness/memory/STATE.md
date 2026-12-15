# Current state (snapshot)

**Updated:** 2026-12-13 LATEST - the WP-03 authorization session (the owner’s D30 exception recorded, the real G-S4-12 panel PASSED, NEW-D1 activated for WP-03 only); the 2026-12-13 entry is at the END of this file, and the earlier snapshots follow below in date order. (the hardening verification close-out
session: ALL FIVE hardening Executions re-verified LIVE per the task's
own never-assume rule — branch protection REST-GET 200 with every
recorded field (the 8 exact hygiene check names required, strict,
conversation resolution, 0 approvals, force-pushes/deletions blocked,
enforce_admins deliberately off); PR #1 open, mergeable-clean, behind
main by 10 (the strict-mode branch-update requirement) with its latest
run ALL EIGHT CHECKS SUCCESS — the 2026-12-02 entry's in-flight open
question closed, the merge decision still the owner's; the local suites
green at the pushed HEAD (harness_check 0, lint 13, guard clean);
the post-push amend artifact (350 files, mode-flips only, zero content
changes) normalized by reset-to-origin — the recorded recycle class.
No tracked changes beyond the memory records). Earlier: 2026-12-02
(the repository-hardening session, the
owner's audit directive — D30 PARTIALLY DISCHARGED: **branch protection
on main ENABLED + API-verified** (the 8 hygiene job names as required
checks, strict up-to-date, PRs required with 0 approvals — the
single-maintainer trade-off documented — conversation resolution,
force-pushes/deletions blocked, enforce_admins deliberately OFF so the
WORKFLOW §1 direct-push backup flow and owner recovery survive; the PAT
authenticates as admin so rotation remains the real mitigation);
**PR CI validation added** (hygiene.yml runs pull_request→main, all 8
jobs, fork-safe, no dedup, no release/pages on PRs) + a REAL PR-CI bug
found and fixed by exercising it on PR #1 (the harness-check job's
sandbox backup-discipline check cannot resolve a local main on a
detached PR checkout — skipped in CI-without-local-main now, both paths
verified); **PR #1 (Dependabot's npm_and_yarn group) locally validated**
(npm ci lock-consistent, the audit gate PASSES with the production tree
at 0 advisories vs main's 6, tsc, AI suites 5/5+4/4, oracle 17/17, next
build green; the two riding direct-dep MAJOR bumps @mdxeditor/editor 4
and react-syntax-highlighter 16 have ZERO imports in src/ — scaffold
baggage; the merge decision stays the owner's); **the T4 status synced**
(ROADMAP's TT header now tracks T4 ENTERED; DECISIONS carries the dated
annotation). Earlier: 2026-12-01 (the T4 entry session + session 1
working session 1: **T4 ENTERED at its own gate** — 4 × PROCEED-WITH-CONDITIONS unanimous, no BLOCK
(reports at adversarial/reports/2026-12-01-t4-*.md); the gate found
and fixed a REAL DEFECT at the close — the backup guard's known-hash
exemption drift (bench-evidence was exempted in the lint but not the
backup guard: fail-closed, no leak, but the §1 auto-publish path was
stalled; ended STRUCTURALLY: scripts/scan_hex_guard.sh is the single
source of truth, sourced by sandbox_backup.sh, mirrored into CI's
hygiene RE-tools job, harness_check asserts guard-excludes ⊇
lint-KNOWN_HASH_EXEMPT, and the 32-hex scan is widened to the FULL
TREE with the action-pin class excluded); the gate's rulings: the
TWO-session box + the carry rule (session 2 implements ONLY what
session 1 closes — never a silent fixed-key-only ship), the write
path (round-trip write-back of an imported .tax file only), the
Flutter-web posture (the bridge compile-time-excluded from the web
target — the public Pages demo never carries it), the port-time
key-carrier policy (the Rust core stays key-agnostic), the design
frame (possession-as-authorization, fail-closed), the year rules;
T4 session 1 IN EXECUTION — working session 1 done: the bench rebuilt
(the corpus 4/4 sha256 + the delivery pipeline re-derived with EVERY
recorded closure reproduced byte-exact: the MSI 390,117,376 B; the cab
stream at sector 0x359c; folder 87's 28,140,152 B; the module re-carved
26,137,680 B, digest recorded) + the EXTENDED entry map landed per ENG-C2
(the IData:: family function-anchored; the z-bridge hosts; the credential
block's table-driven consumption CONFIRMED; the save-dialog template
IDENTIFIED — RT_DIALOG id 23800; 136,527 call edges; the lea-rip count
87,268 == the T3-s1 record; the note
docs/re-research/2026-12-01-tt-t4-session1.md, lint-clean with the digest
exempted in BOTH guards — the new sync discipline held). The decompile
chase CARRIES to the session-1 continuation (the REA/Ghidra bench not yet
rebuilt; the slice-import set derived and waiting). Earlier: 2026-11-28
(the owner's three-ruling session: D46
DISCHARGED — the release.yml web-asset rework landed in LEGAL's
pre-ruled narrow form (the wasm boot-asset steps confined to the
nextjs-web job, the same-commit harness_check confinement flip, the
fail-closed bundle-listing assertion; verified end-to-end locally) +
THE FUNDED T3 SESSION 2 — the 0x24000 MSI-record keystream chase RUN TO
CLOSURE AND THE PREMISE FALSIFIED (the variant-A cipher decodes BOTH
MSI-record targets end-to-end with byte-exact closure: USA dsize
383,877,541 → 390,117,376 B and CAN 246,582,748 → 251,319,296 B,
Z_STREAM_END; no divergence exists — the 12-gate slip premise was a
bench artifact; the decompile chase mooted) + spec 4 of 4 PUBLISHED
(docs/formats/tax-modern.md, shape level, crypto by existence) +
**THE STAGE-2 EXIT GATE PASSED (4 × PWC unanimous, no BLOCK; the
condition ledger discharged at the close — Stage 2: EXIT PASSED, Stage
2 CLOSED; the DoD complete: 4/4 named specs, exactly 2 execution
sessions, refusal/cap green, blob clean)** + T4 FUNDED (its entry gate
pending — no T4 code exists) + D45's fail-closed enforcement landed
(LICENSES-web.md tracked; the release job refuses without it and ships
it) + the lint's --scope all extension flipped ON and wired into CI +
the two field-layout corrections recorded (the entry table's
variable-offset fields; the v4 record header's dsize @+0x0A / u16=1
@+0x16). Earlier same day: the session bootstrap resolved an UNPUSHED
DUPLICATE backup commit (f2118ef local vs 1ccfa43 origin — the
platform-snapshot class, byte-identical trees, mode flips only, soft
reset; the quirk-9 normalization re-applied). Earlier: 2026-11-27 LATEST
(N4 CLOSED — exit PASSED: the two-session box closed on the Windows
lane's first live-green run 45957061389 on 8b3cb95, all seven jobs —
the host-triple guard (the msvc lane), the boundary battery ON WINDOWS,
the MSVC build via vswhere→vcvars, the PE import-table network guard,
the byte-parity headless smoke across platforms (the five-round CI-fix
record); the exit gate SEC EXIT-PASS / LEGAL PROCEED / ENG PASS / PROD
EXIT-PASS, no BLOCK; the extern-"C" header guards config-emitted; the
rider's supersession discharge landed + the re-proving android run
green; the slip's NINTH surfacing pinned — the TENTH rides with N5's
gate). N3 CLOSED 2026-11-27 (exit PASSED: the android lane's first
live-green run 45948447173 on ae9e078, all six jobs; SEC PWC (1) /
LEGAL PROCEED / ENG PROCEED / PROD EXIT-PASS; the dependencyLocking
rider rides to N4's gate; the slip's SEVENTH surfacing pinned). The
N2-exit riding record-level conditions DISCHARGED 2026-11-27; N2
sessions 1+2 executed 2026-11-26 (the Linux app + CI + the hardenings
landed; the exit gate 3/4 reports then closed with riders discharged).
N1: ENTERED + CLOSED 2026-11-26 (the Rust core: cargo test 47/47 green,
17 of 17 shared fixtures RUN-GREEN, the parity audit 442 fields max
delta 0.0; the port bug — the reversed import-date year tail — found
and fixed). Stages 4+5+6 executed + gated after the fact 2026-11-23
(4 × PWC unanimous, every condition discharged; the v1.1 release
SHIPPED — release 459120788, 11 assets + SHA256SUMS, tag → e099bc0 —
with D29 verified live and the tag guard FIXED; the Pages web demo
LIVE; the AI hardening complete both engines). Prior: the Stage-2
execution box CLOSED at exactly two sessions (2026-11-22/23: specs 1-3
of the N=4 DoD published; D34 closed; 23 RE-tool tests). The
TT-compatibility program: T2 ENTERED 2026-11-22 at its own gate (4 ×
PWC unanimous; T1 complete — the corpus + Phase-1 + the REA first
pass).

## Repository

- GitHub: `maniesh-NR/ClearFile` (public), branch `main`. Tip at this
  session's start: the Stage-2 entry-gate backup `c4982d1`; this session's
  closing backup supersedes it. One inherited anomaly, found and resolved
  in-session BEFORE any edits (the SECOND of its class): an unlogged
  2026-11-20 session had left an **unpushed, mode-only amend** (`f1af2d4` —
  195 files 644→755, zero content delta, message identical); resolved by
  `git reset --hard` to the pushed tip `c4982d1` — recorded as a dated
  SESSION_LOG note and in PROJECT_MEMORY.md's quirk shortlist.
- **TT RE bench + corpus (ADR-019, 2026-11-22, gitignored tools/):** the
  four installer targets (tools/re-corpus/, ~1.4 GB; manifest +
  `scripts/fetch_tt_corpus.sh` re-acquire after recycles — with
  mechanical sha256 verification against the manifest), REA 6.10.1
  (tools/rea) over Ghidra 12.2 + Temurin 25 (REA hard-requires ≥12.2 →
  JDK 25). **Thirteenth recycle WIPED tools/** (the twelfth's survival
  was the exception, not the rule — the standing expectation stands);
  re-acquired + rebuilt this session (corpus fetcher 4/4 sha256-verified;
  Ghidra 12.2 + Temurin 25.0.5.1 + REA 6.10.1 clone/build ≈ 19 s;
  `rea doctor --provider ghidra` healthy; the stub re-carved and the
  checkpoint re-established). T2 chase artifacts under tools/re/.
  Notes: `docs/re-research/2026-11-22-tt-{targets-phase1,tt-t2-reader,
  tt-t2-session2}.md`.
- **Stage-2 EXECUTION session 1 (2026-11-22, this session):** the first
  tooling commit landed with every entry condition recorded at the
  2026-11-17 entry gate. ENG-3/D33: the survivingSpouse (QSS) golden
  fixture #17 (`fixtures/tax/16-surviving-spouse-qss-mapped-thresholds
  .json`, pins verified from Pub 501 / QDIVCG worksheet lines 6+13 /
  Topic 559 / Form 8812 line 9) **found and forced a live bug: the QSS
  CTC phase-out start is $200,000 (“All other filing statuses”,
  8812 line 9 — QSS “doesn't entitle you to file a joint return”
  per Pub 501), not the MFJ $400,000 both engines carried** — fixed in
  tax_year.dart + config.ts + the oracle (+ docs/engine.md). Phase 1–3
  RE tools (re_entropy / re_magic / re_diff — write-free, capped with
  refusal tests, crash-safe, §7.1 provenance-manifest gate) + the 22-test
  unit suite (synthetic fixtures under gitignored fixtures/re/) + the
  ADR-012 mechanics (a)–(f) (blob assertion + allow-list in CI AND in
  sandbox_backup.sh; fixtures/re/ gitignored; release.yml RE-free —
  harness_check family 7) + the LEGAL-1 mechanics (manifest refusal,
  lint_format_specs) + `docs/formats/clearfile-json.md` (DoD spec 1 of
  4, §7.5-clean). PROD-2 DISCHARGED.
- **Stage-2 EXECUTION session 2 (2026-11-23, the box's final one):** specs
  2 + 3 of the N=4 DoD published — `docs/formats/tax-exchange-container.md`
  (the owner-authored `.tax`-extension STORE-only ZIP exchange container:
  provenance, the writer/reader field layout, the honest-labeling
  disclosure, the analysis behavior, code anchors both sides, and a
  differential note pinned by a NEW test) and `docs/formats/txf.md`
  (ClearFile's TXF v042 profile: the grammar as implemented, the full
  refnum table, the reader contract incl. the four hard refusals, the
  writer profile, the bridge-suite verification mirror) — both §7.5-clean
  + lint-clean. D34 closed: `fixtures/migration/` (the identical v1
  sample + the edge-clamp fixture + the provenance README) consumed by
  BOTH suites asserting EXACT ordered warning lists (return_format_test
  15 tests; bridge 11 groups); the web reader's dependent-count clamp
  aligned to 0..100 (the D34-recorded drift, pinned by the edge fixture
  on both sides); the store-vs-file W-2 shape difference documented in
  docs/return-format.md §3. `test_re_tools.py` grew to 23 tests (the
  exchange-container differential pair: one wage digit ⇒ exactly 3
  regions — payload byte + the two CRC-32 couplings). The execution box
  is CLOSED at exactly two sessions; the EXIT gate convenes when T3's
  findings allow `tax-modern.md` (the checklist is otherwise green).
- **Root `PROJECT_MEMORY.md` + `update_memory.py` (ADR-018, 2026-11-22):**
  the engineering memory layer (stack rules / playbook / verification
  contracts / rolling git-activity window; stat-mode, idempotent,
  verified 16 KB) — the pstack token-efficiency protocol, layered over
  `harness/` governance without contradicting it.
- Tag `v1.0.1` (release 445310560): published 2026-11-14; 11 assets
  including the first `SHA256SUMS.txt`, the Android INTERNET + macOS
  network-client fix, the network disclosure, and the hardened CI's first
  full green run. The tag points at exactly `0bbb564`
  (re-verified live via `git ls-remote` this session). (The next tagged
  release owes D29's tag-PUSH verification — planned as the **v1.1 tag,
  Stage 5's closing event** per the gate's PROD recommendation.)
- `hygiene.yml`: gitleaks + harness_check on push/weekly/dispatch, plus
  the `suites` job (flutter analyze + test + npm ci + **`npm audit
  --omit=dev --audit-level=critical` dependency gate (added this session,
  SEC-1 — fail-closed on any production-tree critical advisory)** + tsc
  + golden-fixture oracle + web parity suite + bridge suite). All
  workflow actions SHA-pinned (all 7 pins re-resolved live against
  upstream tags by ADV-SEC this session — every pin exact).
- Public tree: project-only; **`fixtures/tax/`** — 16→17 IRS-pinned golden
  `(TaxReturnData, TaxResult)` pairs (shared source of truth for both
  engines, per Stage 3 / ADR-009, and designated the future Rust core's
  regression contract by ADR-017) + **`fixtures/migration/`** (D34: the
  shared v1→v2 migration fixtures with the provenance/contract README);
  GPL-3.0-only SPDX headers on own code (vendored shadcn excluded);
  SECURITY.md present.

## Gate status

- Stage 0: PASSED (2026-11-14).
- Stage 1: ENTERED, executed end-to-end, and CLOSED 2026-11-14 at the
  Stage-2 entry gate.
- **Stage 2 (RE tooling): ENTERED 2026-11-17, EXECUTION BOX CLOSED
  2026-11-23 at exactly two sessions** (session 1: 2026-11-22 — the first
  tooling commit with every entry condition + the QSS fixture/engine fix
  + spec 1 of 4; session 2: 2026-11-23 — specs 2+3 of 4 + D34 + the 23rd
  RE-tool test). The EXIT gate itself awaits `tax-modern.md` (spec 4,
  behind T3's format-family findings incl. the password layer — no stub
  was written); the checklist is otherwise green: 3 of 4 named specs
  present + §7.5-clean, ≤2 execution sessions (exactly 2), refusal/cap
  tests green, blob assertion green.
- **Stage 3: CLOSED 2026-11-17** (entered 2026-11-14, executed
  end-to-end — fixtures → parity → bridges → close-out, ADR-015 — and
  formally closed at the same gate after unanimous live verification of
  the execution evidence; the tripwire outcome — box NOT exceeded, slip
  FIRED — was reviewed and disposed as ADR-16's maintenance freeze).
- **Epilogue native program N1–N6 (ADR-017): FUNDED 2026-11-26** (owner,
  in-conversation) — the ADR-014 re-platforming settlement is recorded
  (staged per-OS over the Rust core, a finite post-Stage-6 program with
  its own gates; the Rust core alone may run parallel to Stage 4+ behind
  its own gate). **N1: ENTERED 2026-11-26** at its full-depth gate (4 ×
  PROCEED-WITH-CONDITIONS unanimous; execution box TWO sessions; the
  gate-level conditions discharged in-session). **N1 session 1 EXECUTED:
  the `core/` crate landed** — clearfile-core 0.1.0, std-only zero
  dependencies, SPDX-everywhere, the TY2025 tables + calculator.dart
  ported whole (f64-first), the third golden-fixture runner (strict
  reader, skip map, comparator exactly as the oracle's), the CI license
  assertion + cargo-test step, the harness_check ledger join —
  **cargo test 47/47 green, 17 of 17 shared fixtures RUN-GREEN** (the
  orchestrator re-verified; the field-by-field parity audit vs the
  oracle: 442 fields, max delta 0.0). **Boundary sentence: "zero
  engine code touched" (the v1 maintenance freeze) is scoped to the two
  existing engines (`clearfile/` Dart, `src/` TS); N1 adds a third
  engine under `core/` that is additive by design, whose correctness
  contract is the shared fixtures + oracle, and whose delta never
  touches `clearfile/` or `src/`.** The Flutter app and web prototype
  remain the live implementation, exactly as the ROADMAP matrix says.
  **N2: ENTERED and CLOSED 2026-11-26 (exit PASSED)** — the delta-scoped
  gate (4 × PWC unanimous; the consolidation to Slint exercised under
  ADR-017's own clause; the two-session box + the disk plan) → session 1
  = D44 complete (the palette module + the 22,242-check corpus) + the
  apps/linux scaffold with every guard; session 2 = the Slint window app
  + the ONE shared pipeline + the headless mode + the CI Linux-app lane
  (hygiene run #44 live-green) + the R1/R2 parser hardenings; the exit
  gate (SEC 3 / LEGAL 6 / ENG 1 / PROD 5, no BLOCK) closed with every
  code-level finding fixed; the record-level riders discharged
  2026-11-27 (CONSENSUS's entry of that date). **N3: ENTERED and CLOSED
  2026-11-27 (exit PASSED)** — the two-session box: session 1 = the
  indexed-lookup duplicate-scan bound + the 512 MiB input-size bound
  (core 176/176, apps/linux 7/7, both batteries) committed BEFORE the
  core-ffi crate (the flat C ABI + the cbindgen =0.29.4 MPL-2.0
  committed header + the thin JNI shim + the boundary battery 10/10 +
  the 74-package lock + deny.toml); session 2 = the KMP one-target app
  (zero AndroidX, the zero-permission manifest, the SAF viewer, the
  palette-FFI theme, the honesty set) + the CI android job, closing on
  hygiene run 45948447173 (ae9e078, all six jobs) after the
  eleven-round CI-fix record; the exit gate unanimous (the
  dependencyLocking rider to N4; the named non-verifications: no
  emulator/instrumented run, no on-device run unless owner-side).
- **TT-compatibility program (ADR-019 + ADR-020): T2 ENTERED 2026-11-22**
  at its own gate (4 × PROCEED-WITH-CONDITIONS, unanimous; T1 complete
  and verified at the gate). Stage-2's DoD box is NOT grown — TT specs
  never count toward N=4 (the namespace rule is in ROADMAP's TT
  section).
- Owner decisions all stand: ADR-008 accept-and-document; ADR-009 feature
  parity — **narrowed to maintenance parity by ADR-016 (2026-11-17, the
  tripwire settlement; owner-overrule path recorded)**; INTERNET
  add-and-disclose; PAT unchanged. ADR-010 closed. ADR-011: settings
  schemaVersion 2. ADR-013 (2026-11-15): bridges + Ghidra feasibility +
  Material You. ADR-014 (2026-11-15): the per-OS native stack direction
  — **settled by ADR-017 at this gate**. ADR-015 (2026-11-15): the
  unified return file. ADR-012/016/017 (2026-11-17): placement, tripwire
  disposition, re-platforming settlement.

## Environment facts (sandbox)

- **Sixteenth recycle at this session's bootstrap** (git history +
  the Flutter SDK + root node_modules SURVIVED — only the corpus + the
  Ghidra bench were wiped, the standing expectation; both rebuilt
  this session: corpus 4/4 sha256-verified via the fetcher, Ghidra
  12.2 + Temurin 25.0.5.1 + REA 6.10.1, `rea doctor --provider ghidra`
  healthy). Clean tree at bootstrap, no mode flips, no unpushed
  amends. Disk: the 1.5 GB SDK-tarball residue deleted after a
  `flutter --version` smoke pass → 3.7 GB free at the bench build,
  ~2.0 GB at close (the bench + corpus resident) — still the watch
  item.
- **NEW quirk (this session, register 21):** `tools/<pkg>/node_modules`
  AND `tools/<pkg>/dist` are hollowed at every Bash-call boundary (the
  root project's node_modules is NOT affected; corpus/Ghidra/JDK/
  tools/re persist fine — the reaper's rule probed empirically).
  Workaround: hardlink backups under non-excluded names (`rea_nm`,
  `rea_dist`) + `tools/rea_restore.sh` (instant `cp -ald` restore at
  the start of every REA call; `npm ci` re-run when the backups
  themselves go stale).
- **New anomaly class (this session):** ONE transient single-byte
  difference between two identical in-memory decode runs early in the
  session (an overlay byte); it did not reproduce across four
  subsequent independent reads and the corpus file re-sha256-verified
  intact — treated as a sandbox RAM-class flake; byte-claims in the
  session note were re-derived before recording.
- The 2026-11-20 mode-flip evidence (195 files 755 after the tenth
  recycle) was folded into an unpushed amend by a brief unlogged session
  instead of being normalized — the SECOND such incident (first:
  2026-11-16, 191 files); see the Repository section above. Quirk 9's
  normalize-first practice is reaffirmed; WORKFLOW §4 step 5 already
  requires `harness_check.sh` at recycle verification (ENG-7), and
  PROJECT_MEMORY.md's quirk shortlist now carries the pattern for
  protocol-layer sessions. This session's bootstrap found the
  **thirteenth-recycle mode flips (205 files 644→755, zero content
  delta, no unpushed amend)** — normalized with `git restore .` BEFORE
  any edits (quirk 19 held).
- Test suite: **142/142 green** (Dart; 125 hand-written + 17 golden) —
  WP-02 / S6-WP02 (2026-12-13): +8 privacy tests for the credential-at-rest
  fix (v2→v3 plaintext-key purge on load, atomic writes, hand-edited v3 blob,
  corrupt-file sanitize, native + web disclosure pins). CI on the WP-02 PR is
  the authoritative runner for this count. Prior snapshot (2026-12-03):
  126/126 (109 hand-written + 17 golden),
  CARRIED from `1ed3c88` this session: the delta provably touches zero
  code paths (gitignored bench scripts + `docs/re-research/` + harness
  memory only; `git status` verified before commit). CI runs on this
  push (the authoritative runner for carried suites).
- Live-check quirk (unchanged): unauthenticated api.github.com is
  shared-rate-limited from this sandbox — use public HTML pages or
  sparing authenticated curl per WORKFLOW §5. CI on `52e2c68` was not
  re-verified this session for that reason (the TT gate's orchestrator
  note records it); CI runs on this gate's own push.
- Git identity: platform default (`z@container`). Remote auth: owner's
  fine-grained PAT in `.git/config` only (owner declined rotation —
  WORKFLOW §5).

## Hard-won quirks (do not relearn these)

1. **Widget tests + filesystem = hang** — FS work inside `testWidgets` must
   run in `tester.runAsync` (plain `test()` is unaffected — the golden
   fixture loader is plain `test()` and reads files freely).
2. `AppState.dispose()` idempotent; call before test-body return.
3. **Autosave contract:** `deleteReturn` cancels the debounce; timer
   callback identity-guarded; `_open` flushes the prior return's pending
   save on switch — pinned by three regression tests.
4. Dart `$` escaping; `file_picker` 13.x static API; `RadioGroup<T>`;
   static teal seed (`dynamic_color` unusable at 3.47).
5. `upload-artifact` path: workspace root, not working-directory.
6. Root `.gitignore` `/test` (not `test`).
7. **Sandbox recycles squash local history** (first recycle) or only flip
   modes (these ones) — GitHub is source of truth; runbook WORKFLOW §4
   works (proven repeatedly).
8. Hex-blob heuristics: lockfiles excluded + `-I` text-only (bitmap bytes
   trip 64-hex). Token patterns scan binaries fine.
9. **Snapshot restores flip file modes to 755** — normalize (`git restore
   .` or `git reset --hard <pushed-tip>`) before committing and before
   editing (now also an unpushed-check pass in harness_check). Never
   commit the flips into history (the 2026-11-16 amend lesson).
10. Blueprint regen: generator + playwright cover + merge (`mkdir -p
    download` on fresh clones); not byte-deterministic — never cite it as
    a reproducibility exemplar.
11. **Bulk scripted file edits must be re-verified immediately** — suite
    re-run before commit; never trust the tool's own report.
12. **The PAT is broader than its recorded profile** (Actions write/read
    observed); check permissions in the UI when rotating.
13. **Python `Decimal //` truncates toward zero** (unlike int floor
    division) — the 8812 next-$1,000 ceiling in the oracle uses the `+999`
    offset; the naive `-(-a//b)` idiom silently under-rounds (caught by a
    fixture mismatch, 2026-11-14).
14. **`expect()` outside a running test throws `OutsideTestException`**
    (even in `main()` before tests start) — structural fixture checks
    throw `StateError` instead (2026-11-14, golden test loader).
15. **Background `&` job chains lose the preceding `cd`** — `cd /tmp &&
    curl A & curl B` runs B in the OLD cwd; each download needs its own
    `cd … &&` or explicit output paths (2026-11-14, PDF fetches landing in
    the project root).
16. **tsconfig `files`/`include` paths resolve relative to the tsconfig's
    own directory, not the invoking cwd** — `scripts/tsconfig.parity.json`
    needs `../src/...` prefixes even when tsc is run from the repo root
    (2026-11-15, parity suite first run failed on `scripts/src/...`).
17. **Background processes die when the Bash tool call ends** — a `nohup
    … &` fetcher survives only INSIDE the call that launched it (with its
    sleep/timeout window); across calls it is silently reaped. Long
    downloads must run foreground within one call (up to 10 min) or be
    relaunched per call; the `--speed-limit/--speed-time` resuming loop
    still applies (2026-11-15, Flutter tarball fetcher died with an empty
    log).
18. **Recycles can hollow `node_modules` selectively** — the directory
    survived the fifth recycle but `node_modules/.bin/tsc` did not, so
    `npx tsc` fetched the npm "tsc" squatter package and every
    compile-then-run suite failed locally; `npm install --no-save
    typescript@5` restores the bin without touching the lockfile
    (2026-11-15).
19. **`git restore .` reverts unstaged CONTENT edits too, not just
    mode flips** — running it after making working-tree edits (the
    post-recycle mode normalization) silently deletes those edits; it
    reverts the working tree to the INDEX, and the index still holds
    HEAD. Normalize modes FIRST (or stage edits, or scope the restore
    to the mode-flipped paths only) before editing (2026-11-15, this
    repo: the four ADR-014 doc edits were wiped once and redone).
20. **This snapshot FS makes tar's trailing directory-status-restore pass
    fail benignly** — "Directory renamed before its status could be
    extracted" AFTER every file extracts; the tarball's manifest sha256
    still verifies and the SDK binary works (analyze/test green prove
    it). `scripts/fetch_flutter_sdk.sh` is hardened accordingly: tar's
    nonzero exit is tolerated with a note, the sha256 stays strict, and
    the `flutter --version` smoke test is the authority (2026-11-17,
    Stage-2 entry gate SEC-3/ENG-5; verified end-to-end twice).
22. **The platform can re-materialize the tracked working tree to the
    pushed main BETWEEN tool calls, mid-session** (observed 2026-12-02: a
    detached PR-branch checkout reverted to attached main at the pushed
    tip — with gitignored node_modules SURVIVING; uncommitted tracked
    edits could equally be lost). Numbered 22 to stay clear of the
    environment-facts prose's "quirk 21" (the tools/ hollowing). Rules:
    re-verify git state (HEAD + status) at the top of every Bash call
    that depends on prior edits; make validation runs single-call
    self-contained; commit early (WORKFLOW §1's event-driven backup is
    the recovery path). A Bash-output display artifact was observed the
    same session: the output pipeline eats bracket sequences that look
    like ANSI escapes ("[main]" rendered as "ain]") — verify
    bracket-bearing content with a file read, not Bash output.

## Immediately next

**T4 session 1 is IN EXECUTION** (the funded lane's research-closure
session, entered at its own gate 2026-12-01): the bench rebuild
(corpus 4/4 sha256 + Ghidra 12.2 + Temurin 25 + REA 6.10.1, with the
digest discipline recorded — SEC-7), the password-layer chase per the
gate's ENG-C2 ruling (the scan EXTENDED FIRST to the IData::/ztfFileIO
clusters + a resource-call-site strategy for the save-dialog string;
then .pdata-bounded slice imports with the E8/E9 call-edge scan —
strategy (a) only as a measured multi-call resumable checkpoint
import), the container-host question, the clean-room password-layer
spec (construction by existence; the constant-classification rule
SEC-6; the spec discipline LEGAL-7; the save-fidelity bar ENG-C5
pinned before any codec), and the UI functional-layout study
(text-only IA records, with the parity scope recorded — PROD-6).
**Session 2 (the bridge implementation) convenes ONLY with the spec in
hand or a recorded owner degradation ruling — the carry rule**
(ENG-C1/PROD-2). **Stage 2 is CLOSED** (the exit gate passed
2026-11-28; the DoD complete — the four named specs, the two-session
box, the green assertions). **The post-terminal posture stands:** the
epilogue program N1-N6 closed and frozen; the Flutter app remains the
shipped product; v2.0.0 stays GA-gated (earned only at the first
native-stack GA release — the owner-side builds, the per-OS LICENSES
manifests (D45's manifest is now in the tree with fail-closed release
enforcement), the release.yml web-asset rework is DONE (D46), the
Flutter-target retirement sequencing per ADR-017's staged GA).
**The standing owner items:** D30 (Dependabot, branch protection on
main, PAT rotation) stands; D42's remaining residues ride THIS
session's lane (the password-layer construction; the container-host
question; the 26 MB module import strategy — ruled (b)-first at the
gate; the export-table glitch). **The post-epilogue maintenance
posture:** parameter corrections through the shared fixtures + the
oracle; bug/security fixes with regression tests; format-guard
compliance in the core's envelope codec; dependency security bumps —
nothing else without a new owner directive (T4 is the owner-funded
exception, behind its own gate).


---

## 2026-12-13 — WP-03 authorization state (NEW-D1 active for WP-03 only)

- **Baseline:** remote `main` = `f61c8e0f976761faad3fc3e1462d457e927ddd41`; the
  original production tree is untouched (`ce03cc1d` + 21 untracked research files); the
  ratified charter is byte-for-byte unchanged (SHA-256
  `43287AAD0AB36122C3C81E14CDF1E6F3D1C4A960E0714101CF7F1BAEE14A6B7B`).
- **Branch protection (re-verified 2026-12-13T09:18:27Z, non-secret fields only):** 8
  required status checks (exact hygiene job names), strict up-to-date = true, conversation
  resolution = true, required approving reviews = 0, force-pushes = blocked, deletions =
  blocked, `enforce_admins` = **disabled** (the owner's deliberate posture; unchanged).
- **D30:** **OPEN.** Rotation, permission reduction and expiry changes deferred by
  explicit owner decision (2026-12-13); `enforce_admins` verified disabled; the residual
  administrative risk is accepted for the bounded WP-03 window only - **not remediated**.
  The actual expiry state is owner-attested as retained and is not independently
  verifiable; no expiry is claimed.
- **SEC-5:** satisfied for the single WP-03 NEW-D1 authorization by the reviewed,
  recorded exception; **remains open** for G-S4-09 release activity, any tag activity,
  every other NEW-D1 freeze exit, and future credential-security requirements.
- **G-S4-12:** **PASSED** - four real isolated reviewers (ADV-SEC / ADV-LEGAL / ADV-ENG /
  ADV-PROD), unanimous PROCEED-WITH-CONDITIONS, 48 conditions, no BLOCK; the four initial
  reports are filed unedited; the gate record and condition ledger are in
  `harness/adversarial/CONSENSUS.md`.
- **NEW-D1:** **active for WP-03 only** (Flutter TXF export, Flutter ClearFile
  exchange-container write, NW TXF-import UI, bridge-suite parity). The scope, contracts,
  implementation route, acceptance matrix A1-A13 and stop conditions are in
  `docs/governance/WP03_SCOPE_ACCEPTANCE.md`. Not a blanket freeze exit.
- **Still excluded:** every other work package, G-T5, T4 Session 2 (NOT AUTHORIZED),
  D4 (UNSATISFIED), releases/tags/versions, platform retirement, architecture migration,
  proprietary-format writing/decryption, and any repository-security-setting change.
- **Next:** implement WP-03, independent implementation review, G-S4-02 re-run for
  WP-03, publish the eligible PR, stop at the owner merge decision.
