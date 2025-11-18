

import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:cartsy/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';


class CustomTaBar extends StatelessWidget implements PreferredSizeWidget{
  const CustomTaBar({
    super.key, required this.tabs,
  });

  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);
    return Material(
      color: isDark ? AppColors.darkColor :  AppColors.lightColor,
      child: TabBar(
        isScrollable: true,
        labelColor: isDark ? AppColors.whiteColor : AppColors.primaryColor,
        unselectedLabelColor: AppColors.darkGreyColor,
        indicatorColor: isDark ? AppColors.greyColor : AppColors.primaryColor,
        tabs: tabs,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppDeviceHelper.getAppBarHeight());
}