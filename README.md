# Mathreya Mobile

A Flutter mobile shell for the [Mathreya women's and maternal health platform](https://mathreya-web.vercel.app/). The app provides an Android and iOS entry point to the existing web experience using a native WebView.

## Features

- Loads the Mathreya platform over HTTPS.
- Displays page-loading progress and a retry screen when the site cannot be reached.
- Supports WebView history navigation with the Android system back button.
- Uses the Mathreya brand artwork for Android and iOS launcher icons.

## Technology

- Flutter and Dart
- [`webview_flutter`](https://pub.dev/packages/webview_flutter)
- [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons)

## Getting started

### Requirements

- Flutter SDK compatible with the Dart constraint in `pubspec.yaml`
- Android Studio and an Android SDK for Android builds
- macOS and Xcode for iOS builds

### Run on a connected device

```shell
flutter pub get
flutter devices
flutter run -d <device-id>
```

### Build

Create an Android APK:

```shell
flutter build apk --release
```

Create an Android App Bundle:

```shell
flutter build appbundle --release
```

Build for iOS (macOS and Xcode required):

```shell
flutter build ios --release
```

## Project structure

```text
lib/main.dart                         App entry point and WebView shell
assets/images/mathreya_logo.png       Mathreya launcher artwork
android/                              Android host project
ios/                                  iOS host project
test/                                 Flutter tests
```

To regenerate the platform launcher icons after changing the logo, run:

```shell
dart run flutter_launcher_icons
```

## Validation

```shell
flutter analyze
flutter test
```

## Runtime note

The app loads the live website, so an internet connection is required. Website content is served by the existing Mathreya web platform; this repository contains the mobile shell, not the website backend.
