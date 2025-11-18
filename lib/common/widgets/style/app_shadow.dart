import 'package:flutter/material.dart';

class AppShadow {
  AppShadow._();

  static List<BoxShadow> searchBarShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.1),
      spreadRadius: 2.0,
      blurRadius: 4.0,
    ),
  ];

  static List<BoxShadow> verticalProductShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.1),
      spreadRadius: 7.0,
      blurRadius: 50,
      offset: const Offset(0, 2),
    ),
  ];
}
