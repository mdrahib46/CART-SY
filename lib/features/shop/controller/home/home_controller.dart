import 'package:carousel_slider/carousel_controller.dart';
import 'package:get/get.dart';


class HomeCarouselController extends GetxController{

  static HomeCarouselController get instance => Get.find();



   final carouseController = CarouselSliderController();

   RxInt  currentIndex = 0.obs;

   void onPageChanged(int index){
     currentIndex.value = index;
   }
}