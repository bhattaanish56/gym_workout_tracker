import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/exercise_model.dart';

class ExerciseCard extends StatelessWidget {
  final Exercise exercise;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  const ExerciseCard({
    super.key,
    required this.exercise,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.darkCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        title: Text(exercise.name, style: const TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold)),
        subtitle: Text("${exercise.muscleGroup} • ${exercise.difficulty}", style: const TextStyle(color: Colors.white60)),
        trailing: IconButton(
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: AppColors.orangePrimary),
          onPressed: onFavoriteToggle,
        ),
      ),
    );
  }
}
