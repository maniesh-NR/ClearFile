// SPDX-License-Identifier: GPL-3.0-only
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../models/json_codec.dart';

/// Which provider a model in the fallback chain belongs to.
enum AiProviderKind { google, openrouter }

/// One entry in the editable model chain. The chain is tried top-to-bottom;
/// the first model that answers serves the request.
class AiModelSpec {
  const AiModelSpec({
    required this.provider,
    required this.modelId,
    this.enabled = true,
  });

  final AiProviderKind provider;
  final String modelId;
  final bool enabled;

  String get label => switch (provider) {
        AiProviderKind.google => '$modelId - Google AI Studio',
        AiProviderKind.openrouter => '$modelId - OpenRouter',
      };

  AiModelSpec copyWith({bool? enabled}) =>
      AiModelSpec(provider: provider, modelId: modelId, enabled: enabled ?? this.enabled);

  Map<String, dynamic> toJson() =>
      {'provider': provider.name, 'modelId': modelId, 'enabled': enabled};

  static AiModelSpec fromJson(Map<String, dynamic> json) => AiModelSpec(
        provider: json['provider'] == 'openrouter'
            ? AiProviderKind.openrouter
            : AiProviderKind.google,
        modelId: readString(json, 'modelId'),
        enabled: readBool(json, 'enabled', true),
      );

  @override
  bool operator ==(Object other) =>
      other is AiModelSpec &&
      other.provider == provider &&
      other.modelId == modelId &&
      other.enabled == enabled;

  @override
  int get hashCode => Object.hash(provider, modelId, enabled);
}

/// Suggested models shown in the "add model" sheet. Defaults reflect the
/// free tiers of Google AI Studio and OpenRouter as of 2026-11 (the
/// OpenRouter rungs were verified against the live free-model catalogue on
/// 2026-11-03: Nemotron 3.5 Super VL answered all task types fastest and most
/// faithfully; the 550B Nemotron 3 Ultra and OpenRouter's own free-pool
/// router serve as deep fallbacks). Model lineups change often, so every
/// entry stays editable in-app.
const List<AiModelSpec> suggestedModels = [
  AiModelSpec(provider: AiProviderKind.google, modelId: 'gemini-3.1-pro-preview'),
  AiModelSpec(provider: AiProviderKind.google, modelId: 'gemini-3.8-flash'),
  AiModelSpec(provider: AiProviderKind.google, modelId: 'gemini-3.5-flash-lite'),
  AiModelSpec(provider: AiProviderKind.openrouter, modelId: 'nvidia/nemotron-3.5-super-vl:free'),
  AiModelSpec(provider: AiProviderKind.openrouter, modelId: 'nvidia/nemotron-3-ultra-550b-a55b:free'),
  AiModelSpec(provider: AiProviderKind.openrouter, modelId: 'openrouter/free'),
];

/// The JSON file (inside the app's documents directory) where the NON-SECRET
/// AI settings are stored. Since WP-02 (OD-S2-01, schemaVersion 3) the API
/// keys are NEVER written to this file — they live only in the platform
/// secure credential store (see [AiSettingsStore]). The name is lifted here
/// so the disclosure copy and the store write the same truth (D12).
const String aiSettingsFileName = 'ai_settings.json';

/// User-held AI configuration. API keys are bring-your-own, stored only in
/// the device's platform secure credential store (Keychain / Android
/// Keystore / DPAPI / libsecret) on native — session memory only on web —
/// and never sent anywhere except directly to the chosen provider.
class AiSettings {
  AiSettings({
    this.assistantEnabled = false,
    this.googleApiKey = '',
    this.openrouterApiKey = '',
    List<AiModelSpec>? chain,
    // Off by default (Stage-0 gate, ADV-LEGAL finding 3): sharing return
    // figures is opt-in, matching every privacy claim the app makes.
    this.sendReturnContext = false,
  }) : chain = chain ?? List<AiModelSpec>.from(suggestedModels);

  bool assistantEnabled;
  String googleApiKey;
  String openrouterApiKey;
  List<AiModelSpec> chain;

  /// Whether return figures may be included in the assistant prompt.
  bool sendReturnContext;

  bool get isConfigured =>
      googleApiKey.trim().isNotEmpty || openrouterApiKey.trim().isNotEmpty;

  bool hasKeyFor(AiProviderKind provider) => switch (provider) {
        AiProviderKind.google => googleApiKey.trim().isNotEmpty,
        AiProviderKind.openrouter => openrouterApiKey.trim().isNotEmpty,
      };

