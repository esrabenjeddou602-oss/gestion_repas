import 'package:flutter/material.dart';
import '../models/mealplan.dart';
import '../services/mealplan_service.dart';

class MealPlanProvider with ChangeNotifier {
  final MealPlanService _service = MealPlanService();
  List<MealPlan> plans = [];

  void loadPlans() {
    plans = _service.getMealPlans();
    notifyListeners();
  }

  void addPlan(MealPlan plan) {
    _service.addMealPlan(plan);
    loadPlans();
  }
}
