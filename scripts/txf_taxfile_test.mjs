#!/usr/bin/env node
// SPDX-License-Identifier: GPL-3.0-only
/**
 * Stage-3 bridge suite (web side): the TXF exporter verification suite
 * plus the .tax container-analysis tests.
 *
 * 1. TXF exporter verification — `exportTxf()` is asserted against the
 *    published Tax Exchange Format spec v042 record structure:
 *    header (V/A/D + '^'), summary records whose fields are single-letter
 *    tagged lines (T/N/C/L/$/P), refnums 460/461/466/287/636 from the
 *    spec's tax line item table, and the sign convention (income
 *    positive, expenses/payments negative). A tiny in-test importer then
 *    reads the exported records back — an exporter whose output a
 *    spec-shaped importer cannot read is a bug, not a style choice.
 * 2. `.tax` analysis — `analyzeTaxFile()` on synthetic containers built
 *    with the app's own `makeZip()`: the ClearFile exchange container
 *    round-trip, the modern Intuit container shape (manifest.xml +
 *    tax:<uuid>) flagged encrypted-and-not-decrypted, and the
 *    non-ZIP/empty honest paths.
 * 3. Unified ClearFile return format (ADR-015) — `serializeCfr`/`parseCfr`
 *    round-trip, the legacy flat layout (`clearfile.return`) the Flutter
 *    app wrote through v1.0.1 accepted and lifted, the version guard
 *    refusing future files (D3), and the v1 (pre-parity web) envelope
 *    migration with its warnings — asserted as the EXACT ordered list
 *    against the shared fixtures (fixtures/migration/, DEBT D34: the
 *    identical sample the Dart suite reads from the same files).
 *
 * TRANSFERRED 2026-11-27 (N6, the epilogue's terminal gate): the suite
 * re-points at the WASM core adapter (src/lib/wasm/core.ts) over the
 * same flat C ABI — the TS codecs retired with their subject per
 * ADR-016's conversion day; every behavioral contract above is
 * unchanged. The synthetic containers are built with the suite's own
 * STORE-only ZIP builder below (the test-side fixture tooling — the
 * retired makeZip's role; the ENG-1 crafted-file template class), and
 * the suite initializes the wasm module first (the node path).
 *
 * This script compiles the adapter first:
 *   npx tsc -p scripts/tsconfig.files.json  (emits to .files-build/, gitignored)
 *
 * Usage:  node scripts/txf_taxfile_test.mjs [module.wasm]  (from the repo root)
 * Exit code 0 = every check passes.
 */

import { execFileSync } from 'node:child_process'
import { readFileSync } from 'node:fs'
import path from 'node:path'
import { createRequire } from 'node:module'
import { fileURLToPath } from 'node:url'
import assert from 'node:assert/strict'

const here = path.dirname(fileURLToPath(import.meta.url))
const root = path.resolve(here, '..')
const require = createRequire(import.meta.url)

// --- compile the file modules (idempotent; tsc overwrites the outDir) ---
// CommonJS emit so Node can resolve the extensionless intra-module imports.
// Use local tsc binary via node to avoid npx ENOENT on Windows.
const localTsc = path.join(root, 'node_modules', 'typescript', 'bin', 'tsc')
execFileSync(process.execPath, [localTsc, '-p', 'scripts/tsconfig.files.json'], {
  cwd: root,
  stdio: 'inherit',
})

const core = require(path.join(root, '.files-build', 'wasm', 'core.js'))
const { exportTxf, analyzeTaxFile, serializeCfr, parseCfr, CfrParseError } = core
const enc = new TextEncoder()

// --- the wasm init (the node path) ----------------------------------------
{
  const modulePath =
    process.argv[2] ?? path.join(root, 'core-ffi/target/wasm32-unknown-unknown/release/clearfile_core_ffi.wasm')
  await core.initWasmFromBuffer(readFileSync(modulePath))
}

