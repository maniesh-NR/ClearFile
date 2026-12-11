# ClearFile Project Charter — Draft 1.2

## Document control

| Field | Value |
|---|---|
| Status | **PROVISIONAL DRAFT — SOURCE RECONCILED — OWNER DECISIONS APPROVED (OD-004/005/006) — CHARTER APPROVAL DEFERRED (OD-002)** |
| Version | Draft 1.2 |
| Owner approval | **Pending. No approval or effective date is inferred.** |
| Scope | The entire ClearFile project, including product code, demonstrations, research, architecture, documentation, verification, preservation, and release governance |
| Source model | Owner-supplied reconstructed KetraCopy Project Charter — Draft 1.0 (reconstructed from recorded owner-approved decisions, original approval date stated 2026-12-06, SHA-256: C76225248B7C1B7F9B01C6C98539F871781CAB3D4BC36D523356E1E5CE50E90A). OD-001 resolved. |
| Authenticated supplementary references | KetraCopy `harness/WORKFLOW.md`, S10 roadmap charter, persistent memory, ADR-0001/0003, and Gate 3 record at public revision `e5d858d` |
| ClearFile authorities | Existing owner decisions, ADRs, gates, `harness/WORKFLOW.md`, roadmap, engineering memory, RE protocol, and the verified T4 closure archive |
| Supporting package | `docs/governance/README.md`, `docs/governance/CHARTER_ADOPTION.md`, `docs/governance/INHERITANCE_MATRIX.md` |

**Source reconciliation.** The requested KetraCopy project-wide Draft 1.0 was not found in the public KetraCopy main tree, available local repository and snapshot, searched preservation locations, or the prior documented source-recovery record. The owner has supplied a reconstructed KetraCopy Project Charter — Draft 1.0 (reconstructed from recorded owner-approved decisions, original approval date stated 2026-12-06, SHA-256: C76225248B7C1B7F9B01C6C98539F871781CAB3D4BC36D523356E1E5CE50E90A) which is accepted as the reference baseline per OD-001 resolution. The authenticated KetraCopy S10 stage charter and general workflow remain supplementary references. They inform only the expressly labeled adaptations in the supporting inheritance matrix. No provision in this charter is represented as verified inheritance from an independently authenticated historical document.

**Drafting is not adoption.** This document creates no authorization for implementation, reverse engineering, T4 Session 2, roadmap reorganization, publication, release, or risk acceptance. Existing binding decisions remain in force. If this draft is later approved, it will govern prospectively within its terms and will not silently override more specific binding decisions or rewrite history.

---

## 1. Project identity, purpose, and vision

### 1.1 Identity and purpose

ClearFile is a clean-room, demonstration US federal tax-return prototype. It studies how a simplified TurboTax-class interview, calculation, persistence, interoperability, and review flow can be implemented reproducibly across desktop, mobile, and web environments.

ClearFile is not IRS-authorized, cannot e-file, and must not be used to prepare or file a real tax return. It is not affiliated with Intuit, TurboTax, or the IRS. Its calculation model is deliberately simplified and its user-facing disclosures must preserve those facts.

The project's purposes are to:

1. Study explainable tax-interview and calculation architecture using cited public sources.
2. Preserve user-controlled, durable return data through open, versioned formats and safe import/export paths.
3. Demonstrate correctness-first cross-platform engineering without overstating compatibility or verification.
4. Investigate legacy interoperability only through authorized, provenance-controlled, clean-room methods.
5. Maintain a durable institutional record from which another maintainer or agent can reproduce findings and recover work.

### 1.2 Intended users and use cases

Intended users are developers, researchers, and technically curious users evaluating demonstration software. Intended uses include:

- Exploring a simplified tax interview and its deterministic review findings.
- Inspecting cited TY2025 calculations against synthetic or user-created demonstration data.
- Saving, migrating, importing, and exporting ClearFile return data.
- Importing supported TXF records and inspecting `.tax` containers read-only.
- Evaluating optional, explicitly enabled AI assistance with a user-supplied provider key.
- Studying clean-room architecture and authorized format research.

Real tax preparation, filing, professional advice, production financial-record handling, bypassing password protection, and handling another person's proprietary tax files are not authorized use cases.

### 1.3 Long-term vision

ClearFile's long-term vision is a maintainable, local-first demonstration suite whose behavior is explainable, whose data remains recoverable, and whose platform and research claims never exceed the available evidence. Native and shared-core transitions occur only through their existing gates. Research may inform specifications only after its provenance and evidence are sufficient for the specific decision at hand.

**[OD-004 APPROVED]** ClearFile adopts progressive functional and observable behavioural compatibility with relevant authorized TurboTax reference applications as its long-term strategic ambition. This long-term ambition includes:

- User-facing functional compatibility.
- Observable behavioural compatibility.
- Tax calculation and rule-processing compatibility.
- Interview and workflow compatibility.
- File-format interoperability.
- Data-integrity and recovery behavior.
- Appropriate platform integration.
- Progressive reduction of documented compatibility gaps.

ClearFile shall remain an independently implemented application. Compatibility does not require identical proprietary source code, internal implementation, branding, visual assets or unauthorized proprietary material. Near-complete observable compatibility is a long-term aspiration, not an existing capability claim, immediate implementation commitment or guarantee of feasibility. This decision does not authorize real tax preparation, IRS filing, e-filing, professional tax advice or production use without separately established legal, technical, security and regulatory requirements.

### 1.4 Maintenance objective

The declared product posture is maintenance mode: cited tax-parameter corrections, bug and security fixes with regression evidence, and dependency security maintenance. The completed native epilogue is frozen. The TT program remains governed by its own decisions and closure records. New engine features, platforms, UI features, or research lanes require a new owner directive and the applicable gate.

