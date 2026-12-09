# guided-ux-and-functional-automations Specification

## Purpose

Ensures every advanced security and automation feature is understandable to non-technical users via `(i)` Info guides, provides VirusTotal API-key onboarding, completes Per-Domain Automations with an app picker and optional auto-open, and adds a theme mode switcher.

## Requirements

### Requirement: Contextual plain-English info guides on feature sheets
The system SHALL provide an `(i)` Info button on Custom Rules, Per-Domain Automations, Offline Rulesets, Backup & Restore, and VirusTotal views that explains what the feature does, how to use it, and why it helps in plain language.

#### Scenario: User taps Info icon on Custom Rules or Automations
- **WHEN** the user taps the `(i)` icon in a feature sheet header
- **THEN** a clear dialog displays plain-English explanations and concrete examples

### Requirement: VirusTotal onboarding and API key retrieval link
The system SHALL explain what VirusTotal is, why a free personal API key is needed, provide 3-step setup instructions, and include a "Get Free API Key" button that opens the VirusTotal API key page in a browser.

#### Scenario: User opens VirusTotal setup
- **WHEN** the user opens Opt-In VirusTotal Scanner settings
- **THEN** the dialog displays the 3-step guide, the "Get Free API Key" button, and an encrypted input field

### Requirement: Functional per-domain automations with app picker and auto-open
The system SHALL allow users to select an installed browser or compatible app when creating a per-domain automation, optionally enable auto-open after cleaning, and create domain rules directly from the interception bottom sheet.

#### Scenario: Creating an automation with an installed browser
- **WHEN** the user creates an automation for `github.com` selecting Firefox and enables auto-open
- **THEN** tapping a `github.com` link cleans tracking parameters and automatically hands off to Firefox (unless overridden by a Critical risk warning)

### Requirement: Theme mode selection
The system SHALL allow users to switch between System, Light, and Dark themes from the homepage, persisted in Drift.

#### Scenario: User switches theme mode
- **WHEN** the user selects Dark or Light theme on the homepage
- **THEN** the app updates its active theme immediately and persists the selection across restarts
