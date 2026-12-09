# soft-ui-homepage Specification

## Purpose

Defines the upgraded soft-UI (neumorphic) design primitives (`NeuSurface` depth shadows and `NeuSwitch` toggle) and the single-page homepage structure that exposes all LinkSentinel controls, recent history, and management flows without tabs.

## Requirements

### Requirement: Soft-UI depth surfaces and neomorphic switches
The system SHALL render raised and pressed soft-UI containers with distinct outer and inner depth shadows, and SHALL provide a neomorphic switch control (`NeuSwitch`) with a recessed track and raised sliding thumb.

#### Scenario: User toggles a preference using NeuSwitch
- **WHEN** the user taps a `NeuSwitch` control on the homepage
- **THEN** the raised thumb animates smoothly across the recessed track and updates the corresponding preference state

### Requirement: Single-page soft-UI homepage layout
The system SHALL organize all primary LinkSentinel actions, privacy toggles, recent inspections preview, and feature management entry points on a single scrollable homepage without tabs.

#### Scenario: Viewing the homepage
- **WHEN** the user opens LinkSentinel from the app launcher
- **THEN** the homepage displays the Protection Status Hero, Quick Inspect Bar (with Paste and QR Scan actions), Recent Inspections preview, Privacy & Inspection `NeuSwitch` toggles, Rules/Automations/Scanner management rows, and Backup/About rows
