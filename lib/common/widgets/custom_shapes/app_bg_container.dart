import 'package:cartsy/common/widgets/custom_shapes/app_background.dart';
import 'package:cartsy/common/widgets/custom_shapes/app_circular_container.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({
    super.key, required this.child, required this.height,
  });

  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    return AppBackgroundContainer(
      child: Container(
        height: height,
        color: AppColors.primaryColor,
        child: Stack(
          children: [
            Positioned(
              top: -150,
              right: -160,
              child: AppCircularContainer(
                height: AppItemSizes.homePrimaryContainerHeight ,
                width: AppItemSizes.homePrimaryContainerHeight ,
                backgroundColor: AppColors.whiteColor.withValues(alpha: 0.1),
              ),
            ),
            Positioned(
              top: 50,
              right: -280,
              child: AppCircularContainer(
                height: AppItemSizes.homePrimaryContainerHeight ,
                width:AppItemSizes.homePrimaryContainerHeight ,
                backgroundColor: AppColors.whiteColor.withValues(alpha: 0.1),
              ),
            ),
            child
          ],
        ),
      ),
    );
  }
}