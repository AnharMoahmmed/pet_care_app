import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/app/routes/app_routes.dart';

class ProfileController extends GetxController {
  final userName = 'Pixel Posse'.obs;
  final userEmail = 'pixelpossehp@gmail.com'.obs;
  final userPhone = '0758519048'.obs;

  // Add Pet Form Controllers
  final petNameController = TextEditingController();
  final breedNameController = TextEditingController();
  final genderController = TextEditingController();
  final ageController = TextEditingController();
  final colourController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  final RxList<Map<String, String>> addedPets = <Map<String, String>>[
    {'name': 'Bella', 'breed': 'Border Collie', 'image': 'assets/images/border_collie.jpg'},
    {'name': 'Roudy', 'breed': 'Rottweiler', 'image': 'assets/images/splash_1.jpg'},
    {'name': 'Furry', 'breed': 'Samoyed', 'image': 'assets/images/splash_2.jpg'},
  ].obs;

  final List<Map<String, String>> availableDevices = [
    {'name': 'Smart Collar', 'image': 'assets/images/accessory_collar.jpg'},
    {'name': 'Pet Feeder', 'image': 'assets/images/iot_feeder.jpg'},
    {'name': 'GPS Tracker', 'image': 'assets/images/iot_feeder.jpg'},
    {'name': 'Pet Camera', 'image': 'assets/images/iot_feeder.jpg'},
    {'name': 'Petcube Play', 'image': 'assets/images/iot_feeder.jpg'},
    {'name': 'Petcube Bites', 'image': 'assets/images/iot_feeder.jpg'},
    {'name': 'GPS Pet Tracker', 'image': 'assets/images/iot_feeder.jpg'},
  ];

  void signOut() {
    Get.offAllNamed(Routes.login);
  }

  void addPet() {
    if (petNameController.text.trim().isEmpty) {
      Get.snackbar(
        'Required Field',
        'Please enter a pet name.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    addedPets.add({
      'name': petNameController.text.trim(),
      'breed': breedNameController.text.trim().isEmpty ? 'Mix Breed' : breedNameController.text.trim(),
      'image': 'assets/images/border_collie.jpg',
    });

    petNameController.clear();
    breedNameController.clear();
    genderController.clear();
    ageController.clear();
    colourController.clear();
    heightController.clear();
    weightController.clear();

    Get.snackbar(
      'Pet Added',
      'New pet registered successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF5CB15A),
      colorText: Colors.white,
    );
  }

  void addDevice(String deviceName) {
    Get.snackbar(
      'Device Pair',
      'Scanning and pairing with $deviceName...',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF5CB15A),
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    petNameController.dispose();
    breedNameController.dispose();
    genderController.dispose();
    ageController.dispose();
    colourController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.onClose();
  }
}
