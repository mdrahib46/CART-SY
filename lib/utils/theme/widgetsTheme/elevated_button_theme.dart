import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';

class AppElevatedButtonTheme{

  AppElevatedButtonTheme._();


  static ElevatedButtonThemeData lightElevatedThemeData = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: AppColors.lightColor,
      backgroundColor: AppColors.primaryColor,
      disabledForegroundColor: AppColors.darkGreyColor,
      disabledBackgroundColor: AppColors.buttonDisabled,
      side: BorderSide(color: AppColors.lightColor),
      padding: EdgeInsets.symmetric(vertical: AppItemSizes.buttonHeight),
      textStyle: TextStyle(fontSize: 16, color: AppColors.textWhite, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(AppItemSizes.buttonRadius),),
    )
  );

  static ElevatedButtonThemeData darkElevatedThemeData = ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        foregroundColor: AppColors.lightColor,
        backgroundColor: AppColors.primaryColor,
        disabledForegroundColor: AppColors.darkGreyColor,
        disabledBackgroundColor: AppColors.buttonDisabled,
        side: BorderSide(color: AppColors.lightColor),
        padding: EdgeInsets.symmetric(vertical: AppItemSizes.buttonHeight),
        textStyle: TextStyle(fontSize: 16, color: AppColors.textWhite, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(AppItemSizes.buttonRadius),),
      )
  );
}