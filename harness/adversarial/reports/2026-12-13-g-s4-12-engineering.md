**G-S4-12 — ADV-ENG Independent Engineering Assessment — WP-03 NEW-D1 / D30–OD-S2-12 Exception**

**Date:** 2026-12-13  
**Role:** ADV-ENG  
**Assessment head:** `7cf01961d38023daa13dc3ce40a26dfedf145aea`  
**Base used for all comparisons:** `f61c8e0f976761faad3fc3e1462d457e927ddd41` (`github/main`)  
**Evidence-path notation:** `WT/` = `execution-s8-wp03/worktree`; `EP/` = `execution-s8-wp03/assessment/g_s4_12_evidence_package.md`; `S4/` = `execution-s4/assessment`; `S5-R1/` = `execution-s5-r1/assessment`; `S7/` = `execution-s7-maintenance`.

## 1. Governance validity

The owner has the required authority to make this scoped exception. The governing architecture provision reserves architectural decision authority to the owner and requires an impact/alternatives/acceptance/rollback record plus independent review and owner approval for significant changes (`WT/PROJECT_CHARTER.md:168-180`). The recorded owner ruling explicitly retains the existing credential configuration, acknowledges residual administrative risk, narrows the exception to WP-03 NEW-D1 activation, and preserves releases/tags, branch protection, required CI, independent implementation review, security acceptance, expected-head-SHA merge protection, and future credential-security requirements (`WT/harness/memory/DECISIONS.md:981-1006`; `WT/harness/adversarial/CONSENSUS.md:2953-2978`). D30 is accurately described as **deferred with a documented owner exception**, not technically remediated (`WT/harness/memory/DECISIONS.md:995-1002`; `WT/harness/memory/DEBT.md:38`).

The exception is a risk-acceptance decision with a legitimate narrow implementation scope. However, it is not yet the complete authorization to implement. `WORKFLOW.md` requires four isolated role reviews, one of the exact gate verdicts, unanimous non-blocking panel consensus, and disposition of every condition with commit references or an acceptable written rebuttal (`WT/harness/WORKFLOW.md:70-115`). The evidence package requires the ADV-SEC/ADV-LEGAL/ADV-ENG/ADV-PROD panel, independent isolated sessions, consensus only after all reports, unanimous non-BLOCK disposition, and condition application (`EP:100-112`). This report is one role and cannot substitute for the other three reports or the owner's recorded NEW-D1 approval.

The exception record is append-only in `CONSENSUS.md`, but it is not byte-append-only in `DECISIONS.md`. Against the stated base, `git diff --numstat` reports `35 6` for `harness/memory/DECISIONS.md`; the six deletions are substitutions of six historical em dashes by ASCII hyphens in the pre-existing WP-02 ruling. The semantic decision is unchanged, but the record's literal “append-only” preservation statement is therefore not exact (`WT/harness/memory/DECISIONS.md:1006`; command evidence B below). The governing correction rule prefers append-only correction and expressly rejects silent historical edits (`WT/PROJECT_CHARTER.md:478-488`). This is remediable before activation and is not, by itself, a reckless-advance finding.

There is also a charter-document metadata inconsistency. The root charter still identifies itself as “Draft 1.2,” “PROVISIONAL DRAFT,” and unapproved (`WT/PROJECT_CHARTER.md:1-18,650-670`), while the owner-approved adoption record identifies the same SHA-256 text as ratified v1.0 effective 2026-12-10 and the roadmap records ratification (`WT/docs/governance/CHARTER_ADOPTION.md:198-206`; `WT/harness/memory/ROADMAP.md:840`). The specific owner-approval record controls the governance question under the precedence rule (`WT/PROJECT_CHARTER.md:472-476`), and the charter bytes at this head are unchanged from base. Nevertheless, WP-03 records should cite the ratification/approval record rather than repeat the stale root header, and the metadata discrepancy should be corrected by a separately authorized append-only governance pass—not by a WP-03 charter amendment.