**[OD-005 APPROVED]** The existing maintenance freeze and applicable ADR-016/017 restrictions are retained as ClearFile's current operational posture. The long-term strategic vision established by OD-004 does not automatically authorize execution of new development or research. Explicitly distinguished:

1. Long-term project vision (OD-004).
2. Current development posture (OD-005): maintenance freeze retained.
3. Authorized workstreams.
4. Research and implementation prerequisites.
5. Future activities requiring owner authorization.

Maintenance mode is a governed and changeable project status, not an immutable long-term charter objective. Any transition out of maintenance mode requires a separate explicit owner directive and compliance with applicable gates.

---

## 2. Scope, environments, non-goals, and success

### 2.1 Capability classes

Every roadmap and release description must distinguish the following classes.

| Class | Repository-supported description |
|---|---|
| Existing shipped product | The Flutter application remains the shipped product on its documented targets. It contains the reference TY2025 engine, interview, persistence, import/export, read-only `.tax` inspection, and opt-in AI cascade. |
| Existing web implementation | The Next.js prototype uses the shared Rust core through WASM. The TypeScript engine and codecs are frozen transition artifacts. The public Flutter Pages demo has its own documented persistence and security-header limitations. |
| Existing shared infrastructure | The std-only Rust core, flat C FFI, fixtures, codecs, verification harnesses, and WASM adapter exist and are verified to the extent recorded in current CI and roadmap records. |
| Native demonstrations | Linux/Slint, Android Views/KMP-shaped, Windows Win32/Direct2D, and macOS Swift/AppKit viewers are unreleased demonstration prototypes, not the shipped native product line. Their named non-verifications remain applicable. |
| Research | TT compatibility work is separately gated research and specification activity. Research completion does not establish implementation or release readiness. |
| Planned or speculative | Any capability not expressly recorded as existing is planned, conditional, or speculative until separately authorized and verified. No iOS native end-state, TY2026 engine, new platform, or T4 implementation is promised. |

### 2.2 Environment claims

- Flutter targets are implementation targets, not proof that every target has a current signed release or runtime verification.
- Web deployment and WASM behavior are verified only through their documented build, parity, and smoke surfaces.
- Native demonstrations retain their recorded limitations, including CI-only status and the macOS interactive-GUI, deployment-floor, architecture, and owner-side-build limitations.
- Build success is not runtime compatibility. Compile-time exclusion is not a substitute for behavioral security testing where behavior is in scope.
- No new environment commitment arises from this charter.

### 2.3 Explicit non-goals unless separately authorized

- Real tax-return preparation, e-filing, or professional tax advice.
- A form-for-form 1040 implementation, state returns, TY2026 parameters, or currently unmodeled forms and schedules.
- Silent expansion beyond the maintenance freeze or an existing gated program.
- Password bypass, brute force, recovery, or opening password-protected files without authorization.
- Decrypted proprietary content, key values outside the one specifically sanctioned implementation boundary, copied expression, trade dress, or proprietary screenshots in project records.
- Treating research evidence as implementation authorization or a charter as retroactive approval.

### 2.4 Definitions of success

Success requires measurable evidence appropriate to the claim:

| Area | Evidence required |
|---|---|
| Calculation correctness | Cited parameters, shared golden fixtures, independent oracle results, differential/property coverage, and honest limitations |
| Data integrity | Round-trip fidelity, version guards, warned migrations, malformed-input behavior, non-destructive defaults, and recovery evidence |
| Privacy and security | Secret scans, transport and disclosure verification, bounded input handling, credential hygiene, and no unsupported local-only claims |
| Compatibility | Exact format/version/platform evidence; no extrapolation from a related target |
| Research | Provenance, stable evidence identifiers, scoped classifications, independent verification, and reproducible artifacts |
| Architecture | ADRs, working interface contracts, boundary tests, and no unapproved architectural replacement |
| Preservation | External checkpoints, cryptographic manifests, read-back verification, and exact recovery instructions |
| Release | Owner authorization, reproducible build evidence, artifact hashes, disclosures, licensing checks, and independent release verification |

This charter does not declare any of these success criteria newly satisfied.

---

## 3. Foundational engineering principles

1. **Correctness before expansion.** Establish specifications, acceptance criteria, and verification before dependent features begin.
2. **Data integrity first.** Prefer non-destructive operation, bounded writes, atomic replacement where appropriate, deterministic failure, and tested recovery.
3. **Security and privacy by design.** Minimize collection and exposure, keep data local unless the user explicitly enables a disclosed remote operation, and treat unexpected writes or network activity as defects.
4. **Reliability and recoverability.** Interrupted operations, malformed input, resource limits, and tool failures must leave a safe state and a documented recovery path.
5. **Evidence-driven engineering.** Distinguish observed facts, reproduced results, inference, unknowns, contradictions, and unavailable verification. Never convert a bounded search into global proof.
6. **Maintainability and modularity.** Keep calculation, format knowledge, persistence, interfaces, platform integration, and research tooling within their recorded boundaries.
7. **Resource efficiency.** Bound input sizes and resource use where required, measure against reproducible baselines, and avoid unsupported optimization claims.
8. **Accessibility and usability.** Preserve keyboard operation, readability, understandable errors, platform conventions, and accessible original information architecture. Verify the relevant surface rather than assuming it.
9. **Dependency restraint.** Minimize dependencies where practical. New dependencies require provenance, licensing, maintenance-cost, security, and verification review. The std-only Rust core posture changes only through its recorded mechanism.
10. **Avoid unnecessary complexity.** Do not introduce layers, repositories, services, or abstractions without a demonstrated need and an ADR where significant.
11. **Reproducible development and verification.** Pin relevant tools and inputs, preserve commands and results, and distinguish reproducible evidence from environment-specific observation.
12. **Explicit uncertainty.** Unknown, blocked, not tested, and insufficient evidence are valid outcomes and must not be hidden to obtain closure.

