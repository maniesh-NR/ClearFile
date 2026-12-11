#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
#
# The token + hex-blob guard scan — the ONE source of truth for the
# patterns and the exclude lists, shared by scripts/sandbox_backup.sh
# (the staged-index scan, via source) and CI (hygiene.yml's RE-tools
# mirror step, via direct execution). Created at the T4 entry gate
# (2026-12-01, ADV-SEC conditions 1+3): the Stage-2 exit close had
# extended the LINT's known-hash exemption (bench-evidence-2026-11-28.md)
# but not the BACKUP guard's exclude lists — the guard's own command
# returned the file as the sole index hit, so the next staged backup
# would have REFUSED (fail-closed, no leak, but the auto-publish path of
# WORKFLOW §1 stalled). Two allow-lists that must stay in sync drifted;
# this script ends that class structurally.
#
# Exclusions, each the recorded known-hash / supply-chain-pin instance
# of its class (the originals and their gate provenance live in
# sandbox_backup.sh's history):
#   - lockfile checksum classes (*.lock, package-lock.json, bun.lock,
#     pnpm-lock.yaml);
#   - the lint's KNOWN_HASH_EXEMPT set (the TT corpus provenance
#     manifest + the bench-evidence record pinning the gitignored
#     analysis scripts) — scripts/harness_check.sh asserts this script's
#     excludes are a SUPERSET of that set, so the two can never drift
#     again;
#   - the Rust toolchain pin manifest; the palette/differential fixture
#     provenance classes; the N1/N2-exit reviewer reports (reports are
#     never edited after filing, ROLES.md); clearfile/.metadata's
#     Flutter-tool revision ids;
#   - .github/workflows/*.yml — the SHA-pinned third-party ACTIONS class
#     (supply-chain pins, benign; measured at the T4 gate: the ONLY
#     full-tree >=32-hex hits outside the re-research set).
# At T4 session 2, the quarantined key module's path joins RE_EXCLUDES —
# exactly one entry, nothing else (SEC-2), plus the representation-
# agnostic positive scan rides the merge gate (SEC-2's full shape).
#
# The scan itself (three passes, text-only for the hex classes — bitmap
# pixel data naturally contains ASCII-hex runs):
#   1. token shapes, full tree, no exclusions;
#   2. >=64-hex runs, full tree, the exclude set;
#   3. >=32-hex runs, FULL TREE (widened at the T4 gate — README.md,
#      PROJECT_MEMORY.md, LICENSES-web.md and .github/ were blind spots
#      of the old path-limited scan; ADV-SEC measured the widening cost
#      at exactly the action-pin class, now excluded), the exclude set.
#
# Sourcing contract: defines TOKEN_PATTERNS / HEX_PATTERNS /
# RE_HEX_PATTERNS / RE_EXCLUDES and guard_scan(). Executing directly
# runs the HEAD scan (CI mode): prints hits, exit 2 on any, 0 clean.

TOKEN_PATTERNS='github_pat_[A-Za-z0-9_]{10,}|gh[pousr]_[A-Za-z0-9]{30,}|sk-[A-Za-z0-9]{28,}|sk-(ant|proj)-[A-Za-z0-9-]{20,}|AIza[A-Za-z0-9_-]{30,}|AKIA[0-9A-Z]{16}|xox[baprs]-[A-Za-z0-9-]{10,}|npm_[A-Za-z0-9]{30,}|glpat-[A-Za-z0-9-]{20,}|BEGIN [A-Z ]*PRIVATE KEY'
HEX_PATTERNS='[0-9a-fA-F]{64}'
RE_HEX_PATTERNS='[0-9a-fA-F]{32}'

# The single exclude set (a superset of both of the old lists; the only
# genuinely NEW classes are the bench-evidence row and the workflows
# glob — both recorded above).
RE_EXCLUDES=(
  ':(exclude)*.lock'
  ':(exclude)package-lock.json'
  ':(exclude)bun.lock'
  ':(exclude)pnpm-lock.yaml'
  ':(exclude)docs/re-research/corpus-manifest.md'
  ':(exclude)docs/re-research/bench-evidence-2026-11-28.md'
  ':(exclude)docs/re-research/2026-12-01-tt-t4-session1.md'
  ':(exclude)scripts/rust_toolchain_manifest'
  ':(exclude)clearfile/.metadata'
  ':(exclude)fixtures/differential/README.md'
  ':(exclude)fixtures/palette/README.md'
  ':(exclude)fixtures/palette/cases.json'
  ':(exclude)scripts/palette_tool/test/generate_palette_fixtures.dart'
  ':(exclude)harness/adversarial/reports/2026-11-26-n1exit-engineering.md'
  ':(exclude)harness/adversarial/reports/2026-11-26-n1exit-security.md'
  ':(exclude)harness/adversarial/reports/2026-11-26-n2exit-legal.md'
  ':(exclude).github/workflows/*.yml'
  ':(exclude)PROJECT_CHARTER.md'
  ':(exclude)docs/governance/CHARTER_ADOPTION.md'
  ':(exclude)docs/governance/CHARTER_EXECUTION_REPORT.md'
  ':(exclude)docs/governance/INHERITANCE_MATRIX.md'
)

# guard_scan [--cached] — prints the deduped hit list (empty = clean).
# --cached scans the staged index (the backup path's semantics); the
# default scans HEAD (CI's semantics: the checkout as pushed).
guard_scan() {
  local scope=()
  if [ "${1:-}" = "--cached" ]; then
    scope=(--cached)
  fi
  {
    git grep "${scope[@]}" -l -E "$TOKEN_PATTERNS" -- . || true
    git grep "${scope[@]}" -I -l -E "$HEX_PATTERNS" -- . "${RE_EXCLUDES[@]}" || true
    git grep "${scope[@]}" -I -l -E "$RE_HEX_PATTERNS" -- . "${RE_EXCLUDES[@]}" || true
  } | sort -u
}

# Direct execution = the CI mirror (HEAD scan). Sourcing stops here.
if [ "${BASH_SOURCE[0]}" = "$0" ]; then
  cd "$(dirname "$0")/.." || exit 1
  HITS="$(guard_scan)"
  if [ -n "$HITS" ]; then
    echo "scan_hex_guard: FAIL — token-shaped or >=32-hex content in:" >&2
    echo "$HITS" >&2
    echo "  (the mirrored sandbox_backup.sh guard — see scripts/scan_hex_guard.sh)" >&2
    exit 2
  fi
  echo "scan_hex_guard: clean (token + 64-hex + 32-hex scans, full tree, recorded excludes)"
fi
