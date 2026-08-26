import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/app/core/values/app_colors.dart';
import 'package:pet_care/app/routes/app_routes.dart';
import '../controllers/notifications_controller.dart';

class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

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
          'Notifications',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.home_outlined, color: AppColors.white),
            onPressed: () => Get.offAllNamed(Routes.home),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Background Puppy Artwork Graphic (Lower Right)
          Positioned(
            bottom: -20,
            right: -30,
            width: size.width * 0.65,
            height: size.height * 0.45,
            child: Opacity(
              opacity: 0.18,
              child: Image.asset(
                'assets/images/splash_3.jpg',
                fit: BoxFit.cover,
                alignment: Alignment.bottomRight,
              ),
            ),
          ),

          // Notifications List
          SafeArea(
            child: Obx(() => ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: controller.notificationsList.length,
                  itemBuilder: (context, index) {
                    final item = controller.notificationsList[index];
                    return Container(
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
                          // Red Food Dispenser Icon Badge
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.red.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.kebab_dining_rounded,
                              color: AppColors.red,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 14),

                          // Title & Message
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.black,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.message,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.mutedBlue,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.timeAgo,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: AppColors.mutedBlue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: AppColors.mutedBlue,
                            size: 20,
                          ),
                        ],
                      ),
                    );
                  },
                )),
          ),
        ],
      ),
    );
  }
}
