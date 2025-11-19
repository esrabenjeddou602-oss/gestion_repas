// lib/views/recipe/recipe_list_page.dart
import 'package:flutter/material.dart';

class RecipeListPage extends StatelessWidget {
  const RecipeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recettes')),
      body: const Center(child: Text('Liste des recettes')),
    );
  }
}
