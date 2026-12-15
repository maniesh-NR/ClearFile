// SPDX-License-Identifier: GPL-3.0-only
/// TXF (Tax Exchange Format, V042) **export** — the published spec's
/// writer profile (`docs/formats/txf.md` §5), the Flutter twin of the
/// reference writer in the Rust core (`core/src/txf.rs`, `export_txf`).
///
/// The output is byte-identical to the reference writer on every line
/// except the `A` program label, which TXF §2 marks informational: this
/// writer emits `A ClearFile <year> (Flutter app)`, the core emits
/// `A ClearFile <year> (web prototype)`. Header (`V042` / `A` / `D`),
/// the `^` terminators, every record's refnum / copy / line / sign /
/// text layout, and the trailing newline are identical; the parity is
/// pinned byte-for-byte by `clearfile/test/txf_export_test.dart` against
/// `fixtures/wp03/expected-txf.txt` (the core's own output for the
/// shared parity fixture).
///
/// Scope is the PUBLISHED writer profile only — the demo subset:
/// W-2 wages (460, positive), W-2 withholding (461, negative), W-2
/// payer (466, text-only, only when the employer is non-blank),
/// interest (287, positive, described), student-loan interest (636,
/// negative). No certificates, no adjustments, no detail records, and
/// nothing about any other return data ever leaves the app through this
/// path.
library;

import 'dart:typed_data';

import '../models/tax_return.dart';

/// The `A` line label for this writer. Informational only (TXF §2);
/// pinned so the parity test can assert the single permitted difference.
const String txfFlutterProgramLabel = 'Flutter app';

/// Exports [filing] in the TXF V042 writer profile.
///
/// [exportDate] supplies the export-date line (`D MM/DD/YYYY`); the app
/// passes `DateTime.now()`. Tests pass a pinned instant so the output is
/// deterministic — the Flutter UI never relies on wall-clock for
/// cross-implementation comparisons.
///
/// Throws [ArgumentError] (before any output is produced) when a monetary
/// input this writer consumes — W-2 wages/withholding, interest income,
/// or student-loan interest — is non-finite (NaN or ±infinity). The
/// optional interest/student-loan fields are validated unconditionally:
/// a NaN would otherwise fail the `> 0` emit test and silently disappear
/// from the export. Callers surface the throw as the ordinary honest
/// export failure; no file is written.
///
/// Also throws [ArgumentError] when a (trimmed) employer name contains an
/// embedded CR or LF: TXF is line-oriented, so such text would corrupt
/// the record structure and could inject additional records. The name is
/// refused, never sanitized. Edge whitespace is still trimmed first, so
/// the blank-employer behavior (no `466` record) is unchanged.
String exportTxf(TaxReturnData filing, {DateTime? exportDate}) {
  _requireFiniteMoney(filing.interestIncome, 'interestIncome');
  _requireFiniteMoney(filing.studentLoanInterest, 'studentLoanInterest');
  for (final w2 in filing.w2s) {
    _requireFiniteMoney(w2.wages, 'wages');
    _requireFiniteMoney(w2.withholding, 'withholding');
  }
  final date = exportDate ?? DateTime.now();
  final lines = <String>[
    'V042',
    'A ClearFile ${filing.taxYear} ($txfFlutterProgramLabel)',
    'D ${_pad2(date.month)}/${_pad2(date.day)}/${date.year}',
    '^',
  ];
  for (var i = 0; i < filing.w2s.length; i++) {
    final copy = i + 1;
    final w2 = filing.w2s[i];
    final employer = w2.employer.trim();
    _requireSingleLineEmployer(employer);
    if (employer.isNotEmpty) {
      lines.addAll(_record(466, null, copy, 1, employer));
    }
    lines.addAll(_record(460, w2.wages, copy, 1, null));
    // Spec §VII.B: money paid is negative. A zero stays a plain zero.
    lines.addAll(_record(461, -w2.withholding, copy, 1, null));
  }
  if (filing.interestIncome > 0) {
    lines.addAll(_record(287, filing.interestIncome, 1, 1, 'Interest income'));
  }
  if (filing.studentLoanInterest > 0) {
    lines.addAll(_record(636, -filing.studentLoanInterest, 1, 1, null));
  }
  return '${lines.join('\n')}\n';
}

