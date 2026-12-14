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
#   - scripts/pub_supply_chain_allowlist.json — the WP-02 (2026-12-13)
#     supply-chain pin manifest: one pub.dev archive sha256 per hosted
#     dependency, i.e. the same class as the lockfile exclusions above
#     (the gate fails closed if any pinned sha256 stops matching the
#     lock). Added with the manifest itself; no other change to this
#     guard's patterns;
#   - .github/workflows/*.yml — the SHA-pinned third-party ACTIONS class
#     (supply-chain pins, benign; measured at the T4 gate: the ONLY
#     full-tree >=32-hex hits outside the re-research set).
# At T4 session 2, the quarantined key module's path joins RE_EXCLUDES —
# exactly one entry, nothing else (SEC-2), plus the representation-
# agnostic positive scan rides the merge gate (SEC-2's full shape).
#
# Approved integrity hashes (S1-R1, 2026-12-11): specific SHA-256 and
# commit hashes that appear in ratified governance documents as provenance
# metadata. These are explicitly allow-listed by VALUE, not by file, so
# that new prohibited hex content in those files would still be detected.
#
# The scan itself (three passes, text-only for the hex classes — bitmap
# pixel data naturally contains ASCII-hex runs):
#   1. token shapes, full tree, no exclusions;
#   2. >=64-hex runs (SHA-256), full tree, the exclude set + approved-hash filter;
#   3. 32-63 hex runs (16-byte keys, etc.), FULL TREE (widened at the T4 gate
#      — README.md, PROJECT_MEMORY.md, LICENSES-web.md and .github/ were blind
#      spots of the old path-limited scan; ADV-SEC measured the widening cost
#      at exactly the action-pin class, now excluded), the exclude set +
#      approved-substring filter (matches that are substrings of approved
#      SHA-256 hashes are filtered out to avoid false positives on ratified
#      governance documents).
#
# Sourcing contract: defines TOKEN_PATTERNS / HEX_PATTERNS /
# RE_HEX_PATTERNS / RE_EXCLUDES / APPROVED_HASHES and guard_scan().
# Executing directly runs the HEAD scan (CI mode): prints hits, exit 2 on any, 0 clean.

TOKEN_PATTERNS='github_pat_[A-Za-z0-9_]{10,}|gh[pousr]_[A-Za-z0-9]{30,}|sk-[A-Za-z0-9]{28,}|sk-(ant|proj)-[A-Za-z0-9-]{20,}|AIza[A-Za-z0-9_-]{30,}|AKIA[0-9A-Z]{16}|xox[baprs]-[A-Za-z0-9-]{10,}|npm_[A-Za-z0-9]{30,}|glpat-[A-Za-z0-9-]{20,}|BEGIN [A-Z ]*PRIVATE KEY'
# 64+ hex chars = SHA-256 hashes (approved hashes filtered by value)
HEX_PATTERNS='[0-9a-fA-F]{64,}'
# 32-63 hex chars = 16-byte keys, etc. (NOT SHA-256, handled by pass 2)
RE_HEX_PATTERNS='[0-9a-fA-F]{32,63}'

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
  ':(exclude)scripts/pub_supply_chain_allowlist.json'
  ':(exclude)harness/adversarial/reports/2026-11-26-n1exit-engineering.md'
  ':(exclude)harness/adversarial/reports/2026-11-26-n1exit-security.md'
  ':(exclude)harness/adversarial/reports/2026-11-26-n2exit-legal.md'
  ':(exclude).github/workflows/*.yml'
)

