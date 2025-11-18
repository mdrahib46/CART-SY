import 'package:cartsy/features/auth/controllers/onboarding_screen_controller.dart';
import 'package:get/get.dart';

class ControllerBinder extends Bindings{
  @override
  void dependencies() {
    Get.put(OnBoardingScreenController());

  }

}