WP-03 itself remains a candidate work package until an owner ruling activates it through the §4.2 path; its canonical acceptance is “GAP-07 closed; bridge suites green FW+NW; AC-03 extended,” with rollback by reverting the PR (`S4/19-work-packages.md:3,9`). The prepared P-03 prompt remains explicitly “NOT AUTHORIZED” (`S4/34-implementation-prompts.md:1-3,29-36`). Subject to the numbered authorization-time conditions below, the owner's D30/OD-S2-12 exception is governance-valid in principle for WP-03 NEW-D1 only; it is not a blanket freeze exit.

## 2. SEC-5 disposition

The original SEC-5 condition required a recorded owner PAT attestation before any NEW-D1 freeze exit, G-S4-09 release, or tag activity; it was explicitly not a prerequisite to WP-02 remediation (`S5-R1/04-condition-reconciliation-37.md:13,72`). The current owner ruling is the attestation for WP-03: the owner has knowingly retained the existing credential posture and accepted the residual administrative risk for this one development authorization (`WT/harness/memory/DECISIONS.md:983-1002`; `WT/harness/adversarial/CONSENSUS.md:2955-2974`). The standing credential policy and the consequence of compromise are recorded in `WORKFLOW.md` §5; no credential value is needed or appropriate in this assessment (`WT/harness/WORKFLOW.md:203-240`).

The precise disposition is:

- **For WP-03 NEW-D1 activation:** SEC-5 is **satisfied for this gate only by the recorded, scoped owner risk acceptance**, conditional on completion of the authorization-time conditions in section 6. This is a governance disposition, not evidence that D30 was fixed.
- **For all other uses:** SEC-5 remains open. D30 remains open in the canonical debt register, and the exception expressly does not extend to releases, tagging, other freeze exits, or future governance gates (`WT/harness/memory/DEBT.md:38`; `WT/harness/memory/DECISIONS.md:995-1002`).
- **For credential handling:** the owner’s existing PAT remains governed by `WORKFLOW.md` §5. It must not be printed, copied into a tracked file, embedded in a report, or used as a fixture (`WT/harness/WORKFLOW.md:203-211`).

The exception procedure also calls for a narrow scope and duration, evidence preservation, and prompt retrospective review (`WT/PROJECT_CHARTER.md:666-670`). The record is narrow and preserves the charter hash, but it does not state an end event/date or a retrospective-review trigger, and the six historical-byte substitutions described above must be corrected. Accordingly, this assessment does not treat the exception as procedurally complete until those two items are recorded.

## 3. Implementation readiness

The reusable format capabilities are substantial and suitable as the reference contracts:

- The Rust core owns the demo-scope TXF v042 exporter, including the fixed output subset, sign convention, explicit copy/line fields, and trailing newline (`WT/core/src/txf.rs:774-848`).
- The Rust core owns the STORE-only exchange-container writer with exactly `clearfile.json` and `README.txt`, in that order, and the fixed ZIP timestamp (`WT/core/src/tax_inspect.rs:742-780`; `WT/docs/formats/tax-exchange-container.md:33-81`).
- The flat C ABI exports TXF export and the length-out binary container export (`WT/core-ffi/src/lib.rs:378-400,603-653`; `WT/core-ffi/clearfile.h:53-57,138-142`).
- The NW/WASM adapter already exposes envelope, TXF import/export, container analysis/export, and the composed import path (`WT/src/lib/wasm/core.ts:449-557`).
- The NW menu already exports TXF and the exchange container and analyzes `.tax` containers, but it has no TXF-import action (`WT/src/components/clearfile/filemenu.tsx:60-93,105-146`).

