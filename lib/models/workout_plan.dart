import '../models/exercise_model.dart';

class WorkoutPlan {
  final String id;
  final String name;
  final List<Exercise> exercises;

  WorkoutPlan({
    required this.id,
    required this.name,
    required this.exercises,
  });

  // Calculate dummy estimated duration (e.g., 5 mins per exercise)
  int get estimatedDuration => exercises.length * 5;
}
