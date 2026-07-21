import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/exercise_provider.dart';
import '../../widgets/exercise_card.dart';
import 'exercise_details_screen.dart';

class ExerciseLibraryScreen extends StatefulWidget {
  const ExerciseLibraryScreen({super.key});

  @override
  State<ExerciseLibraryScreen> createState() => _ExerciseLibraryScreenState();
}

class _ExerciseLibraryScreenState extends State<ExerciseLibraryScreen> {
  String _selectedCategory = 'All';
  final List<String> _categories = ['All', 'Chest', 'Back', 'Legs', 'Shoulders', 'Arms', 'Core'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.matteBlack,
      appBar: AppBar(title: const Text("Exercises"), backgroundColor: AppColors.matteBlack),
      body: Consumer<ExerciseProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) return const Center(child: CircularProgressIndicator(color: AppColors.orangePrimary));
          
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  onChanged: (val) => provider.filterExercises(val, _selectedCategory),
                  decoration: const InputDecoration(hintText: 'Search exercises...', filled: true, fillColor: AppColors.darkCard, prefixIcon: Icon(Icons.search, color: AppColors.orangePrimary)),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _categories.map((cat) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: _selectedCategory == cat,
                      onSelected: (selected) {
                        setState(() => _selectedCategory = cat);
                        provider.filterExercises('', cat);
                      },
                      selectedColor: AppColors.orangePrimary,
                    ),
                  )).toList(),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: provider.exercises.length,
                  itemBuilder: (context, index) {
                    final exercise = provider.exercises[index];
                    return ExerciseCard(
                      exercise: exercise,
                      isFavorite: provider.favoriteIds.contains(exercise.id),
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ExerciseDetailScreen(exercise: exercise))),
                      onFavoriteToggle: () => provider.toggleFavorite(exercise.id),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
