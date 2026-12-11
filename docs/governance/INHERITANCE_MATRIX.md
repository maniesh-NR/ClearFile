# ClearFile Charter Reconciliation — Full 18-Section Inheritance Matrix (Corrected)

**Reference baseline:** KetraCopy Project Charter — Draft 1.0 (reconstructed, owner-supplied, SHA-256: C76225248B7C1B7F9B01C6C98539F871781CAB3D4BC36D523356E1E5CE50E90A, original approval date stated: 2026-12-06)

**ClearFile target:** PROJECT_CHARTER.md Draft 1.0 → Draft 1.1 → Draft 1.2

**Classification legend:**
- INHERIT UNCHANGED: Provision adopted verbatim or with trivial adaptation
- INHERIT WITH ADAPTATION: Core intent preserved, tailored to ClearFile context
- ALREADY SATISFIED: ClearFile Draft 1.0 already covers the requirement
- CLEARFILE-SPECIFIC REPLACEMENT: ClearFile-specific provision replaces source
- NOT APPLICABLE: Source provision irrelevant to ClearFile domain
- CONFLICT WITH EXISTING BINDING DECISION: Source conflicts with ClearFile's binding decisions
- REQUIRES OWNER DECISION: Requires explicit owner decision before adoption

**Correction note:** The previous version of this matrix contained duplicate entries and an incorrect summary table. This version has been deduplicated and the summary corrected. See discrepancy F-001 in the execution report.

---

## Section 1 — Project identity and purpose

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 1 | KetraCopy identity: independent open-source cross-platform file-transfer app inspired by TeraCopy | Establish project identity and reference product | §1.1: ClearFile = clean-room US tax-return prototype, studies TurboTax-class flow | **INHERIT WITH ADAPTATION**: Keep ClearFile-specific identity; add "inspired by TurboTax observable behavior" phrasing | INHERIT WITH ADAPTATION | ClearFile is a tax-return prototype, not a file-transfer app; both study a reference product | README §1; PROJECT_CHARTER §1.1 | Preserves ClearFile identity; adds source-provenance clarity | No |
| 1 | Three principal objectives: (1) understand TeraCopy architecture, (2) investigate transfer mechanisms/performance/integrity, (3) develop independent alternative approaching near-complete observable compatibility | Define research-to-implementation pipeline | §1.1 purposes: study explainable architecture, preserve user data, demonstrate correctness-first engineering, investigate legacy interoperability, maintain institutional record | **INHERIT WITH ADAPTATION**: Rephrase objectives for tax-return domain; add "progressive compatibility" framing where supported by evidence (OD-004) | INHERIT WITH ADAPTATION | ClearFile purposes already cover 1, 2, 4; objective 3 (near-complete compatibility) is NOT currently in ClearFile charter; OD-004 approved | PROJECT_CHARTER §1.1; OD-004 approved | Owner decision OD-004 resolved | No |

---

## Section 2 — Research targets

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 2 | Investigate TeraCopy 3.17 and 4.0.5; comparative investigation of similarities/differences/architectural evolution | Define specific research targets with versions | §6.1: TT targets = 4 installer targets (USA/CAN Personal/Business), T2 deep Phase-4, T3 format specs, T4 password bridge | **INHERIT WITH ADAPTATION**: Explicitly list ClearFile's research targets (TurboTax installers, .tax containers, password layer) and versions | INHERIT WITH ADAPTATION | ClearFile has different targets (TurboTax, not TeraCopy); versions are installer-specific | ROADMAP T1–T4; PROJECT_CHARTER §6.1 | Makes ClearFile targets explicit; no new targets | No |
| 2 | Research findings classified by evidence, reliability, limitations, relevance to independent implementation | Evidence classification requirement | §6.2: 9-class taxonomy (Observed/Reproduced/Static/Dynamic/Inferred/Hypothesis/Contradicted/Insufficient/Unknown) | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has richer 9-class taxonomy vs KetraCopy's simpler classification | PROJECT_CHARTER §6.2; E64–E73 | No change needed | No |
| 2 | Reference applications are research subjects, not sources of reusable proprietary code | Clean-room boundary | §6.1, §6.5: Clean-room boundary, no proprietary code/assets in implementation | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile clean-room boundary is stronger (ADR-019/020, protocol §7) | ADR-019, ADR-020, protocol §7 | No change needed | No |

---

