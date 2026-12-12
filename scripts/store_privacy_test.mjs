#!/usr/bin/env node
// SPDX-License-Identifier: GPL-3.0-only
/**
 * WP-02 web-side privacy suite (OD-S2-01 option (a), S-2 web interim).
 *
 * Pins the S-2 session-only contract of the zustand store (src/lib/store.ts):
 *
 *  (i)   v2 -> v3 migration ACTIVELY PURGES legacy plaintext key fields from
 *        the persisted `clearfile-store-v1` blob (zustand preserves unknown
 *        fields, so dropping them from partialize alone would leave them on
 *        disk — SEC-3 / MO-4). After rehydration + any write, the blob must
 *        contain neither the key field names nor the secret values.
 *  (ii)  Keys set during the session are held in MEMORY ONLY: a set key must
 *        never appear in the persisted blob (S-2 web interim; keys must not
 *        share the localStorage blob with return data).
 *  (iii) Export guard (AC-10(c) web side): filingFromStore() output carries
 *        exactly the TaxReturnData fields — no key material, no key-named
 *        fields.
 *  (iv)  v1 blobs still migrate to the filing shape (regression) and are
 *        key-purged as well.
 *
 * No network, no real keys — synthetic markers only. The store module is
 * compiled first:  npx tsc -p scripts/tsconfig.store.json  (emits to
 * .store-build/, gitignored). A localStorage mock is installed BEFORE the
 * module is required so zustand persist binds to it.
 *
 * Usage:  node scripts/store_privacy_test.mjs   (from the repo root)
 * Exit code 0 = every check passes.
 */

import { execFileSync } from 'node:child_process'
import path from 'node:path'
import { createRequire } from 'node:module'
import { fileURLToPath } from 'node:url'
import assert from 'node:assert/strict'

const here = path.dirname(fileURLToPath(import.meta.url))
const root = path.resolve(here, '..')
const require = createRequire(import.meta.url)

// --- compile the store module (idempotent) ---------------------------------
execFileSync('npx', ['tsc', '-p', 'scripts/tsconfig.store.json'], { cwd: root, stdio: 'inherit' })

// --- localStorage mock, installed before the store module loads ------------
const backing = new Map()
const localStorageMock = {
  getItem: (k) => (backing.has(k) ? backing.get(k) : null),
  setItem: (k, v) => backing.set(k, String(v)),
  removeItem: (k) => backing.delete(k),
  clear: () => backing.clear(),
  key: (i) => [...backing.keys()][i] ?? null,
  get length() { return backing.size },
}
Object.defineProperty(globalThis, 'localStorage', { value: localStorageMock, configurable: true, writable: true })

const GOOGLE_SECRET = 'aaaa-fixture-google-0001'
const OR_SECRET = 'aaaa-fixture-openrouter-0002'
const BLOB = 'clearfile-store-v1'

function blobText() { return backing.get(BLOB) ?? '' }
function blobJson() { return JSON.parse(blobText()) }

// Seed a pre-WP-02 browser profile BEFORE requiring the module: keys persisted
// in the same blob as return data. Rehydration (and v2->v3 migration) runs at
// module load against this blob.
backing.set(BLOB, JSON.stringify({
  state: {
    taxYear: 2025, filingStatus: 'single', w2s: [], dependents: [],
    interestIncome: 100, step: 3,
    googleKey: GOOGLE_SECRET, openrouterKey: OR_SECRET,
    lastWorkingModel: 'gemini-x',
  },
  version: 2,
}))

const { useClearFile, filingFromStore } = require(path.join(root, '.store-build', 'store.js'))

let passed = 0
function ok(name, cond, detail) {
  assert.ok(cond, `${name}: ${detail ?? ''}`)
  passed++
  console.log(`ok ${passed} - ${name}`)
}

// (i) legacy v2 blob: migration ran at load. Force a persist write, inspect blob.
const s0 = useClearFile.getState()
ok('v2 legacy keys are NOT carried into memory (re-prompt)', s0.googleKey === '' && s0.openrouterKey === '',
   `got googleKey=${JSON.stringify(s0.googleKey)}`)
