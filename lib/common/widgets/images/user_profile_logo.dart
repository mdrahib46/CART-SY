import 'package:cartsy/common/widgets/images/app_circular_image.dart';
import 'package:cartsy/utils/app_constraints/app_images.dart';
import 'package:flutter/material.dart';


class UserProfileLogo extends StatelessWidget {
  const UserProfileLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppCircularImage(
      height: 130,
      width: 130,
      image: AppImages.userProfile,
      borderWidth: 5.0,
      padding: 0,
    );
  }
}
