import 'package:cartsy/common/widgets/icons/circular_icon.dart';
import 'package:cartsy/common/widgets/images/user_profile_logo.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';


class AppUserProfileWithEditIcon extends StatelessWidget {
  const AppUserProfileWithEditIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(child: UserProfileLogo()),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: 0,
          child: AppCircularIcon(icon: Iconsax.edit),
        ),
      ],
    );
  }
}