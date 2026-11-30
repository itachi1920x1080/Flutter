# First Flutter App

កម្មវិធី Flutter សាមញ្ញមួយដែលបង្ហាញសារស្វាគមន៍នៅលើអេក្រង់ដើម។

## ការពន្យល់កូដតាមបន្ទាត់

### ចាប់ផ្តើមកម្មវិធី

- **បន្ទាត់ទី 1 — `import 'package:material_ui/material_ui.dart';`**  
  នាំចូល UI toolkit ដែលកម្មវិធីប្រើសម្រាប់បង្កើត Widget និងបង្ហាញកម្មវិធី។
- **បន្ទាត់ទី 3–5 — `main()` និង `runApp()`**  
  ចាប់ផ្តើមកម្មវិធី ហើយបញ្ជាឱ្យ Flutter បង្ហាញ Widget `MyFristApp`។ ពាក្យ `const` បញ្ជាក់ថា Widget នេះជាតម្លៃថេរ។

### បង្កើតកម្មវិធី

- **បន្ទាត់ទី 7–8 — `MyFristApp`**  
  បង្កើត `StatelessWidget` សម្រាប់កម្មវិធី និង constructor ដែលទទួល `key` ពី class មេ។
- **បន្ទាត់ទី 9–10 — `build(BuildContext context)`**  
  បង្កើត UI របស់ Widget។ `context` ផ្ទុកព័ត៌មានអំពីទីតាំងរបស់ Widget នៅក្នុង Widget tree។
- **បន្ទាត់ទី 11–20 — `MaterialApp`**  
  កំណត់ Widget ឫសគល់របស់កម្មវិធី រួមមានការកំណត់ Theme និងអេក្រង់ដំបូង។
- **បន្ទាត់ទី 12 — `debugShowCheckedModeBanner: false`**  
  លាក់ស្លាក `DEBUG` នៅជ្រុងខាងលើនៃអេក្រង់។
- **បន្ទាត់ទី 13 — `title: 'My First App'`**  
  កំណត់ចំណងជើងកម្មវិធី។
- **បន្ទាត់ទី 14–18 — `theme`**  
  កំណត់ពណ៌ Theme ដោយប្រើពណ៌ខៀវជាពណ៌គោល។
- **បន្ទាត់ទី 19 — `home: const HomeScreen()`**  
  កំណត់ `HomeScreen` ជាអេក្រង់ដំបូងរបស់កម្មវិធី។

### បង្កើតអេក្រង់ដើម

- **បន្ទាត់ទី 24–25 — `HomeScreen`**  
  បង្កើត `StatelessWidget` សម្រាប់អេក្រង់ដើម។
- **បន្ទាត់ទី 26–28 — `build()` និង `Scaffold`**  
  បង្កើតរចនាសម្ព័ន្ធអេក្រង់ ដែលមានរបារចំណងជើង និងតំបន់ខ្លឹមសារ។
- **បន្ទាត់ទី 29–33 — `appBar`**  
  បង្ហាញចំណងជើង `Lesson 1 : Flutter` ជាមួយផ្ទៃខាងក្រោយពណ៌ខៀវ និងអក្សរពណ៌ស។
- **បន្ទាត់ទី 34–43 — `body`**  
  ដាក់សារ `Welcome to Flutter` នៅកណ្តាលអេក្រង់ ដោយប្រើអក្សរទំហំ 30 ពណ៌ខៀវ និងអក្សរដិត។

## Project structure

- `lib/main.dart` — ចំណុចចាប់ផ្តើមកម្មវិធី និងអេក្រង់ដើម
- `pubspec.yaml` — ព័ត៌មាន package និង dependencies
- `image.png` — រូបភាពគោលដៅសម្រាប់កិច្ចការផ្ទះ

## Home screen preview

![Home screen target UI](image.png)
