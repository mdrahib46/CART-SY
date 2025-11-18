import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';

class AppRoundedRectangleContainer extends StatelessWidget {
  const AppRoundedRectangleContainer({
    super.key,
    this.height,
    this.width,
    this.radius = AppItemSizes.cardRadiusLarge,
    this.child,
    this.showBorder = false,
    this.borderColor = AppColors.primaryBorderColor,
    this.backgroundColor = AppColors.whiteColor,
    this.padding,
    this.margin,
  });

  final double? height, width;
  final double radius;
  final Widget? child;
  final bool showBorder;
  final Color borderColor, backgroundColor;
  final EdgeInsetsGeometry? padding, margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: showBorder ? Border.all(color: borderColor) : null,
        color: backgroundColor,
      ),
      child: child,
    );
  }
}