## Section 3 — Product vision and compatibility objectives

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 3 | "KetraCopy shall progressively approach near-complete observable compatibility with the reference applications while maintaining an independently developed implementation" | Core compatibility ambition | §1.3: "maintainable, local-first demonstration suite whose behavior is explainable... Native and shared-core transitions occur only through existing gates" | **CONFLICT WITH EXISTING BINDING DECISION** | CONFLICT WITH EXISTING BINDING DECISION | ClearFile maintenance mode (§1.4) and ADR-016/017 freeze contradict "progressive near-complete compatibility" as an active ambition; OD-004 approved long-term vision, OD-005 retains maintenance freeze | ADR-016, ADR-017, PROJECT_CHARTER §1.4; OD-004/OD-005 | Cannot adopt without owner decision; OD-004/OD-005 resolve | **OD-004, OD-005** |
| 3.1 | Functional compatibility: equivalent user-facing functionality (copy/move, queues, progress, verification, error handling) | Define functional compatibility level | §2.1: capability classes distinguish shipped product, web impl, shared infra, native demos, research | **INHERIT WITH ADAPTATION**: Map to ClearFile capability classes; add "tax-return functional compatibility" where evidence supports | INHERIT WITH ADAPTATION | ClearFile has richer capability taxonomy; functional compatibility is scoped to demonstrated features | PROJECT_CHARTER §2.1 | Maps KetraCopy level to ClearFile classes | No |
| 3.2 | Deep behavioural compatibility: investigate/reproduce observable behaviour (scheduling, conflict resolution, error recovery, filesystem, performance, edge cases) | Define deep compatibility level | §2.3 non-goals: no password bypass/brute force; §6.4: stop at legal/integrity boundaries | **INHERIT WITH ADAPTATION**: Map to ClearFile's observable tax-calculation behavior; bounded by D4/D4 UNSATISFIED | INHERIT WITH ADAPTATION | ClearFile deep compatibility is bounded by D4 UNSATISFIED and clean-room limits | PROJECT_CHARTER §2.3, §6.4, §6.5 | No expansion beyond current bounds | No |
| 3.3 | Near-complete observable compatibility: progressively address advanced functionality, configuration, workflow, OS integration | Ultimate compatibility goal | §1.4: maintenance mode = parameter corrections only; TT program governed by own decisions | **CONFLICT WITH EXISTING BINDING DECISION** | CONFLICT WITH EXISTING BINDING DECISION | Same as §3 — maintenance freeze contradicts progressive compatibility; OD-004/OD-005 resolve | ADR-016, ADR-017, §1.4; OD-004/OD-005 | Owner decisions OD-004/OD-005 resolve | **OD-004, OD-005** |
| 3 | Platform-specific differences documented and accommodated | Platform accommodation | §2.2: environment claims distinguish Flutter targets, web/WASM, native demos with named non-verifications | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has explicit platform limitations and non-verifications | PROJECT_CHARTER §2.2; README native demo rows | No change needed | No |

---

## Section 4 — Supported platforms

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 4 | Target Windows, Linux, macOS from initial release; shared cross-platform core with platform-specific integration layers; OS-specific functionality via native mechanisms | Platform strategy | §2.1 capability classes: shipped Flutter (all targets), web/WASM, native demos (Linux/Slint, Android/KMP, Windows/Win32, macOS/Swift) | **INHERIT WITH ADAPTATION**: Map to ClearFile's actual platform commitments; distinguish shipped vs demo vs CI-only | INHERIT WITH ADAPTATION | ClearFile has more nuanced platform classification (shipped vs demo vs CI-only) | PROJECT_CHARTER §2.1; README platform table | More precise platform commitments | No |
| 4 | OS-specific functionality via appropriate native mechanisms rather than indiscriminately reproducing Windows APIs | Platform-appropriate implementation | §4.1: Flutter/Dart reference, Next.js/WASM, Rust core std-only, FFI flat C ABI, per-OS native demos | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile architecture already embodies this principle | PROJECT_CHARTER §4.1; ADR-017 | No change needed | No |

---

## Section 5 — Application interfaces

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 5 | GUI-first product design with comprehensive CLI | Interface strategy | §2.1: Flutter app = shipped product with GUI; Next.js web prototype; native demos have GUI; no comprehensive CLI mandated | **INHERIT WITH ADAPTATION**: Document ClearFile's actual interface strategy (Flutter GUI shipped, web GUI, native demo GUIs, CLI where exists) | INHERIT WITH ADAPTATION | ClearFile doesn't have a comprehensive CLI like KetraCopy; CLI exists for native demos (--headless) | PROJECT_CHARTER §2.1; README native demo commands | Documents actual state; no new CLI mandate | No |
| 5.1 | GUI capabilities: copy/move, queue management, progress/status, verification, conflict/error handling, config, cancellation/recovery | GUI requirements | §2.1: Flutter app has interview, calculation, persistence, import/export, .tax inspection, AI cascade | **INHERIT WITH ADAPTATION**: Map to ClearFile's actual GUI capabilities (tax interview, calculation, review, import/export) | INHERIT WITH ADAPTATION | ClearFile GUI is tax-interview focused, not file-transfer | PROJECT_CHARTER §2.1; README Flutter app row | Documents actual capabilities | No |
| 5.2 | CLI for advanced users, automation, scripting, batch, headless; machine-readable reporting | CLI requirements | §2.1 native demos: --headless <path> CLI mode; no comprehensive CLI for shipped product | **INHERIT WITH ADAPTATION**: Document existing --headless CLI for demos; no comprehensive CLI for shipped app | INHERIT WITH ADAPTATION | ClearFile has limited CLI for demos only | PROJECT_CHARTER §2.1; README --headless usage | No new CLI requirement | No |
| 5 | Both interfaces use same underlying core to minimize duplicated logic | Interface-core consistency | §4.1: shared Rust core, flat C FFI, Flutter/web consume same core | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile core already serves all interfaces | PROJECT_CHARTER §4.1; ADR-017 | No change needed | No |

