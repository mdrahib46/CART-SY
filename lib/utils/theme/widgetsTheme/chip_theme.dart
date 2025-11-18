import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:flutter/material.dart';

class AppChipTheme{

  AppChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: AppColors.greyColor.withValues(alpha: 0.4),
    labelStyle: const TextStyle(color: AppColors.blackColor),
    selectedColor: AppColors.primaryColor,
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
    checkmarkColor: AppColors.whiteColor
  );


  static ChipThemeData darkChipTheme = ChipThemeData(
      disabledColor: AppColors.darkGreyColor,
      labelStyle: const TextStyle(color: AppColors.whiteColor),
      selectedColor: AppColors.primaryColor,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
      checkmarkColor: AppColors.whiteColor
  );
}