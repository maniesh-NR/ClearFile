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
execFileSync(process.execPath, [
  path.join(root, 'node_modules', 'typescript', 'bin', 'tsc'),
  '-p', 'scripts/tsconfig.files.json',
], {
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
  const filing = {
    taxYear: 2025,
    w2s: [
      { employer: 'Acme Corp', wages: 52500.5, withholding: 6200 },
      { employer: 'Beta School District', wages: 38200, withholding: 3410.5 },
      { employer: '  ', wages: 1000, withholding: 0 }, // blank employer: no 466
    ],
    interestIncome: 120.25,
    studentLoanInterest: 900,
  }
  const out = exportTxf(filing)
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
  const out = exportTxf({
    taxYear: 2025,
    w2s: [],
    interestIncome: 0,
    studentLoanInterest: 0,
  })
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
  const filing = {
    taxYear: 2025,
    w2s: [{ employer: 'Acme Corp', wages: 52500, withholding: 6200 }],
    interestIncome: 120,
  }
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
  const filing = {
    taxYear: 2025,
    filingStatus: 'marriedJoint',
    w2s: [{ employer: 'Acme Corp', wages: 52500.5, withholding: 6200 }],
    interestIncome: 120.25,
    qualifiedDividends: 400,
    studentLoanInterest: 900,
  }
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

const WP03_SAVED_AT = '2026-03-16T00:00:00Z'
// exportTxf uses local calendar getters, so construct the local date.
const WP03_EXPORT_DATE = new Date(2026, 2, 16, 12)
function wp03Filing() {
  return {
    id: 'test-fixture',
    displayName: 'Fixture return',
    created: WP03_SAVED_AT,
    modified: WP03_SAVED_AT,
    taxYear: 2025,
    filingStatus: 'single',
    taxpayer65OrOlder: false,
    spouse65OrOlder: false,
    taxpayerBlind: false,
    spouseBlind: false,
    w2s: [
      { employer: 'Acme Corp', wages: 52500.5, withholding: 6200 },
      { employer: 'Beta School District', wages: 38200, withholding: 3410.5 },
      { employer: '  ', wages: 1000, withholding: 0 },
    ],
    interestIncome: 120.25,
    ordinaryDividends: 0,
    qualifiedDividends: 0,
    longTermCapitalGains: 0,
    otherIncome: 0,
    studentLoanInterest: 900,
    deductionMethod: 'auto',
    stateLocalIncomeOrSalesTax: 0,
    realEstateTax: 0,
    mortgageInterest: 0,
    charitableCash: 0,
    charitableNonCash: 0,
    estimatedPayments: 0,
    dependents: [],
  }
}

// The production adapter deliberately keeps its original signature.
// Scope the test clock to the synchronous export only; the original Date
// constructor is restored even if the export throws. Match the precise
// caller-supplied timestamp spelling of the independent core fixture.
function exportWp03Container(filing) {
  const RealDate = globalThis.Date
  class PinnedDate extends RealDate {
    constructor(...args) {
      super(...(args.length ? args : [WP03_SAVED_AT]))
      this.pinned = args.length === 0
    }
    toISOString() {
      return this.pinned ? WP03_SAVED_AT : super.toISOString()
    }
    static now() {
      return RealDate.parse(WP03_SAVED_AT)
    }
  }
  globalThis.Date = PinnedDate
  try {
    return core.exportTaxContainer(filing)
  } finally {
    globalThis.Date = RealDate
  }
}

// The Flutter golden tests independently compare the actual Flutter writers
// with these Rust-generated references. CI runs Flutter before this script.
const wp03TxfReference = readFileSync(path.join(root, 'fixtures/wp03/expected-txf.txt'), 'utf8')
const wp03ContainerReference = readFileSync(path.join(root, 'fixtures/wp03/expected-container.tax'))

{
  const actual = exportTxf(wp03Filing(), WP03_EXPORT_DATE)
  assert.equal(actual, wp03TxfReference, 'live core TXF differs from core reference')
  passed += 1
  console.log('[wp03-txf-parity] live core vs reference (also checked by Flutter): OK')
}

{
  const actual = exportWp03Container(wp03Filing())
  assert.deepEqual(Buffer.from(actual), wp03ContainerReference, 'container bytes differ')
  passed += 1
  console.log('[wp03-container-parity] live core vs reference (also checked by Flutter): OK')
}

{
  // Read the exact reference bytes matched by the Flutter golden test,
  // not a second invocation of the Rust writer. Cross-surface evidence
  // requires the Flutter A3 test to pass on the same revision.
  const a = analyzeTaxFile(new Uint8Array(wp03ContainerReference))
  assert.equal(a.isZip, true)
  assert.equal(a.clearfileContainer, true)
  assert.equal(a.intuitModernContainer, false)
  assert.ok(a.filing)
  assert.equal(a.filing.taxYear, 2025)
  assert.deepEqual(a.filing.w2s, wp03Filing().w2s)
  assert.equal(a.filing.interestIncome, 120.25)
  assert.equal(a.filing.studentLoanInterest, 900)
  assert.deepEqual(a.entries.map(e => [e.name, e.method]), [
    ['clearfile.json', 0], ['README.txt', 0],
  ])
  passed += 1
  console.log('[wp03-container-roundtrip] reference matched by Flutter -> NW reader: OK')
}

{
  const imported = core.importTxf(wp03TxfReference)
  assert.equal(imported.displayName, 'Imported from TXF')
  assert.equal(imported.input.taxYear, 2025)
  assert.deepEqual(imported.input.w2s, [
    { employer: 'Acme Corp', wages: 52500.5, withholding: 6200 },
    { employer: 'Beta School District', wages: 38200, withholding: 3410.5 },
    { employer: '', wages: 1000, withholding: 0 },
  ])
  assert.equal(imported.input.interestIncome, 120.25)
  assert.equal(imported.input.studentLoanInterest, 900)
  const yearWarning = 'TXF carries no tax-year field; the export date is 2026, so the return stays on 2025 — edit it after import.'
  assert.deepEqual(imported.warnings, [yearWarning])
  assert.deepEqual(imported.unknownCodes, [])

  const unknown = core.importTxf(wp03TxfReference + 'TS\nN999999\nC1\nL1\n$1.00\n^\n')
  assert.deepEqual(unknown.unknownCodes, [999999])
  assert.deepEqual(unknown.warnings, [
    yearWarning, 'Refnums present but not mapped by the demo scope: 999999.',
  ])
  for (const malformed of ['not a txf file', 'just some text', '']) {
    assert.throws(() => core.importTxf(malformed), /No importable summary \(TS\) records were found/)
  }

  // Source-level UI wiring assertions complement the importer contract
  // above and TypeScript checking. Cancellation must return before import.
  const menu = readFileSync(path.join(root, 'src/components/clearfile/filemenu.tsx'), 'utf8')
  assert.equal((menu.match(/Import TXF…/g) ?? []).length, 1)
  assert.match(menu, /ref=\{txfInputRef\}/)
  assert.match(menu, /onChange=\{\(e\) => void handleImportTxf\(e\)\}/)
  assert.match(menu, /async function handleImportTxf[\s\S]*?if \(!file\) return[\s\S]*?importTxf\(text\)/)
  assert.match(menu, /if \(file\.size > 5 \* 1024 \* 1024\)[\s\S]*?return[\s\S]*?await file\.text\(\)/)
  assert.match(menu, /if \(selection !== txfSelection\.current\) return\s+try \{\s+setPendingTxf\(\{ name: file\.name, result: importTxf\(text\) \}\)/)
  assert.match(menu, /<AlertDialogAction onClick=\{\(\) => \{[\s\S]*?loadFiling\(pendingTxf\.result\.input\)[\s\S]*?Replace return/)
  passed += 1
  console.log('[wp03-nw-import-ui] importer outcomes + static menu/cancellation wiring: OK')
}

{
  // S9-1: NW-path TXF validation. Non-finite JS values never reach Rust
  // as numbers (JSON marshaling nulls them), so the adapter refuses them
  // itself; multiline employer text reaches Rust as a string and the
  // core refuses it (FFI NULL -> CoreError). Valid edges unchanged.
  const nonFinite = [
    ['wages NaN', (f) => { f.w2s[0].wages = NaN }],
    ['withholding +Infinity', (f) => { f.w2s[0].withholding = Infinity }],
    ['interestIncome -Infinity', (f) => { f.interestIncome = -Infinity }],
    ['studentLoanInterest NaN', (f) => { f.studentLoanInterest = NaN }],
  ]
  for (const [label, mutate] of nonFinite) {
    const f = wp03Filing()
    mutate(f)
    assert.throws(() => exportTxf(f, WP03_EXPORT_DATE), /finite/, label)
  }
  for (const bad of ['Acme\nCorp', 'Acme\rCorp', 'Acme\r\nCorp', 'Acme\nTS\nN999\n$1.00\n^']) {
    const f = wp03Filing()
    f.w2s[0].employer = bad
    assert.throws(() => exportTxf(f, WP03_EXPORT_DATE), /single line/, `employer ${JSON.stringify(bad)}`)
  }
  {
    const f = wp03Filing()
    f.w2s[0].employer = 'Zürich Ünïcödé — Café ☕'
    f.w2s[0].withholding = -0
    const out = exportTxf(f, WP03_EXPORT_DATE)
    assert.ok(out.includes('PZürich Ünïcödé — Café ☕\n'), out)
    assert.ok(out.includes('N461\nC1\nL1\n$0.00'), out)
    assert.ok(!out.includes('$-0.00'), out)
  }
  // NW honest-failure wiring at BOTH export call sites: export evaluated
  // in try/catch (destructive toast + return) before downloadText, so a
  // refusal writes no file and cannot reach the success toast.
  const honestFailure = /try \{\s+text = exportTxf\(filing\)\s+\} catch \{[\s\S]*?variant: 'destructive',\s+\}\)\s+return\s+\}/
  for (const [label, file, fn] of [['filemenu', 'src/components/clearfile/filemenu.tsx', 'function exportTxfAction'], ['steps', 'src/components/clearfile/steps.tsx', 'function saveTxf']]) {
    const src = readFileSync(path.join(root, file), 'utf8')
    const start = src.indexOf(fn)
    assert.ok(start >= 0, `${label}: export function present`)
    const seg = src.slice(start, src.indexOf('\n  function ', start + 1) > start ? src.indexOf('\n  function ', start + 1) : undefined)
    assert.match(seg, honestFailure, `${label} export failure wrap`)
    assert.ok(seg.indexOf('downloadText(`clearfile-') > seg.indexOf('Could not export TXF.'), `${label}: download only after guarded export`)
    assert.match(seg, /downloadText\(`clearfile-/, `${label} download`)
    assert.match(seg, /`, text, 'application\/octet-stream'\)/, `${label} download text`)
  }
  passed += 1
  console.log('[s9-txf-validation] NW non-finite + multiline refusal, valid edges unchanged: OK')
}
assert.equal(passed, 16)
console.log(`\n[txf_taxfile] ${passed}/16 groups passed`)
