import 'package:flutter/material.dart';
import 'package:islami_app/core/app_colors.dart';

class AppTheme {
  static final ThemeData darkTheme =ThemeData(
    bottomNavigationBarTheme: .new(
      selectedItemColor: AppColors.whiteColor,
      unselectedItemColor: AppColors.blackColor,
    ),
    appBarTheme: AppBarThemeData(
      centerTitle: true,
      backgroundColor: AppColors.blackBgColor,
      iconTheme: .new(color: AppColors.primaryColor),
      scrolledUnderElevation: 0
    ),

  );
}