*ClearFile's 12 principles subsume KetraCopy's 8 architectural priorities (correctness/integrity, performance, reliability, maintainability, testability, portability, separation of concerns, extensibility) and add security, privacy, accessibility, dependency restraint, and explicit uncertainty.*

---

## 4. Architecture and technical governance

### 4.1 Existing commitments

The charter recognizes, rather than replaces, these commitments:

- Flutter/Dart is the reference application and calculation reference.
- The Next.js application consumes the Rust core through WASM; TypeScript engine/codecs are frozen transition artifacts.
- The shared Rust core is deterministic, offline, fixture-verifiable, and std-only under its current assertion. AI, filesystem/persistence I/O, and UI remain outside its recorded core boundary.
- `core-ffi` exposes the recorded flat C ABI. Platform shells must not grow duplicate engine logic.
- Native demonstrations remain separate from the shipped Flutter product until a platform-specific GA decision is made through the applicable governance process.
- The versioned `.clearfile.json` envelope, warned migration behavior, sealed import outcomes, TXF profile, and read-only `.tax` inspection contracts remain binding.
- Material You uses the recorded seed-derived design while preserving OS-idiomatic behavior and ClearFile's own expression.

### 4.2 Architecture ownership and changes

The project owner holds architectural decision authority. Agents may investigate and recommend but may not silently replace a pinned stack, interface, format, dependency posture, platform target, or verification contract.

Significant changes require:

1. A problem statement and evidence of the limitation being addressed.
2. Affected components and compatibility analysis.
3. Alternatives, including the smallest adequate change.
4. Security, privacy, licensing, data-loss, and maintenance impacts.
5. Measurable acceptance and rollback criteria.
6. An ADR and the required independent review/owner approval.
7. Updates to canonical memory and roadmap records after approval, without rewriting history.

### 4.3 Boundaries and interface contracts

- Keep parsing, transformation, calculation, persistence, presentation, network transport, and proprietary research artifacts separated.
- Interface changes must specify input limits, ownership/lifetime rules, error semantics, versioning, and compatibility behavior.
- Preserve the single composed load-and-compute pipeline and the flat C ABI unless an approved ADR changes them.
- Keep the core free of hidden filesystem, network, UI, credential, or platform side effects.
- Fail at the appropriate boundary with actionable, non-sensitive errors; do not convert malformed input into guessed data.
- Isolate failures so a malformed file, unavailable provider, or unsupported target cannot corrupt unrelated state.

### 4.4 File formats and compatibility

- The envelope schema, application semver, package versions, and per-crate versions are separate version planes.
- Readers must refuse unsupported versions rather than guess. Migrations must preserve documented warnings and loss behavior.
- New formats or codecs require a specification first, provenance, malicious-input tests, round-trip requirements, and an explicit compatibility declaration.
- Backward compatibility claims must identify the exact reader, writer, schema, platform, and tested vintage.

### 4.5 Technical debt and dependencies

`harness/memory/DEBT.md` remains the canonical technical-debt/risk register. Debt must not be duplicated into a competing register. Dependency selection must consider necessity, pinned provenance, license compatibility, security posture, resource cost, maintenance burden, and removal feasibility.

### 4.6 KetraCopy core responsibility mapping

The KetraCopy charter defines core responsibilities for a file-transfer application. ClearFile's core has different but analogous responsibilities:

| KetraCopy core responsibility | ClearFile core equivalent |
|---|---|
| File-transfer execution | Tax calculation execution |
| Transfer scheduling and queue management | Calculation pipeline orchestration |
| Data-integrity verification | Calculation result verification (golden fixtures, oracle) |
| Hashing and checksum operations | Golden fixture hashing, envelope integrity |
| Configuration management | Tax-year parameter management, user settings |
| Error handling and recovery | Calculation error handling, malformed-input recovery |
| Shared application behavior | Shared calculation behavior, format codecs, palette |

---

## 5. Data integrity, security, and privacy

### 5.1 Data-protection defaults

- Original input files are non-destructive by default.
- Destructive or overwriting operations require explicit authorization within the governing execution and, where user-facing, clear informed confirmation.
- Parsed and transformed data must be validated before use. Incomplete, corrupt, oversized, or unsupported inputs must produce deterministic outcomes.
- Interrupted writes must not silently destroy the last known-good state. Use bounded temporary output and tested replacement/recovery where relevant.
- Production/user data must remain separate from synthetic fixtures and research corpora. Expected values must never be manufactured from the implementation being tested.

### 5.2 Sensitive data and credentials

- Do not place real personal tax data, credentials, API keys, password material, decrypted content, or proprietary binaries in publication-bound files, logs, issues, diagnostics, test fixtures, or checkpoints.
- BYO AI keys remain subject to the existing disclosed at-rest and transport posture; this charter does not claim secure-storage compliance that is not implemented.
- Password attempts, wrong-password values, decrypted payloads, and sensitive derived values must not be logged.
- Temporary files must be access-restricted, bounded, and removed when no longer needed. Preservation packages must minimize proprietary and sensitive content and document deliberate exclusions.
- Remote AI features remain opt-in as recorded. Their actual de-identification and auto-fill exceptions must remain accurately disclosed.

### 5.3 Vulnerability handling and publication

