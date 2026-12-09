# Design

## Context

LinkSentinel's Android MVP and soft-UI homepage are functional, but persistence currently uses `SharedPreferences` (including for history, rules, automations, cached ClearURLs JSON, and the VirusTotal API key), BLoCs are single-file with manual `GetIt` registration, UI screens reference `AndroidBridge` directly, backup uses clipboard/textbox instead of real files, and Per-Domain Automations lack an installed app picker and auto-open execution. See `proposal.md` and `specs/` for full requirements.

## Goals / Non-Goals

**Goals:**
- Mirror `pure_cast`'s production Flutter architecture: Drift `AppDatabase`, `flutter_secure_storage`, `@injectable`/`@lazySingleton` codegen DI, 3-file `@freezed` BLoCs, global `MultiBlocProvider` in `main.dart`, and strict `DataSource -> Mapper -> Repository -> BLoC -> UI` layering.
- Eliminate all direct `AndroidBridge` / `MethodChannel` / `AppDatabase` references from UI and BLoCs.
- Deliver permission-free Android SAF `.json` backup export/import, `(i)` Info guides, VirusTotal onboarding, functional Per-Domain Automations, and System/Light/Dark theme switching.

**Non-Goals:**
- iOS Share Extension / Shortcuts implementation (deferred to a separate iOS change).

## Decisions

### 1. Drift Database Schema (`lib/core/database/app_database.dart`)
- **Decision:** Define 5 Drift tables in `AppDatabase` (`@lazySingleton`, `schemaVersion = 1`, `AppDatabase()` + `AppDatabase.forTesting(super.executor)`):
  1. `InspectionHistoryTable`: `id`, `originalUrl`, `activeUrl`, `riskLevel`, `inspectedAt`.
  2. `CustomRulesTable`: `id`, `name`, `pattern`, `isRegex`, `enabled`, `createdAt`.
  3. `DomainAutomationsTable`: `id`, `domain`, `action`, `targetPackage`, `targetLabel`, `autoOpen`, `enabled`, `createdAt`.
  4. `CachedRulesetsTable`: `key` (`'clearurls'`), `jsonContent`, `providerCount`, `updatedAt`.
  5. `UserPreferencesTable`: `id` (`1`), `applyClearUrls`, `unwrapWrappers`, `autoUnshortenShorteners`, `themeMode` (`'system' | 'light' | 'dark'`).
- **Rationale:** Matches `pure_cast` identically, provides compile-time typed SQLite queries, and supports fast in-memory `NativeDatabase.memory()` unit tests.

### 2. Secure API Key Storage (`lib/core/security/secure_key_store.dart`)
- **Decision:** Wrap `FlutterSecureStorage` in `@lazySingleton class SecureKeyStore` for `virusTotalApiKey`. Never store API keys in SQLite, `SharedPreferences`, or JSON backups.

### 3. Lean 2-Feature Layered Hierarchy & Platform Abstraction
- **Decision:** Group features into `lib/core/features/inspector/` and `lib/core/features/vault/`, each with `data/{data_source, mapper, model, repository}` and `presentation/{logic, ui}`.
- **Decision:** Define `abstract class IPlatformBridge` + `@LazySingleton(as: IPlatformBridge) class MethodChannelPlatformBridge` inside `inspector/data/data_source/platform_bridge.dart`. Only `InspectorRepository` and `VaultRepository` depend on `IPlatformBridge`.
- **Rationale:** Zero `AndroidBridge` imports in UI or BLoCs; easy mocking in repository/BLoC tests.

### 4. `@freezed` 3-File BLoCs + `@injectable` + Global `MultiBlocProvider`
- **Decision:** Each of `HomeBloc`, `InterceptBloc`, and `VaultBloc` uses `*_bloc.dart` + `*_event.dart` + `*_state.dart` (`@freezed`, `part`/`part of`, `@injectable`).
- **Decision:** `main.dart` wraps `MaterialApp.router` in `MultiBlocProvider` resolving `getIt<HomeBloc>()`, `getIt<VaultBloc>()`, and `getIt<InterceptBloc>()`. `MaterialApp.router` binds `themeMode` from `HomeBloc`'s `HomeState.preferences.themeMode`.

### 5. Android SAF Backup & Browser URL Launcher (`MainActivity.kt`)
- **Decision:** Add `exportBackupFile(suggestedName, jsonContent)` (`ACTION_CREATE_DOCUMENT`), `importBackupFile()` (`ACTION_OPEN_DOCUMENT`), and `openExternalUrl(url)` (for the VirusTotal *"Get Free API Key"* button) to `MainActivity.kt` via `MethodChannel` + `onActivityResult`.
- **Rationale:** Zero storage permissions required on Android 11–15+, user sees and chooses the exact `.json` file location in Files/Downloads/Drive.

### 6. Safety Guardrail on Per-Domain Auto-Open
- **Decision:** Even when a domain automation has `autoOpen = true`, **do not auto-open** if `RiskEvaluator` detects `RiskLevel.high` or `RiskLevel.critical` (e.g., homograph spoofing, blocklist match, or VirusTotal detections). Show the sheet so the user sees the warning first.

## Risks / Trade-offs

- **Build Runner Codegen (`drift_dev` + `freezed` + `injectable_generator`)** → Adding 3 codegen packages increases `build_runner` run time slightly (~15–25s). Mitigation: Only re-run `dart run build_runner build --delete-conflicting-outputs` when tables, `@freezed` models/blocs, or `@injectable` annotations change.
- **SAF Activity Result Lifecycle** → `MainActivity.kt` must guard `pendingSafResult` if the user cancels the system file picker (`resultCode != Activity.RESULT_OK`), returning `null` cleanly rather than hanging the `MethodChannel` future.
