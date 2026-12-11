# ClearFile Charter Adoption and Alignment Package — v1.0 Ratified

**Status:** RATIFIED v1.0 (2026-12-10) — OD-002 APPROVED, OD-003 COMPLETED, OD-004/005/006 APPROVED  
**Authority:** Ratified governance baseline; governs project prospectively; not a technical authorization for new work  
**Charter:** `PROJECT_CHARTER.md` (v1.0, ratified 2026-12-10)  
**Execution evidence:** `docs/governance/CHARTER_EXECUTION_REPORT.md`  
**Inheritance matrix:** `docs/governance/INHERITANCE_MATRIX.md` (corrected, ratified)

---

## 1. KetraCopy source provenance and verification status

### 1.1 Requested source and OD-001 resolution

The requested authoritative source was **KetraCopy Project Charter — Draft 1.0**. That exact project-wide document was not recovered from public or local sources. The owner has supplied a reconstructed KetraCopy Project Charter — Draft 1.0 (reconstructed from recorded owner-approved decisions, original approval date stated 2026-12-06, SHA-256: C76225248B7C1B7F9B01C6C98539F871781CAB3D4BC36D523356E1E5CE50E90A). Per OD-001 resolution, this supplied document is accepted as the reference baseline for ClearFile charter reconciliation.

**OD-001: RESOLVED** — The owner has explicitly selected the supplied reconstructed KetraCopy Project Charter — Draft 1.0 as the reference baseline for ClearFile charter reconciliation. Provenance: owner-supplied reconstructed charter; original approval date stated in the supplied document: December 6, 2026; accepted as reference baseline per OD-001 resolution; not independently authenticated as a byte-for-byte copy of the original historical document.

Current checks covered:

- Public `maniesh-NR/KetraCopy` repository, default `main` at revision `e5d858d`, including its complete recursive tree and branch inventory.
- Local repository `C:\Users\Maniesh\KetraCopy` and the available Kimi repository snapshot.
- Charter-named files under `C:\Users\Maniesh\Documents` and available preservation records.
- The earlier independent source-recovery record at `C:\Users\Maniesh\Documents\RapidTally\docs\governance\KETRACOPY_SOURCE_STATUS.md`, which documents broader local, reachable-history, archive, and public-recovery searches.

The public main tree contains no project-wide charter with the requested title/version. The branch inventory exposed only `main`. A public path-history query for `harness/PROJECT_CHARTER.md` returned no commits; a second public path query was rate-limited and not treated as evidence of absence. The earlier recovery record likewise found no Draft 1.0. Loss of a local-only or uncommitted copy remains possible. The supplied document is a reconstruction, not an independently authenticated byte-for-byte copy of the original historical document.

### 1.2 Authenticated supplementary references

These are verified KetraCopy governance/reference materials that supplement the supplied reference baseline. Full source URLs, byte sizes, and SHA-256 values are preserved in the external preflight checkpoint identified in the execution report.

| Source | Revision/approval evidence | Verified governance role |
|---|---|---|
| `harness/WORKFLOW.md` | Public revision `e5d858d`; owner-mandated 2026-11-13 per the document | Event-driven backups, independent adversarial gates, persistent state, stage sequence |
| `harness/state/ROADMAP.md` | Same public revision; S10 Gate 3 and later records | S10 stage charter, authorization boundaries, entry/exit criteria, provenance and preservation lessons |
| `harness/state/MEMORY.md` | Same public revision | Sandbox recycling, repository-root confusion, sensitive-history and recovery practices |
| `harness/decisions/ADR-0001-owner-mandated-workflow.md` | Same public revision | Owner authority behind the workflow |
| `harness/decisions/ADR-0003-s10-teracopy-reference-study.md` | Same public revision | S10-specific decision scope and constraints |
| `harness/reviews/2026-11-13-gate-3-s10-charter.md` | Same public revision; Gate 3 **PASSED** with conditions | Independent review of the S10 stage charter, not a project-wide Draft 1.0 |

### 1.3 Source conclusion

**CHARTER SOURCE VERIFICATION STATUS: RECONCILED — SOURCE SUPPLIED BY OWNER, PROVENANCE QUALIFIED.**

The owner has supplied a reconstructed KetraCopy Project Charter — Draft 1.0 which is accepted as the reference baseline. This document is a reconstruction from recorded owner-approved decisions, not an independently authenticated byte-for-byte copy of the original historical document. The full 18-section inheritance assessment against this supplied baseline is recorded in `docs/governance/INHERITANCE_MATRIX.md`. The authenticated supplementary references above remain valid as independently verified KetraCopy governance artifacts.

### 1.4 F-001 Discrepancy resolution: Inheritance count correction

The previous inheritance matrix (Draft 1.1) contained a summary table with incorrect totals. The matrix contained 78 unique provisions but the summary claimed 135 entries.