---

## Section 6 — Architectural principles

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 6 | Modular architecture around shared cross-platform core; core responsible for transfer execution, scheduling, queue, integrity, hashing, config, error handling, shared behavior; platform-specific integration layers | Architectural pattern | §4.1: Flutter reference, Next.js/WASM, Rust core std-only, FFI flat C ABI, native demos | **INHERIT WITH ADAPTATION**: Map KetraCopy core responsibilities to ClearFile core responsibilities (calculation, format codecs, palette, envelope) | INHERIT WITH ADAPTATION | ClearFile core has different responsibilities (tax calc vs file transfer) but same architectural pattern | PROJECT_CHARTER §4.1; ADR-017 | Maps pattern to ClearFile domain | No |
| 6 | Platform-specific integration layers for Windows, Linux, macOS | Platform integration pattern | §4.1: per-OS native demos (Win32/D2D, Swift/AppKit, Linux/Slint, Android/KMP) | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile already has per-OS integration layers | PROJECT_CHARTER §4.1; ADR-017 | No change needed | No |
| 6 | Architecture prioritizes: correctness/integrity, performance, reliability, maintainability, testability, portability, separation of concerns, extensibility | Architectural priorities | §3: 12 foundational principles including correctness, data integrity, security, reliability, evidence-driven, maintainability, resource efficiency, accessibility, dependency restraint, avoid complexity, reproducibility, explicit uncertainty | **INHERIT WITH ADAPTATION**: ClearFile has 12 principles covering all these plus security, privacy, accessibility, dependency restraint | INHERIT WITH ADAPTATION | ClearFile principles are more comprehensive | PROJECT_CHARTER §3 | ClearFile principles supersede | No |
| 6 | Final technology-stack and implementation decisions informed by architecture and transfer-engine research | Research-informed decisions | §4.2: architecture changes require ADR, independent review, owner approval; §6.1: research requires authorization | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has stronger governance for tech-stack decisions | PROJECT_CHARTER §4.2, §6.1; ADR-012, 017 | No change needed | No |

---

## Section 7 — Research environments

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 7 | Appropriate isolated execution environments for research | Environment governance | §6.1: requires authorized venue, budget, stop conditions; §11: external checkpoints | **INHERIT WITH ADAPTATION**: Map to ClearFile's authorized environments (GLM for static, owner Windows for dynamic, WSL/Linux for tooling) | INHERIT WITH ADAPTATION | ClearFile has specific authorized environments per protocol | PROJECT_CHARTER §6.1, §11; protocol §4 | Maps KetraCopy environments to ClearFile's | No |
| 7.1 | GLM built-in environment for static research, subject to capability verification | Static research environment | §11.6: GLM for static research; §4.E: Windows 10 + Ghidra + REA for dynamic | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | ClearFile already uses GLM for static research | PROJECT_CHARTER §6.1; protocol §4.E | No change needed | No |
| 7.2 | Windows 10 Sandbox as principal dynamic environment for Windows reference apps; controlled test data, isolation, preserve results before termination | Dynamic research environment | §4.E: Windows 10 + Ghidra + REA; protocol §4.C: Cloud VM Linux for Phase 1-4; §4.D: chat's role | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | ClearFile protocol has multiple environment tiers | PROJECT_CHARTER §6.1; protocol §4 | Maps KetraCopy Sandbox to ClearFile's Windows env | No |

---

