import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../constants/app_colors.dart';
import '../../models/exercise_model.dart';
import '../../models/workout_plan.dart';
import '../../providers/exercise_provider.dart';
import '../../providers/workout_plan_provider.dart';

class PlanEditorScreen extends StatefulWidget {
  final WorkoutPlan? plan;
  const PlanEditorScreen({super.key, this.plan});

  @override
  State<PlanEditorScreen> createState() => _PlanEditorScreenState();
}

class _PlanEditorScreenState extends State<PlanEditorScreen> {
  final _nameController = TextEditingController();
  final List<Exercise> _selectedExercises = [];

  @override
  void initState() {
    super.initState();
    if (widget.plan != null) {
      _nameController.text = widget.plan!.name;
      _selectedExercises.addAll(widget.plan!.exercises);
    }
  }

  @override
  Widget build(BuildContext context) {
    final exercises = context.watch<ExerciseProvider>().exercises;
    
    return Scaffold(
      backgroundColor: AppColors.matteBlack,
      appBar: AppBar(title: Text(widget.plan == null ? "Create Plan" : "Edit Plan"), backgroundColor: AppColors.matteBlack),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _nameController,
              decoration: const InputDecoration(hintText: 'Plan Name', filled: true, fillColor: AppColors.darkCard),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: exercises.length,
              itemBuilder: (context, index) {
                final exercise = exercises[index];
                final isSelected = _selectedExercises.contains(exercise);
                return ListTile(
                  title: Text(exercise.name, style: const TextStyle(color: Colors.white)),
                  trailing: Checkbox(
                    value: isSelected,
                    activeColor: AppColors.orangePrimary,
                    onChanged: (val) {
                      setState(() {
                        if (val!) {
                          _selectedExercises.add(exercise);
                        } else {
                          _selectedExercises.remove(exercise);
                        }
                      });
                    },
                  ),
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final newPlan = WorkoutPlan(
                id: widget.plan?.id ?? const Uuid().v4(),
                name: _nameController.text,
                exercises: _selectedExercises,
              );
              if (widget.plan == null) {
                context.read<WorkoutPlanProvider>().addPlan(newPlan);
              } else {
                context.read<WorkoutPlanProvider>().updatePlan(newPlan);
              }
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.orangePrimary),
            child: const Text("Save Plan"),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
