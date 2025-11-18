import 'package:cartsy/common/widgets/texts/brand_title_text.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/app_constraints/enums.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class AppBrandTitleWithVerifyIcon extends StatelessWidget {
  const AppBrandTitleWithVerifyIcon({
    super.key,
    required this.title,
    this.maxLines = 1,
    this.textColor,
    this.iconColor = AppColors.primaryColor,
    this.textAlign = TextAlign.center,
    this.brandTextSize = TextSizes.small,
  });

  final String title;
  final int maxLines;
  final Color? textColor;
  final Color? iconColor;
  final TextAlign textAlign;
  final TextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: BrandTitleText(
            title: title,
            maxLines: maxLines,
            textAlign: textAlign,
            brandTextSizes: brandTextSize,
            color: textColor,
          ),
        ),
        const SizedBox(width: AppItemSizes.extraSmall),
        Icon(
          Iconsax.verify5,
          color: iconColor,
          size: AppItemSizes.iconXSmall,
        ),
      ],
    );
  }
}
