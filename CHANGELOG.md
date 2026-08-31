# Changelog

All notable changes to AnimeSauce will be documented in this file.

## [1.0.3+3] - 2024-05-07
- Current Play Store release

## [Unreleased]
### Fixed
- Removed global mutable `jsonRes` state in `ResultPage` (race condition)
- Fixed SQL injection in `removeAnimeById` (parameterized query)
- Fixed recursive deadlock in `DBProvider.database` getter
- Fixed invalid SQL column type `String img` → `TEXT`

### Added
- `analysis_options.yaml` with recommended lints
- GitHub Actions CI (flutter analyze + dart format)

### Changed
- `Anime` model: nullable `id`, `final` fields, `fromMap` factory
- `Saucenao`: `final` fields, named `apiKey` param
