# Tasks

## 1. Soft-UI Primitives & Single-Page Homepage

- [x] 1.1 Upgrade `NeuSurface` in `lib/core/utils/app_neumorphism.dart` with two-layer raised outer shadows/rim highlight and concave pressed inner shadows/gradient, and verify `flutter analyze` passes.
- [x] 1.2 Create `NeuSwitch` in `lib/core/utils/neu_switch.dart` (recessed `NeuStyle.pressed` track + animated `NeuStyle.raised` thumb) with widget tests in `test/` verifying toggle interaction and state callback.
- [x] 1.3 Rebuild `HomeScreen` (`lib/ui/home_screen.dart`) into the single-page soft-UI layout (Protection Status Hero, Quick Inspect Bar with Paste & QR trigger, Recent Inspections preview, Privacy & Inspection `NeuSwitch` toggles, Security/Rules/Automations rows, and Backup/About rows) with widget tests in `test/`.

## 2. Enhanced Link Ingestion & Zero-Network Unwrapping

- [x] 2.1 Implement `WrapperUnwrapper` in `lib/core/inspection/wrapper_unwrapper.dart` (Google, Facebook, Microsoft SafeLinks, Reddit/Twitter wrappers) integrated before `UrlCleaner` with unit tests in `test/`.
- [x] 2.2 Add `ACTION_SEND` (`text/plain`) intent filter in `AndroidManifest.xml` and URL extraction from shared text in `LinkInterceptorActivity.kt`, verified via Kotlin build (`flutter build apk --debug`).
- [x] 2.3 Add QR code scanner screen (`mobile_scanner`) wired from the homepage Quick Inspect Bar and AppBar to open decoded HTTP/HTTPS URLs in the inspection sheet, verified via `flutter analyze` and widget test.

## 3. Custom Rules, Automations, Ruleset Sync & Backup

- [x] 3.1 Implement `CustomRulesStore` & `CustomRulesEngine` (user-defined regex & host blocklist rules + `RiskEvaluator` integration) and a soft-UI management screen/sheet, verified with unit and widget tests in `test/`.
- [x] 3.2 Implement `AutomationsStore` & `AutomationMatcher` (per-domain "Always open with" / "Block" rules) integrated into `InterceptBloc` and a soft-UI management screen, verified with unit tests in `test/`.
- [x] 3.3 Implement opt-in `RulesetUpdater` (refreshing cached ClearURLs / host lists locally) and JSON `BackupService` (export & import preferences, custom rules, and automations) with unit tests in `test/`.

## 4. Local History, Deep Extraction & Opt-In Scanner

- [x] 4.1 Implement local `InspectionHistoryStore` (recording inspected URLs, cleaned URLs, and risk levels) wired to `InterceptBloc` and the homepage Recent Inspections preview + full searchable history view, verified with unit/widget tests.
- [x] 4.2 Implement opt-in `VirusTotalClient` (user-supplied API key stored locally, `/api/v3/urls/{id}` lookup, `429` handling, and `RiskEvaluator` integration) with mock HTTP unit tests in `test/`.
- [x] 4.3 Extend `NetworkInspector` and `UrlInspectionSheetContent` with on-device DNS IP lookup (`InternetAddress.lookup`) and bounded HTML resource extraction (links, downloadable files, emails/phones, JSON-LD) with unit tests in `test/`.

## 5. End-to-End Verification

- [x] 5.1 Run `flutter analyze`, `flutter test`, and `flutter build apk --debug` across the full repository and verify zero analyzer errors and 100% passing tests.
