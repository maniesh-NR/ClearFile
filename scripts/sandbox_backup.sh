#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
# ---------------------------------------------------------------------------
# ClearFile sandbox backup — event-driven, NEVER scheduled (no cron).
# Per harness/WORKFLOW.md §1 this runs as the LAST step of every execution
# plan: every reply to the owner ends with a backup run, not a timer.
#
# Usage: scripts/sandbox_backup.sh "short note of what this run changed"
# Exit codes: 0 ok/no-op · 1 setup/branch/push failure (tell the owner!) ·
#             2 secret guard tripped (never commit the flagged content)
#
# Stage-0 gate hardening (2026-11-14, conditions from ADV-SEC #3/#10/#11 and
# ADV-ENG #2): branch guard, unpushed-commit check on the no-op path, PAT
# sanitization of git error output, 0600 temp file with trap, widened secret
# patterns + hex-blob heuristic.
# ---------------------------------------------------------------------------
set -euo pipefail

ROOT="/home/z/my-project"
NOTE="${1:-sandbox state}"
cd "$ROOT"

# --- preflight -------------------------------------------------------------
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "backup: $ROOT is not a git work tree" >&2
  exit 1
fi
if ! git remote get-url origin >/dev/null 2>&1; then
  echo "backup: 'origin' remote missing (sandbox recycled?)." >&2
  echo "  Recover per harness/WORKFLOW.md §4 before backing up." >&2
  exit 1
fi
if [ -z "$(git config user.email || true)" ]; then
  git config user.email "z@container"
  git config user.name "z"
fi

# Branch guard: the backup pushes 'main'. Running anywhere else would push a
# stale ref and silently skip this session's commits (ADV-SEC finding 3).
BRANCH="$(git branch --show-current)"
if [ "$BRANCH" != "main" ]; then
  echo "backup: refusing — current branch is '$BRANCH', not 'main'." >&2
  echo "  The backup rule archives main; commit or switch first." >&2
  exit 1
fi

# The no-op path must still verify nothing is unpushed (ADV-SEC Stage-0
# finding 3, scenario A) — and the fetch itself must never echo
# credential-bearing URLs (ADV-SEC Stage-1 finding 2): stderr goes through
# the same 0600 temp + sanitizer path as the push.
check_unpushed() {
  local ferr
  ferr="$(mktemp)"
  chmod 600 "$ferr"
  if ! git fetch -q origin 2>"$ferr"; then
    echo "backup: 'git fetch origin' failed (sanitized):" >&2
    sed -E 's#(x-access-token:)[^@]+@#\1***@#g; s#//[^@/]+@github.com#//***@github.com#g' \
      "$ferr" | tail -3 >&2
    rm -f "$ferr"
    echo "  Treat local state as NOT backed up until the network recovers." >&2
    exit 1
  fi
  rm -f "$ferr"
  if [ -n "$(git log origin/main..main)" ]; then
    echo "backup: local main is ahead of origin/main — unpushed commits exist." >&2
    git log --oneline origin/main..main >&2
    echo "  Push failed previously? Reconcile before treating state as backed up." >&2
    exit 1
  fi
}

# --- stage everything allowed by .gitignore --------------------------------
git add -A

# --- binary-blob allow-list guard (ADR-012 mechanic (c), Stage-2 session 1)
# The same allow-list as the CI assertion (scripts/check_binary_blobs.py —
# hygiene re-tooling job): tracked binaries are legal ONLY on the
# enumerated own-asset paths (own icons + blueprint PDFs, 28 entries).
# After `git add -A` the working tree equals the index, so the tree scan
# is exactly the staged-content scan. The auto-publish denylist is
# mechanical, not aspirational. The synthetic fixture path (fixtures/re/)
# is gitignored and additionally refused if ever tracked.
if ! python3 scripts/check_binary_blobs.py >/dev/null 2>&1; then
  echo "backup: REFUSING — binary blobs outside the own-asset allow-list staged:" >&2
  python3 scripts/check_binary_blobs.py >&2 || true
  echo "  Own-authored binaries go on the list with a provenance note;" >&2
  echo "  anything else is removed, never listed (ADR-012 mechanic (b)/(c))." >&2
  exit 2
fi

if git diff --cached --quiet; then
  check_unpushed
  echo "backup: nothing to archive (tree clean)"
  exit 0
fi

