import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppTheme {

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    scaffoldBackgroundColor: AppColors.darkBackground,

    primaryColor: AppColors.primary,

    fontFamily: 'SF Pro Display',

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
    ),

    cardColor: AppColors.darkSurface,

    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      surface: AppColors.darkSurface,
    ),

    textTheme: const TextTheme(

      headlineLarge: TextStyle(
        fontSize: 42,
        fontWeight: FontWeight.bold,
        letterSpacing: -2,
        color: Colors.white,
      ),

      headlineMedium: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -1,
        color: Colors.white,
      ),

      bodyLarge: TextStyle(
        fontSize: 18,
        color: Colors.white,
      ),

      bodyMedium: TextStyle(
        fontSize: 16,
        color: AppColors.textSecondaryDark,
      ),
    ),
  );

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,

    scaffoldBackgroundColor: AppColors.lightBackground,

    primaryColor: AppColors.primary,

    fontFamily: 'SF Pro Display',

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightBackground,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
    ),

    cardColor: AppColors.lightSurface,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      surface: AppColors.lightSurface,
    ),

    textTheme: const TextTheme(

      headlineLarge: TextStyle(
        fontSize: 42,
        fontWeight: FontWeight.bold,
        letterSpacing: -2,
        color: Colors.black,
      ),

      headlineMedium: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -1,
        color: Colors.black,
      ),

      bodyLarge: TextStyle(
        fontSize: 18,
        color: Colors.black,
      ),

      bodyMedium: TextStyle(
        fontSize: 16,
        color: AppColors.textSecondaryLight,
      ),
    ),
  );
}