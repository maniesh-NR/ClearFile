// SPDX-License-Identifier: GPL-3.0-only
import 'settings.dart';

/// Single source of truth for what the AI assistant actually does with data
/// (Stage 5, D12; storage updated by WP-02 / OD-S2-01, schemaVersion 3).
/// Every privacy-facing surface (Welcome footer, Settings privacy section)
/// renders the platform-appropriate constant — [aiPrivacyDisclosure] on
/// native, [aiPrivacyDisclosureWeb] on the web build — and
/// `privacy_test.dart` pins the load-bearing facts of BOTH so the copy
/// cannot drift from the behavior:
///
/// - native: keys are stored ONLY in the device's platform secure credential
///   store (Keychain on iOS/macOS, Android Keystore, DPAPI on Windows,
///   libsecret on Linux) — never in [aiSettingsFileName] or any plaintext
///   file; web: keys live ONLY in the tab's memory (the in-memory store
///   never writes anything);
/// - keys travel ONLY as the `x-goog-api-key` (Google) and `Authorization`
///   (OpenRouter) headers directly to the provider endpoints;
/// - return figures are sent only when the Privacy switch is on, and the
///   review button sends the same de-identified figures;
/// - chat text the user types goes to the chosen provider.
const String aiPrivacyDisclosure =
    'When the AI assistant is enabled, ClearFile sends requests directly to '
    'the provider endpoints you chose (generativelanguage.googleapis.com or '
    'openrouter.ai). Your API keys are stored only in this device\'s platform '
    'secure credential store (Keychain, Android Keystore, DPAPI, or libsecret) '
    '- never in the $aiSettingsFileName settings file or any plaintext file - '
    'and travel only as the x-goog-api-key / Authorization request headers to '
    'that provider - never anywhere else. What is sent: the system and chat '
    'text you type; de-identified return figures (never names, SSNs, or '
    'employer names) only when "Share anonymous return figures" is on or when '
    'you tap the review button. Nothing is sent until you ask a question.';

/// The web-build variant (Stage 4/5 gate condition): the web app has no
/// filesystem, so keys are never written anywhere — they live only in this
/// tab's memory for the session and must be re-entered after a reload.
const String aiPrivacyDisclosureWeb =
    'When the AI assistant is enabled, ClearFile sends requests directly to '
    'the provider endpoints you chose (generativelanguage.googleapis.com or '
    'openrouter.ai). This is the web build: your API keys are kept only in '
    'this browser tab\'s memory for the current session - nothing is stored '
    'on any disk, and the keys are gone when you leave the page. Keys travel '
    'only as the x-goog-api-key / Authorization request headers to that '
    'provider - never anywhere else. What is sent: the system and chat text '
    'you type; de-identified return figures (never names, SSNs, or employer '
    'names) only when "Share anonymous return figures" is on or when you tap '
    'the review button. Nothing is sent until you ask a question.';
