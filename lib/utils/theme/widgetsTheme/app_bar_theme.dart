import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';

class UAppBarTheme{

  UAppBarTheme._();

  static const lightAppBarTheme = AppBarTheme(

    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    iconTheme: IconThemeData(color: AppColors.blackColor, size: AppItemSizes.iconMedium),
    actionsIconTheme: IconThemeData( color: AppColors.blackColor, size: AppItemSizes.iconMedium),
    titleTextStyle: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: AppColors.blackColor)
  );

  static const darkAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    iconTheme: IconThemeData(color: AppColors.whiteColor, size: AppItemSizes.iconMedium),
    actionsIconTheme: IconThemeData( color: AppColors.whiteColor, size: AppItemSizes.iconMedium),
    titleTextStyle: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: AppColors.whiteColor)

  );
}