`SECURITY.md` is the canonical vulnerability-reporting policy. Use private vulnerability reporting for suspected exploitable issues. Do not invent response-time commitments or disclose exploit details prematurely.

Security review covers code, CI/release supply chains, local persistence, optional AI transport, and research publication channels. GPL-3.0-only and third-party notices must remain accurate. Proprietary research artifacts are not redistributed merely because a preservation or recovery need exists.

---

## 6. Research and reverse-engineering governance

### 6.1 Authorization and source control

`docs/reverse-engineering-protocol.md`, ADR-012, ADR-019, ADR-020, applicable gate conditions, and specific closure decisions govern research. This charter supplements them and does not relax them.

Every research execution requires:

1. An authorized question, scope, targets, methods, venue, budget, and stop conditions.
2. Provenance for every target and tool, including ownership/license posture and integrity evidence where available.
3. Legal/compliance review appropriate to jurisdiction and distribution risk. No agent statement is legal clearance.
4. Separation of raw proprietary material from publication-bound notes and implementation specifications.
5. Resource limits, preservation checkpoints, and an explicit closure disposition.

Work on owner-authorized materials only. Prefer safe public bridges such as TXF/PDF when the goal is data rather than format knowledge. Do not circumvent restrictions merely because they are technically approachable.

### 6.2 Evidence classes and scope

Research records must preserve the distinction between:

- **Directly observed behavior** — an identified artifact or observed operation is directly inspected.
- **Reproduced experimental results** — an experiment and its result are independently repeatable under recorded conditions.
- **Static-analysis findings** — evidence derived without executing the target.
- **Dynamic-analysis findings** — evidence derived from execution or instrumentation.
- **Inferred relationships** — a reasoned interpretation that does not itself establish direct data flow or causation.
- **Unverified hypotheses** — possible explanations awaiting evidence.
- **Contradicted findings** — claims disproved by identified evidence, retained as history.
- **Insufficient evidence** — the available evidence cannot support the required conclusion.
- **Unknown** — the relevant fact was not established within the authorized scope.

Confidence labels do not substitute for these classes. Absence of evidence is not automatically evidence of absence. Shared primitives, constants, object layouts, function names, or infrastructure do not alone prove shared data flow, equivalent behavior, or cryptographic dependency.

### 6.3 Traceability and correction

Every substantive research claim must cite an evidence identifier, artifact, address/offset, experiment, or primary source as appropriate. Evidence identifiers are stable and are never renumbered to conceal error.

Corrections must identify the original record, superseded assertion, corrective evidence, corrected interpretation, effective status, and dependent-decision impact. Contradictory and superseded records remain available for audit. Independent verification is required where the finding gates a consequential decision.

### 6.4 Stop, closure, and transition rules

Stop research when authorization expires, a legal/integrity boundary is reached, the evidence cannot support the required conclusion, resources are exhausted, or the governing stop condition occurs. Record partial results honestly.

Research completion, evidence sufficiency, implementation readiness, and release readiness are separate dispositions. Reopening a closed investigation requires explicit authorization through the applicable governance process. Implementation uses clean specifications derived from admissible evidence, not raw proprietary output.

### 6.5 Binding T4 closure

The following remains unchanged:

| Item | Binding status |
|---|---|
| T4 Session 1 | **COMPLETE** |
| Overall T4 readiness | **CONDITIONALLY READY** |
| T4 Session 2 | **NOT AUTHORIZED** |
| D1 | **A** — further credential-provenance investigation required |
| D3 | **C** — targeted research authorized and performed |
| D4 | **UNSATISFIED** |
| Verification-to-decryption relationship | **INSUFFICIENT EVIDENCE** |
| Bounded-risk acceptance | **NOT AUTHORIZED** |
| Archive verification | **VERIFIED** |

D4 requires demonstration of the relationship between password verification and `.tax` content decryption. Administrative closure does not satisfy it. No shared primitive or failed bounded search may be used to infer either dependence or independence. Execution 12, Execution 13, the subsequent archive verification, and corrections E64–E73 are canonical records and must be preserved with historical identifiers.

Any change to this table requires a separate explicit governance process. This charter is not that process.

### 6.6 Experiment documentation template (from KetraCopy §10)

For new research experiments, the following 12-field record shall be completed:

1. Unique experiment identifier.
2. Research question.
3. Hypothesis.
4. Reference application and version.
5. Experimental environment.
6. Experimental procedure.
7. Expected observations.
8. Actual results.
9. Supporting evidence.
10. Conclusions.
11. Limitations and uncertainties.
12. Implications for independent implementation.

This template supplements, but does not replace, ClearFile's existing evidence classification and traceability requirements (§6.2, §6.3).

---

## 7. Project lifecycle and roadmap governance

### 7.1 Hierarchy

Where compatible with existing records, use:

**Project → Phase → Stage → Execution → Task**

Existing stage identifiers, TT program lanes, epilogue stages, execution numbers, and historical references remain stable. The hierarchy is an administrative mapping, not permission to reorganize the roadmap or bypass gates.

### 7.2 Required execution definition

Every substantial phase, stage, or execution must define:

- Objective and authorized scope.
- Entry criteria and dependencies.
- Deliverables and acceptance criteria.
- Verification procedures and required independent review.
- Exit and stop conditions.
- Risks, escalation path, and owner decisions.
- Preservation checkpoints and recovery state.

Acceptance criteria must be measurable and identify the required artifact, command, inspection, or review. An unavailable prerequisite is BLOCKED or NOT TESTED, not PASS.

### 7.3 Completion categories

Distinguish:

