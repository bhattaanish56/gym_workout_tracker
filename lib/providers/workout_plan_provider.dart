import 'package:flutter/material.dart';
import '../models/workout_plan.dart';

class WorkoutPlanProvider extends ChangeNotifier {
  final List<WorkoutPlan> _plans = [];

  List<WorkoutPlan> get plans => _plans;

  WorkoutPlan? get activePlan => _plans.isNotEmpty ? _plans.first : null;

  void addPlan(WorkoutPlan plan) {
    _plans.add(plan);
    notifyListeners();
  }

  void updatePlan(WorkoutPlan plan) {
    final index = _plans.indexWhere((p) => p.id == plan.id);
    if (index != -1) {
      _plans[index] = plan;
      notifyListeners();
    }
  }

  void deletePlan(String id) {
    _plans.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}
