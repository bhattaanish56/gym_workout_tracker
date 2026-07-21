import 'package:flutter/material.dart';
import '../models/exercise_model.dart';
import '../services/wger_service.dart';

class ExerciseProvider extends ChangeNotifier {
  final WgerService _service = WgerService();
  List<Exercise> _allExercises = [];
  List<Exercise> _filteredExercises = [];
  final Set<int> _favoriteIds = {};
  bool _isLoading = true;

  List<Exercise> get exercises => _filteredExercises;
  bool get isLoading => _isLoading;
  Set<int> get favoriteIds => _favoriteIds;

  ExerciseProvider() {
    loadExercises();
  }

  Future<void> loadExercises() async {
    _allExercises = await _service.fetchExercises();
    _filteredExercises = _allExercises;
    _isLoading = false;
    notifyListeners();
  }

  void filterExercises(String query, String category) {
    _filteredExercises = _allExercises.where((ex) {
      final matchesQuery = ex.name.toLowerCase().contains(query.toLowerCase());
      final matchesCategory = category == 'All' || ex.muscleGroup == category;
      return matchesQuery && matchesCategory;
    }).toList();
    notifyListeners();
  }

  void toggleFavorite(int id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }
}
