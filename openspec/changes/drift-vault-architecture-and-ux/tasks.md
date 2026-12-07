# Tasks

## 1. Dependencies, Drift Database & Secure Key Store

- [x] 1.1 Update `pubspec.yaml` with `drift`, `sqlite3_flutter_libs`, `path_provider`, `path`, `flutter_secure_storage`, `injectable`, `freezed_annotation`, and dev dependencies `drift_dev`, `injectable_generator`, `freezed`, `build_runner` (removing `shared_preferences`), and verify `flutter pub get` succeeds.
- [x] 1.2 Implement `AppDatabase` in `lib/core/database/app_database.dart` (`InspectionHistoryTable`, `CustomRulesTable`, `DomainAutomationsTable`, `CachedRulesetsTable`, `UserPreferencesTable`, plus `AppDatabase.forTesting`) and `SecureKeyStore` in `lib/core/security/secure_key_store.dart`, and verify with in-memory Drift unit tests in `test/`.

## 2. Layered DataSources, Mappers, Repositories & Platform Abstraction

- [x] 2.1 Implement `IPlatformBridge` and `MethodChannelPlatformBridge` (`@LazySingleton(as: IPlatformBridge)`) in `lib/core/features/inspector/data/data_source/platform_bridge.dart`, plus Android SAF (`ACTION_CREATE_DOCUMENT`, `ACTION_OPEN_DOCUMENT`) and `openExternalUrl` in `MainActivity.kt`, verified via `flutter build apk --debug`.
- [x] 2.2 Implement `VaultLocalDataSource`, `VaultMappers` (`TableData <-> Domain Models`), and `VaultRepository` (handling history, custom rules, automations, ruleset cache/reset, preferences, secure API key, and SAF JSON backup/restore) with unit tests in `test/`.
- [x] 2.3 Organize `inspector/data/` (`local_inspection_engine.dart`, `remote_inspection_source.dart`, `inspection_models.dart`, `inspector_repository.dart`) and verify all inspection, wrapper, and VirusTotal unit tests pass.

## 3. `@freezed` BLoCs, `@injectable` DI & Global `MultiBlocProvider`

- [x] 3.1 Implement 3-file `@freezed` + `@injectable` BLoCs (`HomeBloc`, `VaultBloc`, `InterceptBloc`) calling only `VaultRepository` and `InspectorRepository`, and run `dart run build_runner build --delete-conflicting-outputs` to generate `app_database.g.dart`, `*.freezed.dart`, and `injection.config.dart`.
- [x] 3.2 Update `lib/core/DI/injection.dart` (`@InjectableInit()`) and `lib/main.dart` (`MultiBlocProvider` above `MaterialApp.router` with `themeMode` bound to `HomeState.preferences.themeMode`), and verify zero direct `AndroidBridge` or `AppDatabase` references exist in `presentation/ui/` or `presentation/logic/`.

## 4. Guided UX, SAF Backup UI & Functional Automations

- [x] 4.1 Add `(i)` Info dialogs with plain-English *What / How / Why* guides to Custom Rules, Per-Domain Automations, Offline Rulesets, Backup & Restore, and VirusTotal, plus the 3-step VirusTotal guide and **"Get Free API Key"** button.
- [x] 4.2 Update Backup & Restore UI to use Android SAF `.json` file export/import (no clipboard-only export), Ruleset Updater UI to show `updatedAt`, `providerCount`, and Reset-to-Bundled, and Homepage to include the System/Light/Dark theme switcher.
- [x] 4.3 Complete Per-Domain Automations UI with an installed browser/app picker (using `TargetResolver` icons), optional *"Auto-open after cleaning"* toggle (blocked on High/Critical risk), and 1-tap *"Always open in..."* / *"Block this site"* actions in the bottom sheet.

## 5. End-to-End Verification

- [x] 5.1 Run `flutter analyze`, `flutter test`, and `flutter build apk --debug` across the full refactored repository and verify zero analyzer issues and 100% passing tests.
