# Changelog

All notable changes to the Cowchain Farm notification service are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and this project
adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Event serialization tests and a CI workflow.
- Contributor, security and state-file documentation.

### Fixed

- `--help` no longer requires credential options to be supplied first.
- Invalid poll intervals fall back to the documented default.
- Failed OneSignal requests log the response instead of the request payload.

## [1.0.2] - 2026-11-27

### Fixed

- Endless loop when the requested start ledger predates the oldest available ledger.

## [1.0.1] - 2026-11-27

### Added

- Verbose startup summary and event names on auction notifications.

## [1.0.0] - 2026-11-27

### Added

- Initial Soroban event ingestion and OneSignal notification service.