The Flutter surface is not yet “UI-wiring only” in the literal sense assumed by P-03. Flutter currently has a TXF **importer** with bounded parsing and sealed outcomes (`WT/clearfile/lib/io/txf_import.dart:6-70,78-303`), while `ReturnFileIO` exports only the `.clearfile.json` envelope (`WT/clearfile/lib/io/files.dart:11-92`) and the welcome screen exposes envelope import, TXF import, and read-only `.tax` inspection but no export entries (`WT/clearfile/lib/ui/screens/welcome.dart:115-131`). The Flutter package has no Rust/core FFI dependency or binding (`WT/clearfile/pubspec.yaml:30-56`; repository grep found no relevant Dart core/FFI import). The canonical architecture evidence says Flutter today does **not** call the Rust core and treats a Flutter↔core binding as separate T5 work requiring G-T5, ADR-009 supersession, hardening proofs, and an unweakened corpus (`S4/07-architecture-transition.md:14,21-30`; `S4/19-work-packages.md:20`). Therefore, the existence of C ABI exports does not make those exports callable by Flutter, and this review does not assume that it does.

That inconsistency is a gateable implementation-route issue, not an invitation to silently perform a binding migration. Before code is written, the owner must record whether WP-03 uses an approved Flutter-side format writer within WP-03's “small additive exporter” plan (`S4/11-interop-roadmap.md:9`) or whether reuse of the Rust core requires a transport/binding path. If the latter requires FFI/WASM binding or ADR-009 supersession, G-T5 and owner approval are prerequisites and this assessment does not authorize them.

A second scope ambiguity must also be closed. The canonical WP-03 title and scope are “TXF export + container write parity in Flutter; NW TXF-import UI” and “one menu entry per surface” (`S4/19-work-packages.md:9`; `EP:56-66`), but P-03 also says “CSV import to the Next.js app” (`S4/34-implementation-prompts.md:29-36`), and F-2 classifies CSV as deeper work because no codec exists (`S4/11-interop-roadmap.md:10`). The owner ruling must state whether CSV import is in this NEW-D1 scope. Absent an explicit inclusion and codec contract, CSV import is excluded from WP-03.

The format contracts themselves are ready to reuse without a schema bump: TXF v042 and its writer profile are documented (`WT/docs/formats/txf.md:129-159`), and the exchange-container structure/read contract is documented (`WT/docs/formats/tax-exchange-container.md:33-81,150-160`). Envelope v2 must remain untouched. For deterministic cross-surface comparisons, the test must pin the TXF export date and the envelope `savedAt`: Flutter currently stamps its own current time (`WT/clearfile/lib/io/return_format.dart:56-69`), NW defaults to its current time (`WT/src/lib/wasm/core.ts:449-461`), and the Rust core deliberately accepts caller-supplied clock text (`WT/core/src/envelope.rs:833-868`).

## 4. Verification plan

The WP-03 PR should use the following checkable verification plan. It closes the named gaps without treating the current WASM-only suites as proof of FW+NW parity.

