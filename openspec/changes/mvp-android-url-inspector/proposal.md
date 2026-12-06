# Proposal

## Why

Users routinely tap links inside messaging, email, and social apps without knowing whether a URL hides tracking parameters, shortened redirects, homograph/obfuscation tricks, or suspicious destinations. LinkSentinel solves this by acting as a 100% pure-local, open-source intermediary browser on Android that intercepts links in a lightweight bottom-sheet overlay so users can inspect, clean, and verify them before handing off to a conventional browser.

## What Changes

- Replace the default Flutter counter template with LinkSentinel's Android MVP pure-local inspection experience.
- Add a Dual-Activity Android architecture:
  - A translucent, separate-task `LinkInterceptorActivity` registered for `ACTION_VIEW` (`http`/`https`) and `RoleManager.ROLE_BROWSER` that renders an expandable Flutter bottom-sheet overlay directly over the calling app.
  - A standard `MainActivity` launcher for default-browser onboarding, manual URL inspection, privacy/ruleset settings, and open-source attributions.
- Implement a zero-network-by-default local URL inspection engine in Dart (structural parsing, IDN/Punycode & mixed-script homograph warnings, IP-literal/obfuscation detection, bundled ClearURLs tracker stripping with visible original-vs-cleaned diff, manual URL editing, local host/pattern rules, and evidence-based risk levels: `Low`, `Medium`, `High`, `Critical`).
- Implement an opt-in, user-triggered on-device network inspector (redirect unshortening, TLS certificate summary, lightweight HTML metadata) with strict timeout, hop, and response-size limits.
- Implement Android `<queries>`-based browser and compatible native-app discovery and explicit `Intent` handoff (excluding LinkSentinel to prevent self-loops).
- Out of scope for this change: iOS Share Extension / Shortcuts (deferred to the next change), any remote backend/server, and persistent inspection history.

## Capabilities

### New Capabilities
- `android-link-interception`: Default-browser eligibility (`ROLE_BROWSER`), `ACTION_VIEW` URL reception via a translucent bottom-sheet overlay, and explicit external browser/native-app handoff.
- `local-url-inspection`: Zero-network structural URL parsing, obfuscation/homograph detection, offline ClearURLs cleaning with visible diffs, manual editing, offline host/pattern matching, and evidence-based risk scoring.
- `on-device-network-inspection`: Opt-in, user-triggered on-device redirect tracing, TLS certificate inspection, and lightweight HTML metadata extraction without executing JavaScript or sending cookies.
- `app-settings-and-attributions`: Main launcher UI for default-browser status/setup, manual URL paste, privacy/network toggles, and third-party license/attribution notices.

### Modified Capabilities
<!-- None — this is the initial feature specification for LinkSentinel. -->

## Impact

- **Android Native (`android/`):** `AndroidManifest.xml` (dual activities, translucent theme, `ACTION_VIEW` intent filter, `<queries>`), `MainActivity.kt`, new `LinkInterceptorActivity.kt`, and Kotlin `MethodChannel`/`EventChannel` bridge.
- **Flutter Core (`lib/`):** Modular Dart inspection pipeline, ClearURLs & local ruleset asset loading, `/intercept` translucent bottom-sheet UI, and `/` main launcher UI.
- **Assets & Dependencies (`pubspec.yaml`):** Bundled offline rulesets (e.g., ClearURLs `data.min.json`, local host/pattern lists) and unit/widget tests in `test/`.