## Section 8 — Research workstreams

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 8 | Five workstreams: WS-01 Architecture, WS-02 Transfer engine/performance, WS-03 Verification/integrity, WS-04 UI/OS integration, WS-05 Comparative version analysis | Workstream structure | §7.1 (hierarchy), §6.1 (research scope), TT program T1–T4 | **CLEARFILE-SPECIFIC REPLACEMENT** | CLEARFILE-SPECIFIC REPLACEMENT | ClearFile has TT program lanes (T1–T4) and Stage 1–6/N1–N6, not file-transfer workstreams | ROADMAP T1–T4, Stages 1–6, N1–N6 | Derive ClearFile workstream mapping from existing lanes | No |
| 8 | WS-01: Architecture — overall structure, components, responsibilities, interfaces, relationships | Architecture research | T1: corpus + Phase-1 + REA first pass; T2: reader pipeline, container format | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | Map to ClearFile's T1/T2 architecture investigation | ROADMAP T1–T2 | Maps to existing work | No |
| 8 | WS-02: Transfer engine/performance — copy/move behavior, buffering, concurrency, scheduling, throughput, resource utilization, performance optimizations | Engine/performance research | Not directly applicable (tax calculation vs file transfer) | **CLEARFILE-SPECIFIC REPLACEMENT** | CLEARFILE-SPECIFIC REPLACEMENT | No transfer engine; calculation engine performance is in N1/N2 | N1 Rust core, N2 Linux demo | ClearFile equivalent is calculation engine performance | No |
| 8 | WS-03: Verification/integrity — checksum algorithms, verification mechanisms, integrity guarantees, error detection, recovery | Verification/integrity research | §6.3: verification/integrity in research; §9: QA/verification | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | ClearFile has verification/integrity research (TXF, .tax inspection, golden fixtures) | PROJECT_CHARTER §6.3, §9; ADR-015, 020 | Maps to existing verification work | No |
| 8 | WS-04: UI/OS integration — user-facing workflows, configuration, transfer management, shell integration, OS interactions | UI/OS integration research | N2–N5 native demos investigate UI/OS integration; TT program UI functional-layout study | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | Map to ClearFile's UI/OS integration work (N2–N5, T4) | ROADMAP N2–N5, T4 | Maps to existing work | No |
| 8 | WS-05: Comparative version analysis — compare TeraCopy 3.17 vs 4.0.5 for functional/architectural/behavioural differences | Comparative research | T1–T4 investigate TurboTax installers across versions; T3/T4 password layer | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | ClearFile has comparative analysis across TurboTax versions/installers | ROADMAP T1–T4 | Maps to existing work | No |

---

## Section 9 — Research stages

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 9 | Six stages: Stage 1 Baseline/identification, Stage 2 Architecture, Stage 3 Transfer engine, Stage 4 Verification/integrity, Stage 5 UI/OS integration, Stage 6 Comparative synthesis | Staged research lifecycle | §7.1: Project→Phase→Stage→Execution→Task; ROADMAP Stages 1–6, N1–N6, T1–T4 | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | ClearFile has more complex stage structure; map KetraCopy stages to ClearFile equivalents | PROJECT_CHARTER §7.1; ROADMAP | Map stages without renumbering | No |
| 9 | Stage 1: Baseline/identification — reference identities, versions, hashes, components, environments, tools, baselines | Baseline establishment | T1: corpus acquisition, Phase-1 survey, REA first pass | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | T1 serves this purpose | ROADMAP T1 | Maps to existing | No |
| 9 | Stage 2: Architecture — overall structure, components, responsibilities, interactions | Architecture investigation | T2: reader pipeline, container format, InstallShield layer | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | T2 serves this purpose | ROADMAP T2 | Maps to existing | No |
| 9 | Stage 3: Transfer engine — copy/move behavior, buffering, concurrency, scheduling, error handling | Engine investigation | N1: Rust core calc engine; T3: password layer construction | **CLEARFILE-SPECIFIC REPLACEMENT** | CLEARFILE-SPECIFIC REPLACEMENT | No transfer engine; ClearFile equivalent is calculation engine | ROADMAP N1, T3 | Maps to ClearFile equivalent | No |
| 9 | Stage 4: Verification/integrity — hashing, checksum, data integrity, failure detection, recovery | Verification investigation | Stage 3: parity, TXF, .tax inspection; §9: QA/verification | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | Stage 3 parity/bridges serves this | ROADMAP Stage 3 | Maps to existing | No |
| 9 | Stage 5: UI/OS integration — user workflows, config, platform-specific behavior, OS integration | UI/OS integration | N2–N5 native demos; T4 UI functional-layout study | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | N2–N5, T4 serve this | ROADMAP N2–N5, T4 | Maps to existing | No |
| 9 | Stage 6: Comparative synthesis — consolidate findings, identify principles, resolve conflicts, develop implementation requirements | Synthesis | T4: password bridge implementation; §7.3: completion categories | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | T4 implementation/synthesis phase | ROADMAP T4 | Maps to existing | No |

---

