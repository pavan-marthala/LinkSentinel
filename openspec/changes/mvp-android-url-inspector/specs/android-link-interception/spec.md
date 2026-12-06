# Spec Delta

## Purpose

Enables LinkSentinel to act as an Android default-browser intermediary that intercepts HTTP/HTTPS links in a translucent bottom-sheet overlay over the calling application and hands off inspected URLs to a user-selected browser or compatible native app.

## ADDED Requirements

### Requirement: Default browser registration
The system SHALL register as an eligible Android web browser for `http` and `https` links and allow the user to request the system default browser role.

#### Scenario: User grants default browser role
- **WHEN** the user triggers default-browser setup and approves the Android system role prompt
- **THEN** the system is registered as the device's default browser and displays an active status

#### Scenario: User declines default browser role
- **WHEN** the user cancels or denies the Android system role prompt
- **THEN** the system remains functional for manual URL inspection and continues to show an inactive default-browser status

### Requirement: Translucent bottom-sheet link interception
The system SHALL intercept incoming HTTP/HTTPS link intents in a translucent overlay sheet directly above the calling application without bringing the full main launcher window to the foreground.

#### Scenario: Link tapped in external app
- **WHEN** the user taps an HTTP or HTTPS link in an external application while LinkSentinel is the default browser
- **THEN** a translucent bottom-sheet overlay opens over the calling app displaying the intercepted URL in its collapsed inspection state

#### Scenario: New link received while sheet is open
- **WHEN** a second HTTP or HTTPS link intent arrives while the interception sheet is already open
- **THEN** the sheet updates to inspect the newly received URL instead of retaining stale state

#### Scenario: Malformed or missing URL intent
- **WHEN** the interception overlay is launched with a missing, empty, or malformed URL
- **THEN** the system displays a clear validation error state and allows the user to dismiss the sheet or edit the input safely

#### Scenario: Dismissing the overlay
- **WHEN** the user taps the dimmed backdrop outside the sheet or presses the system Back button from the collapsed sheet
- **THEN** the overlay closes cleanly and returns focus directly to the calling application

### Requirement: External browser and app handoff
The system SHALL discover installed web browsers and compatible native link-handling applications on the device, exclude itself from the list, and open the active (original or user-modified) URL in the user-selected target.

#### Scenario: Selecting an installed browser
- **WHEN** the user selects an installed web browser from the handoff list
- **THEN** the system launches that browser with the currently displayed URL and closes the interception overlay

#### Scenario: Self-loop prevention
- **WHEN** the system queries installed apps capable of handling HTTP/HTTPS URLs
- **THEN** LinkSentinel itself SHALL NOT appear in the selectable handoff targets

#### Scenario: No external browser available
- **WHEN** no external browser or compatible target app is discovered on the device
- **THEN** the system disables target launch and informs the user, while keeping Copy and Share actions available
