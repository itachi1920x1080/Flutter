import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyFristApp());
}

class MyFristApp extends StatelessWidget {
  const MyFristApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My First App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 6, 126, 218),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lesson 1 : Flutter '),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text (
          'Welcome to Flutter  ',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color:Colors.blue
          )
        )
      ),
    );
  }
}
