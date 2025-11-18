import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';

class AppCircularImage extends StatelessWidget {
  const AppCircularImage({
    super.key,
    this.fit = BoxFit.fill,
    required this.image,
    this.isNetworkImage = false,
    this.overLayColor,
    this.backGroundColor,
    this.showBorder = true,
    this.width = 56,
    this.height = 56,
    this.padding = AppItemSizes.small,
    this.borderColor = AppColors.primaryColor,
    this.borderWidth = 0.2,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final Color? overLayColor, backGroundColor;
  final bool showBorder;
  final double width, height, padding;
  final Color borderColor;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);
    return Container(
      height: height,
      width: width,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color:
        backGroundColor ??
            (isDark ? AppColors.darkColor : AppColors.lightColor),
        borderRadius: BorderRadius.circular(1000),
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image(
          image: isNetworkImage
              ? NetworkImage(image)
              : AssetImage(image) as ImageProvider,
          fit: fit,
        ),
      ),
    );
  }
}