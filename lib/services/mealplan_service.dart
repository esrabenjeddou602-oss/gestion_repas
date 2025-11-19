import '../models/mealplan.dart';

class MealPlanService {
  final List<MealPlan> _mealPlans = [];

  List<MealPlan> getMealPlans() => _mealPlans;

  void addMealPlan(MealPlan plan) {
    _mealPlans.add(plan);
  }
}