# --- secret guard: refuse to commit token-shaped strings -------------------
# TOKEN patterns scan ALL files, binaries included (no -I; ADV-SEC Stage-1
# finding 3 — a pasted github_pat_/ghp_/sk-… inside a PDF/PNG must refuse
# the commit; genuine token strings are distinctive enough that binary
# data never false-positives them). The raw-hex heuristic stays TEXT-ONLY
# (-I): bitmap/icon pixel data naturally contains long runs of ASCII-hex
# bytes (verified: clearfile/windows/runner/resources/app_icon.ico trips
# [0-9a-fA-F]{64} six times on plain pixel bytes) — a false positive class,
# not a leak. Lockfiles legitimately contain 64-hex sha256 checksums and
# are excluded from the hex check regardless.
# The patterns + the exclude lists now live in scripts/scan_hex_guard.sh —
# the ONE source of truth, sourced here and executed directly by CI's
# hygiene mirror step. Landed at the T4 entry gate (2026-12-01, ADV-SEC
# conditions 1+3): the Stage-2 exit close had extended the lint's
# known-hash exemption (bench-evidence-2026-11-28.md) but not this
# script's exclude lists — the guard returned the file as the sole index
# hit and the next staged backup would have REFUSED (fail-closed, no
# leak, but the auto-publish path stalled); two allow-lists that must
# stay in sync had drifted, and this ends that class structurally. The
# 32-hex scan is widened there to the FULL TREE (README/PROJECT_MEMORY/
# .github were paste-target blind spots), with .github/workflows/*.yml
# excluded as the recorded action-pin class; at T4 session 2 the
# quarantined key module's path joins the excludes — exactly one entry,
# nothing else (SEC-2).
GUARD_SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/scan_hex_guard.sh"
# shellcheck source=scripts/scan_hex_guard.sh
source "$GUARD_SCRIPT"
HITS="$(guard_scan --cached)"
# The tracked files allowed to carry 64-hex runs, each the recorded
# known-hash allow-list instance of its class: the TT RE corpus provenance
# manifest (ADR-019, 2026-11-22), the Rust toolchain pin manifest
# (N1 entry gate SEC-2, 2026-11-26), the differential corpus's
# provenance README carrying its own regeneration digest (N1 session 2,
# ADR-017 annex (a) — the third recorded known-hash instance), and the
# two N1-exit-gate reviewer reports citing that same corpus digest as
# evidence (reports are never edited after filing, ROLES.md — the
# fourth/fifth instances, same hash, same class). Every other path
# keeps the strict heuristic.
if [ -n "$(git grep --cached -I -l -E "$HEX_PATTERNS" -- docs/re-research/corpus-manifest.md 2>/dev/null)" ]; then
  echo "backup: manifest allow-list active (corpus hashes are the recorded known-hash instance)" >&2
fi
if [ -n "$(git grep --cached -I -l -E "$HEX_PATTERNS" -- scripts/rust_toolchain_manifest 2>/dev/null)" ]; then
  echo "backup: toolchain-pin allow-list active (the N1 pinned rust sha256 is the recorded known-hash instance)" >&2
fi
if [ -n "$HITS" ]; then
  echo "backup: REFUSING — token-shaped or hex-blob content staged in:" >&2
  echo "$HITS" >&2
  echo "  Remove the secret, then re-run. Never commit credentials." >&2
  exit 2
fi

# --- NOTE scan (2026-11-22 TT gate, SEC-3, applied early) -------------------
# The backup NOTE is operator-supplied text committed verbatim into history;
# ADR-020 forbids key values in commit messages. Same guards, same refusal.
if printf '%s' "$NOTE" | grep -qE "$TOKEN_PATTERNS" 2>/dev/null \
   || printf '%s' "$NOTE" | grep -qE "$RE_HEX_PATTERNS" 2>/dev/null; then
  echo "backup: REFUSING — the backup NOTE contains token-shaped or >=32-hex content (key material has no business in a commit message)." >&2
  exit 2
fi

# --- commit ------------------------------------------------------------------
STAMP="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
if ! git commit -q -m "backup(sandbox): ${NOTE} @ ${STAMP}"; then
  echo "backup: commit failed" >&2
  exit 1
fi

# --- push (fast-forward only; a rejection is never silent) -------------------
# Error output goes to a 0600 temp file and is sanitized before printing:
# git auth errors embed the remote URL, which contains the owner's PAT
# (ADV-ENG finding 2, ADV-SEC finding 11).
ERRFILE="$(mktemp)"
trap 'rm -f "$ERRFILE"' EXIT
chmod 600 "$ERRFILE"
if ! git push origin main 2>"$ERRFILE"; then
  echo "backup: PUSH FAILED (sanitized output):" >&2
  sed -E 's#(x-access-token:)[^@]+@#\1***@#g; s#//[^@/]+@github.com#//***@github.com#g' \
    "$ERRFILE" | tail -5 >&2
  echo "  If remote diverged (web edits?), inspect 'git log origin/main..main'" >&2
  echo "  and reconcile manually. Do not blind force-push." >&2
  exit 1
fi

echo "backup: pushed $(git rev-parse --short HEAD) @ ${STAMP}"
