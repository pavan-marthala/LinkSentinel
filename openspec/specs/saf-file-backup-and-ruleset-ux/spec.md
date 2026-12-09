# saf-file-backup-and-ruleset-ux Specification

## Purpose

Provides user-visible `.json` backup file export and import via Android Storage Access Framework (SAF) with zero storage permissions, and surfaces clear status/reset controls for cached offline rulesets.

## Requirements

### Requirement: SAF-based JSON backup file export and import
The system SHALL export preferences, custom rules, and per-domain automations (excluding API keys) to a user-selected `.json` file via Android's system document-creation picker, and SHALL import backups from a user-selected `.json` file via Android's document-open picker without requesting storage permissions.

#### Scenario: Exporting backup to user-chosen folder
- **WHEN** the user taps "Export Backup (.json)" and confirms a save location (such as Downloads)
- **THEN** the system writes a valid JSON file to the chosen document URI and confirms success

#### Scenario: Importing backup from a JSON file
- **WHEN** the user taps "Import Backup (.json)" and selects a previously exported `.json` file
- **THEN** the system validates the JSON, restores preferences, custom rules, and automations into Drift, and refreshes the UI

### Requirement: Transparent offline ruleset cache status and reset
The system SHALL display the active ClearURLs ruleset provider count and last-updated timestamp, and allow the user to update from upstream or reset to the bundled ruleset.

#### Scenario: Viewing and resetting cached ruleset
- **WHEN** the user opens the Offline Rulesets section after updating
- **THEN** the UI displays the cached provider count and update timestamp alongside options to update again or reset to bundled defaults
