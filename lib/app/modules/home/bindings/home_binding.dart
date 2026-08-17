import 'package:get/get.dart';
import '../../../data/providers/pet_provider.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PetProvider>(() => PetProvider());
    Get.lazyPut<HomeController>(
      () => HomeController(petProvider: Get.find<PetProvider>()),
    );
  }
}
