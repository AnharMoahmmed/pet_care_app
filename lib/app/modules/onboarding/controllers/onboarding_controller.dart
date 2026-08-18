import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();
  final RxInt currentPage = 0.obs;

  final List<Map<String, dynamic>> pages = [
    {
      'title': 'Hey! Welcome',
      'subtitle': 'while you sit and stay - we\'ll go out and play',
      'image': 'assets/images/splash_1.jpg',
      'isFirstPage': true,
      'points': <String>[],
    },
    {
      'title': 'Now !',
      'subtitle': '',
      'image': 'assets/images/splash_2.jpg',
      'isFirstPage': false,
      'points': [
        'One tap for foods, accessories, health care products & digital gadgets',
        'Grooming & boarding',
        'Easy & best consultation bookings',
      ],
    },
    {
      'title': 'We provide',
      'subtitle': '',
      'image': 'assets/images/splash_3.jpg',
      'isFirstPage': false,
      'points': [
        '24hrs location tracking & health updates',
        'On time feeding updates',
      ],
    },
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      goToLogin();
    }
  }

  void goToLogin() {
    Get.offNamed(Routes.login);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