1. **Research completion** — the authorized research scope ended and results are recorded.
2. **Implementation completion** — the authorized code/specification changes exist.
3. **Verification completion** — required checks were executed and their outcomes recorded.
4. **Administrative closure** — records and disposition are finalized.
5. **Release readiness** — every applicable release requirement and owner authorization is satisfied.

No category automatically proves another. A conditionally ready or closed research lane does not authorize implementation.

### 7.4 Gates and roadmap changes

`harness/WORKFLOW.md` and `harness/memory/ROADMAP.md` govern stage sequencing and independent adversarial review. Gate depth may be scoped only as those records permit; reviewer independence and verdict honesty are not negotiable.

Substantive roadmap changes require the applicable owner/gate process. Administrative corrections should be append-only or clearly marked and must not retroactively reclassify historical executions. Roadmap gaps are handled through recommendations, not silent scope expansion.

---

## 8. Governance and decision authority

### 8.1 Authority

The project owner decides authorization, scope changes, architecture settlements, risk acceptance, exceptions, publication, release, and charter adoption/amendment. Technical and architectural recommendations require evidence and, where significant, an ADR and independent review.

Agents may perform only the authorized execution. They must not infer approval from silence, prior unrelated approvals, technical feasibility, convenience, a successful draft, or a passing test.

### 8.2 Decision classes

Records must distinguish:

- **Recommendation** — proposed action; not binding.
- **Draft decision** — under review; not approved.
- **Approved decision** — explicitly authorized by the appropriate authority.
- **Binding decision** — an approved decision whose scope and conditions remain in force.

Decision identifiers and ADR numbering must remain stable. `harness/memory/DECISIONS.md` is the canonical ADR record; `harness/memory/DEBT.md` is the canonical debt/risk register. Charter-scoped decision supplements must not become competing registers.

### 8.3 Exceptions and risk acceptance

An exception or waiver must identify the exact requirement, scope, duration, evidence, residual risk, approving authority, and review/exit conditions. It must not rewrite the underlying evidence or be generalized to unrelated work.

Existing specific restrictions remain controlling. In particular, no general owner-approval clause in this charter can waive T4 D4 or authorize bounded-risk acceptance outside the required separate governance process.

### 8.4 Conflicts and stop-work

When records conflict:

1. Preserve every relevant record and identify the conflict.
2. Apply the more specific binding decision to its specific scope.
3. Do not infer repeal from age, silence, or an unrelated newer document.
4. Escalate unresolved material conflicts to the owner/gate.
5. Stop the affected activity when proceeding could violate a binding constraint or destroy evidence.

A charter governs general gaps; it does not silently invalidate specific ADRs, gate conditions, research closures, or technical acceptance criteria.

---

## 9. Quality assurance and verification

### 9.1 Required risk-appropriate coverage

Verification may include unit, integration, regression, format compatibility, data-integrity, corruption/malformed-input, security, failure-recovery, platform, performance/resource, reproducible-build, and independent checks. The required set is determined by the affected behavior and existing acceptance criteria.

Golden fixtures remain authoritative for their intended contract. Differential and property tests supplement rather than replace independently sourced expected values. Test environments and platform limitations must be named.

### 9.2 Result classifications

Use exactly the applicable classification:

- **PASS** — the required check ran and met its acceptance criterion.
- **FAIL** — the check ran and did not meet it.
- **BLOCKED** — a prerequisite or governance boundary prevented execution.
- **NOT TESTED** — the check was not run.
- **INSUFFICIENT EVIDENCE** — results do not support the required conclusion.
- **NOT APPLICABLE** — accompanied by a scope justification.

An unavailable environment is not PASS. A failed result cannot be reclassified without supporting evidence. Test changes must not be used to conceal a defect.

### 9.3 Historical T4 failures

The following remain preserved as **FAILURE — CAUSE UNKNOWN** and are not retried by charter-governance work:

- Entropy test: expected return code 3, observed return code 0.
- Harness failure: WSL `E_OUTOFMEMORY`.

Environmental or pre-existing explanations remain unverified without adequate diagnostics and a valid baseline.

### 9.4 Independent verification

Consequential claims require independent verification proportionate to risk. If an independent reviewer is genuinely unavailable, a structured self-review may document the evidence but must be labeled as such and must not be represented as independent consensus.

*ClearFile's 4-role adversarial panel (ADV-SEC, ADV-LEGAL, ADV-ENG, ADV-PROD) subsumes KetraCopy's independent review requirement.*

---

## 10. Evidence and documentation governance

### 10.1 Canonical locations

| Record | Canonical location/responsibility |
|---|---|
| Proposed project charter | `PROJECT_CHARTER.md`; Draft 1.2 pending owner approval |
| Charter adoption support | `docs/governance/`; source, alignment, adoption, verification, and execution package |
| Roadmap | `harness/memory/ROADMAP.md` |
| Engineering memory | `PROJECT_MEMORY.md`, subordinate to governance memory |
| Governance/session state | `harness/memory/STATE.md` and append-only `SESSION_LOG.md` |
| Decisions | `harness/memory/DECISIONS.md` and recorded owner/gate decisions |
| Debt and risk | `harness/memory/DEBT.md` |
| Architecture/formats | ADRs, `docs/engine.md`, `docs/return-format.md`, and `docs/formats/` |
| Research protocol/evidence | `docs/reverse-engineering-protocol.md` and `docs/re-research/` |
| Independent reviews | `harness/adversarial/reports/` and `CONSENSUS.md` |
| Acceptance/verification | Existing verification contracts, execution records, and CI evidence |
| Historical preservation | Execution-specific external checkpoints and existing archival manifests |
| Releases | GitHub release records and their authorized artifacts/checksums |

