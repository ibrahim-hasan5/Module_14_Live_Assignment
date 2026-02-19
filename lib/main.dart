import 'package:flutter/material.dart';
import 'package:module_14_live_assignment/menu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // <--- Here it is!
      title: 'My Food App',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: RecipeListScreen(recipes: [],), // This is the first screen that actually shows up
    );
  }
}