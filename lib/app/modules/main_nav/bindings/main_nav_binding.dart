import 'package:get/get.dart';
import 'package:pet_care/app/data/providers/pet_provider.dart';
import 'package:pet_care/app/modules/home/controllers/home_controller.dart';
import 'package:pet_care/app/modules/profile/controllers/profile_controller.dart';
import 'package:pet_care/app/modules/services/controllers/services_controller.dart';
import 'package:pet_care/app/modules/shop/controllers/shop_controller.dart';
import '../controllers/main_nav_controller.dart';

class MainNavBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainNavController>(() => MainNavController());
    Get.lazyPut<PetProvider>(() => PetProvider());
    Get.lazyPut<HomeController>(
      () => HomeController(petProvider: Get.find<PetProvider>()),
    );
    Get.lazyPut<ShopController>(() => ShopController());
    Get.lazyPut<ServicesController>(() => ServicesController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
