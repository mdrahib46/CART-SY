import 'package:flutter/material.dart';

import 'clipper/app_custom_clipper.dart';


class AppBackgroundContainer extends StatelessWidget {
  const AppBackgroundContainer({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: AppCustomClipper(),
      child: child,
    );
  }
}
