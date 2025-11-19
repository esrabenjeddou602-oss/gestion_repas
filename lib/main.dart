import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'views/recipe/recipe_list_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // Ajouter vos providers ici si nécessaire
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion Repas',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const RecipeListPage(),
    );
  }
}