| Previous Summary | Actual Count | Discrepancy | Resolution |
|---|---|---|---|
| INHERIT UNCHANGED: 0 | 0 | ✓ | — |
| INHERIT WITH ADAPTATION: 58 | 29 | -29 (duplicates removed) | Corrected |
| ALREADY SATISFIED: 52 | 41 | -11 (duplicates removed) | Corrected |
| CLEARFILE-SPECIFIC REPLACEMENT: 12 | 4 | -8 (duplicates removed) | Corrected |
| NOT APPLICABLE: 2 | 0 | -2 (not present in actual data) | Removed |
| CONFLICT WITH EXISTING BINDING DECISION: 5 | 4 | -1 (CF-001–CF-004 same conflict) | Corrected |
| REQUIRES OWNER DECISION: 6 | 0 | -6 (OD-004/005/006 resolved) | Resolved |

**Total: 78 unique provisions** (previous summary claimed 135; difference of 57 due to duplicate entries and incorrect summary). The corrected matrix in `docs/governance/INHERITANCE_MATRIX.md` reflects accurate counts.

---

## 2. Inheritance and adaptation matrix

**Complete 18-section inheritance matrix:** `docs/governance/INHERITANCE_MATRIX.md`

The matrix below summarizes key dispositions. The complete provision-level assessment for all 18 sections of the supplied KetraCopy charter is in `docs/governance/INHERITANCE_MATRIX.md`.

| ID | Source section/provision | Original governance intent | Proposed ClearFile equivalent | Classification | Adaptation rationale | Interaction with existing ClearFile decisions | Outstanding uncertainties / approvals |
|---|---|---|---|---|---|---|---|
| KC-000 | Requested project-wide Draft 1.0 | Intended overarching project charter | `PROJECT_CHARTER.md` built from ClearFile evidence and the owner's A–N requirements | **REQUIRES OWNER DECISION** | Source unavailable; no inheritance can be verified | Existing binding decisions control; provisional drafting does not reopen them | OD-001: supply source/provenance or select an alternate baseline |
| KC-001 | WORKFLOW §1: event-driven backup at execution close | Preserve completed work, avoid scheduled noise | Early/milestone/final external checkpoints with hashes and recovery instructions; publication remains a separate state | **CLEARFILE-SPECIFIC REPLACEMENT** | ClearFile has untracked research artifacts and executions where commit/push is prohibited | ADR-001/WORKFLOW backup rule remains; this execution's no-publication instruction controls its own scope | Reconcile general wording prospectively without making GitHub mandatory |
| KC-002 | WORKFLOW §2: isolated adversarial reviewers; BLOCK stops progression; fresh review after fixes | Independent challenge before consequential transitions | Preserve ClearFile's four-role ADV-SEC/LEGAL/ENG/PROD gates, evidence, conditions, and fresh-review rule | **INHERIT UNCHANGED** | The governance principle is identical and already binding in ClearFile | WORKFLOW §2, ROLES, CONSENSUS, and stage IDs remain unchanged | Independent reviewer availability must be disclosed, never simulated |
| KC-003 | WORKFLOW §3: persistent memory, roadmap, plans, ADRs, evidence | Survive context loss and make progress recoverable | `harness/` governance memory plus `PROJECT_MEMORY.md`; no competing memory or decision registers | **INHERIT WITH ADAPTATION** | ClearFile already separates governance and engineering memory | ADR-003/018 and canonical paths control | Some active records need administrative synchronization, not replacement |
| KC-004 | WORKFLOW §4 and roadmap stage sequencing | No stage starts without required review | Project → Phase → Stage → Execution → Task as an administrative mapping over existing stages, executions, TT lanes, and N1–N6 | **INHERIT WITH ADAPTATION** | Fits ClearFile terminology without changing identifiers or gates | No roadmap reorganization or retroactive reclassification | Any substantive roadmap amendment needs owner/gate review |
| KC-005 | MEMORY: recycling, nested `.git` loss, root confusion, verify before staging | Prevent recovery from destroying unique work or publishing to the wrong repository | Preflight root/remote/HEAD checks, untracked preservation, non-destructive read-back checkpoints, recovery comparison | **INHERIT WITH ADAPTATION** | Directly relevant to ClearFile's recorded recycling incidents | WORKFLOW §4 and current preservation requirements remain | Sensitive/proprietary artifacts require deliberate checkpoint exclusions |
| KC-006 | S10 charter: authorized goal, method, entry/exit, time-box, stop conditions | Keep research bounded and reviewable | Execution-specific research scope, methods, venue, resources, deliverables, acceptance, closure, and reopening rules | **INHERIT WITH ADAPTATION** | Generalizes stage discipline without importing S10 targets | ClearFile RE protocol and specific T4 closure control actual research scope | D4 remains unsatisfied; no new research authorized |
| KC-007 | S10 [A]/[B]/[R] provenance labels and exclusion of unattributable facts | Make every research fact traceable to an admissible source | Expanded observed/reproduced/static/dynamic/inferred/hypothesis/contradicted/insufficient/unknown taxonomy with stable evidence IDs | **INHERIT WITH ADAPTATION** | ClearFile needs broader methodological distinctions than the source labels | Existing E-series identifiers and E64–E73 corrections remain stable | Classification must not exceed evidence or turn bounded absence into independence |
| KC-008 | S10 raw-vendor separation and mechanical publication backstop | Prevent accidental vendor-material publication | Existing gitignored corpora, binary allow-list, secret/hex guards, provenance manifests, sensitive checkpoint exclusions | **INHERIT WITH ADAPTATION** | ClearFile already has specific mechanisms suited to its corpus | ADR-012/019/020 and protocol §7 remain controlling | Preservation must not become an unauthorized redistribution channel |
| KC-009 | S10 clean implementation from functional notes and spec-first deliverables | Prevent copied expression and premature implementation | Research → admissible clean specification → separately authorized implementation | **INHERIT UNCHANGED** | Same governance intent as ClearFile protocol Phase 5 | Research completion never implies implementation readiness | No T4 Session 2 or new implementation is authorized |
| KC-010 | S10 findings gate and explicit adopt/defer/reject outcomes | Require independent disposition before using research | Independent technical verification and explicit evidence-sufficiency/readiness dispositions | **INHERIT WITH ADAPTATION** | ClearFile uses four roles and finer-grained completion categories | Execution 12/13 and archival verification remain canonical | Self-review cannot be called independent consensus |
| KC-011 | S10 Track-A co-instrumented file-transfer benchmarks | Compare products under equivalent measured conditions | Only the general principle of comparable baselines applies to future authorized performance work | **NOT APPLICABLE** | KetraCopy file-transfer rigs, versions, and performance targets are not ClearFile requirements | No current ClearFile performance execution is authorized | Any future benchmark requires its own scope and acceptance criteria |
| KC-012 | KetraCopy-specific Rust std-only engine, LAN, clipboard, resume journal, TeraCopy versions | Product-specific architecture and research targets | No import into ClearFile | **NOT APPLICABLE** | ClearFile's Flutter/web/Rust/native-demo architecture and tax-domain risks differ | Existing ClearFile ADRs govern architecture | ClearFile's separate std-only core posture is independently established, not inherited here |
| KC-013 | S10 mandatory tool/venue/version constraints | Control research tooling and exposure | Use ClearFile's authorized RE bench and provenance rules; do not import KetraCopy paths or tool targets | **CLEARFILE-SPECIFIC REPLACEMENT** | Different binaries, format families, risks, and existing tool pins | ClearFile protocol, ADR-012/019, and execution-specific venue rules control | Any new tool or venue needs authorization and integrity review |
| KC-014 | Missing Draft 1.0 approval/version status | Determine whether the model itself was draft or approved | ClearFile Draft 1.0 remains unapproved regardless of the missing source's unknown status | **REQUIRES OWNER DECISION** | Approval cannot be inferred from a related repository or S10 gate | No ClearFile owner approval is inferred | OD-001 and OD-002 are required for formal adoption |

