import 'package:flutter/material.dart';
import 'package:jiji_assignment/core/constants/colors.dart';


class TElevatedButtonTheme {
  TElevatedButtonTheme._();

  /* -- Light Theme -- */
  static final lightElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: AppColors.white,
      backgroundColor: AppColors.primary,
      disabledForegroundColor: AppColors.filled,
      disabledBackgroundColor: AppColors.filled,
      side: const BorderSide(color: AppColors.primary),
          padding: const EdgeInsets.all(10),
          textStyle: TextStyle(
          fontSize: 16, color: AppColors.white, fontWeight: FontWeight.w700),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}