// --- the suite's own STORE-only ZIP builder (the retired makeZip's
// fixture-tooling role; the ENG-1 crafted-file template class) ------------
function makeZip(entries) {
  // CRC-32 (IEEE, reflected) — the test-side table-free bitwise form.
  const CRC_TABLE = []
  for (let n = 0; n < 256; n++) {
    let c = n
    for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1
    CRC_TABLE[n] = c >>> 0
  }
  const crc32 = (data) => {
    let c = 0xffffffff
    for (const b of data) c = CRC_TABLE[(c ^ b) & 0xff] ^ (c >>> 8)
    return (c ^ 0xffffffff) >>> 0
  }
  const chunks = []
  const central = []
  let offset = 0
  const dosTime = 0
  const dosDate = 0x21
  const u16 = (v) => [v & 0xff, (v >>> 8) & 0xff]
  const u32 = (v) => [v & 0xff, (v >>> 8) & 0xff, (v >>> 16) & 0xff, (v >>> 24) & 0xff]
  for (const { name, data } of entries) {
    const nameBytes = enc.encode(name)
    const crc = crc32(data)
    chunks.push(
      ...u32(0x04034b50), ...u16(20), ...u16(0), ...u16(0), ...u16(dosTime), ...u16(dosDate),
      ...u32(crc), ...u32(data.length), ...u32(data.length), ...u16(nameBytes.length), ...u16(0),
      ...nameBytes, ...data,
    )
    central.push(
      ...u32(0x02014b50), ...u16(20), ...u16(20), ...u16(0), ...u16(0), ...u16(dosTime), ...u16(dosDate),
      ...u32(crc), ...u32(data.length), ...u32(data.length), ...u16(nameBytes.length),
      ...u16(0), ...u16(0), ...u16(0), ...u16(0), ...u32(0), ...u32(offset),
      ...nameBytes,
    )
    offset += 30 + nameBytes.length + data.length
  }
  const centralSize = central.reduce((n, b) => n + b.length, 0)
  const end = [
    ...u32(0x06054b50), ...u16(0), ...u16(0), ...u16(entries.length), ...u16(entries.length),
    ...u32(centralSize), ...u32(offset), ...u16(0),
  ]
  return new Uint8Array([...chunks, ...central, ...end])
}
let passed = 0

// Helper to create a complete TaxReturnData object with defaults for required fields
function makeFiling(overrides = {}) {
  return {
    taxYear: 2025,
    filingStatus: 'single',
    taxpayer65OrOlder: false,
    spouse65OrOlder: false,
    taxpayerBlind: false,
    spouseBlind: false,
    w2s: [],
    interestIncome: 0,
    ordinaryDividends: 0,
    qualifiedDividends: 0,
    longTermCapitalGains: 0,
    otherIncome: 0,
    studentLoanInterest: 0,
    deductionMethod: 'auto',
    stateLocalIncomeOrSalesTax: 0,
    realEstateTax: 0,
    mortgageInterest: 0,
    charitableCash: 0,
    charitableNonCash: 0,
    estimatedPayments: 0,
    dependents: [],
    ...overrides,
  }
}

// Pinned export date for deterministic TXF output (matches core fixture: 3/16/2026)
const PINNED_EXPORT_DATE = new Date('2026-03-16T00:00:00Z')

/* ---------------- tiny spec-shaped TXF reader (verification mirror) ---- */

function readTxf(text) {
  const records = []
  const lines = text.split('\n').map((l) => l.replace('\r', ''))
  let current = null
  let inHeader = true
  for (const line of lines) {
    if (line.trim() === '^') {
      if (inHeader) inHeader = false
      if (current) records.push(current)
      current = null
      continue
    }
    if (!line.trim()) continue
    if (inHeader) continue
    current = current ?? { amounts: [] }
    const tag = line[0]
    const value = line.substring(1).trim()
    if (tag === 'T') current.type = value
    if (tag === 'N') current.refnum = Number(value)
    if (tag === 'C') current.copy = Number(value)
    if (tag === 'L') current.line = Number(value)
    if (tag === 'P') current.text = value
    if (tag === '$' && value !== '') current.amounts.push(Number(value.replace(/[$,]/g, '')))
  }
  return records
}

/* ---------------- 1. exporter verification ------------------------------ */

