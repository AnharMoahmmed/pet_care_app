import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/app/core/values/app_colors.dart';
import 'package:pet_care/app/data/models/review_model.dart';
import 'package:pet_care/app/routes/app_routes.dart';
import '../controllers/reviews_controller.dart';

class ReviewsView extends GetView<ReviewsController> {
  const ReviewsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.white, size: 20),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Reviews',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Rating Overview Summary Card
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0D000000),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Header Row with Score & Plus Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(width: 32),
                        // Score & Stars
                        Column(
                          children: [
                            const Text(
                              '4.5',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                5,
                                (i) => const Icon(
                                  Icons.star_rounded,
                                  size: 18,
                                  color: AppColors.yellow,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Based on 225 reviews',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.mutedBlue,
                              ),
                            ),
                          ],
                        ),

                        // Plus Icon Button to Add Review
                        GestureDetector(
                          onTap: () => Get.toNamed(Routes.addReview),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: AppColors.black,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: AppColors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Progress Bars Breakdown
                    _buildProgressBarRow('Excellent', 0.85, AppColors.primary),
                    const SizedBox(height: 6),
                    _buildProgressBarRow('Good', 0.65, AppColors.primaryLight),
                    const SizedBox(height: 6),
                    _buildProgressBarRow('Average', 0.30, AppColors.yellow),
                    const SizedBox(height: 6),
                    _buildProgressBarRow('Below average', 0.20, AppColors.accent),
                    const SizedBox(height: 6),
                    _buildProgressBarRow('Poor', 0.05, AppColors.red),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Reviews List
              Obx(() => ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.reviewsList.length,
                    itemBuilder: (context, index) {
                      final item = controller.reviewsList[index];
                      return _buildReviewCard(item);
                    },
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBarRow(String label, double value, Color color) {
    return Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.mutedBlue,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value,
              backgroundColor: AppColors.surfaceSubtle,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewCard(ReviewModel review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Avatar & Name
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage(review.userAvatar),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.userName,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  Text(
                    review.timeAgo,
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppColors.mutedBlue,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Rating score
          Row(
            children: [
              Text(
                '${review.rating}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(width: 4),
              Row(
                children: List.generate(
                  5,
                  (i) => const Icon(
                    Icons.star_rounded,
                    size: 14,
                    color: AppColors.yellow,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Comment Text
          Text(
            review.comment,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.mutedBlue,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
