import 'package:cartsy/common/widgets/brands/brand_card.dart';
import 'package:cartsy/common/widgets/custom_shapes/clipper/App_Rounded_Rectangle_Container.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';

class AppBrandShowCase extends StatelessWidget {
  const AppBrandShowCase({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);
    return AppRoundedRectangleContainer(
      showBorder: true,
      borderColor: AppColors.greyColor,
      backgroundColor: Colors.transparent,
      padding: EdgeInsets.all(AppItemSizes.medium),
      margin: EdgeInsets.only(bottom: AppItemSizes.spaceBetween),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BrandCard(showBorder: false),

          Row(
            children: images
                .map((img) => buildBrandImage(isDark, img))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget buildBrandImage(bool isDark, String image) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: AppItemSizes.small),
        child: AppRoundedRectangleContainer(
          height: 100,
          margin: EdgeInsets.only(right: AppItemSizes.small),
          backgroundColor: isDark
              ? AppColors.darkGreyColor
              : AppColors.greyColor.withValues(alpha: 0.1),
          child: Image(image: AssetImage(image), fit: BoxFit.contain),
        ),
      ),
    );
  }
}
