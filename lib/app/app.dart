
import 'package:cartsy/utils/theme/theme_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import '../features/auth/screens/onboarding_screen/onboarding_screen.dart';

class CartSy extends StatefulWidget {
  const CartSy({super.key});

  @override
  State<CartSy> createState() => _CartSyState();
}

class _CartSyState extends State<CartSy> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      home: OnBoardingScreen()
    );
  }
}



