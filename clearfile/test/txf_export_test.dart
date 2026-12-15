// SPDX-License-Identifier: GPL-3.0-only
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:clearfile/io/txf_export.dart';
import 'package:clearfile/models/tax_return.dart';
import 'package:clearfile/models/w2.dart';

void main() {
  group('TXF export (Flutter) - byte parity with core reference', () {
    test('exports TXF V042 matching the core reference writer', () {
      // Shared parity fixture: the core's `export_txf` output for this
      // input is committed at `fixtures/wp03/expected-txf.txt`.
      // We replicate the exact same input (pinned export date so no
      // wall-clock dependency).
      final filing = TaxReturnData(
        taxYear: 2025,
        w2s: [
          W2Entry(employer: 'Acme Corp', wages: 52500.5, withholding: 6200),
          W2Entry(employer: 'Beta School District', wages: 38200, withholding: 3410.5),
          W2Entry(employer: '  ', wages: 1000, withholding: 0), // blank employer: no 466
        ],
        interestIncome: 120.25,
        studentLoanInterest: 900,
      );

      // Pinned export date: the core test uses 03/16/2026 (month=3, day=16, year=2026)
      // Use DateTime.utc to avoid local timezone interpretation of month/day/year.
      final txf = exportTxf(
        filing,
        exportDate: DateTime.utc(2026, 3, 16),
      );

      // Load the core reference output and compare line-by-line.
      // The `A` line label is informational (TXF §2) and differs:
      // core emits "A ClearFile 2025 (web prototype)", Flutter emits
      // "A ClearFile 2025 (Flutter app)". All other bytes MUST match.
      // Path is relative to the flutter test working directory (clearfile/ -> repo root is ..).
      final expectedRef = File('../fixtures/wp03/expected-txf.txt').readAsStringSync();
      final txfLines = txf.split('\n');
      final refLines = expectedRef.split('\n');
      expect(
        txfLines.where((line) => line.startsWith('N')).toSet(),
        {'N460', 'N461', 'N466', 'N287', 'N636'},
      );
      expect(txfLines.length, refLines.length);
      for (var i = 0; i < refLines.length; i++) {
        if (i == 1) {
          // A line: informational label differs by design.
          expect(txfLines[i], 'A ClearFile 2025 (Flutter app)');
          expect(refLines[i], 'A ClearFile 2025 (web prototype)');
          continue;
        }
        expect(txfLines[i], refLines[i], reason: 'line $i differs');
      }
    });

    test('empty return: header only with trailing newline', () {
      final filing = TaxReturnData(
        taxYear: 2025,
        w2s: [],
        interestIncome: 0,
        studentLoanInterest: 0,
      );

      final txf = exportTxf(
        filing,
        exportDate: DateTime.utc(2025, 6, 30),
      );

      expect(txf.split('\n')[0], 'V042');
      expect(txf.split('\n')[1], 'A ClearFile 2025 (Flutter app)');
      expect(txf.split('\n')[2], 'D 06/30/2025');
      expect(txf.split('\n')[3], '^');
      expect(txf.endsWith('\n'), isTrue);
    });

    test('money formatting: sign convention and fixed-2 parity', () {
      // The `ecmaToFixed2` port is tested indirectly through the
      // full TXF output above. This test spot-checks edge cases
      // against the Rust core's `ecma_to_fixed_2` reference.
      // Sign is preserved by txfMoney (the caller passes negative for payments).
      expect(txfMoney(52500.5), '52500.50');
      expect(txfMoney(-6200), '-6200.00'); // negative payments rendered with sign
      expect(txfMoney(0), '0.00');
      expect(txfMoney(120.25), '120.25');
      expect(txfMoney(1.005), '1.00'); // 1.005 rounds to 1.00 (binary64 representation < 1.005)
      expect(txfMoney(2.675), '2.67'); // V8 tie-to-larger
      expect(txfMoney(-3410.5), '-3410.50');
    });
  });
}
