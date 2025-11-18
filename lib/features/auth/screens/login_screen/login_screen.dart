import 'package:cartsy/common/widgets/app_padding.dart';
import 'package:cartsy/common/button/social_media_login_button.dart';
import 'package:cartsy/common/widgets/app_elevated_button.dart';
import 'package:cartsy/features/auth/screens/forget_password/forget_password_screen.dart';
import 'package:cartsy/features/auth/screens/login_screen/widgets/app_login_form.dart';
import 'package:cartsy/features/auth/screens/signin_screen/signup_screen.dart';
import 'package:cartsy/features/bottom_nav_screen/bottom_nav_screen.dart';
import 'package:cartsy/utils/app_constraints/AppText.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: AppPadding.appScreenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.loginTitle,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppItemSizes.small),
                  Text(
                    AppTexts.loginSubTitle,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
              const SizedBox(height: AppItemSizes.spaceBtwSection),

              /// App Login Form
              AppLoginForm(),
              const SizedBox(height: AppItemSizes.spaceBtwSection),

              /// Remember me checkbox and Text button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Row(
                    children: [
                      Checkbox(value: true, onChanged: (value) {}),

                      Text('Remember me'),
                    ],
                  ),

                  TextButton(onPressed: _moveToForgetPasswordScreen, child: Text('Forgot password')),
                ],
              ),
              const SizedBox(height: AppItemSizes.spaceBtwSection),

              /// App Elevated Button
              AppElevatedButton(
                onPressed: _moveToSignInScreen,
                child: Text('Sign In'),
              ),
              const SizedBox(height: AppItemSizes.spaceBtwSection / 2),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _moveToCreateAccount,
                  child: Text('Create Account'),
                ),
              ),
              const SizedBox(height: AppItemSizes.spaceBtwSection / 2),

              /// or login with adn social login
              SocialLoginButton(title: "Or Sign In With", dark: isDark),
            ],
          ),
        ),
      ),
    );
  }

  void _moveToForgetPasswordScreen(){
    Get.to(()=> ForgetPasswordScreen());
  }

  void _moveToSignInScreen() {
    Get.offAll(()=> BottomNavScreen());
  }

  void _moveToCreateAccount() {
    Get.to(() => SignUpScreen());
  }
}
