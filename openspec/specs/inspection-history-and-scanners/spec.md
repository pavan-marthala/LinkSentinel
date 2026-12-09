# inspection-history-and-scanners Specification

## Purpose

Provides local on-device inspection history, opt-in VirusTotal URL reputation scanning using a user-provided API key, and expanded on-device DNS and HTML resource extraction.

## Requirements

### Requirement: Local on-device inspection history
The system SHALL record inspected URLs locally on-device (timestamp, original URL, cleaned/final URL, and risk level), display a recent preview on the homepage, and provide a searchable full-history view with clear/delete controls.

#### Scenario: User views and searches history
- **WHEN** the user inspects a URL and opens Recent Inspections on the homepage
- **THEN** the inspected entry appears with its risk badge and can be re-inspected, searched, or deleted locally

### Requirement: Opt-in VirusTotal URL scanner
The system SHALL allow users to save their own VirusTotal API key locally and trigger an explicit, on-device VirusTotal URL scan from the inspection sheet.

#### Scenario: User scans a URL with configured VirusTotal key
- **WHEN** the user has configured a VirusTotal API key and taps "Scan with VirusTotal"
- **THEN** the system submits the URL hash/lookup to VirusTotal, displays detection counts (malicious/suspicious/harmless), and adds any positive detections to risk evidence

#### Scenario: VirusTotal key not configured
- **WHEN** no VirusTotal API key is saved
- **THEN** no VirusTotal requests are made and the user is prompted to configure a key on the homepage if desired

### Requirement: Expanded on-device DNS and HTML resource extraction
The system SHALL, during opt-in destination inspection, resolve destination IP addresses (`A`/`AAAA`) and extract structured page resources (outbound links, downloadable file links, email/phone links, and JSON-LD summaries) from bounded HTML responses.

#### Scenario: Destination inspection extracts DNS and page resources
- **WHEN** the user triggers "Inspect Destination" on an HTML webpage
- **THEN** the system displays resolved IP addresses alongside counts and expandable lists of extracted links, downloadable files, contact links, and JSON-LD metadata
