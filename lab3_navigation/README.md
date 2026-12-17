# lab3_navigation

A small Flutter app demonstrating page-to-page navigation with `Navigator` and
`MaterialPageRoute`. The app uses a simple create, view, and edit flow.

![Lab 3 navigation and state flow](La3.jpeg)

## Features

- Open the Viewing, Creating, and Editing pages from the home screen.
- Return to the previous page with the Back buttons or app bar.
- Tap **Add** to display an “Item added!” confirmation.
- Tap **Update** to open the Updated page.

This project demonstrates navigation and basic UI feedback; it does not save
items or changes to persistent storage.

## Requirements

- Flutter SDK with Dart SDK `^3.14.0`
- An available Flutter target, such as an emulator, connected device, desktop,
  or web browser

Check your Flutter installation with:

```shell
flutter doctor
```

## Run the app

From the project directory, fetch dependencies and start the app:

```shell
flutter pub get
flutter run
```

To select a specific connected target:

```shell
flutter devices
flutter run -d <device-id>
```

## Run tests

```shell
flutter test
```

## Project structure

- `lib/main.dart` — app entry point and navigation pages
- `test/widget_test.dart` — widget test for navigation to the Viewing page
- `pubspec.yaml` — package metadata and dependencies
