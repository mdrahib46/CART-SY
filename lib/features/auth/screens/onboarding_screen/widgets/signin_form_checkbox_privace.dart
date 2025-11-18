import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';

class CheckBoxAndPrivacyPolicy extends StatelessWidget {
  const CheckBoxAndPrivacyPolicy({
    super.key,

  });



  @override
  Widget build(BuildContext context) {
    final  isDark = AppHelperFunction.isDarkMode(context);
    return Row(
      children: [
        Checkbox(value: true, onChanged: (value) {}),
        RichText(
          text: TextSpan(
            style: Theme.of(context).textTheme.bodyMedium,
            children: [
              TextSpan(text: 'I Agree to '),

              TextSpan(
                text: 'Privacy Policy ',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: isDark ? AppColors.whiteColor: AppColors.primaryColor,
                  decoration: TextDecoration.underline,
                  decorationColor: isDark ? AppColors.whiteColor: AppColors.primaryColor,
                ),
              ),

              TextSpan(text: 'and '),

              TextSpan(
                text: 'Term of Use ',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: isDark ? AppColors.whiteColor: AppColors.primaryColor,
                  decoration: TextDecoration.underline,
                  decorationColor: isDark ? AppColors.whiteColor: AppColors.primaryColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}