import 'package:cartsy/common/widgets/images/rounded_images.dart';
import 'package:cartsy/common/widgets/texts/brand%20_title_with_verify_icon.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_images.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/app_constraints/enums.dart';
import 'package:flutter/material.dart';

import '../custom_shapes/clipper/App_Rounded_Rectangle_Container.dart';

class BrandCard extends StatelessWidget {
  const BrandCard({super.key, this.showBorder = true});

  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    return AppRoundedRectangleContainer(
      height: AppItemSizes.brandCardHeight,
      showBorder: showBorder,
      padding: EdgeInsets.all(AppItemSizes.small),
      backgroundColor: Colors.transparent,

      child: Row(
        children: [
          Flexible(
            child: AppRoundedRectangleImage(
              backgroundColor: Colors.transparent,
              imageUrl: AppImages.appleIcon,
            ),
          ),
          SizedBox(width: AppItemSizes.spaceBetween / 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBrandTitleWithVerifyIcon(
                  title: 'Apple',
                  brandTextSize: TextSizes.large,
                ),
                Text(
                  '172 Products',
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium!.apply(color: AppColors.greyColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
