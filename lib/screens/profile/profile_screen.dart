import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../models/profile_model.dart';
import '../../providers/profile_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isEditing = false;
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _ageController;

  @override
  void initState() {
    super.initState();
    final profile = context.read<ProfileProvider>().profile;
    _nameController = TextEditingController(text: profile.name);
    _emailController = TextEditingController(text: profile.email);
    _ageController = TextEditingController(text: profile.age.toString());
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileProvider>().profile;

    return Scaffold(
      backgroundColor: AppColors.matteBlack,
      appBar: AppBar(title: const Text("Profile"), backgroundColor: AppColors.matteBlack),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            const SizedBox(height: 16),
            _buildTextField("Name", _nameController),
            _buildTextField("Email", _emailController),
            _buildTextField("Age", _ageController),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (_isEditing) {
                  context.read<ProfileProvider>().updateProfile(Profile(
                    name: _nameController.text,
                    email: _emailController.text,
                    age: int.tryParse(_ageController.text) ?? 0,
                    gender: profile.gender,
                    height: profile.height,
                    weight: profile.weight,
                    fitnessGoal: profile.fitnessGoal,
                    activityLevel: profile.activityLevel,
                  ));
                }
                setState(() => _isEditing = !_isEditing);
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.orangePrimary),
              child: Text(_isEditing ? "Save Profile" : "Edit Profile"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        enabled: _isEditing,
        decoration: InputDecoration(labelText: label, filled: true, fillColor: AppColors.darkCard, labelStyle: const TextStyle(color: Colors.white60)),
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
