import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';

class AppOutlineButtonTheme {
  AppOutlineButtonTheme._();

  static OutlinedButtonThemeData lightAppButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      foregroundColor: AppColors.darkColor,
      side: BorderSide(color: AppColors.primaryBorderColor),
      textStyle: TextStyle(
        fontSize: 16,
        color: AppColors.blackColor,
        fontWeight: FontWeight.w600,
      ),
      padding: EdgeInsets.symmetric(
        vertical: AppItemSizes.buttonHeight,
        horizontal: 20,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppItemSizes.buttonRadius),
      ),
    ),
  );

  static OutlinedButtonThemeData darkAppButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      foregroundColor: AppColors.lightColor,
      side: BorderSide(color: AppColors.primaryBorderColor),
      textStyle: TextStyle(
        fontSize: 16,
        color: AppColors.blackColor,
        fontWeight: FontWeight.w600,
      ),
      padding: EdgeInsets.symmetric(
        vertical: AppItemSizes.buttonHeight,
        horizontal: 20,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppItemSizes.buttonRadius),
      ),
    ),
  );
}
