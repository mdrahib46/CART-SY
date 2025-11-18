
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';



class AppLoginForm extends StatelessWidget {
  const AppLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            decoration: InputDecoration(
              prefixIcon: Icon(Iconsax.direct_right, color: isDark ? AppColors.whiteColor : AppColors.greyColor,),
              labelText: 'Email',
            ),
          ),
          const SizedBox(height: AppItemSizes.spaceBtwInputField),
          TextFormField(
            decoration: InputDecoration(
              labelText: 'Password',
              prefixIcon: Icon(Iconsax.password_check, color: isDark ? AppColors.whiteColor : AppColors.greyColor,),
              suffixIcon: IconButton(
                onPressed: () {},
                icon: Icon(Iconsax.eye, color: isDark ? AppColors.whiteColor : AppColors.greyColor,),
              ),
            ),
          ),
        ],
      ),
    );
  }


}