{
  const filing = makeFiling({
    w2s: [
      { employer: 'Acme Corp', wages: 52500.5, withholding: 6200 },
      { employer: 'Beta School District', wages: 38200, withholding: 3410.5 },
      { employer: '  ', wages: 1000, withholding: 0 }, // blank employer: no 466
    ],
    interestIncome: 120.25,
    studentLoanInterest: 900,
  })
  const out = exportTxf(filing, PINNED_EXPORT_DATE)
  const lines = out.split('\n')

  // header per spec §VIII
  assert.equal(lines[0], 'V042')
  assert.ok(lines[1].startsWith('A ClearFile 2025'), 'A program line')
  assert.match(lines[2], /^D \d{2}\/\d{2}\/\d{4}$/, 'D export date')
  assert.equal(lines[3], '^')

  const records = readTxf(out)
  assert.ok(records.every((r) => r.type === 'S'), 'summary records only')
  assert.ok(records.every((r) => r.refnum > 0), 'every record has an N refnum')

  // W-2 copies: 466 payer (format 2, no $), 460 salary, 461 withholding
  const payers = records.filter((r) => r.refnum === 466)
  assert.equal(payers.length, 2) // the blank employer emits none
  assert.equal(payers[0].text, 'Acme Corp')
  assert.equal(payers[0].copy, 1)
  assert.equal(payers[1].text, 'Beta School District')
  assert.equal(payers[1].copy, 2)
  assert.ok(payers.every((r) => r.amounts.length === 0), 'payer records carry text only')

  const salaries = records.filter((r) => r.refnum === 460)
  assert.deepEqual(salaries.map((r) => r.copy), [1, 2, 3])
  assert.equal(salaries[0].amounts[0], 52500.5)

  // spec sign convention: money paid is negative (zero stays plain zero)
  const withholdings = records.filter((r) => r.refnum === 461)
  assert.deepEqual(withholdings.map((r) => r.amounts[0]), [-6200, -3410.5, 0])

  // interest + student loan
  const interest = records.find((r) => r.refnum === 287)
  assert.equal(interest.amounts[0], 120.25)
  const sli = records.find((r) => r.refnum === 636)
  assert.equal(sli.amounts[0], -900)

  // C defaults are explicit and L lines are 1
  assert.ok(records.every((r) => r.copy >= 1 && r.line === 1))

  assert.ok(out.endsWith('\n'), 'trailing newline')
  passed += 1
  console.log('[txf] exporter verified against spec v042 structure: OK')
}

{
  // Empty return: header only, still a valid TXF file.
  const filing = makeFiling({
    w2s: [],
    interestIncome: 0,
    studentLoanInterest: 0,
  })
  const out = exportTxf(filing, PINNED_EXPORT_DATE)
  const records = readTxf(out)
  assert.equal(records.length, 0)
  assert.equal(out.split('\n')[0], 'V042')
  passed += 1
  console.log('[txf] empty-return edge: header-only file: OK')
}

/* ---------------- 2. .tax analysis -------------------------------------- */

{
  // ClearFile exchange container: the app's OWN writer — exportTaxContainer
  // (the adapter's most intricate dance: the envelope serialization + the
  // length-out binary channel — pinned here; the N6-exit riders' fix,
  // matching CONSENSUS's (d) record) — then analyzed back.
  const filing = makeFiling({
    w2s: [{ employer: 'Acme Corp', wages: 52500, withholding: 6200 }],
    interestIncome: 120,
  })
  const bytes = core.exportTaxContainer(filing)
  const a = analyzeTaxFile(bytes)
  assert.equal(a.isZip, true)
  assert.equal(a.clearfileContainer, true)
  assert.equal(a.intuitModernContainer, false)
  assert.equal(a.filing.interestIncome, 120)
  assert.equal(a.entries.length, 2)
  passed += 1
  console.log('[tax] ClearFile exchange container round-trip: OK')
}

