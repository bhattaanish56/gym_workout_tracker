import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../models/workout_plan.dart';
import '../../providers/workout_plan_provider.dart';
import '../../providers/profile_provider.dart';
import '../exercises/exercise_library_screen.dart';
import '../plans/workout_plans_screen.dart';
import '../plans/plan_editor_screen.dart';
import '../profile/profile_screen.dart';

/// Premium fitness Home Dashboard.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const _DashboardView(),
    const ExerciseLibraryScreen(),
    const _PlaceholderView(title: AppStrings.bmi),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.matteBlack,
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.darkCard,
        selectedItemColor: AppColors.orangePrimary,
        unselectedItemColor: Colors.white60,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: AppStrings.home),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: AppStrings.exercises),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: AppStrings.bmi),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: AppStrings.profile),
        ],
      ),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGreeting(),
            const SizedBox(height: 24),
            _buildStreakCard(),
            const SizedBox(height: 24),
            _buildWorkoutPlanSection(context),
            const SizedBox(height: 24),
            _buildStats(),
            const SizedBox(height: 24),
            _buildQuickActions(context),
            const SizedBox(height: 24),
            _buildRecentActivity(),
          ],
        ),
      ),
    );
  }

  Widget _buildGreeting() => Consumer<ProfileProvider>(
        builder: (context, profileProvider, child) {
          final name = profileProvider.profile.name;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Good Morning, $name", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textWhite)),
              Text("Keep pushing your limits today!", style: GoogleFonts.poppins(color: Colors.white70)),
            ],
          );
        },
      );

  Widget _buildStreakCard() => Card(
        color: AppColors.darkCard,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              const Icon(Icons.local_fire_department, color: AppColors.orangePrimary, size: 40),
              const SizedBox(width: 16),
              Text("12 Day Streak!", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      );

  Widget _buildActivePlanCard(BuildContext context, WorkoutPlan activePlan) => Card(
        color: AppColors.orangePrimary.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24), side: const BorderSide(color: AppColors.orangePrimary)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Active Plan", style: GoogleFonts.poppins(color: AppColors.orangePrimary, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(activePlan.name, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text("${activePlan.exercises.length} Exercises | ${activePlan.estimatedDuration} mins", style: GoogleFonts.poppins(color: Colors.white70)),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: AppColors.orangePrimary), child: const Text("Start Workout", style: TextStyle(color: Colors.white))),
            ],
          ),
        ),
      );

  Widget _buildEmptyPlanCard(BuildContext context) => Card(
        color: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Text("No active workout plan", style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlanEditorScreen())),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.orangePrimary),
                child: const Text("Create Workout Plan", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      );

  Widget _buildWorkoutPlanSection(BuildContext context) {
    final activePlan = Provider.of<WorkoutPlanProvider>(context, listen: true).activePlan;
    return activePlan != null 
      ? _buildActivePlanCard(context, activePlan)
      : _buildEmptyPlanCard(context);
  }

  Widget _buildStats() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStatItem("Calories", "450 kcal"),
          _buildStatItem("BMI", "22.5"),
          _buildStatItem("Ex.", "12"),
        ],
      );

  Widget _buildStatItem(String title, String value) => Column(
        children: [
          Text(value, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(title, style: GoogleFonts.poppins(fontSize: 12, color: Colors.white60)),
        ],
      );

  Widget _buildQuickActions(BuildContext context) => GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 2.5,
        children: [
          _buildActionButton("Library", Icons.menu_book, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ExerciseLibraryScreen()),
            );
          }),
          _buildActionButton("BMI Calc", Icons.calculate, () {}),
          _buildActionButton("Plans", Icons.calendar_today, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const WorkoutPlansScreen()),
            );
          }),
          _buildActionButton("Progress", Icons.show_chart, () {}),
        ],
      );

  Widget _buildActionButton(String title, IconData icon, VoidCallback onPressed) => ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: AppColors.orangePrimary),
        label: Text(title, style: const TextStyle(color: AppColors.textWhite)),
        style: ElevatedButton.styleFrom(backgroundColor: AppColors.darkCard),
      );

  Widget _buildRecentActivity() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Recent Activity", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ...List.generate(3, (index) => Card(
            color: AppColors.darkCard,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text("Workout #$index", style: const TextStyle(color: AppColors.textWhite)),
              subtitle: Text("Completed 2 days ago", style: const TextStyle(color: Colors.white60)),
              trailing: const Icon(Icons.check_circle, color: Colors.green),
            ),
          )),
        ],
      );
}

class _PlaceholderView extends StatelessWidget {
  final String title;
  const _PlaceholderView({required this.title});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.matteBlack,
    appBar: AppBar(title: Text(title, style: const TextStyle(color: AppColors.textWhite)), backgroundColor: AppColors.darkCard),
    body: Center(child: Text(title, style: const TextStyle(color: AppColors.textWhite))),
  );
}
