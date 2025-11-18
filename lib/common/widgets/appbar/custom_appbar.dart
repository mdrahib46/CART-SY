import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.showBackArrow = false,
    this.leadingIcon,
    this.actions,
    this.leadingOnPress,
  });

  final Widget? title;
  final bool showBackArrow;
  final IconData? leadingIcon;
  final List<Widget>? actions;
  final VoidCallback? leadingOnPress;

  @override
  Size get preferredSize => Size.fromHeight(AppItemSizes.appbarHeight);

  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppItemSizes.medium),
      child: AppBar(
        automaticallyImplyLeading: false,
        leading: showBackArrow
            ? IconButton(
                onPressed: _moveToBackScreen,
                icon: Icon(
                  Iconsax.arrow_left,
                  color: isDark ? AppColors.whiteColor : AppColors.blackColor,
                ),
              )
            : leadingIcon != null
            ? IconButton(
                onPressed: leadingOnPress,
                icon: Icon(
                  leadingIcon,
                  color: isDark ? AppColors.whiteColor : AppColors.blackColor,
                ),
              )
            : null,
        title: title,
        actions: actions,
      ),
    );
  }

  void _moveToBackScreen() {
    Get.back();
  }
}
