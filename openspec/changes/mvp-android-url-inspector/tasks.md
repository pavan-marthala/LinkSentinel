# Tasks

## 1. Android Dual-Activity & Native Bridge

- [x] 1.1 Add translucent overlay theme and `LinkInterceptorActivity` (`ACTION_VIEW` `http`/`https`, `BROWSABLE`, `DEFAULT`, `taskAffinity`, `excludeFromRecents`, `singleTask`) plus `<queries>` browser/app intent declarations in `AndroidManifest.xml`, and verify `flutter build apk --debug` succeeds.
- [x] 1.2 Implement `LinkInterceptorActivity.kt` with `BackgroundMode.transparent`, `/intercept` initial route, `onNewIntent` forwarding, `getAvailableTargets` (excluding `com.pk.link_sentinel`), `openInTarget`, and `dismissSheet`, and verify via Android unit/instrumentation or `flutter analyze` + manual intent launch.
- [ ] 1.3 Implement `RoleManager.ROLE_BROWSER` check and role-request channel in `MainActivity.kt` (with pre-API-29 settings fallback) and verify default-browser status reflects OS state on an Android emulator/device.

## 2. Pure-Local URL Inspection & Cleaning Engine

- [x] 2.1 Implement zero-network `UrlParser` in `lib/core/inspection/` (scheme, `userinfo`, host/domain, port, path, decoded query params, fragment, IP-literal variants, Punycode/IDN decoding, and mixed-script homograph detection) with unit tests in `test/` passing via `flutter test`.
- [x] 2.2 Bundle ClearURLs and local host/pattern rulesets under `assets/rulesets/` (registered in `pubspec.yaml`) and implement `UrlCleaner` + `LocalRulesMatcher` producing a visible `UrlDiff` (removed parameters and matched rules), verified with unit tests in `test/`.
- [x] 2.3 Implement evidence-based `RiskEvaluator` (`Low`, `Medium`, `High`, `Critical` with explicit evidence items and non-guarantee framing) and verify all risk-elevation and baseline scenarios with unit tests in `test/`.

## 3. Opt-In On-Device Network Inspector

- [x] 3.1 Implement bounded `NetworkInspector` using `dart:io` `HttpClient` (`followRedirects = false`, max 10 hops, 8s timeout, no cookies, loop detection) and verify hop-by-hop redirect tracing and loop termination with mock HTTP server unit tests in `test/`.
- [x] 3.2 Add TLS certificate summary extraction (`X509Certificate` subject/SANs, issuer, validity, error elevation) and inert HTML metadata extraction (`<title>`, meta description, canonical, Open Graph, non-HTML/oversized abort) with unit tests in `test/`.

## 4. Flutter UI (Bottom-Sheet Interceptor & Main Launcher)

- [x] 4.1 Implement the `/intercept` translucent `DraggableScrollableSheet` UI (dimmed tap-to-dismiss backdrop, collapsed diff/risk/quick-actions view, expanded component/query editor, opt-in "Inspect Destination" card, and browser/native-app handoff list) with widget tests in `test/`.
- [x] 4.2 Implement the `/` main launcher UI (`DefaultBrowserBanner`, manual URL paste & inspect flow, local privacy/auto-unshorten preferences via `shared_preferences`, and About/Attributions screen crediting `TrianguloY/URLCheck` and ClearURLs) with widget tests in `test/`.

## 5. End-to-End Verification

- [x] 5.1 Run `flutter analyze` and `flutter test` across the full repository and verify zero analyzer errors and 100% passing tests.
- [ ] 5.2 Verify on an Android emulator/device: set LinkSentinel as default browser, tap an `http`/`https` link from an external app, confirm the translucent bottom sheet renders over the calling app, test cleaning + opt-in inspection + browser handoff, and confirm clean dismissal without self-loop.