No new roadmap, project memory, ADR collection, or risk register is created by this charter package.

### 10.2 Precedence and conflict resolution

Specific binding decisions control their specific scope. General charter language fills gaps and must yield to specific ADRs, gate conditions, acceptance criteria, and research closures. Later records do not automatically repeal earlier ones; the authority, specificity, and explicit supersession language matter.

Unresolved conflicts are logged and escalated. Historical records are not silently edited to manufacture agreement.

### 10.3 Corrections and archives

Corrections must preserve the original record and identify:

1. The original record and stable identifier.
2. The incorrect or superseded assertion.
3. Supporting corrective evidence.
4. The corrected interpretation.
5. Effective status and dependent-decision impact.

Append-only correction is preferred for evidence and historical reports. Do not delete, renumber, or duplicate evidence merely to improve presentation. Do not create competing authoritative documents unnecessarily.

---

## 11. Sandbox resilience and preservation

Every substantial execution must follow this preservation sequence where applicable:

1. Verify repository identity, root, remote, branch, HEAD, Git metadata, and working-tree state.
2. Detect recycling, nested/parent-repository hazards, missing dependencies, and unexpected environment changes.
3. Create an early checkpoint outside volatile working directories where possible.
4. Preserve tracked and untracked work without staging or deleting it, including relevant binary-capable diffs and status.
5. Preserve execution state, research evidence, archival manifests, and supporting public provenance with deliberate sensitive/proprietary exclusions.
6. Generate cryptographic hashes for checkpoint artifacts.
7. Verify persistence by reading artifacts back and testing archive integrity.
8. Record exact non-destructive recovery instructions and remaining work.
9. Create additional checkpoints at meaningful milestones and before risky transitions.
10. Verify final preservation before completion.

Recovery must begin by revalidating repository identity and comparing current state. Never bulk-restore over newer work or assume a checkpoint authorizes a destructive reset. Missing Git metadata must not cause operations to fall through to a parent repository.

Local preservation, committed work, pushed work, public distribution, and official release are separate states. GitHub is not automatically an authorized or sufficient backup channel. When commits/pushes are prohibited, a verified local external checkpoint is the preservation mechanism and no publication occurs.

---

## 12. Version control and publication governance

- Branch, commit, tag, pull-request, merge, and release actions require the applicable authorization and repository-state verification.
- Commits must be scoped and accurately described; unrelated dirty-tree content must not be swept in automatically.
- Existing untracked research/status/helper files must be preserved and explicitly evaluated, never silently staged or deleted.
- Independent review and required checks must pass before merge where required. The owner retains merge/release authority unless a binding rule says otherwise.
- Secret, proprietary-binary, license, and content scans apply before publication. CI actions remain pinned and least-privileged under current policy.
- Third-party binaries and research artifacts remain subject to ADR-012's allow-list and corpus restrictions.
- History must not be rewritten for convenience. Any exceptional history operation requires a separate explicit process and preservation of affected evidence.
- Publication requires an authorized destination and content review. A local checkpoint is not consent to upload it.

---

## 13. Release governance

Release readiness requires, as applicable:

1. Explicit owner release authorization and an identified version/commit.
2. Satisfaction of existing technical and research gates without implied waiver.
3. Reproducible build evidence and tag/commit identity verification.
4. Complete artifact integrity records and independent spot verification.
5. Security, licensing, third-party notice, secret-scan, and redistribution review.
6. Data-integrity and regression evidence appropriate to the release delta.
7. Known-issue, demonstration, platform, privacy, and compatibility disclosures.
8. Rollback and recovery procedures and support documentation.
9. Independent release verification and recorded residual risks.

Versioning must respect application semver, envelope schema, package versions, and per-crate version planes. A native GA triggers the existing version rule; research or drafting alone does not. Release blockers cannot be reclassified by schedule pressure.

This execution does not declare ClearFile release-ready and does not prepare a release.

### 13.1 KetraCopy milestone mapping

| KetraCopy milestone | ClearFile equivalent |
|---|---|
| Milestone 1: Foundation | Stage 0 (harness bootstrap), Stage 1 (hardening) |
| Milestone 2: Core functionality | Stage 1 (hardening), Stage 3 (parity/bridges) |
| Milestone 3: Integrity/recovery | Stage 3 (parity/bridges: TXF, .tax inspection) |
| Milestone 4: Advanced functionality/optimization | N1 (Rust core calc engine), N2–N5 (native demos) |
| Milestone 5: Platform integration | N2–N5 (Linux/Slint, Android/KMP, Windows/Win32, macOS/Swift) |
| Milestone 6: Compatibility maturity | **CONFLICT (OD-005)** — ClearFile maintenance freeze vs progressive compatibility |

**[OD-005 APPROVED]** Milestone 6 conflict: KetraCopy Milestone 6 targets "compatibility maturity — address remaining gaps, approach near-complete observable compatibility." ClearFile ADR-016/017 maintenance freeze and §1.4 maintenance mode conflict with this objective. OD-005 resolves: maintenance freeze retained as current posture; long-term vision (OD-004) does not authorize immediate execution.

---

## 14. Long-term maintenance and sustainability

- Monitor dependencies and security advisories; apply reviewed, pinned updates with regression evidence.
- Preserve the zero-dependency Rust-core assertion and its recorded upgrade trigger.
- Re-run appropriate golden, differential, property, migration, malformed-input, and platform checks after relevant changes.
- Review technical debt and architecture at meaningful changes rather than allowing undocumented drift.
- Maintain file-format versions, migration warnings, provenance, and backward-compatibility evidence.
- Keep canonical documentation synchronized through clear administrative corrections while preserving history.
- Preserve research corpora provenance, tools, evidence identifiers, closure dispositions, and reacquisition instructions without publishing prohibited artifacts.
- Maintain institutional knowledge in the canonical memory and session records so future agents can resume safely.
- Use preservation checkpoints and small, reviewable changes to sustain a single-maintainer project rather than unnecessary architectural growth.