---

## 3. Existing governance preservation assessment

### 3.1 Binding T4 baseline

| Item | Preserved status | Package treatment |
|---|---|---|
| T4 Session 1 | **COMPLETE** | Not reopened |
| Overall T4 readiness | **CONDITIONALLY READY** | Meaning unchanged |
| T4 Session 2 | **NOT AUTHORIZED** | Not started or indirectly enabled |
| D1 | **A** | Further credential-provenance investigation still required |
| D3 | **C** | Prior targeted research remains historical authorized work |
| D4 | **UNSATISFIED** | Mandatory verification-to-decryption relationship remains insufficient evidence |
| Bounded-risk acceptance | **NOT AUTHORIZED** | No waiver or owner approval inferred |
| Archive verification | **VERIFIED** | Rechecked before drafting and required again at closeout |

Execution 12 remains the canonical readiness audit; Execution 13 remains the administrative closure; the subsequent archival verification remains the final archive baseline. E64–E73 and historical/superseded identifiers remain untouched. The earlier `GOVERNANCE_REVIEW.md` proposal is not treated as owner approval.

### 3.2 Existing canonical governance retained

- `harness/WORKFLOW.md`: operating contract, backup, gates, session/recycle procedures.
- `harness/memory/ROADMAP.md`: stage and program status.
- `PROJECT_MEMORY.md`: engineering memory subordinate to governance.
- `harness/memory/DECISIONS.md`: ADRs and owner rulings.
- `harness/memory/DEBT.md`: canonical debt/risk register.
- `harness/adversarial/`: independent review roles, reports, and consensus.
- `docs/reverse-engineering-protocol.md`: research method and publication controls.
- T4 untracked archive documents and 59-entry manifest: historical research closure and integrity evidence.

The charter package adds no competing roadmap, memory, ADR, debt, or evidence ledger. It does not edit the historical T4 files or the historical manifest.

### 3.3 Owner decisions status update

| ID | Status | Description |
|---|---|---|
| OD-001 | **RESOLVED** | Reference baseline: owner accepted supplied reconstructed KetraCopy charter as reference baseline (2026-12-09); provenance: owner-supplied reconstructed charter; original approval date stated 2026-12-06; SHA-256: C76225248B7C1B7F9B01C6C98539F871781CAB3D4BC36D523356E1E5CE50E90A |
| OD-002 | **DEFERRED** | Charter disposition: approve, request changes, or defer ClearFile Project Charter — Draft 1.2 |
| OD-003 | **DEFERRED** | Administrative roadmap/memory synchronization |
| OD-004 | **APPROVED** | Long-term compatibility ambition: adopt progressive functional/behavioural compatibility with TurboTax references as long-term strategic ambition (OD-004) |
| OD-005 | **APPROVED** | Maintenance freeze retained: retain ADR-016/017 maintenance freeze as current posture; long-term vision (OD-004) does not authorize immediate execution (OD-005) |
| OD-006 | **APPROVED** | Licensing: retain GPL-3.0-only; KetraCopy's Apache 2.0 is project-specific and not inherited (OD-006) |

