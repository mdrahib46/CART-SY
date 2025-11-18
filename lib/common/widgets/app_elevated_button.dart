import 'package:cartsy/features/auth/controllers/onboarding_screen_controller.dart';
import 'package:cartsy/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';



class AppElevatedButton extends StatelessWidget {
  const AppElevatedButton({
    super.key, required this.onPressed, required this.child,
  });
  final VoidCallback onPressed;
  final Widget child;


  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingScreenController.instance;
    return SizedBox(
      width: AppDeviceHelper.getScreenWidth(context),
      child: ElevatedButton(onPressed: onPressed, child: child),
    );
  }
}