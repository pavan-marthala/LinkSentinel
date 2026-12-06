# Spec Delta

## Purpose

Provides opt-in, user-triggered on-device destination inspection (redirect tracing, TLS certificate summary, and lightweight HTML metadata extraction) without executing JavaScript or leaking cookies.

## ADDED Requirements

### Requirement: Zero-network default until explicitly triggered
The system SHALL NOT initiate any outbound network requests when a URL is intercepted or pasted unless the user explicitly triggers destination inspection or enables an explicit auto-unshorten preference.

#### Scenario: Link intercepted with default privacy settings
- **WHEN** a link arrives in the interception overlay with default settings
- **THEN** zero outbound HTTP/DNS requests are made while local parsing, cleaning, and risk scoring complete

#### Scenario: User triggers destination inspection
- **WHEN** the user taps "Inspect Destination"
- **THEN** the system performs bounded on-device HTTP/TLS inspection and displays progress until results or an error are returned

### Requirement: Hop-by-hop redirect unshortening
The system SHALL follow HTTP redirects step-by-step on-device without persisting cookies or executing page scripts, up to a bounded hop limit, and re-run local cleaning and risk checks on the final destination URL.

#### Scenario: Shortened URL resolves across redirects
- **WHEN** the user inspects a shortened URL that returns 301/302/307/308 redirects
- **THEN** the system displays each hop (status code and target URL) in order and applies local URL cleaning and risk evaluation to the final destination URL

#### Scenario: Redirect loop or hop limit exceeded
- **WHEN** the destination exceeds the maximum redirect hop limit (10 hops) or loops back to a previously visited URL
- **THEN** the system stops following redirects, flags the excessive/looping redirect chain as risk evidence, and displays the hops collected so far

### Requirement: TLS certificate summary inspection
The system SHALL inspect the server TLS certificate for HTTPS destinations and display key certificate attributes without treating a valid certificate as proof of site safety.

#### Scenario: Valid HTTPS certificate retrieved
- **WHEN** an HTTPS destination completes a TLS handshake during opt-in inspection
- **THEN** the system displays the certificate subject/SANs, issuer, and validity period

#### Scenario: Invalid or mismatched TLS certificate
- **WHEN** a destination presents an expired, self-signed, or hostname-mismatched certificate
- **THEN** the system aborts body download, reports the TLS error clearly, and elevates the risk evidence

### Requirement: Lightweight inert HTML metadata extraction
The system SHALL extract basic page metadata (page title, meta description, canonical URL, Open Graph title/description) from bounded HTML responses without executing JavaScript or downloading non-HTML binaries.

#### Scenario: HTML page metadata extracted
- **WHEN** the final destination returns an `text/html` response within the size limit
- **THEN** the system parses and displays sanitized plain-text metadata (`title`, `description`, `canonical`, Open Graph fields)

#### Scenario: Non-HTML or oversized download encountered
- **WHEN** the destination returns a non-HTML `Content-Type` (such as an APK, ZIP, or PDF) or exceeds the response size cap
- **THEN** the system aborts body download immediately and displays the detected `Content-Type`, filename (if any), and file-download warning
