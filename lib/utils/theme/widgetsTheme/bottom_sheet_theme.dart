import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:flutter/material.dart';

class AppBottomSheetTheme{

  AppBottomSheetTheme._();

  static BottomSheetThemeData lightAppBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: AppColors.whiteColor,
    modalBackgroundColor: AppColors.whiteColor,
    constraints: BoxConstraints(minWidth: double.infinity,),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
  );


  static BottomSheetThemeData darkAppBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: AppColors.blackColor,
    modalBackgroundColor: AppColors.blackColor,
    constraints: BoxConstraints(minWidth: double.infinity),
    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16))
  );

}