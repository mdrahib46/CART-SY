import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';


class CategoryIconButtonWidget extends StatelessWidget {
  const CategoryIconButtonWidget({
    super.key, required this.onTep, required this.image,
  });

  final VoidCallback onTep;
  final String image;
  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);
    return GestureDetector(
      onTap: onTep,
      child: Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(
            color: isDark ? AppColors.darkColor : AppColors.lightColor,
            borderRadius: BorderRadius.circular(200)
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Image.asset(image),
        ),
      ),
    );
  }
}
