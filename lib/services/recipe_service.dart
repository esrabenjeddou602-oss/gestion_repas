import '../models/recipe.dart';

class RecipeService {
  final List<Recipe> _recipes = [];

  List<Recipe> getAllRecipes() => _recipes;

  void addRecipe(Recipe recipe) {
    _recipes.add(recipe);
  }
}