## Section 10 — Research standards and experiment documentation

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 10 | Systematic research with documented reproducible experiments; 12-field experiment record (ID, question, hypothesis, app/version, environment, procedure, expected, actual, evidence, conclusions, limitations, implications) | Experiment documentation standard | §6.3: traceability (evidence IDs, artifacts, addresses, experiments); §10: corrections preserve original record | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | ClearFile has evidence IDs, traceability, corrections; add explicit 12-field template for new experiments | PROJECT_CHARTER §6.3, §10.3 | Adds template for new experiments | No |
| 10 | Distinguish observed facts, interpretations, hypotheses, unverified assumptions | Evidence classification | §6.2: 9-class taxonomy (Observed/Reproduced/Static/Dynamic/Inferred/Hypothesis/Contradicted/Insufficient/Unknown) | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile 9-class taxonomy is richer | PROJECT_CHARTER §6.2 | No change needed | No |
| 10 | Research results not presented as established facts when evidence insufficient | Evidence sufficiency | §6.2: "Never convert a bounded search into global proof"; §6.5 D4 UNSATISFIED | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile explicitly prohibits this | PROJECT_CHARTER §6.2, §6.5 | No change needed | No |

---

## Section 11 — Clean-room implementation methodology

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 11 | Independently written implementation code; research/implementation separation | Clean-room boundary | §6.5: implementation uses clean specs from admissible evidence, not raw proprietary output | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile clean-room boundary is explicit | PROJECT_CHARTER §6.4, §6.5; ADR-019, 020 | No change needed | No |
| 11 | Derive requirements from independently validated research and documented observable behavior | Requirement derivation | §6.4: implementation uses clean specs from admissible evidence | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile requires this | PROJECT_CHARTER §6.4 | No change needed | No |
| 11 | Avoid copying proprietary source code or expressive implementation material | No proprietary code copying | §6.1: work on owner-authorized materials only; §6.5: no raw proprietary output in implementation | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile prohibits this | PROJECT_CHARTER §6.1, §6.5; protocol §7 | No change needed | No |
| 11 | Avoid incorporating proprietary binaries, extracted assets, branding, unauthorized material | No proprietary material in project | §5.2: no proprietary binaries in publication-bound files; protocol §7.4: no expression lifts | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile prohibits this | PROJECT_CHARTER §5.2; protocol §7.4 | No change needed | No |
| 11 | Maintain traceability: research → requirements → implementation → verification | Traceability | §6.3: stable evidence IDs, corrections identify original/superseded/corrective; §10.3: corrections preserve original | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has stable evidence IDs and corrections | PROJECT_CHARTER §6.3, §10.3 | No change needed | No |
| 11 | Review provenance, licensing, security of third-party dependencies | Dependency review | §4.5: dependency selection considers provenance, licensing, maintenance cost, security, verification | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has dependency review | PROJECT_CHARTER §4.5; ADR-017 licensing annex | No change needed | No |
| 11 | Document uncertainties and contamination risks | Risk documentation | §12: explicit uncertainty; §6.2: Insufficient evidence, Unknown classes; §6.5: D4 UNSATISFIED | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile explicitly documents uncertainties | PROJECT_CHARTER §12, §6.2, §6.5 | No change needed | No |
| 11 | Research findings do not automatically authorize implementation | Implementation authorization | §6.4: research completion ≠ implementation readiness; §6.5: D4 UNSATISFIED blocks T4 Session 2 | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile explicitly separates these | PROJECT_CHARTER §6.4, §6.5, §7.3 | No change needed | No |
| 11 | Private/restricted research material must not be laundered into implementation | Contamination prevention | §6.1: separation of raw proprietary from publication-bound; §6.5: private/restricted follows quarantine/re-entry | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has quarantine/re-entry for contaminated material | PROJECT_CHARTER §6.1, §6.5; protocol §7 | No change needed | No |

---

## Section 12 — Licensing and repository policy

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 12 | Apache License 2.0 for eligible original source code | Licensing | GPL-3.0-only (LICENSE) | **CLEARFILE-SPECIFIC REPLACEMENT** | CLEARFILE-SPECIFIC REPLACEMENT | ClearFile retains GPL-3.0-only; KetraCopy's Apache 2.0 is project-specific; OD-006 approved retention | LICENSE; ADR-017 licensing annex; OD-006 | Owner decision OD-006 resolved | **OD-006** |
| 12 | Third-party components retain applicable licenses and attribution | Third-party licensing | THIRD-PARTY-NOTICES.md; vendored shadcn MIT-labelled | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile already does this | THIRD-PARTY-NOTICES.md; PROJECT_CHARTER §3 (SPDX on 70 files) | No change needed | No |
| 12 | Public source-code repository | Repository policy | Public GitHub repo (maniesh-NR/ClearFile) | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile is public | GitHub repo | No change needed | No |
| 12 | Proprietary reference apps, installers, binaries, extracted assets not distributed through public repo | No proprietary distribution | Protocol §7.2/§7.3: no decrypted content, no key values, crypto by existence; checkpoints exclude proprietary binaries | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile excludes these | Protocol §7.2/§7.3; checkpoint design | No change needed | No |
| 12 | Research documentation may include version identifiers, hashes, tool versions, procedures, observations, conclusions | Research documentation scope | §6.3: claims cite bytes/addresses/experiments; protocol §7.3: crypto by existence; §7.4: no expression lifts | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile already permits this | Protocol §7.3/§7.4 | No change needed | No |
| 12 | Repository content reviewed for licensing, provenance, security, clean-room suitability | Repository review | `check_binary_blobs.py`, `lint_format_specs.py`, `scan_hex_guard.sh`, gitleaks in CI | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has CI checks | CI workflows; scripts | No change needed | No |

