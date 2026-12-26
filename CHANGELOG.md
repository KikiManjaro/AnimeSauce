# Changelog

All notable changes to AnimeSauce will be documented in this file.

## [1.0.3+3] - 2024-05-07
- Current Play Store release

## [Unreleased]
### Fixed
- Removed global mutable `jsonRes` state in `ResultPage` and `SaucenaoResultPage` (race condition)
- Removed leftover global `jsonRes` in `errorpage.dart`
- Fixed SQL injection in `removeAnimeById` (parameterized query)
- Fixed recursive deadlock in `DBProvider.database` getter
- Fixed invalid SQL column type `String img` to `TEXT`
- Fixed syntax typo in `credit.dart` (`drawerIconSize: 36,p`)
- Replaced deprecated `FlatButton` with `TextButton` and `ImagePicker.getImage` with `pickImage`
- Hardened `VideoPlayerController` lifecycle and disposed controllers/ads/text controllers
- Moved `initAds()` from `build()` to `initState()`
- Replaced the broken counter template test with real model and widget tests

### Added
- `analysis_options.yaml` with recommended lints
- GitHub Actions CI (`flutter analyze` and `flutter test`) pinned to Flutter 2.2.3
- `.editorconfig` and `.gitignore` hygiene entries
- `Anime.fromMap` factory and `DBProvider` typed queries

### Changed
- `Anime` model: `final` fields, optional `id`
- `Saucenao`: `final` fields, named `apiKey` parameter, typed `search()` result
- README expanded with CI badge, tech stack, development and project structure