/// One TS record: `TS`, `N<code>`, explicit `C<copy>` and `L<line>`,
/// the `$<amount>` line for amount records, the `P<text>` line for
/// described ones, then the `^` terminator (port of `ts_record`,
/// core/src/txf.rs). [amount] is `null` for text-only (format 2) records.
List<String> _record(
  int code,
  double? amount,
  int copy,
  int line,
  String? text,
) {
  final out = <String>['TS', 'N$code', 'C$copy', 'L$line'];
  if (amount != null) {
    out.add('\$${txfMoney(amount)}');
  }
  // Core parity (txf.ts/core txf.rs `if (opts.text)`): only a NON-EMPTY
  // text emits the P line.
  if (text != null && text.isNotEmpty) {
    out.add('P$text');
  }
  out.add('^');
  return out;
}

/// The signed money line body: a negative value renders `-` followed by
/// the absolute value's fixed-2 form; a zero stays plain (`-0.0 < 0` is
/// false, so `-w2.withholding` of a zero amount emits `0.00`, not `-0.00`).
/// ECMAScript `toFixed(2)` on the non-negative value (the core's
/// `money`/`ecma_to_fixed_2`), ported bit-exactly.
String txfMoney(double value) {
  final negative = value < 0;
  return '${negative ? '-' : ''}${ecmaToFixed2(value.abs())}';
}

/// ECMAScript `Number.prototype.toFixed(2)` on a NON-NEGATIVE value `x`
/// (NaN/Infinity render as `NaN`/`Infinity` for totality; callers never
/// reach them with finite model values).
///
/// Exact arithmetic, not "multiply by 100 and round": the result is the
/// integer `n` minimizing `|n/100 - x|`, ties to the larger `n`. This is
/// the reference behavior of V8's `toFixed` and of the Rust core's
/// `ecma_to_fixed_2` for every finite input — including the tie cases
/// (e.g. `2.675 -> "2.67"`) and `x >= 1e21` (which ECMAScript renders
/// with `Number#toString`, e.g. `"1e+21"`).
String ecmaToFixed2(double x) {
  if (x.isNaN) return 'NaN';
  if (x.isInfinite) return 'Infinity';
  if (x >= 1e21) return x.toString();

  final bytes = ByteData(8)..setFloat64(0, x, Endian.little);
  final hi = bytes.getUint32(4, Endian.little); // sign(1) | exponent(11) | mantissa high(20)
  final lo = bytes.getUint32(0, Endian.little); // mantissa low 32 bits
  final expField = (hi >> 20) & 0x7ff;
  if (expField == 0) {
    // Zero or subnormal: 100*x < 2^-1068 rounds to 0.00.
    return '0.00';
  }
  // The 53-bit significand m: implicit leading 1 plus the stored fraction.
  final m = ((BigInt.from(hi & 0x000fffff) << 32) | BigInt.from(lo)) + (BigInt.one << 52);
  final e = expField - 1023 - 52; // x == m * 2^e exactly
  final hundred = BigInt.from(100);

  BigInt n;
  if (e >= 0) {
    n = m * hundred * (BigInt.one << e);
  } else {
    final k = -e;
    final num = m * hundred;
    if (k >= 64) {
      // d = 2^k >= 2^64 > 2*num (num = m*100 < 2^60): 100x < 0.5 rounds
      // to zero — the same bound the reference writer uses.
      return '0.00';
    }
    final d = BigInt.one << k;
    final q = num ~/ d;
    final r = num % d;
    n = (BigInt.two * r >= d) ? q + BigInt.one : q; // strictly past/at half → up
  }
  final whole = n ~/ hundred;
  final frac = (n % hundred).toInt();
  return '$whole.${frac.toString().padLeft(2, '0')}';
}

/// Refuses a non-finite monetary input (NaN/±infinity) by field name.
/// Finite behavior is untouched, including negative zero.
void _requireFiniteMoney(double value, String field) {
  if (!value.isFinite) {
    throw ArgumentError.value(
      value,
      field,
      'TXF export requires a finite monetary value',
    );
  }
}

/// Refuses employer text with an embedded CR/LF (see [exportTxf]).
/// [employer] is the already-trimmed value, so edge whitespace (including
/// a wholly blank name) keeps its existing behavior.
void _requireSingleLineEmployer(String employer) {
  if (employer.contains('\r') || employer.contains('\n')) {
    throw ArgumentError.value(
      employer,
      'employer',
      'TXF payer name must be a single line',
    );
  }
}

String _pad2(int v) => v.toString().padLeft(2, '0');
