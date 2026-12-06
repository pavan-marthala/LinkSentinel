# Design

## Context

LinkSentinel is currently a freshly scaffolded Flutter project ([pubspec.yaml](file:///Users/pavankalyanreddy/StudioProjects/link_sentinel/pubspec.yaml)) with a default counter app in [lib/main.dart](file:///Users/pavankalyanreddy/StudioProjects/link_sentinel/lib/main.dart), a standard `MainActivity.kt` in `com.pk.link_sentinel`, and no backend. See `proposal.md` for motivation and `specs/` for behavioral contracts.

## Goals / Non-Goals

**Goals:**
- Deliver a 100% pure-local Android MVP with zero backend dependencies.
- Provide a fast, translucent bottom-sheet overlay when intercepting links from external apps (`WhatsApp`, `Gmail`, etc.) without pulling the main app window to the foreground.
- Keep all URL inspection zero-network by default; perform opt-in network checks safely on-device without cookies or JavaScript execution.
- Maintain clean separation between MIT-licensed LinkSentinel code and third-party rulesets (e.g., ClearURLs).

**Non-Goals:**
- iOS Share Extension / Shortcuts implementation (deferred to a subsequent change).
- Any remote server, backend API, or cloud database.
- Persistent on-device inspection history database in MVP.

## Decisions

### 1. Dual-Activity Android Architecture (`MainActivity` + `LinkInterceptorActivity`)
- **Decision:** Use two Android Activities:
  1. `MainActivity` (opaque, `MAIN`/`LAUNCHER`) for onboarding, settings, manual URL paste, and attributions.
  2. `LinkInterceptorActivity` (`ACTION_VIEW`, `CATEGORY_DEFAULT`, `CATEGORY_BROWSABLE`, `http`/`https`, `android:exported="true"`) with a translucent theme, `BackgroundMode.transparent`, `android:taskAffinity="com.pk.link_sentinel.interceptor"`, `android:excludeFromRecents="true"`, and `launchMode="singleTask"`.
- **Rationale:** Putting `ACTION_VIEW` on a dedicated translucent Activity with its own `taskAffinity` ensures the Flutter `DraggableScrollableSheet` floats directly over the calling app (e.g., WhatsApp) and returns cleanly to it on dismiss or browser handoff, without exposing `MainActivity` in the back stack.
- **Alternative Considered:** Single `MainActivity` handling both launcher and `ACTION_VIEW`. Rejected because switching themes dynamically and managing task affinity/recents between full-app mode and overlay mode is brittle on Android 12+.

### 2. Native-to-Flutter Bridge (`MethodChannel` / `EventChannel`)
- **Decision:** Expose a focused platform channel (`com.pk.link_sentinel/interceptor` and `com.pk.link_sentinel/browser_role`) in Kotlin:
  - `getInitialUrl()` & `onNewUrl` stream (`EventChannel`) for `onCreate` / `onNewIntent`.
  - `getAvailableTargets()` using `<queries>` (`ACTION_VIEW` `http`/`https`) + `PackageManager.queryIntentActivities()`, separating browsers vs. non-browser native apps and filtering out `com.pk.link_sentinel`.
  - `openInTarget(url, packageName)` + `dismissSheet()` (`finish()`).
  - `isDefaultBrowser()` / `requestDefaultBrowserRole()` via `RoleManager.ROLE_BROWSER` (API 29+, with fallback to `Settings.ACTION_MANAGE_DEFAULT_APPS_SETTINGS` on older APIs).
- **Rationale:** Keeps Android-specific intent/package APIs thin and testable in Kotlin while keeping all URL parsing, cleaning, and UI in Dart.

### 3. Modular Pure-Dart Inspection Pipeline
- **Decision:** Structure `lib/core/inspection/` as a composable pipeline modeled conceptually after `URLCheck`'s modular stages (without copying its Java code):
  1. `UrlParser`: RFC 3986 parsing, IDNA/Punycode decoding, mixed-script homograph detection, IP-literal (IPv4/IPv6/hex/octal/decimal) & `userinfo` detection.
  2. `UrlCleaner`: Loads bundled `assets/rulesets/clearurls.min.json` (and any user-toggled rulesets) to strip tracking parameters and produce a structured `UrlDiff` (removed params + original vs. cleaned).
  3. `LocalRulesMatcher`: Evaluates bundled offline suspicious-pattern/host rules.
  4. `RiskEvaluator`: Aggregates `RiskEvidence` items into `Low | Medium | High | Critical`.
- **Rationale:** Pure Dart functions are fast, zero-network, easy to unit test in `flutter test`, and directly reusable for the future iOS change.

### 4. Bounded On-Device Network Inspector
- **Decision:** Use Dart `dart:io` `HttpClient` with `followRedirects = false` and manual hop iteration (max 10 hops, 8s per-hop timeout, max 2 MB HTML body read, `autoUncompress = true`, no cookie jar, no JS engine). Capture `X509Certificate` from `HttpClientResponse.certificate` for TLS summary and parse HTML metadata with a lightweight inert HTML parser (e.g., `package:html`).
- **Rationale:** Manual redirect stepping prevents blind redirect loops, lets us record every hop's status/URL, stops immediately on non-HTML `Content-Type` downloads, and avoids exposing a WebView to untrusted remote content.

### 5. Third-Party Ruleset & License Separation
- **Decision:** Store third-party rulesets under `assets/rulesets/` with accompanying license/attribution metadata surfaced in the About screen (`TrianguloY/URLCheck` CC BY 4.0 acknowledgment, ClearURLs attribution).
- **Rationale:** Keeps third-party data cleanly separated from MIT-licensed Dart/Kotlin source code.

## Risks / Trade-offs

- **Flutter Cold-Start Latency on Link Tap** → On mid-range Android devices, booting a fresh `FlutterEngine` for `LinkInterceptorActivity` can take ~300–600ms. Mitigation: Keep `LinkInterceptorActivity` lightweight and consider `FlutterEngineGroup` / cached engine pre-warming if cold-start feels sluggish during testing.
- **Android App Links Bypass** → Verified App Links (e.g., YouTube, Reddit) may open their native app directly without hitting LinkSentinel. Mitigation: Document this OS behavior in onboarding and surface non-browser native app targets in the handoff chooser when LinkSentinel *does* intercept the link.
- **Bot/Cloudflare-Gated Pages on Opt-In Inspection** → Direct `HttpClient` requests may receive `403` or challenge pages. Mitigation: Display the HTTP status and partial redirect/TLS evidence transparently rather than failing silently.
