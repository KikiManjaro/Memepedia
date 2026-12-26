# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]
### Added
- Continuous integration workflow (`flutter analyze`, `dart format` check, `flutter test`) pinned to Flutter 3.3.10.
- Widget tests replacing the default counter template.

### Fixed
- Restored `lib/memelistview.dart` and Android manifests deleted by mistake in the 2022 "initial commit".
- DRY tab builders in `lib/main.dart`, hardened meme detail view and search delegate, null-safe syntax adapted to the legacy language version.
- Dependency versions pinned for reproducibility (`flutter_spinkit` 5.1.0, committed `pubspec.lock`).

## [1.0.3+4] - 2021-xx-xx
### Changed
- Image optimizations via ImgBot
- Added `index.html` privacy policy

## [1.0.0] - 2021-06-xx
### Added
- Initial release of Memepedia
- Search among memes with multiple criteria (KnowYourMeme via memescraper)
- Meme detail view with information and images
- Firebase Analytics integration
- AdMob integration

[1.0.3+4]: https://github.com/KikiManjaro/Memepedia/releases/tag/1.0.3%2B4
