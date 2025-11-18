import 'package:cartsy/common/widgets/custom_shapes/app_bg_container.dart';
import 'package:cartsy/common/widgets/images/user_profile_logo.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';

class AppProfilePrimaryHeader extends StatelessWidget {
  const AppProfilePrimaryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(height: AppItemSizes.profilePrimaryContainerHeight + 40),
        AppBackground(
          height: AppItemSizes.profilePrimaryContainerHeight,
          child: Container(),
        ),

        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Center(
            child: UserProfileLogo(),
          ),
        ),
      ],
    );
  }
}

