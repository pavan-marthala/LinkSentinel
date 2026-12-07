# Design

## Context

`mvp-android-url-inspector` established the Dual-Activity Android interceptor, BLoC/GetIt/GoRouter architecture, `AppTheme` (Light `#F2F2F2` + Midnight Indigo `#282B4A`; Dark `#282B4A` + Vanilla `#EEEBDA`), and `NeuSurface` soft-UI cards in the bottom sheet. `HomeScreen` currently still uses basic Material cards and `SwitchListTile`s, and lacks the remaining `URLCheck`-inspired and power-user capabilities. See `proposal.md` and `specs/` for scope and contracts.

## Goals / Non-Goals

**Goals:**
- Deliver an authentic, high-depth Soft-UI (Neumorphism) primitive layer (`NeuSurface` + `NeuSwitch`) and rebuild `HomeScreen` into a cohesive single-page layout without tabs.
- Implement every remaining local security, ingestion, automation, history, scanner, and backup feature cleanly using BLoC + GetIt + GoRouter.
- Maintain 100% pure-local execution (no LinkSentinel backend; external network calls only on explicit user action or user-supplied VirusTotal API key).

**Non-Goals:**
- iOS Share Extension / Shortcuts implementation (remains a separate follow-up change).
- Multi-tab bottom navigation bar on `HomeScreen` (single scrollable homepage + dedicated sub-pages/sheets for deep editors).

## Decisions

### 1. Soft-UI Depth & `NeuSwitch` (`lib/core/utils/`)
- **Decision:** Upgrade `NeuSurface` (`app_neumorphism.dart`) with:
  - `NeuStyle.raised`: Two-layer outer shadows (tight near shadow + softer far ambient shadow) and a subtle top-left inner highlight border so raised cards/buttons pop crisply on both `#F2F2F2` and `#282B4A`.
  - `NeuStyle.pressed`: Accurate top-left dark / bottom-right light `_InsetShadowPainter` paired with a subtle concave diagonal gradient (`surfaceDark` -> `surfaceLight`) for unmistakable recessed depth.
- **Decision:** Create `NeuSwitch` (`neu_switch.dart`) with a `NeuStyle.pressed` pill track (`AnimatedContainer` shifting between neutral surface and `colors.primary`) and a `NeuStyle.raised` circular thumb (`AnimatedAlign`).

### 2. Single-Page `HomeScreen` + GoRouter Sub-Routes
- **Decision:** Keep `HomeScreen` (`AppRoutes.home`) as a single scrollable page with 6 structured sections (Protection Status Hero, Quick Inspect Bar with Paste + QR Scan, Recent Inspections preview, Privacy & Inspection `NeuSwitch` toggles, Security/Rules/Automations rows, Backup/About rows). Heavy editors (Full History, Custom Rules, Per-Domain Automations, VirusTotal Setup, QR Scanner) open via `GoRouter` sub-routes or modal sheets so the homepage stays fast and scannable.

### 3. Local Persistence Strategy
- **Decision:** Use a lightweight local JSON/SharedPreferences-backed store (or `path_provider` JSON files for larger datasets like history & cached ClearURLs/StevenBlack rulesets) wrapped behind clean repository interfaces registered in `GetIt` (`lib/core/DI/injection.dart`).
- **Rationale:** Avoids heavy native SQLite/Drift codegen overhead while keeping history, custom rules, automations, and updated rulesets fast, portable, and trivially exportable/importable as JSON.

### 4. Enhanced Local Inspection Pipeline
- **Decision:** Extend `lib/core/inspection/` with:
  1. `WrapperUnwrapper` (runs *before* `UrlCleaner` to extract `q`, `u`, `url`, `target` from known redirect wrappers and record an unwrap diff).
  2. `CustomRulesEngine` (evaluates user-defined regex/host rules + optional downloaded blocklists).
  3. `AutomationMatcher` (evaluates per-domain "Always open with" / "Block" rules).
- **Decision:** Extend `LinkInterceptorActivity.kt` to accept `ACTION_SEND` (`text/plain`), extract the first valid `http`/`https` URL via regex, and pass it to Flutter identically to `ACTION_VIEW`.

### 5. Opt-In Scanners & Resource Extraction
- **Decision:** Add `VirusTotalClient` (pure `dart:io` `HttpClient`, user-supplied `x-apikey` header, `/api/v3/urls/{base64urlId}` lookup) and extend `NetworkInspector` with `InternetAddress.lookup` (DNS IPs) and bounded `package:html` extraction of links, file extensions, `mailto:`/`tel:`, and `<script type="application/ld+json">`.

## Risks / Trade-offs

- **Camera Permission for QR Scanning (`mobile_scanner`)** → Only requested when the user taps the QR Scan button, keeping normal link interception permission-free.
- **Large Host Blocklists Memory Usage** → Parsing 100k+ hosts into Dart `Set<String>` in memory can take ~10–20MB. Mitigation: Store as a `Set<String>` singleton in `GetIt` loaded lazily once, and cap/stream line parsing when importing custom lists.
- **VirusTotal Free-Tier Rate Limits (4 req/min)** → Handle `429` responses gracefully with a clear user message and never auto-trigger VirusTotal without an explicit tap.
