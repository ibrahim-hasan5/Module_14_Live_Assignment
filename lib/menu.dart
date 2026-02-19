import 'dart:convert';
import 'package:flutter/material.dart';
import 'foodModel.dart';

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key, required List recipes});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  // Your provided JSON data as a raw string
  final String rawJson = '''
  [
    {"id": 1, "title": "Chicken Biryani", "description": "Aromatic basmati rice cooked with spiced chicken.", "calories": 550},
    {"id": 2, "title": "Beef Curry", "description": "Slow-cooked beef in a rich curry gravy.", "calories": 620},
    {"id": 3, "title": "Vegetable Khichuri", "description": "Rice and lentils cooked with mixed vegetables.", "calories": 400},
    {"id": 4, "title": "Pasta Alfredo", "description": "Creamy white sauce pasta with parmesan cheese.", "calories": 480},
    {"id": 5, "title": "Grilled Sandwich", "description": "Toasted sandwich filled with cheese and vegetables.", "calories": 310},
    {"id": 6, "title": "Chicken Fry", "description": "Crispy deep-fried chicken with spices.", "calories": 530},
    {"id": 7, "title": "Egg Curry", "description": "Boiled eggs cooked in masala gravy.", "calories": 450},
    {"id": 8, "title": "Fruit Salad", "description": "Mixed seasonal fruits served chilled.", "calories": 250},
    {"id": 9, "title": "Fried Rice", "description": "Rice fried with vegetables, egg, and soy sauce.", "calories": 500},
    {"id": 10, "title": "Mango Lassi", "description": "Sweet yogurt drink blended with ripe mango.", "calories": 300}
  ]
  ''';

  List<Recipe> recipes = [];

  @override
  void initState() {
    super.initState();
    // Parse the JSON as soon as the app starts
    final List<dynamic> data = jsonDecode(rawJson);
    recipes = data.map((item) => Recipe.fromJson(item)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: ListView.separated(
        itemCount: recipes.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return ListTile(
            leading: CircleAvatar(
              child: Text(recipe.title[0]), // First letter of the title
            ),
            title: Text(recipe.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(recipe.description),
            trailing: Text('${recipe.calories} kcal',
                style: const TextStyle(color: Colors.grey, fontSize: 12)),
          );
        },
      ),
    );
  }
}