---

## 4. Charter-to-roadmap alignment assessment

Classifications identify governance alignment, not new technical acceptance. Completed work is not retroactively reclassified.

| Workstream | Current objective/status evidence | Applicable charter provisions | Classification | Existing alignment, gaps, dependencies, and risks | Proposed amendment / approval |
|---|---|---|---|---|---|
| Stage 0 — harness bootstrap | Durable backup, memory, adversarial gates; completed | §§7–12 | **ALIGNED** | Existing governance directly supports charter; preserve historical bootstrapping | None; no retroactive review |
| Stage 1 — hardening and trust | Release integrity, privacy, tests, security documentation; content records completion | §§3, 5, 9, 12–13 | **ADMINISTRATIVE IMPROVEMENT** | Technical alignment strong; heading still says “next,” which is stale | Future append-only status cleanup; no technical change |
| Stage 2 — RE tooling and format specifications | Closed after gated tooling/specification work | §§4–6, 9–10 | **ALIGNED** | Provenance, synthetic fixtures, blob checks, and spec-first rules already align | None; historical failed commands remain excluded from governance retries |
| Stage 3 — parity and clean-room bridges | Shared fixtures, unified envelope, TXF and read-only inspection | §§2–5, 9–10 | **ALIGNED** | Acceptance is measurable and shared across runners | Optional stale-count corrections in a separate documentation pass |
| Stage 4 — demo distribution | Pages demo and disclosed limitations | §§2, 5, 9, 12–13 | **ALIGNED** | Existing disclosures distinguish hosted limitations from proof | None |
| Stage 5 — AI hardening | Opt-in transport, injection/key handling, fixture tests | §§3, 5, 9 | **ALIGNED** | Existing disclosed key-at-rest and transport exceptions must not be overstated | None |
| Stage 6 — maintenance freeze | Parameter corrections only; completed/frozen product program | §§1–4, 7, 14 | **ALIGNED** | Charter preserves terminal scope and owner-directed exceptions | None |
| N1 — Rust core | Closed; std-only core and differential/property verification | §§3–4, 9, 14 | **ALIGNED** | Existing architecture and verification annex align | None |
| N2 — Linux demo | Closed; Slint viewer, unreleased | §§2–4, 9, 13 | **ALIGNED** | Prototype versus shipped-product distinction preserved | None |
| N3 — Android demo | Closed; thin JNI, zero-permission demo, unreleased | §§2–5, 9, 13 | **ALIGNED** | No new platform/release commitment added | None |
| N4 — Windows demo | Closed; Win32/Direct2D, CI-verified viewer | §§2–4, 9, 13 | **ALIGNED** | Named non-verifications remain | None |
| N5 — macOS demo | Closed; Swift/AppKit with named runtime/GUI/owner-build limits | §§2–4, 9, 13 | **ALIGNED** | Charter does not convert build-time targets into runtime proof | None |
| N6 — WASM and terminal freeze | Rust core serves web; execution record complete/frozen in current records | §§2–4, 7, 9, 14 | **ADMINISTRATIVE IMPROVEMENT** | ROADMAP says ENTERED with exit/freeze to follow while README describes completed frozen epilogue | Append-only status reconciliation after owner review; no new technical execution |
| T1 — corpus and initial study | Complete | §§5–6, 10–11 | **ALIGNED** | Provenance and corpus controls align | None |
| T2 — deep container study | Complete with recorded residue transfers | §§6–7, 10 | **ALIGNED** | Historical evidence and correction trail preserved | None |
| T3 — format specifications | Completed funded scope; specifications recorded | §§6–7, 9–10 | **ALIGNED** | Research/specification completion not conflated with implementation | None |
| T4 — password bridge research | Session 1 closed; CONDITIONALLY READY; D4 unsatisfied; Session 2 unauthorized | §§6–9, 15 | **BLOCKED** | Later specific closure controls older ROADMAP/STATE “continuation” wording; no relationship or independence inferred | Add append-only pointer to canonical Execution 12/13/archive verification after review; no reopening |
| Dependency PR #1 | Validated but open and historically behind main; merge remains owner's decision | §§8, 12, 14 | **REQUIRES OWNER DECISION** | Existing owner decision, not a charter-adoption dependency | No merge action in this package |

### 4.1 Alignment conclusion

**ROADMAP ALIGNMENT STATUS: PROVISIONALLY ALIGNED WITH ADMINISTRATIVE IMPROVEMENTS; T4 IMPLEMENTATION REMAINS BLOCKED.**

