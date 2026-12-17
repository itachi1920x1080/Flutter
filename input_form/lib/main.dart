import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

final List<Category> categories = [
  Category(code: 'C1', name: 'Category 1'),
  Category(code: 'C2', name: 'Category 2'),
  Category(code: 'C3', name: 'Category 3'),
];

class Category {
  String code;
  String name;
  Category({required this.code, required this.name});
  @override
  String toString() {
    return 'Category{code: $code, name: $name}';
  }
}

class Product {
  String code;
  String name;
  double price;
  Category? category;
  Product({
    required this.code,
    required this.name,
    this.price = 0.0,
    this.category,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Input form ',
      debugShowCheckedModeBanner: false,
      home: const Userinterface(),
    );
  }
}

class Userinterface extends StatefulWidget {
  const Userinterface({super.key});
  @override
  State<Userinterface> createState() => _UserinterfaceState();
}

class _UserinterfaceState extends State<Userinterface> {
  final _formkey = GlobalKey<FormState>();
  final codeController = TextEditingController();
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  Category? selectedCategory;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Product')),
      body: Form(
        key: _formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: codeController,
              decoration: const InputDecoration(
                labelText: 'Product code',
                border: OutlineInputBorder(),
                hintText: 'Enter product code',
              ),
              validator: (value) {
                return value == null || value.isEmpty
                    ? 'Please enter product code'
                    : null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: priceController,
              decoration: const InputDecoration(
                labelText: 'Product price',
                border: OutlineInputBorder(),
                hintText: 'Enter price',
              ),
              validator: (value) {
                return value == null || value.isEmpty
                    ? 'Please enter price'
                    : null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Product name',
                border: OutlineInputBorder(),
                hintText: 'Enter product name',
              ),
              validator: (value) {
                return value == null || value.isEmpty
                    ? 'Please enter product name'
                    : null;
              },
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<Category>(
              value: selectedCategory,  
              decoration: const InputDecoration(
                labelText: 'Select Category',
                border: OutlineInputBorder(),
              ),
              items: categories.map((category) {
                return DropdownMenuItem<Category>(
                  value: category,
                  child: Text(category.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value;
                });
              },
              validator: (value) {
                return value == null ? 'Please select a category' : null;
              },
            ),

            ElevatedButton(onPressed: () {saveProduct();}, child: const Text('Submit')),
          ],
        ),
      ),
    );
  }

  void saveProduct() {
    if (_formkey.currentState!.validate()) {
      var currentState = _formkey.currentState;
      showMyDialog(currentState!.context);
    }
  }

  void showMyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Saving Product '),
          content: const Text('Do you want to save this Product?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.green,
                    content: Text(
                     'Product ${nameController.text} saved successfully',
                     ),
                  ),
                );
                Navigator.pop(context);
                // Handle save action
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