---

## Section 13 — Incremental development strategy

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 13 | Six milestones: Foundation, Core functionality, Integrity/recovery, Advanced/optimization, Platform integration, Compatibility maturity | Incremental development milestones | §7.1 hierarchy; ROADMAP Stages 1–6, N1–N6, T1–T4 | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | Map KetraCopy milestones to ClearFile's existing stage structure | PROJECT_CHARTER §7.1; ROADMAP | Map without renumbering | No |
| 13 | Milestone 1: Foundation — cross-platform foundation, basic copy/move | Foundation | Stage 0: harness bootstrap; Stage 1: hardening/trust | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | Stage 0/1 serve this | ROADMAP Stage 0/1 | Maps to existing | No |
| 13 | Milestone 2: Core functionality — transfer queues, concurrent ops, progress, cancellation, transfer management | Core functionality | Stage 1 hardening; Stage 3 parity/bridges | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | Stage 1/3 serve this | ROADMAP Stage 1/3 | Maps to existing | No |
| 13 | Milestone 3: Integrity/recovery — hashing, verification, data integrity, error handling, recovery | Integrity/recovery | Stage 3 parity/bridges (TXF, .tax inspection); §9 verification | **INHERIT WITH ADAPTATION** | INHERIT WITH ADAPTATION | Stage 3 serves this | ROADMAP Stage 3 | Maps to existing | No |
| 13 | Milestone 4: Advanced functionality/optimization — advanced transfer, performance optimization, deeper behavioural compatibility | Advanced/optimization | N1 Rust core (calc engine); N2–N5 native demos; §14 maintenance | **CLEARFILE-SPECIFIC REPLACEMENT** | CLEARFILE-SPECIFIC REPLACEMENT | ClearFile advanced work is calc engine/native demos, not file transfer | ROADMAP N1–N5 | ClearFile equivalent is calc engine/native demos | No |
| 13 | Milestone 5: Platform integration — OS-specific integration, platform-native functionality | Platform integration | N2–N5 native demos (Linux/Slint, Android/KMP, Windows/Win32, macOS/Swift) | **ALREADY SATISFIED** | ALREADY SATISFIED | N2–N5 serve this | ROADMAP N2–N5 | No change needed | No |
| 13 | Milestone 6: Compatibility maturity — address gaps, approach near-complete observable compatibility | Compatibility maturity | §1.4 maintenance mode; TT program T4; ADR-016/017 freeze | **CONFLICT WITH EXISTING BINDING DECISION** | CONFLICT WITH EXISTING BINDING DECISION | Same as §3/3.3 — maintenance freeze vs progressive compatibility; OD-005 approved maintenance freeze | ADR-016, ADR-017, §1.4; OD-005 | Owner decision OD-005 resolves | **OD-005** |
| 13 | Each milestone: explicit acceptance criteria, automated tests, documented limitations, review process | Milestone governance | §7.2: execution definition with acceptance criteria; §7.4: gates; §9: verification | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has acceptance criteria, tests, gates | PROJECT_CHARTER §7.2, §7.4, §9 | No change needed | No |

---

## Section 14 — Verification and acceptance

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 14 | Appropriate testing and verification; acceptance criteria per milestone/substantive capability | Verification scope | §9.1: risk-appropriate coverage; §9.2: PASS/FAIL/BLOCKED/NOT TESTED/INSUFFICIENT EVIDENCE/NOT APPLICABLE | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has comprehensive verification framework | PROJECT_CHARTER §9 | No change needed | No |
| 14 | Verification considers: functional correctness, data integrity, error handling, performance, cross-platform behaviour, regression prevention, reliability, security, compatibility | Verification aspects | §9.1 lists: unit, integration, regression, format compatibility, data integrity, corruption/malformed-input, security, failure-recovery, platform, performance/resource, reproducible-build, independent | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile covers all these | PROJECT_CHARTER §9.1 | No change needed | No |
| 14 | Known limitations documented rather than concealed or represented as resolved | Limitation transparency | §2.3 non-goals; §6.2 Insufficient evidence/Unknown; §6.5 D4 UNSATISFIED; §12 explicit uncertainty; §106 success criteria table | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile explicitly documents limitations | PROJECT_CHARTER §2.3, §6.2, §6.5, §12, §2.4 | No change needed | No |