The charter does not require substantive roadmap reorganization. Proposed changes are status references, canonical cross-links, and preservation/documentation clarifications. They must not alter acceptance criteria or reopen completed work.

---

## 5. Governance conflict register

This is a charter-scoped supplement, not a replacement for `harness/memory/DEBT.md`.

| ID | Severity/class | Conflict or gap | Controlling interpretation for this package | Proposed resolution / owner interaction |
|---|---|---|---|---|
| GC-001 | **RESOLVED** | Authoritative KetraCopy Draft 1.0 unavailable; provision-level inheritance impossible | OD-001 resolved: owner supplied reconstructed charter as reference baseline | OD-001 resolved; no further action needed |
| GC-002 | **CONFLICT** | WORKFLOW's normal commit/push backup can conflict with executions that prohibit publication or contain untracked research artifacts | Execution-specific restriction controls; external local checkpoint used; nothing committed or pushed | After adoption, clarify that preservation channel and publication are separate without weakening ADR-001 |
| GC-003 | **CONFLICT — administrative** | Older ROADMAP/STATE continuation wording predates verified T4 closure | Canonical Execution 12/13 and subsequent archive verification control T4 | OD-003: approve append-only status pointers; do not rewrite history |
| GC-004 | **CONFLICT — administrative** | Parts of `PROJECT_MEMORY.md` predate native N1–N6 and current T4 status, despite its single-source-of-truth label | Governance memory and later specific records control; no architecture inferred from stale text | OD-003: approve a scoped memory synchronization execution |
| GC-005 | **ADMINISTRATIVE IMPROVEMENT** | Some older documents retain 16-fixture wording while current shared corpus is 17 | Current fixture and verification records establish 17; no acceptance change proposed | Correct stale counts in a separate reviewed documentation pass |
| GC-006 | **GOVERNANCE GAP** | An overarching charter could be misread as overriding specific ADRs/gates/closures | Specific binding decisions control their scope; charter fills general gaps only | Preserve §8 and §10 precedence language; no amendment needed for this execution |
| GC-007 | **TECHNICAL GAP — existing** | T4 verification-to-decryption relationship remains insufficient evidence | D4 remains unsatisfied and Session 2 unauthorized | Separate explicit technical/governance authorization required; not this charter |
| GC-008 | **ADMINISTRATIVE IMPROVEMENT** | `PROJECT_MEMORY.md` lines 27–44 describe pre-WASM/native architecture, line 30 says Stage 5 pending, line 31 says no PR surface, lines 109–145 retain incomplete T3/T4 playbook status | Governance memory and later specific records control; no architecture inferred from stale text | OD-003: include these in scoped memory synchronization; do not rewrite historical executions |
| GC-009 | **ADMINISTRATIVE IMPROVEMENT** | Root `README.md` lines 19, 68–108 present active-TypeScript-engine wording ambiguous against WASM serving and TS retirement at `README.md:18,290–297` and `ROADMAP.md:801–824` | N6 exit/freeze records control; README must not overstate active implementation | OD-003: include in scoped documentation pass; no technical scope change |
| GC-010 | **ADMINISTRATIVE IMPROVEMENT** | Stale fixture-count references (16 vs 17) in older documents; Stage 1 heading still says “next” after completion | Current verification records establish 17; status headings must reflect closure | OD-003: correct stale counts and headings in separate documentation pass |

---

## 6. Outstanding owner-decision register

Only decisions not already settled by binding project records are listed. No T4 decision is reopened.

### OD-001 — Reference baseline for the charter — **RESOLVED**

- **Decision required:** Supply the actual KetraCopy Project Charter — Draft 1.0 and provenance, or select an alternate reference baseline.
- **Resolution:** The owner has supplied a reconstructed KetraCopy Project Charter — Draft 1.0 (reconstructed from recorded owner-approved decisions, original approval date stated 2026-12-06, SHA-256: C76225248B7C1B7F9B01C6C98539F871781CAB3D4BC36D523356E1E5CE50E90A) and explicitly accepted it as the reference baseline for ClearFile charter reconciliation.
- **Provenance:** Owner-supplied reconstructed charter; original approval date stated in the supplied document: December 6, 2026; accepted as reference baseline per OD-001 resolution; not independently authenticated as a byte-for-byte copy of the original historical document.
- **Status:** **RESOLVED** — The owner has explicitly selected the supplied reconstructed KetraCopy Project Charter — Draft 1.0 as the reference baseline for ClearFile charter reconciliation.
- **Blocks charter adoption?** **No.** OD-001 is resolved; the reference baseline is established.

### OD-002 — Charter disposition — **APPROVED (2026-12-10)**

- **Decision required:** Approve, request changes to, or defer/reject ClearFile Project Charter — Draft 1.2 after OD-001 and the required review.
- **Resolution:** **APPROVED** — ClearFile Project Charter Draft 1.2 ratified as v1.0 effective 2026-12-10T09:29:55Z.
- **Provenance:** Owner explicitly approved Draft 1.2 as the ratified charter v1.0.
- **Status:** **APPROVED** — Charter v1.0 ratified and effective.
- **Charter SHA-256:** `43287AAD0AB36122C3C81E14CDF1E6F3D1C4A960E0714101CF7F1BAEE14A6B7B`
- **Effective date:** 2026-12-10T09:29:55Z
- **Blocks charter adoption?** **No.** OD-002 is resolved; charter v1.0 is ratified.

