import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/app/data/models/review_model.dart';

class ReviewsController extends GetxController {
  final RxList<ReviewModel> reviewsList = <ReviewModel>[].obs;
  final RxDouble newRating = 5.0.obs;
  final commentController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadReviews();
  }

  void loadReviews() {
    reviewsList.assignAll([
      ReviewModel(
        id: '1',
        userName: 'Haylie Aminoff',
        userAvatar: 'assets/images/splash_1.jpg',
        timeAgo: 'Half hour ago',
        rating: 4.5,
        comment:
            'The thing I like best about COCO is the amount of time it has saved while trying to manage my three pets.',
      ),
      ReviewModel(
        id: '2',
        userName: 'Carla Septimus',
        userAvatar: 'assets/images/splash_2.jpg',
        timeAgo: '22 minutes ago',
        rating: 4.5,
        comment:
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      ),
      ReviewModel(
        id: '3',
        userName: 'Carla George',
        userAvatar: 'assets/images/splash_3.jpg',
        timeAgo: '2 days ago',
        rating: 4.5,
        comment:
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      ),
    ]);
  }

  void setRating(double rating) {
    newRating.value = rating;
  }

  void submitReview() {
    if (commentController.text.trim().isEmpty) {
      Get.snackbar(
        'Empty Review',
        'Please enter a few words about your experience.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final newRev = ReviewModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userName: 'Haylie Aminoff',
      userAvatar: 'assets/images/splash_1.jpg',
      timeAgo: 'Just now',
      rating: newRating.value,
      comment: commentController.text.trim(),
    );

    reviewsList.insert(0, newRev);
    commentController.clear();
    Get.back();

    Get.snackbar(
      'Review Posted',
      'Thank you for your feedback!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF5CB15A),
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    commentController.dispose();
    super.onClose();
  }
}