# Approved integrity hashes (S1-R1): specific SHA-256 and commit hashes that
# legitimately appear in ratified governance documents as provenance metadata.
# Each entry is the exact hex string (uppercase or lowercase accepted).
# These are allow-listed by VALUE, not by file, so new prohibited hex content
# in governance files would still be detected.
APPROVED_HASHES=(
  # KetraCopy Project Charter — Draft 1.0 (reconstructed, OD-001 resolution)
  'C76225248B7C1B7F9B01C6C98539F871781CAB3D4BC36D523356E1E5CE50E90A'
  'c76225248b7c1b7f9b01c6c98539f871781cab3d4bc36d523356e1e5ce50e90a'
  # ClearFile Project Charter v1.0 (ratified)
  '43287AAD0AB36122C3C81E14CDF1E6F3D1C4A960E0714101CF7F1BAEE14A6B7B'
  '43287aad0ab36122c3c81e14cdf1e6f3d1c4a960e0714101cf7f1baee14a6b7b'
  # Original ttax_engine.dll integrity (historical archive)
  'FB2F902EBCFCF845184CDEF975278828D870834FEDDE689600BF8AB972FA1760'
  'fb2f902ebcfcf845184cdef975278828d870834fedde689600bf8ab972fa1760'
  # Checkpoint SHA-256 from CHARTER_EXECUTION_REPORT.md
  'E14E7A8B6D50DBE1F9C3D14A196759E930318B2B19C25553A9AF4729AE0DBFA9'
  'e14e7a8b6d50dbe1f9c3d14a196759e930318b2b19c25553a9af4729ae0dbfa9'
  # Git commit SHA from CHARTER_EXECUTION_REPORT.md (40 chars)
  'CE3FB06E896E82EC254512E7829D552C9C155A26'
  'ce3fb06e896e82ec254512e7829d552c9c155a26'
  # G-S4-12 panel outcome hashes (2026-12-13)
  '1B0822984576DD9315B7CB64B2BE15D454CB7943DF9F961030135D689DA3D23C'
  '484543A46399DD909F0DE15501809CB478353322F749A918B8BA3436846EBC2E'
  '1079E0CB3DC1CFF9F59DC24312D1796906D0BEA4E39489343824FA42C2369DF7'
  '2CA80AAD557CDE986AA84FEEB8C4F845EE88EB0F0399812E36AB65DD1A5DB8CD'
  # WP-03 preservation package and branch hashes
  '869D220E49C5278F243A94E312BA7E4E3C5EEA2D8E1402D0E80BB8188E0A9907'
  '90039549BE7F6F0323DA3EBFD94AF77483EC52F4D7FD18B00FA6C08A208A5B94'
  '7cf01961d38023daa13dc3ce40a26dfedf145aea'
  'f61c8e0f976761faad3fc3e1462d457e927ddd41'
  'ce03cc1d5ed2526c6c7dca7d4a5cfd7f4e6c0480'
  '94e3c3cbbffc1cb40925a859529cb9fae8b7a81b'
)

# Build approved-hash regex pattern for awk filtering
build_approved_pattern() {
  local IFS='|'
  echo "${APPROVED_HASHES[*]}"
}
APPROVED_PATTERN="$(build_approved_pattern)"

# Build approved-hash substring pattern for awk (for pass 3: filter matches that are substrings of approved hashes)
# We create a pattern that matches any substring of approved hashes of length 32-63
# Actually, simpler: in awk, check if the match is a substring of any approved hash
build_approved_substring_check() {
  # For awk, we'll pass the approved hashes as a space-separated list
  # and check index() for each
  local IFS=' '
  echo "${APPROVED_HASHES[*]}"
}
APPROVED_HASHES_SPACE="$(build_approved_substring_check)"

# guard_scan [--cached] — prints the deduped hit list (empty = clean).
# --cached scans the staged index (the backup path's semantics); the
# default scans HEAD (CI's semantics: the checkout as pushed).
guard_scan() {
  local scope=()
  if [ "${1:-}" = "--cached" ]; then
    scope=(--cached)
  fi
  {
    # Pass 1: token shapes, full tree, no exclusions (file-level output)
    git grep "${scope[@]}" -l -E "$TOKEN_PATTERNS" -- . || true
    # Pass 2: >=64-hex runs (SHA-256), with RE_EXCLUDES, then filter approved hashes
    # Exclude this script itself from hex scanning (it contains the approved hashes)
    git grep "${scope[@]}" -I -o -E "$HEX_PATTERNS" -- . "${RE_EXCLUDES[@]}" ':(exclude)scripts/scan_hex_guard.sh' |
      # Filter: keep only lines where the match (after last colon) is NOT an approved hash
      awk -F: -v approved="$APPROVED_PATTERN" '
        {
          m = $NF
          if (m !~ "^(" approved ")$") {
            print $1
          }
        }
      ' |
      sort -u || true
    # Pass 3: 32-63 hex runs (16-byte keys, etc.), with RE_EXCLUDES
    # Filter out matches that are substrings of approved SHA-256 hashes
    git grep "${scope[@]}" -I -o -E "$RE_HEX_PATTERNS" -- . "${RE_EXCLUDES[@]}" ':(exclude)scripts/scan_hex_guard.sh' |
      awk -F: -v approved_hashes="$APPROVED_HASHES_SPACE" '
        {
          m = $NF
          # Check if m is a substring of any approved hash
          n = split(approved_hashes, ah, " ")
          is_substring = 0
          for (i = 1; i <= n; i++) {
            if (index(ah[i], m) > 0) {
              is_substring = 1
              break
            }
          }
          if (!is_substring) {
            print $1
          }
        }
      ' |
      sort -u || true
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
  echo "scan_hex_guard: clean (token + 64-hex + 32-63-hex scans, full tree, recorded excludes + approved-hash/substring filters)"
fi