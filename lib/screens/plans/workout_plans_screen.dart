import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/workout_plan_provider.dart';
import 'plan_editor_screen.dart';

class WorkoutPlansScreen extends StatelessWidget {
  const WorkoutPlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.matteBlack,
      appBar: AppBar(title: const Text("Workout Plans"), backgroundColor: AppColors.matteBlack),
      body: Consumer<WorkoutPlanProvider>(
        builder: (context, provider, child) {
          if (provider.plans.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("No plans yet.", style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlanEditorScreen())),
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.orangePrimary),
                    child: const Text("Create Workout Plan"),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: provider.plans.length,
            itemBuilder: (context, index) {
              final plan = provider.plans[index];
              return Card(
                color: AppColors.darkCard,
                child: ListTile(
                  title: Text(plan.name, style: const TextStyle(color: Colors.white)),
                  subtitle: Text("${plan.exercises.length} Exercises", style: const TextStyle(color: Colors.white70)),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit, color: AppColors.orangePrimary),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PlanEditorScreen(plan: plan))),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlanEditorScreen())),
        backgroundColor: AppColors.orangePrimary,
        child: const Icon(Icons.add),
      ),
    );
  }
}