### OD-003 — Administrative roadmap and memory synchronization — **COMPLETED (2026-12-10)**

- **Decision required:** Whether to authorize the proposed documentation-only status/pointer synchronization after charter review.
- **Resolution:** **APPROVED AND IMPLEMENTED** — Administrative synchronization of canonical roadmap, project memory, governance state, decision records, and documentation references with the ratified ClearFile Project Charter v1.0 completed as authorized.
- **Actions taken:**
  - `README.md`: Updated charter status to RATIFIED v1.0
  - `docs/governance/README.md`: Updated to reflect RATIFIED v1.0 status
  - `harness/memory/ROADMAP.md`: Updated TT-compatibility program header to reflect charter v1.0 ratified
  - `PROJECT_MEMORY.md`: Updated charter status to RATIFIED v1.0, added ratification record
  - `docs/governance/README.md`: Updated to reflect RATIFIED v1.0 status
  - `docs/governance/CHARTER_ADOPTION.md`: Updated OD-002 to APPROVED, OD-003 to COMPLETED
  - `docs/governance/CHARTER_EXECUTION_REPORT.md`: Added final ratification closeout addendum
  - `docs/governance/CHARTER_ADOPTION.md`: OD-002 → APPROVED, OD-003 → COMPLETED
- **Status:** **COMPLETED** — Administrative synchronization complete.
- **Blocks charter adoption?** **No.** Synchronization complete; no further action required.

### OD-004 — Long-term compatibility ambition — **APPROVED**

- **Decision required:** Clarify ClearFile's long-term compatibility ambition (KetraCopy §3 "near-complete observable compatibility" vs ClearFile §1.4 maintenance mode).
- **Resolution:** **APPROVED** — Adopt progressive functional and observable behavioural compatibility with relevant authorized TurboTax reference applications as ClearFile's long-term strategic ambition.
- **Details:** The long-term ambition shall include user-facing functional compatibility, observable behavioural compatibility, tax calculation and rule-processing compatibility, interview and workflow compatibility, file-format interoperability, data-integrity and recovery behavior, appropriate platform integration, and progressive reduction of documented compatibility gaps. ClearFile shall remain independently implemented. Compatibility does not require identical proprietary source code, internal implementation, branding, visual assets or unauthorized proprietary material. Near-complete observable compatibility is a long-term aspiration, not an existing capability claim, immediate implementation commitment or guarantee of feasibility. This decision does not authorize real tax preparation, IRS filing, e-filing, professional tax advice or production use without separately established legal, technical, security and regulatory requirements.
- **Status:** **APPROVED**
- **Blocks charter adoption?** **No.** OD-004 is a strategic vision decision; charter adoption (OD-002) remains separate.

### OD-005 — Current development posture — **APPROVED**

- **Decision required:** Resolve conflict: KetraCopy §3/§13 Milestone 6 "progressive near-complete compatibility" vs ClearFile ADR-016/017 maintenance freeze (§1.4, §13 Milestone 6, §3).
- **Resolution:** **APPROVED** — Retain the existing maintenance freeze and applicable ADR-016/017 restrictions as ClearFile's current operational posture. The long-term strategic vision established by OD-004 does not automatically authorize execution of new development or research. Explicitly distinguish: (1) Long-term project vision, (2) Current development posture, (3) Authorized workstreams, (4) Research and implementation prerequisites, (5) Future activities requiring owner authorization. Maintenance mode is a governed and changeable project status, not an immutable long-term charter objective. Any transition out of maintenance mode requires a separate explicit owner directive and compliance with applicable gates.
- **Status:** **APPROVED**
- **Blocks charter adoption?** **No.** OD-005 preserves existing binding restrictions; charter adoption (OD-002) remains separate.

### OD-006 — Licensing — **APPROVED**

- **Decision required:** Licensing: KetraCopy Apache 2.0 (§12) vs ClearFile GPL-3.0-only (LICENSE, ADR-017 licensing annex).
- **Resolution:** **APPROVED** — Retain ClearFile's existing GPL-3.0-only licensing posture. KetraCopy's Apache License 2.0 provision is a project-specific choice and shall not be inherited unchanged. Inherit the underlying licensing governance principles: explicit project licensing, appropriate third-party attribution, dependency licensing review, provenance review, clean-room implementation, prohibition of unauthorized proprietary redistribution, publication review. Reassess CF-005 as a ClearFile-specific replacement rather than an unresolved conflict, provided repository evidence confirms the existing binding GPL-3.0-only posture. No relicensing is authorized.
- **Status:** **APPROVED**
- **Blocks charter adoption?** **No.** OD-006 preserves existing binding licensing; charter adoption (OD-002) remains separate.

---

## 6.1 A–N coverage map (explicit owner requirements)

## 6.1 A–N coverage map (explicit owner requirements)

The charter's §1–15 correspond to the owner's A–N required areas. Each is traced to its authoritative evidence in the repository.