---

## Section 15 — Project governance

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 15 | Structured durable governance record: charter, roadmap, ADRs, research records, requirements register, implementation records, test/verification evidence, independent review reports | Governance artifacts | §10.1: canonical locations for charter, roadmap, engineering memory, governance state, decisions, debt, architecture/formats, research protocol/evidence, independent reviews, acceptance/verification, historical preservation, releases | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has all these artifacts | PROJECT_CHARTER §10.1 | No change needed | No |
| 15 | Substantive decisions documented with rationale and evidence | Decision documentation | ADR format in DECISIONS.md; §8.2: Recommendation/Draft/Approved/Binding decision classes | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has ADR format with rationale | DECISIONS.md; PROJECT_CHARTER §8.2 | No change needed | No |
| 15 | Research, technical architecture, implementation, licensing, security receive appropriate review before dependent work | Pre-work review | §8.1: owner decides authorization, scope, architecture, risk; agents recommend but don't infer approval | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has gate review for all these | WORKFLOW §2; PROJECT_CHARTER §8.1 | No change needed | No |
| 15 | Independent reviews challenge important findings and reduce single-investigator reliance | Independent review | §8.4: independent review; §9.4: independent verification; adversarial panel (ADV-SEC/LEGAL/ENG/PROD) | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has 4-role adversarial panel | WORKFLOW §2; ROLES.md; PROJECT_CHARTER §8.4, §9.4 | No change needed | No |

---

## Section 16 — Relationship to earlier bounded study

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 16 | Earlier bounded study remains separate, inactive, preserved historical initiative | Historical separation | §6.5: T4 closure preserves Execution 12/13, E64–E73; §15: historical executions not retroactively reclassified | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile preserves T4 closure as historical | PROJECT_CHARTER §6.5, §15; Appendix A | No change needed | No |
| 16 | Existing restrictions/approvals do not automatically transfer to new project | No automatic transfer | §6.5: D4 UNSATISFIED remains; T4 Session 2 NOT AUTHORIZED; §15: no retroactive reclassification | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile preserves T4 closure restrictions | PROJECT_CHARTER §6.5, §15 | No change needed | No |
| 16 | Historical findings may be consulted but must undergo independent validation before informing new implementation | Historical finding validation | §6.3: independent verification required where finding gates decision; §10.3: corrections identify corrective evidence | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile requires independent validation | PROJECT_CHARTER §6.3, §10.3 | No change needed | No |
| 16 | New project does not retrospectively rewrite historical study or represent unpassed gates as satisfied | No retroactive rewrite | §15.4: no retroactive reclassification; Appendix A: prospective application only | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile prohibits retroactive rewrite | PROJECT_CHARTER §15.4, Appendix A | No change needed | No |

---

## Section 17 — Decision-making authority

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 17 | Owner retains authority over: objectives, scope, research direction, technology stack, architectural direction, licensing, development priorities, repository governance, material charter changes | Owner authority | §8.1: owner decides authorization, scope, architecture, risk, exceptions, publication, release, charter adoption/amendment | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile owner authority is comprehensive | PROJECT_CHARTER §8.1 | No change needed | No |
| 17 | Development agents/reviewers provide evidence, recommendations, assessments without assuming owner authorization | Agent limitations | §8.1: agents may not infer approval from silence, feasibility, convenience, draft success, passing test | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile explicitly prohibits inferred approval | PROJECT_CHARTER §8.1 | No change needed | No |

---

## Section 18 — Charter approval and amendment

| Source § | Source requirement | Intent | ClearFile Draft 1.0 | Draft 1.2 | Classification | Rationale | Evidence | Impact | Owner decision |
|---|---|---|---|---|---|---|---|---|---|
| 18 | Approved charter establishes governing objectives, principles, direction | Charter authority | §15: Draft 1.0 pending approval; formal adoption requires source baseline, inheritance review, conflict resolution, independent review, explicit owner approval | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has formal adoption process | PROJECT_CHARTER §15.2 | No change needed | No |
| 18 | Substantive amendments documented, justified, submitted for owner approval | Amendment process | §15.3: amendments require proposal, impact/conflict assessment, independent review, owner approval; version traceability | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile has amendment process | PROJECT_CHARTER §15.3 | No change needed | No |
| 18 | Approval does not authorize every individual experiment, repo operation, implementation, licensing change, publication | Scope of approval | §15.2: specific activities proceed under applicable authorization/review | **ALREADY SATISFIED** | ALREADY SATISFIED | ClearFile distinguishes charter approval from activity authorization | PROJECT_CHARTER §15.2 | No change needed | No |