1. **Authorization preflight.** Confirm the four-role G-S4-12 result, owner NEW-D1 approval, condition ledger, exact authorized base/head, protected-`main` status, required checks, conversation resolution, strict up-to-date behavior, and expected-head-SHA merge protection before implementation or merge (`EP:100-153`; `WT/harness/WORKFLOW.md:70-115`).
2. **Flutter TXF exact-output tests.** From one synthetic filing and one pinned export date, assert byte equality with the Rust/WASM reference output and the TXF v042 structural contract: header, summary-only records, W-2 copy sequence, payer/salary/withholding fields, withholding sign, interest and student-loan-interest subset, and trailing newline. Include empty-return, blank-employer, zero-withholding, and decimal cases. The current core contract and fixture patterns are at `WT/core/tests/txf_port.rs:121-201` and `WT/docs/formats/txf.md:129-159`.
3. **Flutter exchange-container exact-output tests.** From one synthetic filing and one pinned envelope `savedAt`, assert byte equality with the Rust/WASM reference container and pin the ZIP fields, entry order, STORE method, fixed DOS timestamp, CRC/size values, and the exact honest-labeling `README.txt`; round-trip the result through the Flutter inspector and NW reader. The canonical writer layout is pinned at `WT/core/tests/tax_inspect_port.rs:680-829` and the composition round-trip at `WT/core/tests/exchange_composition.rs:62-189`.
4. **NW TXF-import behavior.** Wire the existing menu entry to the core/WASM TXF importer; test a known synthetic TXF-to-store mapping, warnings, unknown refnums, malformed/non-TXF refusal, and cancellation/error distinction. Do not add a second TXF grammar in TypeScript (`WT/src/lib/wasm/core.ts:478-482`; `WT/docs/formats/txf.md:124-159`).
5. **Real FW+NW bridge.** Extend the bridge suite so an artifact produced by the Flutter implementation is compared byte-for-byte with the NW/WASM artifact under the same pinned clocks and fixture. The present `txf_taxfile_test.mjs` exercises the WASM/core path only (`WT/scripts/txf_taxfile_test.mjs:149-241`), and `wasm_parity_test.mjs` covers computation/allocator/trap behavior rather than FW/NW artifact parity (`WT/scripts/wasm_parity_test.mjs:103-185`). A green current suite therefore cannot, by itself, close GAP-07 or extend AC-03.
6. **AC-03 extension with bounded claims.** Record FW+NW byte parity in the acceptance/gate evidence without claiming OS coverage that was not run. AC-03 currently requires EOL-normalized headless byte parity across Linux/Windows/macOS lanes (`execution-s2/assessment/29-acceptance-criteria.md:3-10`), while the WP-03 gate calls for the bridge suites to be green on FW+NW and AC-03 extended (`S4/19-work-packages.md:9`; `S4/26-acceptance-gates.md:10`).
7. **Security, privacy, licensing, and regression re-run.** Preserve WP-02's credential-at-rest baseline; prove that TXF/container/envelope exports contain filing data only and no key material; keep synthetic fixtures only; add no dependency without the existing fail-closed supply-chain/license review; retain GPL-3.0-only SPDX and the zero-dependency Rust-core posture. Rerun all eight required hygiene jobs, including Flutter analyze/test, TypeScript, Cargo, WASM parity/bridge, privacy, supply-chain, secret/blob guards, and D19 (`WT/.github/workflows/hygiene.yml:38-198,701-740`; `EP:10-22,85-97`). If Dart test declarations change, update README/STATE and pass D19's count reconciliation (`WT/scripts/harness_check.sh:260-285`).
8. **Independent implementation review and merge evidence.** Provide the implementation delta to the independent reviewer, apply or formally rebut every condition with commit references in `CONSENSUS.md`, rerun G-S4-02 on the WP-03 PR, and merge only with all eight required checks green, strict up-to-date `main`, expected-head-SHA protection, no admin override, and a recorded owner merge decision (`EP:144-153`; `WT/harness/adversarial/CONSENSUS.md:2936-2949`).

The local environment did not contain Flutter (`flutter: NOT FOUND`), so Flutter analyze/test and Flutter artifact generation were **NOT TESTED** locally and cannot be called PASS (`WT/PROJECT_CHARTER.md:420-431`). This is an evidence limitation, not a blocker to authorization: the canonical work-package rule makes CI authoritative when the local environment is unavailable (`S4/19-work-packages.md:25`).

## 5. Risks

