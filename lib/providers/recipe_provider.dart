import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../services/recipe_service.dart';

class RecipeProvider with ChangeNotifier {
  final RecipeService _service = RecipeService();
  List<Recipe> recipes = [];

  void loadRecipes() {
    recipes = _service.getAllRecipes();
    notifyListeners();
  }

  void addRecipe(Recipe recipe) {
    _service.addRecipe(recipe);
    loadRecipes();
  }
}
