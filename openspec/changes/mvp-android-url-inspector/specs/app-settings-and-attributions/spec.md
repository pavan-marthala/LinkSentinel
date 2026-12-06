# Spec Delta

## Purpose

Provides the main launcher experience for onboarding users to set LinkSentinel as their default browser, manually inspecting pasted URLs, configuring local privacy/inspection preferences, and viewing third-party attributions.

## ADDED Requirements

### Requirement: Default-browser status and onboarding
The system SHALL display whether LinkSentinel is currently the Android default browser and provide a direct action to request or open system default-browser settings.

#### Scenario: App opened when not default browser
- **WHEN** the user opens LinkSentinel from the app launcher while it is not the default browser
- **THEN** the home screen displays an inactive status banner with a "Set as Default Browser" button

### Requirement: Manual URL inspection from launcher
The system SHALL allow users to paste or type any URL in the main launcher screen and run the same local inspection, cleaning, and browser-handoff workflow.

#### Scenario: User pastes a URL manually
- **WHEN** the user pastes or enters a URL on the main screen and taps "Inspect"
- **THEN** the system runs the local URL inspection pipeline and displays the inspection results and handoff actions

### Requirement: Privacy and inspection preferences
The system SHALL allow users to configure local preferences including enabling/disabling ClearURLs cleaning and optional auto-unshortening for known shortener domains.

#### Scenario: User toggles auto-unshorten preference
- **WHEN** the user enables or disables auto-unshortening in settings
- **THEN** the preference is persisted locally on-device and respected on subsequent link interceptions

### Requirement: Third-party attributions and licenses
The system SHALL include an accessible About / Attributions screen crediting `TrianguloY/URLCheck` and all bundled third-party rulesets and open-source licenses.

#### Scenario: User views attributions
- **WHEN** the user opens the About / Attributions section
- **THEN** the system displays LinkSentinel's MIT license, explicit attribution to `TrianguloY/URLCheck` (CC BY 4.0), and license/source notices for bundled rulesets such as ClearURLs