  /// Settings-file payload. WP-02 (schemaVersion 3): the API keys are
  /// deliberately ABSENT — they are persisted only via the platform secure
  /// store ([AiSettingsStore._saveKeys]) and must never appear in this file
  /// (zero plaintext key bytes at rest — AC-10).
  Map<String, dynamic> toJson() => {
        'schemaVersion': schemaVersion,
        'assistantEnabled': assistantEnabled,
        'sendReturnContext': sendReturnContext,
        'chain': chain.map((m) => m.toJson()).toList(),
      };

  /// Current settings-file schema version. Files without this field were
  /// written before 2026-11-14, when `sendReturnContext` silently defaulted
  /// ON — a "grandfathered consent" the user never affirmatively gave
  /// (ADV-LEGAL Stage-1 finding 4). Loading a schema-less (legacy) file
  /// resets the flag to today's opt-in default; explicit files are honored.
  /// Version 3 (WP-02, OD-S2-01): the file no longer stores API keys; any
  /// legacy plaintext key fields are purged on load (re-prompt once).
  static const int schemaVersion = 3;

  static AiSettings fromJson(Map<String, dynamic> json) {
    final legacy = json['schemaVersion'] is! int;
    return AiSettings(
      assistantEnabled: readBool(json, 'assistantEnabled'),
      // Keys are never read from the file at v3; [AiSettingsStore.load]
      // reads them from the secure store. Legacy key fields in the file are
      // purged by the store on load, not honored here.
      googleApiKey: '',
      openrouterApiKey: '',
      sendReturnContext: legacy
          ? false
          : readBool(json, 'sendReturnContext', false),
      chain: (json['chain'] as List? ?? [])
          .whereType<Map>()
          // 'mistral' entries belong to a provider whose free tier ended
          // on 2026-09-21; drop them instead of misrouting to Google.
          .where((m) => m['provider'] != 'mistral')
          .map((m) => AiModelSpec.fromJson(Map<String, dynamic>.from(m)))
          .toList(),
    );
  }

  AiSettings clone() => AiSettings(
        assistantEnabled: assistantEnabled,
        googleApiKey: googleApiKey,
        openrouterApiKey: openrouterApiKey,
        chain: chain.map((m) => m.copyWith()).toList(),
        sendReturnContext: sendReturnContext,
      );
}

/// Persists [AiSettings] as JSON in the app's private directory.
///
/// WP-02 (OD-S2-01, schemaVersion 3): the settings FILE never contains API
/// keys — `AiSettings.toJson` omits them. On native platforms the keys are
/// read/written through the platform secure credential store
/// (flutter_secure_storage: Keychain on iOS/macOS, Android Keystore,
/// DPAPI on Windows, libsecret on Linux). The web build has no filesystem
/// and no secure store: construct it with [AiSettingsStore.inMemory] and
/// load()/save() become session-scoped no-ops (keys are re-entered per
/// session; disclosed on the Welcome screen on web).
class AiSettingsStore {
  AiSettingsStore(this.file) : _memoryOnly = false;

  /// Session-scoped store: no file is ever touched (the web build).
  AiSettingsStore.inMemory()
      : file = null,
        _memoryOnly = true;

  static const FlutterSecureStorage _secure = FlutterSecureStorage();
  static const String _kGoogleKey = 'clearfile.googleApiKey';
  static const String _kOpenrouterKey = 'clearfile.openrouterApiKey';

  final File? file;
  final bool _memoryOnly;
  AiSettings settings = AiSettings();

  /// Secure key storage exists on native file-backed builds only. The web
  /// build keeps keys in tab memory (S-2 interim); the in-memory store never
  /// touches any storage.
  bool get _canUseSecureStore => !_memoryOnly && !kIsWeb;

  /// Atomic JSON write (temp file + rename): a crash mid-write can never
  /// truncate the settings file, and the purge rewrite below can never leave
  /// a half-written file behind (WP-02 review condition 2).
  Future<void> _writeJsonAtomic(Map<String, dynamic> payload) async {
    final tmp = File('${file!.path}.tmp');
    await tmp.writeAsString(
        const JsonEncoder.withIndent('  ').convert(payload));
    await tmp.rename(file!.path);
  }

