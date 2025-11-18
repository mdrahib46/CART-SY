import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';


class CartCounterIconButton extends StatelessWidget {
  const CartCounterIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);
    return Stack(
      children: [
        /// Action Icon Button
        IconButton(
          onPressed: () {},
          icon: Icon(Iconsax.shopping_bag, color: Colors.white),
        ),

        ///Action Button Counter
        Positioned(
          right: 5,
          child: Container(
            height: 18,
            width: 18,
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkColor : AppColors.lightColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '2',
                style: Theme.of(context).textTheme.labelLarge!.apply(
                  fontSizeFactor: 0.8,
                  color: isDark ? AppColors.lightColor : AppColors.darkColor,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}