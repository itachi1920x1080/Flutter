# Syntax

A simple Flutter app that displays a “Hello World!” message.

## ការពន្យល់អំពីកូដ

- `import 'package:material_ui/material_ui.dart';` — នាំចូលបណ្ណាល័យ `material_ui` ដែលកម្មវិធីប្រើសម្រាប់ Widgets ដូចជា `MaterialApp`, `Scaffold`, `Center` និង `Text`។
- `void main()` — ជាចំណុចចាប់ផ្តើមដំបូងរបស់កម្មវិធី Dart/Flutter។
- `runApp(const MyApp())` — ប្រាប់ Flutter ឱ្យចាប់ផ្តើមកម្មវិធីដោយបង្ហាញ `MyApp` ជា Root Widget។
- `class MyApp extends StatelessWidget` — បង្កើត Widget ផ្ទាល់ខ្លួនដែលទទួលមរតកពី `StatelessWidget`។ វាសមស្របសម្រាប់ UI ដែលមិនគ្រប់គ្រងស្ថានភាពផ្លាស់ប្តូរដោយខ្លួនឯង។
- `@override Widget build(BuildContext context)` — បង្កើត និងត្រឡប់ Widget tree ដែល Flutter ប្រើដើម្បីបង្ហាញ UI។
- `MaterialApp` និង `Scaffold` — រៀបចំកម្មវិធី និងគ្រោងទំព័រ។
- `Center` និង `Text('Hello World!')` — ដាក់អត្ថបទ “Hello World!” នៅកណ្តាលទំព័រ។

## Requirements

- Flutter SDK with Dart 3.14.0 or later

## Run the app

From the project directory, fetch dependencies and start the app:

```bash
flutter pub get
flutter run
```

## Run tests

```bash
flutter test
```
