import 'package:flutter/material.dart';
import 'package:fiziocare/consts/app_colors.dart';

class Styles {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightScaffoldColor,
    primaryColor: AppColors.lightPrimary,
    cardColor: AppColors.lightCardColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.lightPrimary,
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightScaffoldColor,
      elevation: 0,
      iconTheme: IconThemeData(
        color: AppColors.darkTextColor,
      ),
      titleTextStyle: TextStyle(
        color: AppColors.darkTextColor,
        fontSize: 21,
        fontWeight: FontWeight.w600,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.all(14),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(14),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          width: 1.5,
          color: AppColors.lightPrimary,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF172321),
    primaryColor: const Color(0xFF65BDB3),
    cardColor: const Color(0xFF263A37),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF65BDB3),
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF172321),
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 21,
        fontWeight: FontWeight.w600,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF263A37),
      contentPadding: const EdgeInsets.all(14),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(14),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          width: 1.5,
          color: Color(0xFF65BDB3),
        ),
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  );
}