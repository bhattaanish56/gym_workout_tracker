import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Defines the application theme using Material 3, Poppins typography,
/// and a premium fitness-inspired color palette.
class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.matteBlack,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.orangePrimary,
      brightness: Brightness.dark,
      primary: AppColors.orangePrimary,
      surface: AppColors.darkCard,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme).apply(
      bodyColor: AppColors.textWhite,
      displayColor: AppColors.textWhite,
    ),
    cardTheme: CardThemeData(
      color: AppColors.darkCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
  );

  static final ThemeData lightTheme = darkTheme;
}