  Future<void> load() async {
    if (_memoryOnly || file == null) return;
    if (!await file!.exists()) {
      await _loadKeysFromSecureStore();
      return;
    }
    try {
      final decoded = jsonDecode(await file!.readAsString());
      if (decoded is Map<String, dynamic>) {
        // WP-02 migration (v2 -> v3): legacy files may carry the API keys in
        // PLAINTEXT. Purge them now — rewrite the file without the key fields
        // immediately (active deletion on ANY key field presence, whatever
        // its type or value, not just non-empty strings; the file is
        // untrusted input and may be hand-edited). The user re-enters the
        // keys once; there is NO insecure fallback to plaintext (SEC-4/MO-4).
        // Capture the schema-less state BEFORE rewriting the version field:
        // fromJson resets sendReturnContext only for files without an integer
        // schemaVersion, and rewriting it first would smuggle a silently
        // retained opt-in past the grandfathered-consent reset.
        final wasSchemaLess = decoded['schemaVersion'] is! int;
        final hasLegacyKeys = decoded.containsKey('googleApiKey') ||
            decoded.containsKey('openrouterApiKey');
        if (hasLegacyKeys || wasSchemaLess ||
            (decoded['schemaVersion'] as int) < AiSettings.schemaVersion) {
          decoded.remove('googleApiKey');
          decoded.remove('openrouterApiKey');
          decoded['schemaVersion'] = AiSettings.schemaVersion;
          await _writeJsonAtomic(decoded);
        }
        final parsed = wasSchemaLess
            ? (Map<String, dynamic>.from(decoded)..remove('schemaVersion'))
            : decoded;
        settings = AiSettings.fromJson(parsed);
      } else {
        // Valid JSON that is not an object (list / string / number / bool).
        // The file may still carry key bytes, so replace it with a keyless
        // v3 payload exactly as the corrupt-file path does — never leave it
        // in place unread.
        settings = AiSettings();
        try {
          await _writeJsonAtomic(settings.toJson());
        } catch (_) {
          // Best effort; the next successful save() rewrites keyless anyway.
        }
      }
    } catch (_) {
      // Corrupt settings fall back to defaults — and the unparseable file is
      // replaced by a fresh KEYLESS schemaVersion-3 payload, so any key bytes
      // inside a corrupt file are purged too (WP-02 review condition 3).
      settings = AiSettings();
      try {
        await _writeJsonAtomic(settings.toJson());
      } catch (_) {
        // Best effort; the next successful save() rewrites keyless anyway.
      }
    }
    await _loadKeysFromSecureStore();
  }

  Future<void> _loadKeysFromSecureStore() async {
    if (!_canUseSecureStore) return;
    try {
      settings.googleApiKey = await _secure.read(key: _kGoogleKey) ?? '';
      settings.openrouterApiKey = await _secure.read(key: _kOpenrouterKey) ?? '';
    } catch (_) {
      // Secure store unavailable (no keychain session, platform channel
      // missing in tests): keys stay empty — the user re-enters them.
      // Never fall back to reading keys from the plaintext file.
    }
  }

  Future<void> save() async {
    if (_memoryOnly || file == null) return;
    await file!.parent.create(recursive: true);
    // The file payload never contains key material (toJson omits it).
    // Atomic write (temp + rename) — never a truncated settings file.
    await _writeJsonAtomic(settings.toJson());
    await _saveKeysToSecureStore();
  }

  Future<void> _saveKeysToSecureStore() async {
    if (!_canUseSecureStore) return;
    try {
      if (settings.googleApiKey.trim().isEmpty) {
        await _secure.delete(key: _kGoogleKey);
      } else {
        await _secure.write(key: _kGoogleKey, value: settings.googleApiKey);
      }
      if (settings.openrouterApiKey.trim().isEmpty) {
        await _secure.delete(key: _kOpenrouterKey);
      } else {
        await _secure.write(
            key: _kOpenrouterKey, value: settings.openrouterApiKey);
      }
    } catch (_) {
      // Secure-store write failure: the settings file still contains no keys
      // and the in-memory keys remain usable for the session; the next save
      // retries. Never write keys to the plaintext file as a fallback.
    }
  }

  /// Deletes both keys from everywhere (the "clear keys" action): secure
  /// store + in-memory + the (keyless) settings file rewrite.
  Future<void> clearKeys() async {
    settings.googleApiKey = '';
    settings.openrouterApiKey = '';
    if (_canUseSecureStore) {
      try {
        await _secure.delete(key: _kGoogleKey);
        await _secure.delete(key: _kOpenrouterKey);
      } catch (_) {
        // Best effort; the file rewrite below still strips nothing because
        // the file never held keys at v3.
      }
    }
    await save();
  }
}
