# layered-di-and-bloc-architecture Specification

## Purpose

Establishes a production layered architecture (`DataSource -> Mapper -> Repository -> BLoC -> UI`) with code-generated `injectable` DI, `@freezed` 3-file BLoCs, abstracted platform communication, and global `MultiBlocProvider` wiring in `main.dart`.

## Requirements

### Requirement: Strict layered abstraction without UI/BLoC platform leakage
The system SHALL isolate database, secure storage, and native platform channel calls inside `data_source` classes, map database rows via `mapper` classes, expose business operations through `repository` classes, and ensure UI and BLoCs interact only with repositories.

#### Scenario: In-app manual URL inspection avoids platform bridge in UI
- **WHEN** the user inspects a URL manually from the homepage
- **THEN** the UI dispatches BLoC events without directly instantiating or wrapping platform-channel bridges

### Requirement: Code-generated DI and global BLoC registration
The system SHALL register repositories, data sources, database, and BLoCs via `@injectable` / `@lazySingleton` annotations and provide BLoCs globally in `main.dart` above `MaterialApp.router`.

#### Scenario: App startup initializes DI and global BLoCs
- **WHEN** the application starts
- **THEN** `configureDependencies()` resolves the dependency graph and `MultiBlocProvider` provides `HomeBloc`, `VaultBloc`, and `InterceptBloc` to all routes
