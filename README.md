# <img align="center" src="https://play-lh.googleusercontent.com/XSxyX6xLbRHAlfMntRDa_3pMA3OsAXigsuTi0UqhRBBRa2ysZlL28BEb4cDm03ZatZI=s180-rw" height="40" /> Memepedia

Encyclopedia of Memes: Search, Find and Learn about Memes — the Wikipedia of memes.

[![GooglePlay](https://img.shields.io/endpoint?color=green&logo=google-play&logoColor=green&url=https%3A%2F%2Fplayshields.herokuapp.com%2Fplay%3Fi%3Dcom.manjaro.memepedia%26l%3DMemepedia%26m%3D%24installs)](https://play.google.com/store/apps/details?id=com.manjaro.memepedia)
[![Rating](https://img.shields.io/endpoint?color=green&logo=google-play&logoColor=green&url=https%3A%2F%2Fplayshields.herokuapp.com%2Fplay%3Fi%3Dcom.manjaro.memepedia%26l%3DMemepedia%26m%3D%24rating)](https://play.google.com/store/apps/details?id=com.manjaro.memepedia)
[![CI](https://github.com/KikiManjaro/Memepedia/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/KikiManjaro/Memepedia/actions/workflows/flutter-ci.yml)

<p align='center'>
<img src="https://play-lh.googleusercontent.com/0oA21qNbGy8e-q-yWHtb_8CbQb92U4N3GDp67u_OJzF9b4Bpw84cgzX3scJ20DJFvQ=w1004-h998-rw" height="400" /> <img src="https://play-lh.googleusercontent.com/Gi8NYnb7kOKEDRcBLOXMogSc2GkZrePAX0XJniw3kZJ06zGT1cuZFcsAsfO8rQDjE1U=w1004-h998-rw" height="400" /> <img src="https://play-lh.googleusercontent.com/DFsM5Azg6t-3DvRbcyKEfh7a5enw6vzqre5U1g3faiehiFw8rpJJcwHxCO2USRbldxg=w1004-h998-rw" height="400" />
</p>

## Features

- 🔍 **Search memes** by name, tags, and criteria via [KnowYourMeme](https://knowyourmeme.com/) (`memescraper`)
- 📖 **Meme info pages** with origin, history, and examples
- 🎨 Custom themes and fonts (`google_fonts`, `flutter_spinkit`)
- 📊 Firebase Analytics + AdMob

## Getting Started

### Prerequisites

- Flutter 3.3.10 / Dart 2.18.6 (pinned in CI; `pubspec.yaml` declares `environment: sdk: ">=2.7.0 <3.0.0"`). Newer Flutter 3.x releases are not compatible with this legacy non-null-safe code.
- Dart-enabled IDE

### Run

```bash
flutter pub get
flutter analyze
flutter run
```

### Build

```bash
flutter build apk --release
flutter build appbundle --release
```

## Project Structure

```
lib/
  main.dart          # App entry + Firebase/AdMob init
  memeinfo.dart      # Meme detail view
  searchdelegate.dart# Search logic
  drawer.dart        # Navigation drawer
  loading.dart / theme.dart
assets/icon.png      # App icon
```

## Contributing

Contributions are very welcome! Please see our [contributing guidelines](CONTRIBUTING.md) and [code of conduct](CODE_OF_CONDUCT.md) to get started.

See [CHANGELOG.md](CHANGELOG.md) for version history.

## CI

`.github/workflows/ci.yml` runs `flutter pub get`, `flutter analyze`, `dart format --output=none --set-exit-if-changed lib test` and `flutter test` on Flutter 3.3.10.

## Privacy

See [index.html](index.html) / Play Store listing for the privacy policy.

## Acknowledgements

This application is made using [knowyourmeme](https://knowyourmeme.com/)

[![Buy Me a Coffee](https://img.buymeacoffee.com/api/?url=aHR0cHM6Ly9pbWcuYnV5bWVhY29mZmVlLmNvbS9hcGkvP3VybD1hSFIwY0hNNkx5OWpaRzR1WW5WNWJXVmhZMjltWm1WbExtTnZiUzkxY0d4dllXUnpMM0J5YjJacGJHVmZjR2xqZEhWeVpYTXZNakF5TVM4d015ODBZekkwT0RnNE1XWmxOVE5pWmprM1lUa3pOV1kxWm1NNFlqRXpPV1EyTWk1d2JtYz0mc2l6ZT0zMDAmbmFtZT1raWtpbWFuamFybw==&creator=kikimanjaro&is_creating=creating%20mobile%20apps%20and%20plugins&design_code=1&design_color=%23ff813f&slug=kikimanjaro)](https://www.buymeacoffee.com/kikimanjaro)
