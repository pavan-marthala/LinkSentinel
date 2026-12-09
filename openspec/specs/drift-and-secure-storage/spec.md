# drift-and-secure-storage Specification

## Purpose

Replaces `SharedPreferences` data persistence with a local Drift SQLite database (`AppDatabase`) for structured application data and `flutter_secure_storage` (`SecureKeyStore`) for encrypted API key storage.

## Requirements

### Requirement: Drift SQLite persistence for all structured local data
The system SHALL persist inspection history, custom rules, per-domain automations, cached rulesets, and user preferences in a local SQLite database via Drift, and SHALL NOT use `SharedPreferences` for storing structured app data or rulesets.

#### Scenario: Data persists across app restarts
- **WHEN** the user saves a custom rule, domain automation, preference, or inspects a URL
- **THEN** the record is stored in Drift SQLite and remains available after restarting the application

### Requirement: Encrypted storage for third-party API keys
The system SHALL store user-supplied API keys (such as the VirusTotal API key) exclusively in platform-encrypted secure storage and SHALL NOT store them in SQLite, `SharedPreferences`, or plaintext backup files.

#### Scenario: Saving and clearing a VirusTotal API key
- **WHEN** the user saves or clears their VirusTotal API key
- **THEN** the key is persisted in or removed from encrypted secure storage without appearing in the SQLite database or exported JSON backups