---

## Summary of classifications (Corrected)

| Classification | Count |
|---|---|
| INHERIT UNCHANGED | 0 |
| INHERIT WITH ADAPTATION | 29 |
| ALREADY SATISFIED | 41 |
| CLEARFILE-SPECIFIC REPLACEMENT | 4 |
| NOT APPLICABLE | 0 |
| CONFLICT WITH EXISTING BINDING DECISION | 4 |
| REQUIRES OWNER DECISION | 0 |

**Total unique provisions: 78** (deduplicated from 78 matrix rows; previous summary incorrectly claimed 135)

---

## Owner decisions status

| ID | Decision | Description | Status |
|---|---|---|---|
| OD-001 | **RESOLVED** | Reference baseline: owner accepted supplied reconstructed KetraCopy charter as reference baseline (2026-12-09); provenance: owner-supplied reconstructed charter; original approval date stated 2026-12-06; SHA-256: C76225248B7C1B7F9B01C6C98539F871781CAB3D4BC36D523356E1E5CE50E90A | **RESOLVED** |
| OD-002 | PENDING | Charter disposition: approve, request changes, or defer ClearFile Project Charter — Draft 1.2 | **PENDING** |
| OD-003 | PENDING | Administrative roadmap/memory synchronization | **PENDING** |
| OD-004 | **APPROVED** | Long-term compatibility ambition: adopt progressive functional/behavioural compatibility with TurboTax references as long-term strategic ambition (OD-004) | **APPROVED** |
| OD-005 | **APPROVED** | Maintenance freeze retained: retain ADR-016/017 maintenance freeze as current posture; long-term vision (OD-004) does not authorize immediate execution (OD-005) | **APPROVED** |
| OD-006 | **APPROVED** | Licensing: retain GPL-3.0-only; KetraCopy's Apache 2.0 is project-specific and not inherited (OD-006) | **APPROVED** |

---

## Conflicts with existing binding decisions (Resolved)

| Conflict ID | Source provision | ClearFile binding decision | Resolution |
|---|---|---|---|
| CF-001 | KetraCopy §3: "progressively approach near-complete observable compatibility" | ClearFile §1.4 maintenance mode; ADR-016/017 freeze | **RESOLVED** — OD-004/OD-005 distinguish long-term vision from current posture |
| CF-002 | KetraCopy §3.3: "progressively address advanced functionality... near-complete observable compatibility" | ClearFile §1.4 maintenance mode | **RESOLVED** — same as CF-001 |
| CF-003 | KetraCopy §13 Milestone 6: "address remaining gaps, progressively approach near-complete observable compatibility" | ClearFile ADR-016/017 maintenance freeze | **RESOLVED** — same as CF-001 |
| CF-004 | KetraCopy §3: "shall progressively approach near-complete observable compatibility" | ClearFile §1.4: "declared product posture is maintenance mode" | **RESOLVED** — same as CF-001 |
| CF-005 | KetraCopy §12: Apache License 2.0 | ClearFile GPL-3.0-only (LICENSE, ADR-017) | **RESOLVED** — OD-006 retains GPL-3.0-only; CF-005 reclassified as CLEARFILE-SPECIFIC REPLACEMENT |

**Note:** CF-001 through CF-004 represent the same underlying conflict (KetraCopy progressive compatibility vs. ClearFile maintenance freeze) appearing in four different source locations. They are counted as 4 matrix rows but represent 1 unique underlying conflict.

---

## F-001 Discrepancy Resolution

**F-001 — Inheritance count discrepancy resolved**

Previous summary claimed 135 provisions (0+58+52+12+2+5+6=135). Actual unique provisions: 78.

| Previous Summary | Actual Count | Discrepancy |
|---|---|---|
| INHERIT UNCHANGED: 0 | 0 | ✓ |
| INHERIT WITH ADAPTATION: 58 | 29 | -29 (duplicates removed) |
| ALREADY SATISFIED: 52 | 41 | -11 (duplicates removed) |
| CLEARFILE-SPECIFIC REPLACEMENT: 12 | 4 | -8 (duplicates removed) |
| NOT APPLICABLE: 2 | 0 | -2 (not present in actual data) |
| CONFLICT: 5 | 4 | -1 (CF-001 to CF-004 are same conflict) |
| REQUIRES OWNER DECISION: 6 | 0 | -6 (OD-004/005/006 now resolved) |

**Total: 78 unique provisions** (previous summary claimed 135; difference of 57 due to duplicate entries and incorrect summary)

---

## End of Corrected Inheritance Matrix