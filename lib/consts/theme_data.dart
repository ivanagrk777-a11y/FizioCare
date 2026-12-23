
import 'package:flutter/material.dart';
import 'package:fiziocare/consts/app_colors.dart';

class Styles {
  static ThemeData themeData({required BuildContext context}) {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightScaffoldColor,
      primaryColor: AppColors.lightPrimary,
      cardColor: AppColors.lightCardColor,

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
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 1,
            color: Theme.of(context).colorScheme.error,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 1,
            color: Theme.of(context).colorScheme.error,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
