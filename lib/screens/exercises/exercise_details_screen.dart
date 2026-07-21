import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/exercise_model.dart';

class ExerciseDetailScreen extends StatelessWidget {
  final Exercise exercise;

  const ExerciseDetailScreen({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.matteBlack,
      appBar: AppBar(title: Text(exercise.name), backgroundColor: AppColors.matteBlack),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 200, color: AppColors.darkCard, child: const Icon(Icons.fitness_center, size: 80, color: AppColors.orangePrimary)),
            const SizedBox(height: 24),
            Text(exercise.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textWhite)),
            Text("${exercise.muscleGroup} • ${exercise.difficulty}", style: const TextStyle(color: AppColors.orangePrimary)),
            const SizedBox(height: 16),
            Text(exercise.description ?? 'No description available.', style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.orangePrimary),
                child: const Text("Start Workout", style: TextStyle(color: AppColors.textWhite)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
