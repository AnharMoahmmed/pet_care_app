import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/app/core/values/app_colors.dart';
import 'package:pet_care/app/data/models/service_provider_model.dart';
import 'package:pet_care/app/routes/app_routes.dart';
import '../controllers/services_controller.dart';

class ProviderDetailsView extends GetView<ServicesController> {
  const ProviderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final ServiceProviderModel provider =
        (Get.arguments as ServiceProviderModel?) ?? controller.providers[0];
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.white, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          provider.name,
          style: const TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Stack(
        children: [
          // Doctor Banner Photo
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.38,
            child: Image.asset(
              provider.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.pets, size: 100, color: AppColors.primary),
            ),
          ),

          // Floating White Content Sheet
          Positioned.fill(
            top: size.height * 0.32,
            child: Container(
              padding: const EdgeInsets.all(24.0),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32.0)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x1F000000),
                    blurRadius: 20,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Doctor Name & Degree
                    Text(
                      provider.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      provider.title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Rating & Reviews
                    Row(
                      children: [
                        Text(
                          '${provider.rating}',
                          style: const TextStyle(
                            fontSize: 14,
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
                              size: 16,
                              color: AppColors.yellow,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '(${provider.reviewCount} reviews)',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.mutedBlue,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Hours & Location
                    Row(
                      children: [
                        const Icon(Icons.access_time_rounded, size: 14, color: AppColors.mutedBlue),
                        const SizedBox(width: 4),
                        Text(
                          provider.hours,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.mutedBlue,
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.location_on, size: 14, color: AppColors.mutedBlue),
                        const SizedBox(width: 2),
                        Text(
                          provider.distance,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.mutedBlue,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Appointment Price Tag
                    Text(
                      '${provider.price} for an Appointment',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Description text
                    Text(
                      provider.description,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.mutedBlue,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Recommended For Tag
                    Row(
                      children: [
                        const Text(
                          'Recommended For: ',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            provider.recommendedFor,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    // Book an Appointment Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () => Get.toNamed(Routes.bookAppointment, arguments: provider),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              'Book an Appointment',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.chevron_right_rounded, size: 22),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
