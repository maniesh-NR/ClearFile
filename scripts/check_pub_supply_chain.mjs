#!/usr/bin/env node
// SPDX-License-Identifier: GPL-3.0-only
/**
 * Fail-closed pub supply-chain gate for the Flutter tree (WP-02, OD-S2-01;
 * SEC-2 / LEGAL-1). Mirrors core-ffi/deny.toml's closed-list rule for the
 * Dart tree. Runs in the hygiene workflow's suites job, IN THE SAME PR AS
 * ANY pubspec dependency change (flutter_secure_storage landed with this
 * gate).
 *
 * Checks, all fail-closed:
 *  (1) EVERY hosted package in clearfile/pubspec.lock appears in
 *      scripts/pub_supply_chain_allowlist.json as name@version with
 *        - a license id inside the allow-list (allowedLicenses), and
 *        - an archive_sha256 byte-identical to the lock entry (pin check).
 *      Unknown / unlisted / mismatched / unlicensed = FAIL.
 *  (2) The allow-list holds NO stale entries (every entry maps to a lock
 *      package) — so the list cannot silently drift from the lock.
 *  (3) OSV advisory check (ecosystem "Pub") for every hosted package at its
 *      locked version: any reported vulnerability = FAIL; a fetch error =
 *      FAIL closed (same posture as the release tag guard's fetch-error
 *      path). No network, no keys involved otherwise.
 *
 * Usage:  node scripts/check_pub_supply_chain.mjs   (from the repo root)
 * Exit code 0 = every check passes.
 */

import { readFileSync } from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'
import assert from 'node:assert/strict'

const here = path.dirname(fileURLToPath(import.meta.url))
const root = path.resolve(here, '..')

const lockText = readFileSync(path.join(root, 'clearfile', 'pubspec.lock'), 'utf8')
  .replace(/\r\n/g, '\n') // the lock ships CRLF; normalize before parsing
const allow = JSON.parse(
  readFileSync(path.join(root, 'scripts', 'pub_supply_chain_allowlist.json'), 'utf8'),
)

// --- minimal parser for the lock's regular block format ---------------------
//   name:
//     dependency: ...
//     description:
//       name: X
//       sha256: ...
//       url: "https://pub.dev"     (hosted)
//     source: hosted | sdk | ...
//     version: "1.2.3"
const blockRe = /^ {2}([A-Za-z0-9_]+):\n((?: {4,}.*\n|\n)+?)(?=^ {2}\S|^sdks:|^\S)/gm
const lockPkgs = {}
let m
while ((m = blockRe.exec(lockText)) !== null) {
  const [, name, body] = m
  const get = (key) => {
    const mm = body.match(new RegExp(`^ {4}${key}: (.*)$`, 'm'))
    return mm ? mm[1].replace(/^"|"$/g, '') : null
  }
  const sha = body.match(/^ {6}sha256: "?([0-9a-f]{64})"?$/m)
  const src = body.match(/^ {4}source: (\S+)$/m)
  const ver = get('version')
  lockPkgs[name] = { source: src ? src[1] : null, version: ver, sha256: sha ? sha[1] : null }
}

const hosted = Object.entries(lockPkgs).filter(([, p]) => p.source === 'hosted')
const sdkSrc = Object.entries(lockPkgs).filter(([, p]) => p.source === 'sdk')

let passed = 0
const ok = (name) => { passed++; console.log(`ok ${passed} - ${name}`) }

console.log(`parsed ${Object.keys(lockPkgs).length} lock packages (${hosted.length} hosted, ${sdkSrc.length} sdk)`)
assert.ok(hosted.length > 0, 'no hosted packages parsed — parser broken, failing closed')

// --- (1)+(2) allow-list vs lock, license + sha256 pin ------------------------
const allowed = new Set(allow.allowedLicenses)
const listed = allow.packages

for (const [name, p] of hosted) {
  const key = `${name}@${p.version}`
  const e = listed[key]
  assert.ok(e, `FAIL closed: ${key} is hosted in pubspec.lock but NOT in the allow-list`)
  assert.ok(allowed.has(e.license),
    `FAIL closed: ${key} license ${JSON.stringify(e.license)} not in allowedLicenses`)
  assert.ok(e.archive_sha256 === p.sha256,
    `FAIL closed: ${key} sha256 mismatch: allow-list ${e.archive_sha256} vs lock ${p.sha256}`)
  ok(`allow-list + license + sha256 pin: ${key} (${e.license})`)
}
for (const key of Object.keys(listed)) {
  const [name, ver] = key.split('@')
  assert.ok(lockPkgs[name] && lockPkgs[name].source === 'hosted' && lockPkgs[name].version === ver,
    `FAIL closed: allow-list entry ${key} has no matching hosted lock package (stale)`)
}
ok('no stale allow-list entries')

// --- (3) OSV advisory check, fail-closed on errors ---------------------------
const queries = hosted.map(([name, p]) => ({
  package: { name, ecosystem: 'Pub' },
  version: p.version,
}))
let results
try {
  const r = await fetch('https://api.osv.dev/v1/querybatch', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ queries }),
    // A hung osv.dev must not stall the gate until the job-level timeout;
    // fail closed promptly instead, consistent with the gate contract.
    signal: AbortSignal.timeout(30000),
  })
  assert.ok(r.ok, `OSV querybatch HTTP ${r.status}`)
  const payload = await r.json()
  if (!payload || !Array.isArray(payload.results) || payload.results.length !== queries.length) {
    console.error('FAIL closed: OSV response malformed (missing/short results array) - treating as gate failure, not a pass')
    process.exit(1)
  }
  results = payload.results
} catch (e) {
  console.error(`FAIL closed: OSV advisory query failed (${e.message}) - treating as gate failure, not a pass`)
  process.exit(1)
}
let vulnCount = 0
results.forEach((res, i) => {
  const vulns = res.vulns || []
  if (vulns.length > 0) {
    vulnCount += vulns.length
    const [name, p] = hosted[i]
    console.error(`FAIL: ${name}@${p.version} has OSV advisories: ${vulns.map((v) => v.id).join(', ')}`)
  }
})
assert.equal(vulnCount, 0, `FAIL closed: ${vulnCount} OSV advisory(ies) present in the locked pub tree`)
ok(`OSV advisory check clean for all ${hosted.length} hosted packages (fail-closed on fetch error)`)

console.log(`\ncheck_pub_supply_chain: ALL ${passed + hosted.length} CHECKS PASS`)