| Risk | Assessment and evidence | Required control |
|---|---|---|
| Residual credential/administrative risk | The owner's existing PAT remains broadly capable under the standing policy, and `enforce_admins` remains disabled as recorded; compromise can affect repository, CI, and settings controls (`WT/harness/WORKFLOW.md:212-240`; `WT/harness/memory/DECISIONS.md:987-1004`; `WT/harness/memory/DEBT.md:38`). | Accept only for the scoped WP-03 development period; preserve D30/SEC-5 for releases/tags/future exits; conditions 3 and 9 below. |
| Literal append-only mismatch | Six historical `DECISIONS.md` characters were replaced while the record says the exception was recorded append-only (command evidence B; `WT/harness/memory/DECISIONS.md:1006`). | Restore the historical bytes and append a correction note before relying on the record (condition 2). |
| Architecture drift disguised as “UI wiring” | P-03 assumes the C ABI makes Flutter wiring sufficient, but Flutter has no core binding and G-T5 separately governs that transition (`S4/34-implementation-prompts.md:29-36`; `WT/clearfile/pubspec.yaml:30-56`; `S4/07-architecture-transition.md:14,21-30`). | Record the exact implementation route before code; stop and re-gate if G-T5/ADR-009 is implicated (condition 5). |
| False parity claim | Existing bridge evidence is WASM/core-only, not FW-produced versus NW-produced (`WT/scripts/txf_taxfile_test.mjs:149-241`; `WT/scripts/wasm_parity_test.mjs:103-185`). | Add the actual FW+NW byte bridge before claiming GAP-07/AC-03 closure (conditions 6–8). |
| Clock-dependent false failure | Flutter, NW, and Rust obtain timestamps differently, so unpinned output cannot support byte parity (`WT/clearfile/lib/io/return_format.dart:56-69`; `WT/src/lib/wasm/core.ts:449-475`; `WT/core/src/txf.rs:782-790`; `WT/core/src/envelope.rs:833-868`). | Pin both export date and `savedAt` in every comparison fixture (condition 6). |
| Scope creep into CSV codec work | Canonical WP-03 names NW TXF import, while P-03/F-2 also mention CSV, for which no codec exists (`S4/19-work-packages.md:9`; `S4/34-implementation-prompts.md:29-36`; `S4/11-interop-roadmap.md:10`). | Resolve inclusion explicitly; otherwise exclude CSV (condition 4). |
| Stale charter-status metadata | Root metadata says provisional/unapproved while the specific owner approval record says ratified v1.0 (`WT/PROJECT_CHARTER.md:1-18,650-670`; `WT/docs/governance/CHARTER_ADOPTION.md:198-206`). | Use the approval record for WP-03 evidence and correct the metadata in a separate append-only pass (condition 10). |
| Local verification unavailable | Flutter is absent locally; an unavailable environment is not PASS (`command evidence D`; `WT/PROJECT_CHARTER.md:420-431`). | Treat CI and the independent delta review as authoritative; do not substitute local absence for a pass. |

## 6. Verdict/conditions

**Verdict: PROCEED-WITH-CONDITIONS**

WP-03 may proceed **only** under the owner's scoped D30/OD-S2-12 exception and only after conditions 1–5 below are satisfied and recorded. This verdict does not authorize implementation to begin merely because the exception record exists. If condition 5 cannot be met without a Flutter↔core binding, G-T5, ADR-009 supersession, or another excluded architecture change, implementation must stop and the owner must convene the applicable gate; this verdict must not be stretched to cover that work.

