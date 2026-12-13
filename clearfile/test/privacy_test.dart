// SPDX-License-Identifier: GPL-3.0-only
import 'dart:convert';
import 'dart:io';

import 'package:clearfile/ai/assistant.dart';
import 'package:clearfile/ai/cascade.dart';
import 'package:clearfile/ai/disclosure.dart';
import 'package:clearfile/ai/settings.dart';
import 'package:clearfile/io/return_format.dart';
import 'package:clearfile/models/dependent.dart';
import 'package:clearfile/models/tax_return.dart';
import 'package:clearfile/models/w2.dart';
import 'package:clearfile/tax/calculator.dart';
import 'package:clearfile/tax/review_rules.dart';
import 'package:flutter_test/flutter_test.dart';

/// Stage-0 gate privacy contract (ADV-LEGAL conditions 2/3, 2026-11-14):
///
/// 1. The AI review prompt is de-identified by construction — employer
///    strings and dependent names/ages never appear, whether or not return
///    sharing is on.
/// 2. `sendReturnContext` defaults to OFF (sharing figures is opt-in).
/// 3. The ambient chat system prompt carries figures only when sharing is
///    on — and never names.
void main() {
  final r = TaxReturnData(
    w2s: [
      W2Entry(employer: 'Acme Confidential Corp', wages: 52500, withholding: 6200),
    ],
    dependents: [
      Dependent(
          name: 'Secretia Childname',
          age: 9,
          relationship: 'Daughter',
          qualifyingChild: true),
    ],
  );
  final result = const TaxCalculator().compute(r);
  // No network happens in these prompt-building paths; the cascade is just
  // the constructor's required collaborator.
  final assistant = ClearFileAssistant(AiCascade());

  test('review prompt never contains employer or dependent names', () {
    final prompt = assistant.buildReviewPrompt(r, result, const []);
    expect(prompt.contains('Acme Confidential Corp'), isFalse,
        reason: 'employer name leaked into the review prompt');
    expect(prompt.contains('Secretia Childname'), isFalse,
        reason: 'dependent name leaked into the review prompt');
    expect(prompt.contains('Daughter'), isFalse,
        reason: 'dependent relationship leaked into the review prompt');
  });

  test('review prompt keeps de-identified counts and figures', () {
    final prompt = assistant.buildReviewPrompt(r, result, const []);
    expect(prompt.contains('w2Count'), isTrue);
    expect(prompt.contains('dependentCount'), isTrue);
    expect(prompt.contains('qualifyingChildCount'), isTrue);
  });

  test('return-figure sharing defaults to off', () {
    expect(AiSettings().sendReturnContext, isFalse,
        reason: 'sendReturnContext must default to false (opt-in sharing)');
    expect(
        AiSettings.fromJson(<String, dynamic>{}).sendReturnContext, isFalse,
        reason:
            'a settings file written before the field existed must read as off');
  });

  test('system prompt includes figures only when sharing is on', () {
    final off = AiSettings()..sendReturnContext = false;
    final on = AiSettings()..sendReturnContext = true;

    final pOff = assistant.systemPromptFor(r, result, off);
    expect(pOff.contains('AGI'), isFalse,
        reason: 'figures must not appear when sharing is off');
    expect(pOff.contains('Acme Confidential Corp'), isFalse);
    expect(pOff.contains('Secretia Childname'), isFalse);

    final pOn = assistant.systemPromptFor(r, result, on);
    expect(pOn.contains('AGI'), isTrue,
        reason: 'totals must appear when the user opted in');
    expect(pOn.contains('Acme Confidential Corp'), isFalse,
        reason: 'names must never appear in the system prompt');
    expect(pOn.contains('Secretia Childname'), isFalse);
  });

  test('findings carrying names never leak into the review prompt', () {
    // ADV-ENG Stage-1 finding 2: review-finding DETAILS interpolate employer
    // and dependent names (review_rules.dart). The review prompt embeds only
    // finding TITLES (static strings) — pin that contract so a future
    // "improvement" including f.detail cannot leak names silently.
    //
    // Fixture triggers both name-bearing findings: withholding > wages
    // (employer detail) and qualifying child aged 17+ (name detail).
    final leaky = TaxReturnData(
      w2s: [
        W2Entry(employer: 'Leaky Employer LLC', wages: 1000, withholding: 2000),
      ],
      dependents: [
        Dependent(
            name: 'Leaky Childname',
            age: 17,
            relationship: 'Son',
            qualifyingChild: true),
      ],
    );
    final leakyResult = const TaxCalculator().compute(leaky);
    final findings = runReview(leaky, leakyResult);
    // The fixture must actually trigger the name-bearing findings, else the
    // test proves nothing.
    expect(
        findings.any((f) => f.detail.contains('Leaky Employer LLC')), isTrue,
        reason: 'fixture must trigger the employer-name finding detail');
    expect(findings.any((f) => f.detail.contains('Leaky Childname')), isTrue,
        reason: 'fixture must trigger the dependent-name finding detail');

    final prompt =
        assistant.buildReviewPrompt(leaky, leakyResult, findings);
    expect(prompt.contains('Leaky Employer LLC'), isFalse,
        reason: 'employer name leaked into the review prompt via findings');
    expect(prompt.contains('Leaky Childname'), isFalse,
        reason: 'dependent name leaked into the review prompt via findings');
  });

  // Stage 5 (D12) + WP-02 (OD-S2-01) gate condition: the disclosure copy
  // rendered in Welcome and Settings is pinned here so it cannot drift from
  // the transport. The load-bearing facts must survive any rewording.
  test('the native AI privacy disclosure carries the load-bearing facts',
      () {
    expect(aiPrivacyDisclosure, contains('platform secure credential store'),
        reason: 'the secure-store posture must be stated (WP-02)');
    expect(aiPrivacyDisclosure, contains(aiSettingsFileName),
        reason: 'the settings file must be named in-app (D12)');
    expect(aiPrivacyDisclosure, contains('never in the $aiSettingsFileName'),
        reason: 'the disclosure must state keys are NOT in the settings file');
    expect(aiPrivacyDisclosure, contains('any plaintext file'),
        reason:
            'the disclosure must affirmatively deny plaintext-file storage (WP-02)');
    expect(aiPrivacyDisclosure, contains('x-goog-api-key'),
        reason: 'the header-only Google key transport must be stated');
    expect(aiPrivacyDisclosure, contains('Authorization'),
        reason: 'the header-only OpenRouter key transport must be stated');
    expect(aiPrivacyDisclosure, contains('never names, SSNs, or employer'),
        reason: 'the de-identification rule must be stated');
    expect(aiPrivacyDisclosure, contains('Nothing is sent until you ask'),
        reason: 'the no-unsolicited-transmission rule must be stated');
  });

  test('the web AI privacy disclosure is platform-accurate', () {
    // The web build has no filesystem: keys live only in tab memory.
    expect(aiPrivacyDisclosureWeb, contains('memory'),
        reason: 'the web variant must state the in-memory storage');
    expect(aiPrivacyDisclosureWeb, isNot(contains(aiSettingsFileName)),
        reason: 'no file is written on web — naming one would be false');
    // The transport + de-identification facts are identical to native.
    expect(aiPrivacyDisclosureWeb, contains('x-goog-api-key'));
    expect(aiPrivacyDisclosureWeb, contains('Authorization'));
    expect(aiPrivacyDisclosureWeb, contains('never names, SSNs, or employer'));
  });

  // WP-02 (OD-S2-01, schemaVersion 3) gate — S3 file 20 requirements 4/6/8
  // and acceptance (a)/(b)/(c): zero plaintext key bytes at rest on every
  // surface, v2→v3 migration purges legacy plaintext keys (re-prompt), and
  // exports carry no key material. SYNTHETIC fixtures only — never real
  // credentials.
  test('the settings payload never contains API key material', () {
    final s = AiSettings()
      ..googleApiKey = 'aaaa-fixture-google-0001'
      ..openrouterApiKey = 'aaaa-fixture-openrouter-0002';
    expect(AiSettings.schemaVersion, 3);
    final json = s.toJson();
    expect(json['schemaVersion'], 3);
    expect(json.containsKey('googleApiKey'), isFalse,
        reason: 'key fields must be absent from the persisted payload');
    expect(json.containsKey('openrouterApiKey'), isFalse);
    final text = jsonEncode(json);
    expect(text.contains('aaaa-fixture-google-0001'), isFalse);
    expect(text.contains('aaaa-fixture-openrouter-0002'), isFalse);
  });

  test('fromJson never reads keys from the settings file', () {
    // A hand-edited or legacy file carrying key fields must NOT resurrect
    // them — keys come only from the secure store at runtime.
    final s = AiSettings.fromJson(<String, dynamic>{
      'schemaVersion': 3,
      'googleApiKey': 'bbbb-legacy-google-0003',
      'openrouterApiKey': 'bbbb-legacy-openrouter-0004',
    });
    expect(s.googleApiKey, isEmpty);
    expect(s.openrouterApiKey, isEmpty);
  });

  test('store load purges legacy plaintext keys from the file (v2 to v3)',
      () async {
    final dir = await Directory.systemTemp.createTemp('clearfile-wp02-');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/$aiSettingsFileName');
    await file.writeAsString(jsonEncode(<String, dynamic>{
      'schemaVersion': 2,
      'assistantEnabled': true,
      'googleApiKey': 'bbbb-legacy-google-0003',
      'openrouterApiKey': 'bbbb-legacy-openrouter-0004',
      'sendReturnContext': true,
      'chain': [
        {'provider': 'google', 'modelId': 'gemini-x', 'enabled': true},
      ],
    }));
    final store = AiSettingsStore(file);
    await store.load();
    final onDisk = await file.readAsString();
    expect(onDisk.contains('googleApiKey'), isFalse,
        reason: 'the key FIELDS must be deleted from the file on load');
    expect(onDisk.contains('openrouterApiKey'), isFalse);
    expect(onDisk.contains('bbbb-legacy-google-0003'), isFalse);
    expect(onDisk.contains('bbbb-legacy-openrouter-0004'), isFalse);
    final decoded = jsonDecode(onDisk) as Map<String, dynamic>;
    expect(decoded['schemaVersion'], 3);
    // Non-key settings survive the migration; keys re-prompt (empty here —
    // no secure store exists in the test VM, and the file is never the
    // fallback).
    expect(store.settings.assistantEnabled, isTrue);
    expect(store.settings.sendReturnContext, isTrue);
    expect(store.settings.chain.single.modelId, 'gemini-x');
    expect(store.settings.googleApiKey, isEmpty);
    expect(store.settings.openrouterApiKey, isEmpty);
  });

  test('a schema-less legacy file never revives sendReturnContext', () async {
    // Kilo review finding: rewriting schemaVersion before parsing used to
    // defeat fromJson's grandfathered-consent reset (ADV-LEGAL Stage-1).
    final dir = await Directory.systemTemp.createTemp('clearfile-wp02-');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/$aiSettingsFileName');
    await file.writeAsString(jsonEncode(<String, dynamic>{
      // no schemaVersion at all - pre-2026-11-14 file, sharing never affirmed
      'assistantEnabled': true,
      'sendReturnContext': true,
      'googleApiKey': 'bbbb-legacy-google-0011',
    }));
    final store = AiSettingsStore(file);
    await store.load();
    expect(store.settings.sendReturnContext, isFalse,
        reason: 'schema-less files must not inherit the stale sharing opt-in');
    expect(store.settings.googleApiKey, isEmpty);
    final onDisk = await file.readAsString();
    expect(onDisk.contains('bbbb-legacy-google-0011'), isFalse);
    expect((jsonDecode(onDisk) as Map<String, dynamic>)['schemaVersion'], 3);
  });

  test('a valid-JSON non-Map settings file is replaced by a keyless v3 payload',
      () async {
    // Kilo review finding: a JSON array/string/number decodes successfully but
    // carries no object, so the Map branch purge never ran and key bytes in
    // the file survived on disk forever.
    final dir = await Directory.systemTemp.createTemp('clearfile-wp02-');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/$aiSettingsFileName');
    await file.writeAsString('["googleApiKey: cccc-corrupt-array-0012"]');
    final store = AiSettingsStore(file);
    await store.load();
    final onDisk = await file.readAsString();
    expect(onDisk.contains('cccc-corrupt-array-0012'), isFalse,
        reason: 'key bytes inside a non-Map JSON file must not survive load');
    final decoded = jsonDecode(onDisk) as Map<String, dynamic>;
    expect(decoded['schemaVersion'], 3);
    expect(store.settings.googleApiKey, isEmpty);
    expect(store.settings.assistantEnabled, isFalse);
  });

  test('store save writes zero key bytes to the file', () async {
    final dir = await Directory.systemTemp.createTemp('clearfile-wp02-');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/$aiSettingsFileName');
    final store = AiSettingsStore(file);
    await store.load();
    store.settings.googleApiKey = 'cccc-fixture-google-0005';
    store.settings.openrouterApiKey = 'cccc-fixture-openrouter-0006';
    await store.save();
    final onDisk = await file.readAsString();
    expect(onDisk.contains('googleApiKey'), isFalse);
    expect(onDisk.contains('openrouterApiKey'), isFalse);
    expect(onDisk.contains('cccc-fixture-google-0005'), isFalse);
    expect(onDisk.contains('cccc-fixture-openrouter-0006'), isFalse);
    expect(jsonDecode(onDisk)['schemaVersion'], 3);
    // In-memory keys remain usable for the session (S-2 fallback behavior).
    expect(store.settings.googleApiKey, 'cccc-fixture-google-0005');
    expect(store.settings.openrouterApiKey, 'cccc-fixture-openrouter-0006');
  });

  test('the in-memory (web) store never touches any file', () async {
    final store = AiSettingsStore.inMemory();
    await store.load();
    store.settings.googleApiKey = 'dddd-fixture-google-0007';
    await store.save();
    expect(store.file, isNull);
    expect(store.settings.googleApiKey, 'dddd-fixture-google-0007');
  });

  test('the return export envelope carries no key material (AC-10c)', () {
    final encoded = ReturnFileCodec.encode(r);
    expect(encoded.contains('ApiKey'), isFalse,
        reason: 'no key-named field may appear in an export');
    expect(encoded.contains('apiKey'), isFalse);
    // Structural guard: no key-like field name anywhere in the envelope —
    // the strongest statement the export format can make. (The codec only
    // ever encodes TaxReturnData, which has no key fields; this pins that
    // shape so a future field cannot smuggle one in.)
    final keyName = RegExp(r'(api[-_]?key|secret|token|password)', caseSensitive: false);
    void walk(Object? node) {
      if (node is Map) {
        for (final entry in node.entries) {
          expect(keyName.hasMatch(entry.key.toString()), isFalse,
              reason: 'export envelope must not carry a key-like field: ${entry.key}');
          walk(entry.value);
        }
      } else if (node is List) {
        for (final item in node) {
          walk(item);
        }
      }
    }
    walk(jsonDecode(encoded));
  });

  test('store load purges key fields of ANY type or value (v3 hand-edited)',
      () async {
    // A hand-edited v3 file carrying key fields — even empty strings or
    // non-strings — must be rewritten without them (purge on containsKey).
    final dir = await Directory.systemTemp.createTemp('clearfile-wp02-');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/$aiSettingsFileName');
    await file.writeAsString(jsonEncode(<String, dynamic>{
      'schemaVersion': 3,
      'assistantEnabled': true,
      'googleApiKey': '',
      'openrouterApiKey': 12345, // wrong type, still a key-named field
    }));
    final store = AiSettingsStore(file);
    await store.load();
    final onDisk = await file.readAsString();
    expect(onDisk.contains('googleApiKey'), isFalse);
    expect(onDisk.contains('openrouterApiKey'), isFalse);
    expect(jsonDecode(onDisk)['schemaVersion'], 3);
    expect(store.settings.assistantEnabled, isTrue);
    expect(store.settings.googleApiKey, isEmpty);
  });

  test('a corrupt settings file is replaced by a keyless v3 payload', () async {
    final dir = await Directory.systemTemp.createTemp('clearfile-wp02-');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/$aiSettingsFileName');
    await file.writeAsString(
        '{"schemaVersion": 2, "googleApiKey": "eeee-corrupt-google-0008", ');
    final store = AiSettingsStore(file);
    await store.load();
    final onDisk = await file.readAsString();
    expect(onDisk.contains('eeee-corrupt-google-0008'), isFalse,
        reason: 'key bytes inside a corrupt file must be purged too');
    expect(onDisk.contains('googleApiKey'), isFalse);
    final decoded = jsonDecode(onDisk) as Map<String, dynamic>;
    expect(decoded['schemaVersion'], 3);
    expect(store.settings.googleApiKey, isEmpty);
  });
}