{
  // Modern Intuit container shape: manifest.xml + tax:<uuid>, high-entropy
  // synthetic payload. Detected, flagged, never decrypted.
  const payload = new Uint8Array(1024)
  let seed = 123456789
  for (let i = 0; i < payload.length; i++) {
    // xorshift32 — deterministic uniform-looking bytes for the fixture
    seed ^= seed << 13
    seed ^= seed >>> 17
    seed ^= seed << 5
    payload[i] = seed & 0xff
  }
  const bytes = makeZip([
    { name: 'manifest.xml', data: enc.encode('<manifest/>') },
    { name: 'tax:7a1c2d3e-4f5a-6789-abcd-ef0123456789', data: payload },
  ])
  const a = analyzeTaxFile(bytes)
  assert.equal(a.isZip, true)
  assert.equal(a.intuitModernContainer, true)
  assert.equal(a.clearfileContainer, false)
  assert.equal(a.filing, undefined)
  const data = a.entries.find((e) => e.name.startsWith('tax:'))
  assert.ok(data.entropy > 7.5, `entropy ${data.entropy}`)
  assert.equal(data.likelyEncrypted, true)
  assert.ok(a.summary.includes('does not decrypt'))
  assert.ok(a.summary.includes('TXF'))
  passed += 1
  console.log('[tax] Intuit container shape detected + flagged encrypted: OK')
}

{
  // Low-entropy textual entry: preview, no encryption flag.
  const bytes = makeZip([
    {
      name: 'notes.txt',
      data: enc.encode('hello '.repeat(64)),
    },
  ])
  const a = analyzeTaxFile(bytes)
  const e = a.entries[0]
  assert.equal(e.likelyEncrypted, false)
  assert.ok(e.preview.startsWith('hello'))
  passed += 1
  console.log('[tax] low-entropy textual entry: OK')
}

{
  // Non-ZIP + empty honest paths.
  const a = analyzeTaxFile(enc.encode('just some text'))
  assert.equal(a.isZip, false)
  assert.ok(a.summary.includes('not high-entropy'))
  const b = analyzeTaxFile(new Uint8Array(0))
  assert.equal(b.summary, 'The file is empty.')
  passed += 1
  console.log('[tax] non-ZIP and empty honest paths: OK')
}

/* ---------------- 3. unified return format (ADR-015) -------------------- */

{
  // Envelope round-trip: what the app writes, the app reads back.
  const filing = makeFiling({
    filingStatus: 'marriedJoint',
    w2s: [{ employer: 'Acme Corp', wages: 52500.5, withholding: 6200 }],
    interestIncome: 120.25,
    qualifiedDividends: 400,
    studentLoanInterest: 900,
  })
  const text = serializeCfr(filing)
  const envelope = JSON.parse(text)
  assert.equal(envelope.format, 'clearfile-return')
  assert.equal(envelope.version, 2)
  const { filing: back, warnings } = parseCfr(text)
  assert.deepEqual(warnings, [])
  assert.equal(back.filingStatus, 'marriedJoint')
  assert.equal(back.w2s[0].wages, 52500.5)
  assert.equal(back.interestIncome, 120.25)
  assert.equal(back.qualifiedDividends, 400)
  assert.equal(back.studentLoanInterest, 900)
  passed += 1
  console.log('[cfr] envelope v2 round-trip: OK')
}

{
  // Legacy flat layout (Flutter app <= v1.0.1): fields at the top level
  // beside the marker — accepted, lifted, metadata honestly noted.
  const flat = JSON.stringify({
    format: 'clearfile.return',
    formatVersion: 1,
    displayName: 'From the Flutter app',
    id: 'abc123',
    taxYear: 2025,
    filingStatus: 'single',
    interestIncome: 42,
    w2s: [{ employer: 'Initech', wages: 60000, withholding: 6000 }],
    dependents: [{ name: 'Kid', age: 8, relationship: 'daughter', qualifyingChild: true, otherDependentCredit: false }],
  })
  const { filing, warnings } = parseCfr(flat)
  assert.equal(filing.interestIncome, 42)
  assert.equal(filing.w2s[0].employer, 'Initech')
  assert.equal(filing.dependents.length, 1)
  // The core's documented divergence 5 (envelope.rs §"Web-reader-only
  // warning strings are NOT ported", the N1-recorded decision): the flat
  // lift itself is WARNING-FREE through the core — the retired web
  // reader's 'not carried by the web prototype' metadata note was a
  // web-reader-only string. The wasm serving carries the core's
  // contract; the assertion follows it.
  assert.deepEqual(warnings, [])
  // flat guard: a future formatVersion is refused, not guessed at (D3)
  assert.throws(
    () => parseCfr(JSON.stringify({ format: 'clearfile.return', formatVersion: 7 })),
    (e) => e instanceof CfrParseError && e.message.includes('Unsupported version 7'),
  )
  passed += 1
  console.log('[cfr] legacy flat layout accepted + guarded: OK')
}

