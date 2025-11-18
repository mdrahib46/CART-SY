import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/theme/widgetsTheme/app_checkbox_theme.dart';
import 'package:cartsy/utils/theme/widgetsTheme/button_theme.dart';
import 'package:cartsy/utils/theme/widgetsTheme/elevated_button_theme.dart';
import 'package:cartsy/utils/theme/widgetsTheme/app_bar_theme.dart';
import 'package:cartsy/utils/theme/widgetsTheme/bottom_sheet_theme.dart';
import 'package:cartsy/utils/theme/widgetsTheme/chip_theme.dart';
import 'package:cartsy/utils/theme/widgetsTheme/outline_input_decoration_theme.dart';
import 'package:cartsy/utils/theme/widgetsTheme/text_theme.dart';
import 'package:flutter/material.dart';

class AppTheme{

  AppTheme._();


  static ThemeData lightTheme = ThemeData(
    useMaterial3:  true,
    fontFamily: 'Nunito',
    brightness: Brightness.light,
    primaryColor: AppColors.primaryColor,
    disabledColor: AppColors.greyColor,
    textTheme: AppTextTheme.lightTextTheme,
    scaffoldBackgroundColor: AppColors.lightColor,
    chipTheme: AppChipTheme.lightChipTheme ,
    appBarTheme: UAppBarTheme.lightAppBarTheme,
    checkboxTheme: AppCheckBoxTheme.lightCheckBoxTheme,
    bottomSheetTheme: AppBottomSheetTheme.lightAppBottomSheetTheme,
    elevatedButtonTheme: AppElevatedButtonTheme.lightElevatedThemeData,
    outlinedButtonTheme: AppOutlineButtonTheme.lightAppButtonTheme,
    inputDecorationTheme: AppOutlineInputDecorationTheme.lightInputDecorationTheme,
  );



  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    fontFamily: 'Nunito',
    iconTheme: IconThemeData(color: AppColors.whiteColor),
    primaryColor: AppColors.primaryColor,
    disabledColor: AppColors.greyColor,
    textTheme: AppTextTheme.darkTextTheme,
    scaffoldBackgroundColor: AppColors.darkColor,
    chipTheme: AppChipTheme.darkChipTheme,
    appBarTheme: UAppBarTheme.darkAppBarTheme,
    checkboxTheme: AppCheckBoxTheme.darkCheckBoxTheme,
    bottomSheetTheme: AppBottomSheetTheme.darkAppBottomSheetTheme,
    elevatedButtonTheme: AppElevatedButtonTheme.darkElevatedThemeData,
    outlinedButtonTheme: AppOutlineButtonTheme.darkAppButtonTheme,
    inputDecorationTheme: AppOutlineInputDecorationTheme.darkInputDecorationTheme,


  );


}