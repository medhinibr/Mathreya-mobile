# Mathreya Mobile

Mathreya Mobile is a Flutter application that brings the Mathreya women's and
maternal health platform to Android and iOS. It presents the existing HTTPS
web experience inside a native WebView, with branded launcher icons and
mobile-friendly loading, retry, and navigation behavior.

> This repository contains the mobile client shell. The website and its
> backend remain hosted by the existing Mathreya web platform.

## Highlights

- One Flutter codebase for Android and iOS.
- Native Android WebView and iOS WKWebView through
  [`webview_flutter`](https://pub.dev/packages/webview_flutter).
- Loading progress and a retry screen for main-page connection failures.
- WebView history navigation using Android system back and an in-app back
  button on both platforms.
- Mathreya launcher artwork for Android adaptive icons and iOS app icons.
- HTTPS-only website entry point.

## Technology

| Area | Technology |
| --- | --- |
| Application | Flutter, Dart |
| Web content | `webview_flutter` |
| Android | Kotlin host project, Gradle |
| iOS | Swift host project, Xcode, CocoaPods |
| Launcher icons | `flutter_launcher_icons` |

## Requirements

- Flutter SDK and Dart version compatible with `pubspec.yaml`
- Android Studio and Android SDK to build for Android
- macOS, Xcode, and CocoaPods to build for iOS
- Internet access to load the live Mathreya website

The iOS project targets iOS 13.0 and later. iOS builds cannot be produced on
Windows; use macOS with Xcode installed.

## Run locally

Fetch dependencies and list available devices:

```shell
flutter pub get
flutter devices
```

Run on a connected Android or iOS device:

```shell
flutter run -d <device-id>
```

For iOS, connect and trust the iPhone from a Mac running Xcode, then select the
iOS device shown by `flutter devices`.

## Build

Android release APK:

```shell
flutter build apk --release
```

Android App Bundle:

```shell
flutter build appbundle --release
```

iOS release build (macOS and Xcode required):

```shell
flutter build ios --release
```

Before distributing an iOS app, configure the Apple Developer team and signing
settings in Xcode.

## Quality checks

Run the analyzer and automated tests:

```shell
flutter analyze
flutter test
```

## Repository layout

```text
lib/main.dart                          Flutter app and WebView shell
assets/images/mathreya_logo.png        Source launcher artwork
android/                               Android platform project
ios/                                   iOS platform project and CocoaPods setup
test/                                  Flutter tests
```

After replacing the launcher source image, regenerate platform icons with:

```shell
dart run flutter_launcher_icons
```