| Charter section | Required area | Evidence location and status |
|---|---|---|
| A | Project identity, purpose, and vision | `README.md` lines 1–10, 65–70, 115–135, 270–275; `PROJECT_MEMORY.md` lines 22–44 |
| B | Foundational engineering principles | `PROJECT_MEMORY.md` lines 16–17 (ADR-018); `docs/engine.md` lines 105–138 |
| C | Architecture and technical governance | `PROJECT_MEMORY.md` lines 22–44 (tech stack table); ADR-012, 014, 016, 017; `docs/engine.md`; `docs/return-format.md` |
| D | Data integrity, security, and privacy | `SECURITY.md`; `docs/reverse-engineering-protocol.md` §2, §7; ADR-013, 015, 020 |
| E | Research and reverse-engineering governance | `docs/reverse-engineering-protocol.md`; ADR-012, 019, 020; T4 ledger E64–E73 |
| F | Project lifecycle and roadmap governance | `harness/WORKFLOW.md` §2–3; `harness/memory/ROADMAP.md`; `harness/adversarial/` |
| G | Governance and decision authority | `harness/WORKFLOW.md` §2; `harness/memory/DECISIONS.md`; ADR-002, 003, 018 |
| H | Quality assurance and verification | `PROJECT_MEMORY.md` lines 197–213 (verification contracts); `scripts/test_re_tools.py`; `scripts/harness_check.sh`; CI workflows |
| I | Evidence and documentation governance | `harness/README.md`; `PROJECT_MEMORY.md`; `harness/memory/`; `docs/re-research/`; ADR-003, 018 |
| J | Sandbox resilience and preservation | `harness/WORKFLOW.md` §1, §4; `scripts/sandbox_backup.sh`; checkpoint records; ADR-001 |
| K | Version control and publication governance | `.github/workflows/release.yml`; `harness/WORKFLOW.md` §1, §5; ADR-001, 004 |
| L | Release governance | `.github/workflows/release.yml`; `PROJECT_MEMORY.md` lines 270–302; `SECURITY.md` |
| M | Long-term maintenance and sustainability | `PROJECT_MEMORY.md` lines 270–302; ADR-016, 017; `DEBT.md` |
| N | Charter authority and amendment | `PROJECT_CHARTER.md` §15; this package §8 |

**Coverage status:** All 14 areas mapped to canonical repository records. No area relies solely on an undocumented owner directive.

---

## 6.2 Expanded source-provision traceability (KetraCopy supplementary)

Supplements the matrix in §2 by disposing of every cited S10 source section.

| Source section | Disposition in ClearFile charter |
|---|---|
| S10 charter: Goal, method, two tracks | §6 (Research governance) — generalized without TeraCopy-specific targets |
| S10 Entry: Gate 3 conditions | §7.4 (Gates) — ClearFile's existing WORKFLOW gate discipline applied |
| S10 Exit: adopt/defer/reject + contamination check | §6.3 (Stop/closure) — ClearFile uses four roles and finer-grained completion categories |
| S10 Time-box: ≤2 execution plans | §7.2 (Execution definition) — execution-specific time limits where applicable |
| S10 [A]/[B]/[R] provenance labels | §6.2 (Evidence classes) — expanded to 9-class taxonomy with stable E-series IDs |
| S10 raw-vendor separation + mechanical backstop | §5.2 (Sensitive data) + §11 (Preservation) — existing gitignored corpora, binary allow-list, secret/hex guards, sensitive exclusions |
| S10 Clean implementation from functional notes | §6.4 (Transition) — research → admissible spec → authorized implementation |
| S10 findings gate explicit outcomes | §6.3 (Stop/closure) — independent verification + explicit dispositions |
| S10 Track-A co-instrumented benchmarks | **NOT APPLICABLE** — ClearFile has no authorized performance execution |
| S10 mandatory tool/venue/version constraints | §6.1 (Authorization) — ClearFile's authorized RE bench and provenance rules |
| S10 CLEANROOM.md first-deliverable disclosure | **CLEARFILE-SPECIFIC REPLACEMENT** — ClearFile's protocol §6/§7.4 first-spec requirement |
| S10 Exit contamination check | §11.5 (Recovery) — read-back verification and explicit exclusions |
| S10 A1 amendment: REA tooling, [R] tags, circumvention bans | §6.1 (Authorization) + §5.2 — ClearFile's ADR-012/019 tooling controls; no REA import |
| S10 A1 G4 conditions: guard extension, [R] schema, tool trust, circumvention bans, adoption discipline, session scope, concurrency, yield ranking, CLEANROOM amendment, environmental notes | **CLEARFILE-SPECIFIC REPLACEMENT** — ClearFile's ADR-012/019/020 and protocol §7 provide the binding mechanics |
| S10 A1 time-box and blow-out rule | **NOT APPLICABLE** — No REA execution authorized |
| Gate 3 record: RT/AU/ST conditions | Preserved as authenticated supplementary reference; ClearFile's own gate conditions in WORKFLOW and CONSENSUS control |
| Gate 4 record: G4-1..G4-10 conditions | Preserved as authenticated supplementary reference |
| Gate 5 record: C1–C9 verdicts and S11 reactivation triggers | Preserved as authenticated supplementary reference |

