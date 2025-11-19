import 'recipe.dart';

class MealPlan {
  final String day; // ex: "Monday"
  final Recipe? breakfast;
  final Recipe? lunch;
  final Recipe? dinner;

  MealPlan({required this.day, this.breakfast, this.lunch, this.dinner});
}