1. **Authorization-time — complete G-S4-12 and NEW-D1.** Before activating WP-03, record all four ADV role reports, a unanimous non-BLOCK panel result, the owner's explicit NEW-D1 approval, and in `CONSENSUS.md` either application with commit references or an acceptable written rebuttal for every panel condition; record the exact authorized base and head (`EP:100-153`; `WT/harness/WORKFLOW.md:70-115`).
2. **Authorization-time — restore literal append-only preservation.** In `harness/memory/DECISIONS.md`, restore the six pre-existing em dashes to the exact bytes present at `f61c8e0`, retain the new WP-03 exception as appended content, and append a correction note that identifies the no-op substitutions without erasing the intervening record. Verify that the net authorized-head diff against `f61c8e0` contains no deletions or word substitutions in either governance file and that `harness/adversarial/CONSENSUS.md` remains addition-only (command evidence B; `WT/PROJECT_CHARTER.md:478-488`).
3. **Authorization-time — complete the exception procedure.** Append an owner-approved end event or date for the exception, a prompt retrospective-review trigger, the acknowledged residual risk, and an explicit statement that releases/tags, branch protection, all required CI, independent implementation review, security acceptance, expected-head-SHA protection, and future credential requirements remain unwaived (`WT/PROJECT_CHARTER.md:666-670`; `WT/harness/memory/DECISIONS.md:993-1002`).
4. **Authorization-time — bind the exact WP-03 scope.** Record that this authorization covers Flutter TXF export, Flutter exchange-container write, NW TXF-import UI, the minimum bridge tests, and the documented menu integration. State that CSV import is excluded unless the owner expressly adds it with a codec contract and applicable authorization; this verdict does not add CSV work (`S4/19-work-packages.md:9`; `S4/11-interop-roadmap.md:10`; `EP:56-66`).
5. **Authorization-time — record the implementation route before code.** Append a concrete implementation contract naming the Flutter writer/transport, source of truth, affected components, exact format/clock inputs, compatibility behavior, and rollback. If that route introduces Flutter↔core FFI/WASM binding, changes the flat ABI, or supersedes ADR-009, pause: G-T5, the required ADR/owner approval, and a fresh gate are prerequisites and are not authorized by this report (`S4/07-architecture-transition.md:14,21-30`; `WT/PROJECT_CHARTER.md:168-188`).
6. **Implementation-time — prove deterministic exact outputs.** Using synthetic data and pinned export date plus envelope `savedAt`, assert byte equality of FW and NW/WASM TXF and container artifacts. Pin TXF fields/sign/trailing newline and container entry order/method/timestamp/CRC/README, prove round-trip import, and keep envelope v2 unchanged. Do not normalize away a material field difference; EOL normalization is permitted only for the already-defined AC-03 platform comparison (`WT/docs/formats/txf.md:129-159`; `WT/docs/formats/tax-exchange-container.md:33-81`; `WT/clearfile/lib/io/return_format.dart:56-69`; `WT/core/src/envelope.rs:833-868`).
7. **Implementation-time — close the real FW+NW and safety gaps.** Extend CI so a Flutter-produced artifact, not only the WASM/core path, is compared with NW; test the NW TXF import mapping/warnings/unknown codes/malformed input; preserve zero plaintext key bytes and credential-free exports; use synthetic fixtures only; add no dependency without the existing fail-closed license/advisory/sha256 gate; retain GPL-3.0-only SPDX and the zero-dependency core; and update D19's declared Dart test totals if tests are added (`WT/scripts/txf_taxfile_test.mjs:149-241`; `WT/scripts/wasm_parity_test.mjs:103-185`; `WT/.github/workflows/hygiene.yml:38-198,701-740`; `WT/scripts/harness_check.sh:260-285`).
8. **Merge-time — require the complete merge gate.** On the final WP-03 PR head, require all eight required hygiene jobs green; Flutter analyze/test, TypeScript, Cargo, FW+NW bridge, privacy/AC-10, supply-chain, secret/blob, and D19 checks green; G-S4-02 rerun; an independent implementation-delta review; every condition applied or rebutted with commit references; protected `main` with required checks, conversation resolution, strict up-to-date behavior, expected-head-SHA protection, no admin override, and a recorded owner merge decision (`EP:144-153`; `WT/harness/adversarial/CONSENSUS.md:2936-2949`).
9. **Future-standing — keep the exception bounded.** D30 remains open and SEC-5 remains applicable to releases, tags, and future freeze exits. The owner’s existing PAT is handled only under `WORKFLOW.md` §5 and is never exposed. This authorization grants no release, version increment, charter amendment, T4 Session 2, G-T5, frontend migration, platform retirement, proprietary reverse engineering, decryption, or proprietary-format write work (`WT/harness/memory/DEBT.md:38`; `WT/harness/memory/DECISIONS.md:995-1002`; `EP:76-81,115-123`).
10. **Future-standing — correct, but do not silently rewrite, the charter metadata discrepancy.** In a separately authorized append-only governance correction after WP-03 (or earlier if the owner separately schedules it), reconcile the root charter's draft/provisional header with the owner approval record that ratified the SHA-256-identified text as v1.0, preserving the original text/hash and correction trail. Do not amend `PROJECT_CHARTER.md` under WP-03 (`WT/PROJECT_CHARTER.md:1-18,650-670`; `WT/docs/governance/CHARTER_ADOPTION.md:198-206`; `WT/PROJECT_CHARTER.md:478-488`).

