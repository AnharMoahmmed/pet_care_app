import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/app/core/values/app_colors.dart';
import 'package:pet_care/app/data/models/service_provider_model.dart';
import 'package:pet_care/app/routes/app_routes.dart';
import '../controllers/services_controller.dart';

class ServicesView extends GetView<ServicesController> {
  const ServicesView({super.key});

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
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting Header
              const Text(
                'Hello, How may I help you ?',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 20),

              // 3 Category Buttons Row (Veterinary, Grooming, Boarding)
              Obx(() => Row(
                    children: [
                      Expanded(
                        child: _buildCategoryButton(
                          icon: Icons.medical_services_outlined,
                          label: 'Veterinary',
                          categoryKey: 'Veterinary',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildCategoryButton(
                          icon: Icons.content_cut_rounded,
                          label: 'Grooming',
                          categoryKey: 'Grooming',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildCategoryButton(
                          icon: Icons.home_work_outlined,
                          label: 'Boarding',
                          categoryKey: 'Boarding',
                        ),
                      ),
                    ],
                  )),
              const SizedBox(height: 28),

              // Section 1: Nearby Providers
              Obx(() => _buildHeaderRow(
                    'Nearby ${_getNearbyTitle(controller.selectedCategory.value)}',
                    onSeeAll: () {},
                  )),
              const SizedBox(height: 12),
              Obx(() {
                final list = controller.nearbyProviders;
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    return _buildProviderCard(list[index]);
                  },
                );
              }),
              const SizedBox(height: 24),

              // Section 2: Recommended Providers
              Obx(() => _buildHeaderRow(
                    'Recommended ${_getNearbyTitle(controller.selectedCategory.value)}',
                    onSeeAll: () {},
                  )),
              const SizedBox(height: 12),
              Obx(() {
                final list = controller.recommendedProviders.isNotEmpty
                    ? controller.recommendedProviders
                    : controller.nearbyProviders;
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    return _buildProviderCard(list[index]);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryButton({
    required IconData icon,
    required String label,
    required String categoryKey,
  }) {
    final isSelected = controller.selectedCategory.value == categoryKey;
    return GestureDetector(
      onTap: () => controller.selectCategory(categoryKey),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.white : AppColors.black,
              size: 26,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected ? AppColors.white : AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProviderCard(ServiceProviderModel item) {
    return GestureDetector(
      onTap: () => Get.toNamed(Routes.providerDetails, arguments: item),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Provider Avatar / Image
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                item.imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.pets, size: 36, color: AppColors.primary),
              ),
            ),
            const SizedBox(width: 14),

            // Provider Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        '${item.rating}',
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
                            size: 13,
                            color: AppColors.yellow,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '(${item.reviewCount} reviews)',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.mutedBlue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 12, color: AppColors.mutedBlue),
                      const SizedBox(width: 2),
                      Text(
                        '${item.distance}   •   ${item.price}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.mutedBlue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.access_time_rounded, size: 12, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text(
                        item.hours,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getNearbyTitle(String category) {
    switch (category) {
      case 'Grooming':
        return 'Grooming room';
      case 'Boarding':
        return 'Boarding';
      default:
        return 'Veterinarian';
    }
  }

  Widget _buildHeaderRow(String title, {required VoidCallback onSeeAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: Row(
            children: const [
              Text(
                'See all',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 2),
              Icon(Icons.chevron_right, size: 16, color: AppColors.primary),
            ],
          ),
        ),
      ],
    );
  }
}
