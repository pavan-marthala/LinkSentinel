# Spec Delta

## Purpose

Provides zero-network-by-default, pure-local URL parsing, obfuscation detection, tracking-parameter removal, manual editing, offline ruleset matching, and evidence-based risk scoring on the user's device.

## ADDED Requirements

### Requirement: Zero-network structural URL inspection
The system SHALL parse and display the structural components of any received or pasted URL locally without making any network requests.

#### Scenario: Standard URL breakdown
- **WHEN** a valid HTTP or HTTPS URL is loaded for inspection
- **THEN** the system displays its scheme, host/registered domain, port (if present), path, decoded query parameters, and fragment

#### Scenario: Encoded and obfuscated URL components
- **WHEN** a URL contains percent-encoded characters, embedded `username:password@` credentials, or an IP-address host (IPv4, IPv6, or non-standard numeric IP forms)
- **THEN** the system highlights those components and surfaces explicit warning indicators

### Requirement: Internationalized domain and homograph detection
The system SHALL decode Punycode (`xn--`) domain labels to Unicode and flag potential homograph or mixed-script spoofing indicators.

#### Scenario: Punycode domain inspection
- **WHEN** a URL host contains one or more `xn--` Punycode labels
- **THEN** the system displays both the raw ASCII Punycode host and the decoded Unicode representation alongside a mixed-script or IDN warning if applicable

### Requirement: Offline tracker removal with visible diff
The system SHALL strip known tracking parameters using bundled offline rulesets and SHALL never silently alter a destination URL without showing the exact change to the user.

#### Scenario: Tracking parameters stripped
- **WHEN** a URL contains tracking parameters matched by the bundled cleaning ruleset (such as `utm_source`, `fbclid`, or `gclid`)
- **THEN** the system produces a cleaned URL, visually highlights the removed parameters and original-vs-cleaned diff, and lets the user choose whether to open the cleaned or original URL

#### Scenario: No tracking parameters found
- **WHEN** a URL has no parameters matching the cleaning ruleset
- **THEN** the system preserves the original URL unchanged and indicates that no tracking parameters were removed

### Requirement: Manual URL and parameter editing
The system SHALL allow users to manually edit the URL or toggle individual query parameters before copying, sharing, or opening it.

#### Scenario: User removes or edits a query parameter
- **WHEN** the user toggles off or modifies a query parameter or edits the URL string directly
- **THEN** the active URL updates immediately, re-evaluates local risk indicators, and is used for subsequent Copy, Share, or Browser Handoff actions

### Requirement: Offline host and pattern rulesets
The system SHALL evaluate the URL against bundled offline blocklists and suspicious-pattern rulesets without network access.

#### Scenario: URL matches known tracking or malicious host rule
- **WHEN** the URL host matches a bundled offline tracking, phishing, or malware host/pattern rule
- **THEN** the system records the matched ruleset category as risk evidence

### Requirement: Evidence-based risk level calculation
The system SHALL compute and display a categorical risk level (`Low`, `Medium`, `High`, or `Critical`) backed by explicit, human-readable evidence items, without claiming absolute safety.

#### Scenario: High-risk indicators present
- **WHEN** a URL contains embedded credentials (`user:pass@`), an IP-literal host, mixed-script homograph characters, or a blocklist match
- **THEN** the system elevates the risk level accordingly and lists each contributing signal in the evidence summary

#### Scenario: Clean URL baseline
- **WHEN** a URL uses HTTPS with no structural anomalies, obfuscation, or blocklist matches
- **THEN** the system assigns a `Low` risk level and frames it as "No local risk signals detected" rather than a guarantee of safety