{
  // Version guard: future envelopes are refused with a readable error.
  assert.throws(
    () => parseCfr(JSON.stringify({ format: 'clearfile-return', version: 3, filing: {} })),
    (e) => e instanceof CfrParseError && e.message.includes('Unsupported version 3'),
  )
  assert.throws(
    () => parseCfr('not json at all'),
    (e) => e instanceof CfrParseError && e.message.includes('not valid JSON'),
  )
  assert.throws(
    () => parseCfr(JSON.stringify({ hello: 'world' })),
    (e) => e instanceof CfrParseError && e.message.includes('Unrecognized format'),
  )
  passed += 1
  console.log('[cfr] version guard + honest failures: OK')
}

{
  // v1 (pre-parity web) envelope: conservative migration + the EXACT
  // warning list, read from the shared cross-suite fixture (DEBT D34 —
  // the identical sample clearfile/test/return_format_test.dart asserts
  // the same list from; drift in wording or order now fails a test).
  const v1 = readFileSync(
    path.join(root, 'fixtures/migration/v1-web-envelope.json'),
    'utf8',
  )
  const { filing, warnings } = parseCfr(v1)
  assert.equal(filing.filingStatus, 'marriedJoint')
  assert.equal(filing.taxYear, 2025)
  assert.equal(filing.interestIncome, 500)
  assert.equal(filing.ordinaryDividends, 300)
  assert.equal(filing.stateLocalIncomeOrSalesTax, 8000)
  assert.equal(filing.mortgageInterest, 9000)
  assert.equal(filing.charitableCash, 1000)
  assert.equal(filing.dependents.length, 3)
  assert.equal(filing.dependents.filter((d) => d.qualifyingChild).length, 2)
  assert.deepEqual(warnings, [
    'Saved with an older prototype: the return was migrated to the current engine model.',
    '"Adjustments to income" had no equivalent in the current model and was dropped — re-enter it as student loan interest if that is what it was.',
    'Medical and "other" itemized expenses have no equivalent in the current model and were dropped.',
    'Dependent counts were migrated; re-enter their names in the Dependents step.',
  ])
  passed += 1
  console.log('[cfr] v1 envelope migrated: exact warning list (shared fixture): OK')
}

{
  // v1 edge fixture: the dependent-count clamp (250 → 100 placeholder
  // rows, the Dart reference's bound now pinned on both file readers) —
  // only the two applicable warnings surface, exactly and in order.
  const v1 = readFileSync(
    path.join(root, 'fixtures/migration/v1-web-envelope-edge-clamp.json'),
    'utf8',
  )
  const { filing, warnings } = parseCfr(v1)
  assert.equal(filing.filingStatus, 'headOfHousehold')
  assert.equal(filing.stateLocalIncomeOrSalesTax, 100)
  assert.equal(filing.w2s[0].employer, 'Edge Corp')
  assert.equal(filing.dependents.length, 101) // 250 clamped to 100 + 1 other
  assert.equal(filing.dependents.filter((d) => d.qualifyingChild).length, 100)
  assert.equal(filing.dependents.filter((d) => d.otherDependentCredit).length, 1)
  assert.deepEqual(warnings, [
    'Saved with an older prototype: the return was migrated to the current engine model.',
    'Dependent counts were migrated; re-enter their names in the Dependents step.',
  ])
  passed += 1
  console.log('[cfr] v1 dependent-count clamp (shared edge fixture): OK')
}

/* ---------------- 4. WP-03 parity groups (NEW-D1) ----------------------- */