---

## 15. Governance and decision authority

The project owner decides authorization, scope changes, architecture settlements, risk acceptance, exceptions, publication, release, and charter adoption/amendment. Technical and architectural recommendations require evidence and, where significant, an ADR and independent review.

Agents may perform only the authorized execution. They must not infer approval from silence, prior unrelated approvals, technical feasibility, convenience, a successful draft, or a passing test.

### 15.1 Authority

The project owner decides authorization, scope changes, architecture settlements, risk acceptance, exceptions, publication, release, and charter adoption/amendment. Technical and architectural recommendations require evidence and, where significant, an ADR and independent review.

Agents may perform only the authorized execution. They must not infer approval from silence, prior unrelated approvals, technical feasibility, convenience, a successful draft, or a passing test.

### 15.2 Decision classes

Records must distinguish:

- **Recommendation** — proposed action; not binding.
- **Draft decision** — under review; not approved.
- **Approved decision** — explicitly authorized by the appropriate authority.
- **Binding decision** — an approved decision whose scope and conditions remain in force.

Decision identifiers and ADR numbering must remain stable. `harness/memory/DECISIONS.md` is the canonical ADR record; `harness/memory/DEBT.md` is the canonical debt/risk register. Charter-scoped decision supplements must not become competing registers.

### 15.3 Exceptions and risk acceptance

An exception or waiver must identify the exact requirement, scope, duration, evidence, residual risk, approving authority, and review/exit conditions. It must not rewrite the underlying evidence or be generalized to unrelated work.

Existing specific restrictions remain controlling. In particular, no general owner-approval clause in this charter can waive T4 D4 or authorize bounded-risk acceptance outside the required separate governance process.

### 15.4 Conflicts and stop-work

When records conflict:

1. Preserve every relevant record and identify the conflict.
2. Apply the more specific binding decision to its specific scope.
3. Do not infer repeal from age, silence, or an unrelated newer document.
4. Escalate unresolved material conflicts to the owner/gate.
5. Stop the affected activity when proceeding could violate a binding constraint or destroy evidence.

A charter governs general gaps; it does not silently invalidate specific ADRs, gate conditions, research closures, or technical acceptance criteria.

---

## 16. Release governance

Release readiness requires, as applicable:

1. Explicit owner release authorization and an identified version/commit.
2. Satisfaction of existing technical and research gates without implied waiver.
3. Reproducible build evidence and tag/commit identity verification.
4. Complete artifact integrity records and independent spot verification.
5. Security, licensing, third-party notice, secret-scan, and redistribution review.
6. Data-integrity and regression evidence appropriate to the release delta.
7. Known-issue, demonstration, platform, privacy, and compatibility disclosures.
8. Rollback and recovery procedures and support documentation.
9. Independent release verification and recorded residual risks.

Versioning must respect application semver, envelope schema, package versions, and per-crate version planes. A native GA triggers the existing version rule; research or drafting alone does not. Release blockers cannot be reclassified by schedule pressure.

This execution does not declare ClearFile release-ready and does not prepare a release.

---

## 17. Long-term maintenance and sustainability

- Monitor dependencies and security advisories; apply reviewed, pinned updates with regression evidence.
- Preserve the zero-dependency Rust-core assertion and its recorded upgrade trigger.
- Re-run appropriate golden, differential, property, migration, malformed-input, and platform checks after relevant changes.
- Review technical debt and architecture at meaningful changes rather than allowing undocumented drift.
- Maintain file-format versions, migration warnings, provenance, and backward-compatibility evidence.
- Keep canonical documentation synchronized through clear administrative corrections while preserving history.
- Preserve research corpora provenance, tools, evidence identifiers, closure dispositions, and reacquisition instructions without publishing prohibited artifacts.
- Maintain institutional knowledge in the canonical memory and session records so future agents can resume safely.
- Use preservation checkpoints and small, reviewable changes to sustain a single-maintainer project rather than unnecessary architectural growth.

---

## 18. Charter authority and amendment

### 18.1 Draft status

Draft 1.2 remains provisional and unapproved until the owner explicitly approves a charter text and records its effective status. Completing this package is not adoption. OD-001 is resolved; OD-004, OD-005, OD-006 are approved; OD-002, OD-003 remain pending.

### 18.2 Approval and effective date

Formal adoption requires:

1. The authoritative KetraCopy Draft 1.0 and provenance, or an explicit owner-selected alternate reference baseline. (OD-001 resolved: owner-supplied reconstructed charter accepted as reference baseline.)
2. Completion of the corresponding inheritance review. (Completed: `docs/governance/INHERITANCE_MATRIX.md`)
3. Resolution or explicit acceptance of registered governance conflicts. (CF-001 through CF-005 recorded; OD-004, OD-005, OD-006 approved)
4. Independent review where available, with any unavailable review disclosed.
5. An explicit owner approval record identifying the approved version and effective date.

### 18.3 Amendments and urgent exceptions

Amendments require a documented proposal, impact/conflict assessment, independent review appropriate to scope, and explicit owner approval. Version and approval history must remain traceable.

Urgent exceptions require the same authority identification as other exceptions, a narrow scope and duration, preservation of evidence, and prompt retrospective review. Urgency does not authorize hidden changes to technical acceptance criteria or historical evidence.

### 18.4 Review triggers

