

import 'package:cartsy/common/widgets/custom_shapes/app_circular_container.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';



class AppVerticalImageText extends StatelessWidget {
  const AppVerticalImageText({
    super.key, required this.title, required this.image, required this.textColor, this.backgroundColor, required this.onTap,
  });

  final String title, image;
  final Color textColor;
  final Color? backgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {

    bool isDark = AppHelperFunction.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppCircularContainer(
            height: 56,
            width: 56,
            backgroundColor: backgroundColor ?? (isDark ? AppColors.darkColor : AppColors.lightColor),
            padding: EdgeInsets.all(AppItemSizes.small),
            child: Image(
              image: AssetImage(image),
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: AppItemSizes.spaceBetween / 2),
          SizedBox(
            width: 55,
            child: Text(
              title,
              style: Theme.of(context).textTheme.labelMedium!.apply(
                color: textColor,
                overflow: TextOverflow.ellipsis,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}