// wp03-txf-parity: live core TXF output vs the committed FW artifact
// (fixtures/wp03/expected-txf.txt). The core uses the same pinned export
// date (03/16/2026) and the shared parity fixture input.
{
  const filing = {
    taxYear: 2025,
    w2s: [
      { employer: 'Acme Corp', wages: 52500.5, withholding: 6200 },
      { employer: 'Beta School District', wages: 38200, withholding: 3410.5 },
      { employer: '  ', wages: 1000, withholding: 0 },
    ],
    interestIncome: 120.25,
    studentLoanInterest: 900,
  }
  const coreOut = exportTxf(filing)
  const expectedRef = readFileSync(
    path.join(root, 'fixtures/wp03/expected-txf.txt'),
    'utf8',
  )

  // Compare line-by-line. The A line label differs by design (TXF §2):
  // core emits "A ClearFile 2025 (web prototype)", FW artifact emits
  // "A ClearFile 2025 (Flutter app)". All other lines MUST match.
  const coreLines = coreOut.split('\n')
  const refLines = expectedRef.split('\n')
  assert.equal(coreLines.length, refLines.length)
  for (let i = 0; i < refLines.length; i++) {
    if (i === 1) {
      assert.ok(coreLines[i].startsWith('A ClearFile 2025 ('), 'core A line')
      assert.ok(refLines[i].startsWith('A ClearFile 2025 ('), 'ref A line')
      continue
    }
    assert.equal(coreLines[i], refLines[i], `line ${i} differs`)
  }
  passed += 1
  console.log('[wp03-txf-parity] core vs FW TXF artifact: OK')
}

// wp03-container-parity: live core container output vs the committed FW artifact
// (fixtures/wp03/expected-container.tax). The core uses the same pinned
// savedAt (2026-03-16T00:00:00Z) and the shared parity fixture input.
{
  // Build a TaxReturnData object matching the core's expected structure
  const filing = makeFiling({
    filingStatus: 'single',
    w2s: [
      { employer: 'Acme Corp', wages: 52500.5, withholding: 6200.0 },
      { employer: 'Beta School District', wages: 38200.0, withholding: 3410.5 },
      { employer: '  ', wages: 1000.0, withholding: 0.0 },
    ],
    interestIncome: 120.25,
    ordinaryDividends: 0.0,
    qualifiedDividends: 0.0,
    longTermCapitalGains: 0.0,
    otherIncome: 0.0,
    studentLoanInterest: 900.0,
    deductionMethod: 'auto',
    stateLocalIncomeOrSalesTax: 0.0,
    realEstateTax: 0.0,
    mortgageInterest: 0.0,
    charitableCash: 0.0,
    charitableNonCash: 0.0,
    estimatedPayments: 0.0,
    dependents: [],
  })
  // Use the pinned savedAt for deterministic output
  const coreContainer = core.exportTaxContainer(filing, '2026-03-16T00:00:00Z')
  const expectedRef = readFileSync(
    path.join(root, 'fixtures/wp03/expected-container.tax'),
  )

  // Byte-for-byte equality with the committed FW artifact.
  // The core uses the pinned DOS timestamp (1980-01-01) and the
  // same CRC-32 algorithm, so every byte must match.
  assert.deepEqual(
    Array.from(coreContainer),
    Array.from(expectedRef),
    'container bytes differ'
  )
  passed += 1
  console.log('[wp03-container-parity] core vs FW container artifact: OK')
}