Review the charter after material architecture changes, new product/research lanes, governance conflicts, significant security/privacy incidents, release-model changes, source-charter recovery, or evidence that a provision is unworkable. Review does not itself authorize amendment.

---

## Appendix A — Prospective application

This charter applies prospectively after approval. Historical executions are not retroactively reclassified merely because they predate it. Existing active processes require only the reconciliation recorded in the adoption package, and substantive roadmap amendments remain proposals until separately approved.

## Appendix B — Execution boundary for Draft 1.2

Drafting this charter authorized governance analysis and documentation only. It did not authorize reverse engineering, reopening T4 Session 1, starting T4 Session 2, product implementation, retrying historical failed validation commands, modifying original binaries or research fixtures, changing acceptance criteria, committing, pushing, merging, publishing, or releasing.

## Appendix C — Outstanding owner decisions

| ID | Decision | Description | Status |
|---|---|---|---|
| OD-001 | **RESOLVED** | Reference baseline: owner accepted supplied reconstructed KetraCopy charter as reference baseline (2026-12-09); provenance: owner-supplied reconstructed charter; original approval date stated 2026-12-06; SHA-256: C76225248B7C1B7F9B01C6C98539F871781CAB3D4BC36D523356E1E5CE50E90A | **RESOLVED** |
| OD-002 | PENDING | Charter disposition: approve, request changes, or defer ClearFile Project Charter — Draft 1.2 | **PENDING** |
| OD-003 | PENDING | Administrative roadmap/memory synchronization | **PENDING** |
| OD-004 | **APPROVED** | Long-term compatibility ambition: adopt progressive functional/behavioural compatibility with TurboTax references as long-term strategic ambition | **APPROVED** |
| OD-005 | **APPROVED** | Maintenance freeze retained: retain ADR-016/017 maintenance freeze as current posture; long-term vision (OD-004) does not authorize immediate execution | **APPROVED** |
| OD-006 | **APPROVED** | Licensing: retain GPL-3.0-only; KetraCopy's Apache 2.0 is project-specific and not inherited | **APPROVED** |

## Appendix D — Conflict register

| Conflict ID | Source provision | ClearFile binding decision | Resolution |
|---|---|---|---|
| CF-001 | KetraCopy §3: "progressively approach near-complete observable compatibility" | ClearFile §1.4 maintenance mode; ADR-016/017 freeze | **RESOLVED** — OD-004/OD-005 distinguish long-term vision from current posture |
| CF-002 | KetraCopy §3.3: "progressively address advanced functionality... near-complete observable compatibility" | ClearFile §1.4 maintenance mode | **RESOLVED** — same as CF-001 |
| CF-003 | KetraCopy §13 Milestone 6: "address remaining gaps, progressively approach near-complete observable compatibility" | ClearFile ADR-016/017 maintenance freeze | **RESOLVED** — same as CF-001 |
| CF-004 | KetraCopy §3: "shall progressively approach near-complete observable compatibility" | ClearFile §1.4: "declared product posture is maintenance mode" | **RESOLVED** — same as CF-001 |
| CF-005 | KetraCopy §12: Apache License 2.0 | ClearFile GPL-3.0-only (LICENSE, ADR-017) | **RESOLVED** — OD-006 retains GPL-3.0-only; CF-005 reclassified as CLEARFILE-SPECIFIC REPLACEMENT |

---

## Appendix E — F-001 Discrepancy Resolution

**F-001 — Inheritance count discrepancy resolved**

Previous summary claimed 135 provisions (0+58+52+12+2+5+6=135). Actual unique provisions: 78.

| Previous Summary | Actual Count | Discrepancy |
|---|---|---|
| INHERIT UNCHANGED: 0 | 0 | ✓ |
| INHERIT WITH ADAPTATION: 58 | 29 | -29 (duplicates removed) |
| ALREADY SATISFIED: 52 | 41 | -11 (duplicates removed) |
| CLEARFILE-SPECIFIC REPLACEMENT: 12 | 4 | -8 (duplicates removed) |
| NOT APPLICABLE: 2 | 0 | -2 (not present in actual data) |
| CONFLICT: 5 | 4 | -1 (CF-001 to CF-004 same conflict) |
| REQUIRES OWNER DECISION: 6 | 0 | -6 (OD-004/005/006 resolved) |

**Total: 78 unique provisions** (previous summary claimed 135; difference of 57 due to duplicate entries and incorrect summary)

---

## Appendix F — Discrepancy Investigation Summary

| ID | Finding | Disposition |
|---|---|---|
| F-001 | Inheritance count discrepancy (135 claimed vs 78 actual) | Resolved: corrected matrix with deduplicated counts |
| F-002 | OD-004 and OD-005 overlap | Resolved: OD-004 = long-term vision; OD-005 = current posture; distinct but related |
| F-003 | Licensing conflict classification | Resolved: CF-005 reclassified as CLEARFILE-SPECIFIC REPLACEMENT; OD-006 approved |
| F-004 | Independent verification evidence | Classified: no independent reviewer reports exist; previous "independent review" was structured self-review |
| F-005 | File inventory duplication | Resolved: distinguished created/modified/preserved/untracked files |
| F-006 | Historical untracked-file count increase | Investigated: KETRACOPY_PROJECT_CHARTER_DRAFT_1_0.md added as supplied reference |
| F-007 | Verification classification | Reconciled: `scan_hex_guard.sh` wrapper BLOCKED (WSL resource error); native policy-equivalent scan PASS |
| F-008 | Preservation verification | Verified: all three checkpoints readable, manifests intact, recovery instructions present |

---

**End of ClearFile Project Charter — Draft 1.2**