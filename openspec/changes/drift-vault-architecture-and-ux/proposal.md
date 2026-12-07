# Proposal

## Why

LinkSentinel's current persistence and state wiring rely on `SharedPreferences` for structured data (history, custom rules, automations, and large cached rulesets) and plaintext API key storage, use single-file BLoCs with manual `GetIt` registration and direct `AndroidBridge` references in UI screens, and lack real `.json` file export/import, plain-English `(i)` guidance, VirusTotal API-key onboarding, and a working browser/app picker in Per-Domain Automations. Refactoring to match `pure_cast`'s production layered architecture and completing these UX gaps will make LinkSentinel maintainable, secure, and genuinely intuitive for non-technical users.

## What Changes

- **Drift SQLite Database & Secure Key Storage (`core/database/`, `core/security/`):**
  - Replace `SharedPreferences` data storage with `AppDatabase` (`drift` + `sqlite3_flutter_libs` + `path_provider` + `path` + `drift_dev`) containing `InspectionHistoryTable`, `CustomRulesTable`, `DomainAutomationsTable`, `CachedRulesetsTable`, and `UserPreferencesTable` (plus `AppDatabase.forTesting`).
  - Add `SecureKeyStore` (`flutter_secure_storage`) for encrypted storage of API keys (VirusTotal v3 key), never stored in `SharedPreferences`, SQLite, or JSON backups.
- **Strict Layered Architecture, `@injectable` DI & `@freezed` BLoCs:**
  - Reorganize `lib/core/features/` into two cohesive features (`inspector/` and `vault/`) with strict `DataSource -> Mapper -> Repository -> BLoC -> UI` separation.
  - Abstract `AndroidBridge` behind `IPlatformBridge` inside `inspector/data/data_source/` so UI screens and BLoCs never import `MethodChannel` or `AppDatabase`.
  - Split every BLoC (`HomeBloc`, `InterceptBloc`, `VaultBloc`) into 3 `@freezed` files (`*_bloc.dart`, `*_event.dart`, `*_state.dart`) using `part`/`part of`, annotated with `@injectable` / `@lazySingleton` (`injectable_generator` -> `injection.config.dart`), and registered globally in `main.dart` via `MultiBlocProvider` above `MaterialApp.router`.
- **Android SAF File Backup & Ruleset Sync UX:**
  - Implement Android Storage Access Framework (`ACTION_CREATE_DOCUMENT` and `ACTION_OPEN_DOCUMENT`) in `MainActivity.kt` + `IPlatformBridge` so users export/import `.json` backup files to Downloads/Drive with zero storage permissions (no clipboard-only export; VirusTotal key excluded).
  - Show ClearURLs last-updated timestamp, active provider count, and reset-to-bundled option in Ruleset Updater.
- **Guided UX, VirusTotal Onboarding, Functional Automations & Theme Switcher:**
  - Add `(i)` Info dialogs with plain-English *What / How / Why* guides on Custom Rules, Per-Domain Automations, Ruleset Updater, Backup & Restore, and VirusTotal.
  - Add VirusTotal 3-step guide + **"Get Free API Key"** button opening `https://www.virustotal.com/gui/my-apikey`.
  - Complete Per-Domain Automations with an installed browser/app picker (using `TargetResolver` icons), optional *"Auto-open after cleaning"* toggle, and 1-tap *"Always open in..."* / *"Block this site"* actions from the bottom sheet.
  - Add System / Light / Dark theme mode selector persisted in `UserPreferencesTable` and wired to `MaterialApp.router(themeMode: ...)`.
- **Out of scope:** iOS Share Extension / Shortcuts (deferred to a dedicated iOS change).

## Capabilities

### New Capabilities
- `drift-and-secure-storage`: Drift SQLite `AppDatabase` (5 typed tables, migrations, `forTesting`) and `flutter_secure_storage` `SecureKeyStore` for API keys.
- `layered-di-and-bloc-architecture`: Strict `DataSource -> Mapper -> Repository -> BLoC -> UI` architecture, `IPlatformBridge` abstraction, 3-file `@freezed` BLoCs, `@injectable` codegen DI, and global `MultiBlocProvider` in `main.dart`.
- `saf-file-backup-and-ruleset-ux`: Android SAF `.json` file export/import without storage permissions and transparent ruleset cache status/reset UX.
- `guided-ux-and-functional-automations`: Plain-English `(i)` Info guides, VirusTotal onboarding + key retrieval button, functional Per-Domain Automations with app picker/auto-open, and theme mode switching.

### Modified Capabilities
<!-- None — refines and completes internal architecture and Android UX on top of existing capabilities. -->

## Impact

- **`pubspec.yaml`:** Add `drift`, `sqlite3_flutter_libs`, `path_provider`, `path`, `flutter_secure_storage`, `injectable`, `freezed_annotation`, and dev dependencies `drift_dev`, `injectable_generator`, `freezed`, `build_runner` (remove `shared_preferences` once migrated).
- **Android Native (`MainActivity.kt`):** Add `ACTION_CREATE_DOCUMENT` and `ACTION_OPEN_DOCUMENT` handlers on the platform channel for SAF JSON export/import, plus `openUrlInBrowser` for the VirusTotal API key link.
- **Dart Codebase (`lib/` & `test/`):** Clean reorganization into `core/database/`, `core/security/`, `core/DI/`, `core/features/inspector/`, and `core/features/vault/` with updated unit & widget tests.
