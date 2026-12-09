# Proposal

## Why

LinkSentinel's Android interceptor works smoothly, but its homepage currently only exposes a basic URL input, two Material switches, and a default-browser banner, while several planned `URLCheck`-inspired and power-user capabilities (wrapper unwrapping, `ACTION_SEND` text shares, QR scanning, custom rules/blocklists, per-domain automations, local history, opt-in VirusTotal scanning, and JSON backup/restore) are not yet built. We need to establish a cohesive, tactile **Soft-UI (Neumorphism) single-page homepage** with accurate inner/outer depth shadows and `NeuSwitch` controls first, and then systematically deliver the full local feature set.

## What Changes

- **Soft-UI Primitives & Single-Page Homepage:**
  - Upgrade `NeuSurface` (`lib/core/utils/app_neumorphism.dart`) with accurate multi-layer outer shadows (`NeuStyle.raised`) and true concave inner shadows/gradients (`NeuStyle.pressed`).
  - Add `NeuSwitch` (`lib/core/utils/neu_switch.dart`) with a recessed track and raised sliding thumb.
  - Rebuild `HomeScreen` into a single-page soft-UI layout (no tabs) containing: Protection Status Hero, Quick Inspect Bar (Paste + QR Scan), Recent Inspections preview, Privacy & Inspection `NeuSwitch` toggles, Security/Rules/Automations management rows, and Backup/About rows.
- **Enhanced Link Ingestion & Zero-Network Unwrapping:**
  - Add zero-network redirect-wrapper unwrapping (`google.com/url?q=`, `l.facebook.com/l.php?u=`, Microsoft SafeLinks, etc.) with visible original-vs-unwrapped diff.
  - Add Android `ACTION_SEND` (`text/plain`) intent handling to extract URLs from shared text messages.
  - Add QR code scanning to inspect embedded URLs before opening.
- **Custom Rules, Automations, Ruleset Sync & Backup:**
  - Add custom regex / host blocklist rules and per-domain automations ("Always open domain X in browser/app Y after cleaning").
  - Add opt-in local ruleset updater (ClearURLs / host lists) and JSON export/import backup & restore.
- **Local History, Deep Extraction & Opt-In Scanner:**
  - Add local on-device inspection history (searchable, clearable, change-aware).
  - Add opt-in VirusTotal URL scanner (user-supplied API key) and expanded on-device DNS + HTML extraction (links, downloadable files, emails/phones, JSON-LD).

## Capabilities

### New Capabilities
- `soft-ui-homepage`: Upgraded `NeuSurface` depth shadows, `NeuSwitch` toggle component, and single-page soft-UI homepage organizing all LinkSentinel controls and sub-views without tabs.
- `enhanced-link-ingestion`: Zero-network wrapper URL unwrapping, Android `ACTION_SEND` text-to-URL extraction, and QR code URL inspection.
- `custom-rules-and-automations`: Custom regex/host blocklists, per-domain browser/app automations, opt-in local ruleset updates, and JSON settings/rules backup & restore.
- `inspection-history-and-scanners`: Local on-device inspection history, opt-in VirusTotal scanning (user API key), and expanded on-device DNS + HTML resource extraction.

### Modified Capabilities
<!-- None — builds cleanly on top of mvp-android-url-inspector. -->

## Impact

- **Theme & UI (`lib/core/utils/`, `lib/ui/`):** `app_neumorphism.dart`, new `neu_switch.dart`, rebuilt `home_screen.dart`, and sub-views/sheets for History, Custom Rules, Automations, VirusTotal, QR Scanner, and Backup/Restore.
- **Inspection & Network (`lib/core/inspection/`, `lib/core/network/`):** Wrapper unwrapper, custom regex/blocklist matcher, DNS + expanded HTML extractor, and VirusTotal client.
- **Android Native (`android/`):** `ACTION_SEND` (`text/plain`) intent filter in `AndroidManifest.xml` and `LinkInterceptorActivity.kt` text-URL extraction.
- **Storage & Dependencies (`pubspec.yaml`):** Local persistence for history/rules/automations (e.g., `shared_preferences` / `sqflite` or `path_provider` JSON store) and QR scanner package (`mobile_scanner`).