All authenticated supplementary provisions are either adapted with a ClearFile equivalent or explicitly classified as NOT APPLICABLE / CLEARFILE-SPECIFIC REPLACEMENT. No unverified Draft 1.0 text is used.

---

## 7. Proposed roadmap and documentation amendments

These are recommendations, **not applied substantive amendments**.

1. Add an append-only T4 pointer from ROADMAP/STATE to canonical Execution 12, Execution 13, and the subsequent archival verification; do not alter the earlier entry-gate text.
2. Reconcile N6's remaining status wording with the recorded terminal freeze without adding work or changing its verification record.
3. Synchronize `PROJECT_MEMORY.md`'s native architecture and T4 status sections with current canonical records while retaining its subordination to governance memory.
4. Correct stale administrative counts and the Stage 1 “next” heading in a separately reviewed documentation pass; do not change acceptance criteria.
5. Add the Project → Phase → Stage → Execution → Task mapping as explanatory roadmap text after charter adoption, without renumbering existing work.
6. Clarify in preservation guidance that external local checkpoints and GitHub publication are distinct, and restricted executions must not commit/push merely to satisfy a generic backup step.
7. Add canonical charter-package links to `harness/README.md` only after adoption, clearly identifying the effective version.

Current execution applies only the documentation-index addition in root `README.md`, explicitly labeled provisional and unapproved.

---

## 8. Charter adoption checklist

### Completed by this drafting execution

- [x] Repository identity, HEAD, metadata, and preserved untracked state verified.
- [x] Durable external preflight checkpoint created and read-back verified.
- [x] Existing governance, architecture, research, release, and preservation records reviewed.
- [x] Requested KetraCopy source searched; unavailable status and supplementary provenance recorded.
- [x] Complete provisional ClearFile charter covering all required A–N areas drafted.
- [x] Authenticated supplementary inheritance/adaptation matrix produced without fabricated Draft 1.0 claims.
- [x] Binding T4 decisions and historical evidence preservation rules embedded.
- [x] Roadmap alignment, conflicts, owner decisions, and proposed amendments recorded.
- [x] Documentation index integrated with provisional status.
- [x] No product implementation, research execution, release preparation, commit, push, merge, or publication authorized or performed.

### Required before formal adoption

- [x] OD-001 reference baseline selected with provenance (RESOLVED 2026-12-09).
- [ ] If the actual Draft 1.0 is supplied, complete its section/provision inheritance review and update this package.
- [ ] Resolve in-scope documentation defects and complete independent verification, or disclose a structured self-review and any unavailable independence.
- [ ] Final historical archive integrity and preservation read-back checks pass.
- [x] Owner approves a specific charter version and records its effective date (OD-002) — **APPROVED 2026-12-10**.
- [x] Administrative roadmap amendments separately authorized (OD-003) — **COMPLETED 2026-12-10**.
- [ ] No adoption record implies T4 Session 2, D4 satisfaction, release readiness, or bounded-risk acceptance.

---

## 9. Recommended next execution

**Charter v1.0 Ratified — Next Authorized Maintenance Execution** — documentation and governance only.

The charter v1.0 is now ratified. The next authorized execution is bounded maintenance work (parameter corrections, bug/security fixes with regression evidence, dependency security maintenance) per the charter's maintenance posture (OD-005). No new research, implementation, or roadmap reorganization is authorized without a separate owner directive.

### Ready-to-paste prompt

```text
ClearFile — Maintenance Execution (Post-Ratification)

Repository: C:\Users\Maniesh\Documents\ClearFIle

Perform documentation-only maintenance work per the ratified charter v1.0 (OD-005 maintenance freeze). Do not modify product code, research evidence, historical manifests, binaries, tests, or fixtures. Do not perform reverse engineering, reopen T4 Session 1, start T4 Session 2, retry historical failed validation commands, commit, push, merge, publish, or release.

Before editing:
1. Verify repository root, sanitized remote, branch, HEAD, tracked changes, and every untracked file. Preserve all existing work without staging or deleting it.
2. Verify the T4 archive against the existing 59-entry manifest without regenerating it.
3. Create and read-back-verify a new external preservation checkpoint.
4. Read PROJECT_CHARTER.md (v1.0 ratified), docs/governance/INHERITANCE_MATRIX.md, docs/governance/CHARTER_ADOPTION.md, docs/governance/CHARTER_EXECUTION_REPORT.md, canonical WORKFLOW/ROADMAP/DECISIONS/DEBT records, and the verified T4 Execution 12/13/archive records.

Tasks (maintenance-only):
1. Apply parameter corrections backed by cited IRS sources (flowing through shared golden fixtures + oracle).
2. Apply bug and security fixes with regression tests.
3. Apply dependency security bumps (npm audit --omit=dev critical gate).
4. Update documentation to reflect ratified charter v1.0 where needed.
5. Re-run authorized documentation/policy checks, recheck historical archive integrity, and create a verified final external checkpoint.

Return: maintenance work summary, verification results, preservation locations. Do not record new owner approvals.
```
