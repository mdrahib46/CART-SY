import 'package:cartsy/common/widgets/app_elevated_button.dart';
import 'package:cartsy/features/auth/screens/create_account/verify_email_screen.dart';
import 'package:cartsy/features/auth/screens/onboarding_screen/widgets/signin_form_checkbox_privace.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class AppSignUpForm extends StatelessWidget {
  const AppSignUpForm({super.key});

  // final bool isDark;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Form(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Iconsax.user,
                      color: isDark
                          ? AppColors.whiteColor
                          : AppColors.greyColor,
                    ),
                    labelText: 'First name',
                  ),
                ),
              ),
              SizedBox(width: AppItemSizes.spaceBtwInputField),
              Expanded(
                child: TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Iconsax.user,
                      color: isDark
                          ? AppColors.whiteColor
                          : AppColors.greyColor,
                    ),
                    labelText: 'Last name',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppItemSizes.spaceBtwInputField),
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              prefixIcon: Icon(
                Iconsax.direct_right,
                color: isDark ? AppColors.whiteColor : AppColors.greyColor,
              ),
              labelText: 'Email',
            ),
          ),
          const SizedBox(height: AppItemSizes.spaceBtwInputField),
          TextFormField(
            keyboardType: TextInputType.numberWithOptions(),
            decoration: InputDecoration(
              prefixIcon: Icon(
                Iconsax.call,
                color: isDark ? AppColors.whiteColor : AppColors.greyColor,
              ),
              labelText: 'Phone',
            ),
          ),
          const SizedBox(height: AppItemSizes.spaceBtwInputField),
          TextFormField(
            obscureText: true,
            decoration: InputDecoration(
              prefixIcon: Icon(
                Iconsax.password_check,
                color: isDark ? AppColors.whiteColor : AppColors.greyColor,
              ),
              labelText: 'Password',
              suffixIcon: Icon(
                Iconsax.eye,
                color: isDark ? AppColors.whiteColor : AppColors.greyColor,
              ),
            ),
          ),

          CheckBoxAndPrivacyPolicy(),

          const SizedBox(height: AppItemSizes.spaceBetween),
          AppElevatedButton(
            onPressed: _moveToNextScreen,
            child: Text('Create Account'),
          ),
        ],
      ),
    );
  }

  void _moveToNextScreen() {
    Get.to(() => VerifyEmailAddressScreen());
  }
}
