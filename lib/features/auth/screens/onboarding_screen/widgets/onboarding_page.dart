import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class OnBoardingWidget extends StatelessWidget {

  const OnBoardingWidget({
    super.key, required this.animation, required this.title, required this.subTitle,
  });

  final String animation;
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: AppItemSizes.defaultSpace, right: AppItemSizes.defaultSpace, top: AppDeviceHelper.getAppBarHeight()),
      child: Column(
        children: [
          Lottie.asset(animation),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(subTitle, textAlign: TextAlign.center,)
        ],
      ),
    );
  }
}