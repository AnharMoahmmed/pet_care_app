import 'package:get/get.dart';
import '../../../data/models/pet_model.dart';
import '../../../data/providers/pet_provider.dart';

class HomeController extends GetxController {
  final PetProvider petProvider;
  HomeController({required this.petProvider});

  final RxList<PetModel> pets = <PetModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxString selectedCategory = 'All'.obs;
  final RxString searchQuery = ''.obs;

  final List<String> categories = ['All', 'Dog', 'Cat', 'Bird'];

  @override
  void onInit() {
    super.onInit();
    loadPets();
  }

  void loadPets() async {
    isLoading.value = true;
    try {
      final data = await petProvider.fetchPets();
      pets.assignAll(data);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load pets');
    } finally {
      isLoading.value = false;
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void updateSearch(String query) {
    searchQuery.value = query;
  }

  List<PetModel> get filteredPets {
    return pets.where((pet) {
      final matchesCategory = selectedCategory.value == 'All' ||
          pet.species.toLowerCase() == selectedCategory.value.toLowerCase();
      final matchesSearch = searchQuery.value.isEmpty ||
          pet.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
          pet.breed.toLowerCase().contains(searchQuery.value.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }
}