## 7. Independence/method

This was an independent ADV-ENG assessment performed in an isolated session against the evidence package, the preserved S4/S5-R1/S7 assessment artifacts, and the read-only worktree. I did not inspect or communicate with ADV-SEC, ADV-LEGAL, or ADV-PROD reports, did not simulate their views, and did not access any colleague's findings. I did not inspect the remote URL, read or print any credential value, alter repository state, implement code, run a proprietary reverse-engineering/decryption task, or use non-synthetic data. The only written artifact from this review is this report outside the worktree.

The worktree was clean at review start and remained read-only. `git diff --check` exited 0 with no output. Flutter was unavailable, so Flutter analyze/test and Flutter artifact generation were **NOT TESTED**; Node and Cargo were present. Existing CI evidence was treated as historical evidence and the current CI configuration was read, not represented as a new local run.

Relevant command output (2026-12-13):

```text
A. Repository identity and base
$ git status --short --branch
## wp-03/od-s2-03-interop-parity
$ git rev-parse HEAD
7cf01961d38023daa13dc3ce40a26dfedf145aea
$ git rev-parse main
ce03cc1d5ed2526c6c7dca7d4a5cfd7f4e6c0480   # stale local ref; NOT used as the base
$ git log -1 --format="%H %s"
7cf01961d38023daa13dc3ce40a26dfedf145aea docs(governance): record D30/OD-S2-12 exception for WP-03 NEW-D1 (2026-12-13)
$ git show --no-patch --format="parents=%P" HEAD
parents=f61c8e0f976761faad3fc3e1462d457e927ddd41
$ git diff --name-status f61c8e0f976761faad3fc3e1462d457e927ddd41...HEAD
M       harness/adversarial/CONSENSUS.md
M       harness/memory/DECISIONS.md

B. Literal preservation check
$ git diff --numstat f61c8e0f976761faad3fc3e1462d457e927ddd41...HEAD -- harness/memory/DECISIONS.md harness/adversarial/CONSENSUS.md
35      6       harness/memory/DECISIONS.md
29      0       harness/adversarial/CONSENSUS.md
$ git diff --word-diff=porcelain f61c8e0f976761faad3fc3e1462d457e927ddd41...HEAD -- harness/memory/DECISIONS.md
# six pre-existing "—" tokens shown as replaced by "-"; all other old-side words unchanged

C. Charter preservation check
$ Get-FileHash -Algorithm SHA256 PROJECT_CHARTER.md
SHA256=43287AAD0AB36122C3C81E14CDF1E6F3D1C4A960E0714101CF7F1BAEE14A6B7B
$ git hash-object PROJECT_CHARTER.md
94e3c3cbbffc1cb40925a859529cb9fae8b7a81b
$ git rev-parse f61c8e0f976761faad3fc3e1462d457e927ddd41:PROJECT_CHARTER.md
94e3c3cbbffc1cb40925a859529cb9fae8b7a81b

D. Tool/environment observation
$ Get-Command flutter -ErrorAction SilentlyContinue
flutter: NOT FOUND
$ node --version
v26.12.1
$ cargo --version
cargo 1.100.0 (3acc79c0c 2026-11-05)
$ git diff --check f61c8e0f976761faad3fc3e1462d457e927ddd41...HEAD
(no output; exit 0)

E. GitHub API read-only observation
main: protected=true, head=f61c8e0f976761faad3fc3e1462d457e927ddd41
wp-03/od-s2-03-interop-parity: protected=false, head=7cf01961d38023daa13dc3ce40a26dfedf145aea
open pull requests: []
```

No conclusion in this report depends on a local Flutter run, an unperformed test, or unavailable evidence being reclassified as a pass.
