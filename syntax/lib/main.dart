import 'package:material_ui/material_ui.dart'; //importing the material_UI package

void main() {
  runApp(const MyApp()); // running the app and calling the MyApp class

}

class MyApp extends StatelessWidget { // inheriting the StatelessWidget class (Widget ដែល UI មិនផ្លាស់ប្តូរទិន្នន័យដោយខ្លួនឯង)
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp( 
      home : Scaffold(
        body : Center(
          child: Text ('Hello World!'),
          )
      )
    );
  }
}
