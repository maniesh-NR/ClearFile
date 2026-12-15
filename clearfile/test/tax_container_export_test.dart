// SPDX-License-Identifier: GPL-3.0-only
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:clearfile/io/tax_container_export.dart';
import 'package:clearfile/io/tax_inspect.dart';
import 'package:clearfile/models/tax_return.dart';
import 'package:clearfile/models/w2.dart';

void main() {
  group('ClearFile exchange container export (Flutter) - byte parity with core', () {
    test('exports STORE-only .tax container matching core reference', () {
      // Shared parity fixture: the core's `export_tax_container` output for
      // this input is committed at `fixtures/wp03/expected-container.tax`.
      // We replicate the exact same input (envelope is deterministic
      // given a pinned savedAt).
      // Core fixture uses: id="test-fixture", displayName="Fixture return",
      // created="2026-03-16T00:00:00Z", modified="2026-03-16T00:00:00Z",
      // savedAt="2026-03-16T00:00:00Z"
      final pinnedDate = DateTime.utc(2026, 3, 16);
      final filing = TaxReturnData(
        id: 'test-fixture',
        displayName: 'Fixture return',
        taxYear: 2025,
        w2s: [
          W2Entry(employer: 'Acme Corp', wages: 52500.5, withholding: 6200),
          W2Entry(employer: 'Beta School District', wages: 38200, withholding: 3410.5),
          W2Entry(employer: '  ', wages: 1000, withholding: 0),
        ],
        interestIncome: 120.25,
        studentLoanInterest: 900,
        created: pinnedDate,
        modified: pinnedDate,
      );

      // Use the pinned timestamp matching the core fixture generator (2026-03-16T00:00:00Z).
      final container = exportTaxContainer(filing, savedAt: pinnedDate);
      // Path is relative to the flutter test working directory (clearfile/ -> repo root is ..).
      final expectedRef = File('../fixtures/wp03/expected-container.tax').readAsBytesSync();

      // Byte-for-byte equality with the core reference writer.
      // The core uses the pinned DOS timestamp (1980-01-01) and the
      // same CRC-32 algorithm, so every byte must match.
      expect(container, expectedRef);
      expect(exportTaxContainer(filing, savedAt: pinnedDate), expectedRef);
      // Inspect just the first STORE payload, not the binary ZIP headers.
      final header = ByteData.sublistView(container);
      final offset = 30 + header.getUint16(26, Endian.little) +
          header.getUint16(28, Endian.little);
      final size = header.getUint32(18, Endian.little);
      final payload = utf8.decode(container.sublist(offset, offset + size));
      expect(payload, isNot(contains('"aiKey"')));
      expect(payload, isNot(contains('"consent"')));
      final envelope = jsonDecode(payload) as Map<String, dynamic>;
      expect(envelope.keys, ['format', 'version', 'app', 'savedAt', 'filing']);
      final fields = envelope['filing'] as Map<String, dynamic>;
      expect(fields.keys, [
        'id', 'displayName', 'taxYear', 'filingStatus', 'taxpayer65OrOlder',
        'spouse65OrOlder', 'taxpayerBlind', 'spouseBlind', 'w2s',
        'interestIncome', 'ordinaryDividends', 'qualifiedDividends',
        'longTermCapitalGains', 'otherIncome', 'studentLoanInterest',
        'deductionMethod', 'stateLocalIncomeOrSalesTax', 'realEstateTax',
        'mortgageInterest', 'charitableCash', 'charitableNonCash',
        'estimatedPayments', 'dependents', 'created', 'modified',
      ]);
      expect(taxContainerReadme, contains("NOT Intuit's proprietary"));
    });

    test('round-trips through the Flutter container inspector', () {
      final pinnedDate = DateTime.utc(2026, 3, 16);
      final filing = TaxReturnData(
        id: 'test-fixture',
        displayName: 'Fixture return',
        taxYear: 2025,
        w2s: [
          W2Entry(employer: 'Acme Corp', wages: 52500.5, withholding: 6200),
          W2Entry(employer: 'Beta School District', wages: 38200, withholding: 3410.5),
        ],
        interestIncome: 120.25,
        studentLoanInterest: 900,
        created: pinnedDate,
        modified: pinnedDate,
      );

      // Use pinned timestamp for deterministic output.
      final container = exportTaxContainer(filing, savedAt: pinnedDate);
      final insp = analyzeTaxFile(container);

      expect(insp.isZip, isTrue);
      expect(insp.clearfileContainer, isTrue);
      expect(insp.filing, isNotNull);
      expect(insp.filing!.w2s.length, 2);
      expect(insp.filing!.w2s[0].employer, 'Acme Corp');
      expect(insp.filing!.w2s[1].employer, 'Beta School District');
      expect(insp.filing!.interestIncome, 120.25);
      expect(insp.summary, contains('ClearFile exchange container'));

      // Ordinary and exported metadata must not lose fractional precision.
      final precise = DateTime.utc(2026, 3, 16, 1, 2, 3, 456, 789);
      final local = DateTime(2026, 3, 16, 1, 2, 3, 456, 789);
      final withPrecision = TaxReturnData(
        created: local,
        modified: precise,
        interestIncome: -0.0,
      );
      final preciseBytes = exportTaxContainer(withPrecision, savedAt: precise);
      final preciseResult = analyzeTaxFile(preciseBytes);
      expect(preciseResult.filing!.created, local);
      expect(preciseResult.filing!.modified, precise);
      final preciseHeader = ByteData.sublistView(preciseBytes);
      final preciseOffset = 30 + preciseHeader.getUint16(26, Endian.little) +
          preciseHeader.getUint16(28, Endian.little);
      final preciseSize = preciseHeader.getUint32(18, Endian.little);
      final preciseJson = jsonDecode(utf8.decode(
        preciseBytes.sublist(preciseOffset, preciseOffset + preciseSize),
      )) as Map<String, dynamic>;
      expect(preciseJson['savedAt'], precise.toIso8601String());
      expect((preciseJson['filing'] as Map)['interestIncome'], 0);
      expect(() => exportTaxContainer(TaxReturnData(interestIncome: double.nan)),
          throwsArgumentError);
    });

    test('container has exactly two entries in correct order', () {
      final pinnedDate = DateTime.utc(2026, 3, 16);
      final filing = TaxReturnData(
        id: 'test-fixture',
        displayName: 'Fixture return',
        taxYear: 2025,
        created: pinnedDate,
        modified: pinnedDate,
      );
      final container = exportTaxContainer(filing, savedAt: pinnedDate);
      final insp = analyzeTaxFile(container);

      expect(insp.entries.length, 2);
      expect(insp.entries[0].name, 'clearfile.json');
      expect(insp.entries[1].name, 'README.txt');
      // Both entries must be STORE (method 0)
      expect(insp.entries[0].method, 0);
      expect(insp.entries[1].method, 0);
    });

    test('number spelling matches the core outside the safe-integer range', () {
      // Dart's jsonEncode appends `.0` to whole doubles such as 1e16; the
      // Rust reference (ECMAScript Number#toString) does not. Plain form
      // holds below 1e21 and exponent form at/above it and below 1e-6.
      final filing = TaxReturnData(
        interestIncome: 1e16,
        ordinaryDividends: 1e21,
        qualifiedDividends: 1e-7,
        longTermCapitalGains: 1.5e22,
        otherIncome: 1234.56,
        studentLoanInterest: 0.000001,
      );
      final container = exportTaxContainer(filing, savedAt: DateTime.utc(2026, 3, 16));
      final header = ByteData.sublistView(container);
      final offset = 30 + header.getUint16(26, Endian.little) +
          header.getUint16(28, Endian.little);
      final size = header.getUint32(18, Endian.little);
      final payload = utf8.decode(container.sublist(offset, offset + size));
      expect(payload, contains('"interestIncome": 10000000000000000'));
      expect(payload, contains('"ordinaryDividends": 1e+21'));
      expect(payload, contains('"qualifiedDividends": 1e-7'));
      expect(payload, contains('"longTermCapitalGains": 1.5e+22'));
      expect(payload, contains('"otherIncome": 1234.56'));
      expect(payload, contains('"studentLoanInterest": 0.000001'));
      expect(payload, isNot(contains('10000000000000000.0')));
      final decoded = (jsonDecode(payload) as Map<String, dynamic>)['filing']
          as Map<String, dynamic>;
      expect(decoded['interestIncome'], 1e16);
      expect(decoded['ordinaryDividends'], 1e21);
      expect(decoded['qualifiedDividends'], 1e-7);
    });
  });
}
