import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/profile_model.dart';

class ProfileProvider extends ChangeNotifier {
  Profile _profile = Profile.empty();

  Profile get profile => _profile;

  ProfileProvider() {
    loadProfile();
  }

  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final profileJson = prefs.getString('profile');
    if (profileJson != null) {
      _profile = Profile.fromJson(jsonDecode(profileJson));
      notifyListeners();
    }
  }

  Future<void> updateProfile(Profile newProfile) async {
    _profile = newProfile;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile', jsonEncode(_profile.toJson()));
    notifyListeners();
  }
}
