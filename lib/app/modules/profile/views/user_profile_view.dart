import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/app/core/values/app_colors.dart';
import 'package:pet_care/app/routes/app_routes.dart';
import '../controllers/profile_controller.dart';

class UserProfileView extends GetView<ProfileController> {
  const UserProfileView({super.key});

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
        title: Obx(() => Text(
              controller.userName.value,
              style: const TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            )),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/user_profile.jpg'),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Top Blonde User Profile Photo
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.38,
            child: Image.asset(
              'assets/images/user_profile.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Floating White Profile Details Sheet
          Positioned.fill(
            top: size.height * 0.32,
            child: Container(
              padding: const EdgeInsets.all(20.0),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32.0)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // Profile Header Card (Name, Sign Out Button, Email, Phone)
                    Container(
                      padding: const EdgeInsets.all(16),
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Obx(() => Text(
                                    controller.userName.value,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.black,
                                    ),
                                  )),

                              // Sign Out Button
                              OutlinedButton.icon(
                                onPressed: controller.signOut,
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: AppColors.red),
                                  foregroundColor: AppColors.red,
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                icon: const Icon(Icons.logout, size: 14, color: AppColors.red),
                                label: const Text(
                                  'Sign out',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.red,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          // Email
                          Row(
                            children: [
                              const Icon(Icons.email_outlined, size: 16, color: AppColors.mutedBlue),
                              const SizedBox(width: 8),
                              Obx(() => Text(
                                    controller.userEmail.value,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: AppColors.mutedBlue,
                                    ),
                                  )),
                            ],
                          ),
                          const SizedBox(height: 6),

                          // Phone
                          Row(
                            children: [
                              const Icon(Icons.phone_outlined, size: 16, color: AppColors.mutedBlue),
                              const SizedBox(width: 8),
                              Obx(() => Text(
                                    controller.userPhone.value,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: AppColors.mutedBlue,
                                    ),
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Menu Options Card List
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          _buildMenuItem(
                            icon: Icons.person_outline,
                            label: 'About me',
                            onTap: () {},
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          _buildMenuItem(
                            icon: Icons.shopping_bag_outlined,
                            label: 'My Orders',
                            onTap: () => Get.toNamed(Routes.cart),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          _buildMenuItem(
                            icon: Icons.location_on_outlined,
                            label: 'My Address',
                            onTap: () {},
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          _buildMenuItem(
                            icon: Icons.pets_outlined,
                            label: 'Add Pet',
                            onTap: () => Get.toNamed(Routes.addPets),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          _buildMenuItem(
                            icon: Icons.devices_other_outlined,
                            label: 'Add Device',
                            onTap: () => Get.toNamed(Routes.addDevice),
                          ),
                        ],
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

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.mutedBlue, size: 20),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, size: 20, color: AppColors.mutedBlue),
      onTap: onTap,
    );
  }
}
