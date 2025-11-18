import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';

class AppOutlineInputDecorationTheme {
  AppOutlineInputDecorationTheme._();

  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: AppColors.darkGreyColor,
    suffixIconColor: AppColors.darkGreyColor,
    labelStyle: const TextStyle().copyWith(fontSize: AppItemSizes.fontSizeMedium, color: AppColors.blackColor),
    hintStyle: const TextStyle().copyWith(fontSize: AppItemSizes.fontSizeMedium, color: AppColors.blackColor),
    errorStyle: const TextStyle().copyWith(fontStyle: FontStyle.normal),
    floatingLabelStyle: const TextStyle().copyWith(color: AppColors.blackColor.withValues(alpha: 0.8)),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(AppItemSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AppColors.greyColor),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(AppItemSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AppColors.greyColor),
    ),
    focusedBorder:const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(AppItemSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AppColors.darkGreyColor),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(AppItemSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AppColors.warningColor),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(AppItemSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: AppColors.warningColor),
    ),
  );

  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    prefixIconColor: AppColors.darkGreyColor,
    suffixIconColor: AppColors.darkGreyColor,
    labelStyle: const TextStyle().copyWith(fontSize: AppItemSizes.fontSizeMedium, color: AppColors.whiteColor),
    hintStyle: const TextStyle().copyWith(fontSize: AppItemSizes.fontSizeMedium, color: AppColors.whiteColor),
    floatingLabelStyle: const TextStyle().copyWith(color: AppColors.whiteColor.withValues(alpha: 0.8)),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(AppItemSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AppColors.darkGreyColor),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(AppItemSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AppColors.darkGreyColor),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(AppItemSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AppColors.whiteColor),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(AppItemSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: AppColors.warningColor),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(AppItemSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: AppColors.warningColor),
    ),
  );
}