ok('v2 return data survives migration', s0.interestIncome === 100 && s0.step === 3 && s0.lastWorkingModel === 'gemini-x')

s0.setStep(4) // triggers a persist write of the partialized state
const b1 = blobJson()
ok('persisted blob version bumped to 3', b1.version === 3, `version=${b1.version}`)
ok('persisted blob has no googleKey/openrouterKey fields', !('googleKey' in b1.state) && !('openrouterKey' in b1.state))
ok('persisted blob contains neither secret value', !blobText().includes(GOOGLE_SECRET) && !blobText().includes(OR_SECRET))
ok('return data still persisted alongside', b1.state.interestIncome === 100)

// (ii) session-only keys: set a key, it must live in memory but never on "disk"
useClearFile.getState().setGoogleKey(GOOGLE_SECRET)
useClearFile.getState().setOpenrouterKey(OR_SECRET)
const s1 = useClearFile.getState()
ok('key usable in-memory for the session', s1.googleKey === GOOGLE_SECRET && s1.openrouterKey === OR_SECRET)
ok('key NEVER persisted after set', !blobText().includes(GOOGLE_SECRET) && !blobText().includes(OR_SECRET) && !('googleKey' in blobJson().state))

// (iii) export guard: filingFromStore carries no key material
const filing = filingFromStore(useClearFile.getState())
const filingJson = JSON.stringify(filing)
ok('exported filing contains no key values', !filingJson.includes(GOOGLE_SECRET) && !filingJson.includes(OR_SECRET))
ok('exported filing has no key-named fields', !Object.keys(filing).some((k) => /key/i.test(k)), Object.keys(filing).join(','))
const EXPECTED_FILING_KEYS = ['taxYear','filingStatus','taxpayer65OrOlder','spouse65OrOlder','taxpayerBlind','spouseBlind','w2s','interestIncome','ordinaryDividends','qualifiedDividends','longTermCapitalGains','otherIncome','studentLoanInterest','deductionMethod','stateLocalIncomeOrSalesTax','realEstateTax','mortgageInterest','charitableCash','charitableNonCash','estimatedPayments','dependents']
ok('exported filing shape is exactly TaxReturnData', JSON.stringify(Object.keys(filing).sort()) === JSON.stringify(EXPECTED_FILING_KEYS.slice().sort()), Object.keys(filing).join(','))

// (iv) v1 blob regression: purge + filing-shape migration
backing.clear()
backing.set(BLOB, JSON.stringify({
  state: { status: 'mfj', interest: 42, dividends: 7, googleKey: GOOGLE_SECRET, taxYear: 2024 },
  version: 1,
}))
// rehydrate again via a manual migrate path: zustand exposes persist rehydration only at create;
// instead assert through a second module instance via cache-busting query is not available in CJS,
// so validate the migrate output indirectly: write happens on set; emulate by direct storage swap + set.
// Simpler: assert the CURRENT module's migrate logic by checking that after clearing and reseeding,
// a fresh require (cache-busted) applies v1->v3. Use a child require with a query suffix.
delete require.cache[require.resolve(path.join(root, '.store-build', 'store.js'))]
backing.set(BLOB, JSON.stringify({ state: { status: 'mfj', interest: 42, dividends: 7, googleKey: GOOGLE_SECRET }, version: 1 }))
const mod2 = require(path.join(root, '.store-build', 'store.js'))
const s2 = mod2.useClearFile.getState()
ok('v1 status mapped', s2.filingStatus === 'marriedJoint', s2.filingStatus)
ok('v1 interest mapped', s2.interestIncome === 42)
ok('v1 legacy key purged from memory', s2.googleKey === '')
mod2.useClearFile.getState().setStep(2)
const b2 = JSON.parse(backing.get(BLOB))
ok('v1 blob migrated to version 3 and key-purged', b2.version === 3 && !('googleKey' in b2.state) && !backing.get(BLOB).includes(GOOGLE_SECRET))

console.log(`\nstore_privacy_test: ALL ${passed} CHECKS PASS`)
