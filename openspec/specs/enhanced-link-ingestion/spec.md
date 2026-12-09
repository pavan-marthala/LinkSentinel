# enhanced-link-ingestion Specification

## Purpose

Extends LinkSentinel's URL reception and local cleaning with zero-network redirect-wrapper unwrapping, Android `ACTION_SEND` text-share URL extraction, and QR code scanning.

## Requirements

### Requirement: Zero-network redirect wrapper unwrapping
The system SHALL detect and extract embedded destination URLs from known redirect-wrapper parameters (such as `google.com/url?q=`, `l.facebook.com/l.php?u=`, and Microsoft SafeLinks) locally without making network requests, and SHALL display the unwrapped URL alongside the original wrapper.

#### Scenario: Wrapper URL intercepted
- **WHEN** a user inspects `https://l.facebook.com/l.php?u=https%3A%2F%2Fexample.com%2Fpost%3Futm_source%3Dfb`
- **THEN** the system unwraps the target to `https://example.com/post`, applies tracker cleaning, and shows both the unwrapped and original URLs

### Requirement: Shared text URL extraction (`ACTION_SEND`)
The system SHALL accept `text/plain` share intents from other Android applications, extract HTTP/HTTPS URLs embedded in the shared text, and open them in the inspection sheet.

#### Scenario: Text message containing a URL is shared
- **WHEN** the user shares a message like `"Check this link: https://example.com/offer"` to LinkSentinel
- **THEN** the system extracts `https://example.com/offer` and opens it for inspection

#### Scenario: Shared text contains no valid URL
- **WHEN** the user shares plain text with no HTTP/HTTPS URL
- **THEN** the system displays a clear message indicating no URL was found

### Requirement: QR code URL inspection
The system SHALL allow users to scan a QR code from the homepage and inspect any decoded HTTP/HTTPS URL in the inspection sheet before opening it in a browser.

#### Scenario: QR code containing a URL is scanned
- **WHEN** the user scans a QR code encoding `https://example.com/pay`
- **THEN** the system stops scanning and opens the LinkSentinel inspection sheet for `https://example.com/pay`