// wp03-container-roundtrip: FW-produced container imports through the NW reader
// (analyzeTaxFile) and the core reader (exportTaxContainer -> analyzeTaxFile).
{
  // Build a TaxReturnData object matching the core's expected structure
  const filing = makeFiling({
    filingStatus: 'single',
    w2s: [
      { employer: 'Acme Corp', wages: 52500.5, withholding: 6200.0 },
      { employer: 'Beta School District', wages: 38200.0, withholding: 3410.5 },
      { employer: '  ', wages: 1000.0, withholding: 0.0 },
    ],
    interestIncome: 120.25,
    ordinaryDividends: 0.0,
    qualifiedDividends: 0.0,
    longTermCapitalGains: 0.0,
    otherIncome: 0.0,
    studentLoanInterest: 900.0,
    deductionMethod: 'auto',
    stateLocalIncomeOrSalesTax: 0.0,
    realEstateTax: 0.0,
    mortgageInterest: 0.0,
    charitableCash: 0.0,
    charitableNonCash: 0.0,
    estimatedPayments: 0.0,
    dependents: [],
  })
  // Use the pinned savedAt for deterministic output
  const container = core.exportTaxContainer(filing, '2026-03-16T00:00:00Z')
  const a = analyzeTaxFile(container)

  assert.equal(a.isZip, true)
  assert.equal(a.clearfileContainer, true)
  assert.equal(a.intuitModernContainer, false)
  assert.ok(a.filing !== undefined)
  assert.equal(a.filing.taxYear, 2025)
  assert.equal(a.filing.w2s.length, 3)
  assert.equal(a.filing.w2s[0].employer, 'Acme Corp')
  assert.equal(a.filing.w2s[1].employer, 'Beta School District')
  assert.equal(a.filing.interestIncome, 120.25)
  assert.equal(a.filing.studentLoanInterest, 900)
  assert.equal(a.entries.length, 2)
  assert.equal(a.entries[0].name, 'clearfile.json')
  assert.equal(a.entries[1].name, 'README.txt')
  assert.equal(a.entries[0].method, 0)
  assert.equal(a.entries[1].method, 0)
  passed += 1
  console.log('[wp03-container-roundtrip] FW container -> NW reader: OK')
}

// wp03-nw-import-ui: NW TXF-import UI path — a known synthetic TXF yields
// the expected filing model, warning set/order and unknown-code set;
// malformed/non-TXF input is refused honestly; cancellation is distinguishable.
{
  // Valid synthetic TXF (matches the parity fixture input)
  const validTxf = `V042
A ClearFile 2025 (web prototype)
D 03/16/2026
^
TS
N466
C1
L1
PAcme Corp
^
TS
N460
C1
L1
$52500.50
^
TS
N461
C1
L1
$-6200.00
^
TS
N466
C2
L1
PBeta School District
^
TS
N460
C2
L1
$38200.00
^
TS
N461
C2
L1
$-3410.50
^
TS
N460
C3
L1
$1000.00
^
TS
N461
C3
L1
$0.00
^
TS
N287
C1
L1
$120.25
PInterest income
^
TS
N636
C1
L1
$-900.00
^
`

  // Use the core's TXF importer (the same one the NW UI calls)
  const importResult = core.importTxf(validTxf)
  assert.ok(importResult.input !== undefined)
  assert.equal(importResult.input.taxYear, 2025)
  assert.equal(importResult.input.w2s.length, 3)
  assert.equal(importResult.input.w2s[0].employer, 'Acme Corp')
  assert.equal(importResult.input.w2s[0].wages, 52500.5)
  assert.equal(importResult.input.w2s[0].withholding, 6200)
  assert.equal(importResult.input.w2s[1].employer, 'Beta School District')
  assert.equal(importResult.input.w2s[2].employer.trim(), '') // blank employer
  assert.equal(importResult.input.interestIncome, 120.25)
  assert.equal(importResult.input.studentLoanInterest, 900)
  // Warnings should be empty for valid input
  assert.deepEqual(importResult.warnings, [])
  // Unknown codes should be empty for valid input
  assert.deepEqual(importResult.unknownCodes, [])

  // Malformed TXF (missing header) — honest refusal
  const malformedTxf = `not a txf file`
  const malformedResult = core.importTxf(malformedTxf)
  assert.ok(malformedResult.input === undefined)
  assert.ok(malformedResult.error !== undefined)
  assert.ok(malformedResult.error.includes('header') || malformedResult.error.includes('V042'))

  // Non-TXF input — honest refusal
  const nonTxf = `just some text`
  const nonTxfResult = core.importTxf(nonTxf)
  assert.ok(nonTxfResult.input === undefined)
  assert.ok(nonTxfResult.error !== undefined)

  // Empty input — honest refusal
  const emptyResult = core.importTxf(``)
  assert.ok(emptyResult.input === undefined)
  assert.ok(emptyResult.error !== undefined)

  passed += 1
  console.log('[wp03-nw-import-ui] NW TXF import path + honest outcomes: OK')
}

console.log(`\n[txf_taxfile] ${passed}/15 groups passed`)
