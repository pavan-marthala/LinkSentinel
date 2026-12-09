# custom-rules-and-automations Specification

## Purpose

Enables users to define custom regex/host blocklist rules, configure per-domain browser/app automations, update bundled offline rulesets on-device, and back up or restore their configuration as JSON.

## Requirements

### Requirement: Custom regex and host blocklist rules
The system SHALL allow users to add, enable/disable, and delete custom host blocklist entries and regex matching rules that flag or rewrite matching URLs locally.

#### Scenario: URL matches a user-defined blocklist rule
- **WHEN** an inspected URL matches an enabled custom host or regex rule
- **THEN** the system surfaces the custom rule match in Evidence & Signals and elevates the risk level accordingly

### Requirement: Per-domain automations
The system SHALL allow users to configure per-domain rules (such as always opening a domain in a chosen browser/app after cleaning, or blocking a domain) and apply them when a matching URL is intercepted.

#### Scenario: Per-domain auto-open rule matches
- **WHEN** an intercepted URL matches an active "Always open with" automation for its domain
- **THEN** the system applies tracker cleaning and notifies/hands off to the configured target app or browser

### Requirement: Opt-in offline ruleset updates
The system SHALL allow users to explicitly trigger an on-device refresh of the ClearURLs and local host rulesets from their upstream sources, falling back to bundled assets if offline.

#### Scenario: User updates rulesets while online
- **WHEN** the user taps "Update Rulesets" in the homepage management section
- **THEN** the system fetches, validates, and caches the updated ruleset JSON locally without affecting existing custom rules

### Requirement: JSON settings and rules backup/restore
The system SHALL allow users to export their preferences, custom rules, and per-domain automations as a JSON file/text and import a previously exported backup.

#### Scenario: User exports and re-imports configuration
- **WHEN** the user exports settings/rules to JSON and imports that JSON on the same or another device
- **THEN** all preferences, custom rules, and automations are restored and validated
