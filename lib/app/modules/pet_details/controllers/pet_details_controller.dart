import 'package:get/get.dart';
import '../../../data/models/pet_model.dart';

class PetDetailsController extends GetxController {
  late final PetModel pet;
  final RxBool isVaccinated = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is PetModel) {
      pet = Get.arguments as PetModel;
      isVaccinated.value = pet.isVaccinated;
    } else {
      // Fallback
      pet = PetModel(
        id: '0',
        name: 'Pet',
        species: 'Unknown',
        breed: 'Mix',
        ageYears: 1,
        weightKg: 5.0,
        imageUrl: '',
        isVaccinated: true,
        lastCheckup: '2026-01-01',
      );
    }
  }

  void toggleVaccination() {
    isVaccinated.value = !isVaccinated.value;
    Get.snackbar(
      'Status Updated',
      '${pet.name}\'s vaccination status updated!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
