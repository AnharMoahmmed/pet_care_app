import 'package:flutter/material.dart';
import '../../../core/values/app_colors.dart';

class PetProfileView extends StatelessWidget {
  const PetProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Top Dog Photo (Bella - Border Collie)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.38,
            child: Image.asset(
              'assets/images/border_collie.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Floating White Profile Card
          Positioned.fill(
            top: size.height * 0.32,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32.0)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header: Name, Breed, Location Badge
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Bella',
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Border Collie',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.red.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.favorite_rounded,
                            color: AppColors.red,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Section: About Bella
                    Row(
                      children: const [
                        Icon(Icons.pets, size: 18, color: AppColors.black),
                        SizedBox(width: 8),
                        Text(
                          'About Bella',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Stats Pill Chips Row
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildStatChip('Age', '1y 4m 9d'),
                          const SizedBox(width: 8),
                          _buildStatChip('Weight', '7.5 kg'),
                          const SizedBox(width: 8),
                          _buildStatChip('Height', '54 cm'),
                          const SizedBox(width: 8),
                          _buildStatChip('Color', 'Black'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Description text
                    const Text(
                      'My first dog which was gifted by my mother for my 20th birthday.',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.mutedBlue,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Section: Bella's Status
                    Row(
                      children: const [
                        Icon(Icons.assignment_outlined, size: 18, color: AppColors.black),
                        SizedBox(width: 8),
                        Text(
                          "Bella's Status",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Status Cards
                    _buildStatusCard(
                      icon: Icons.favorite_rounded,
                      iconBg: AppColors.red.withValues(alpha: 0.15),
                      iconColor: AppColors.red,
                      title: 'Health',
                      subtitle: 'Abnormal (last checkup: 3days ago)',
                      buttonText: 'Contact vet >',
                      buttonColor: AppColors.red,
                    ),
                    const SizedBox(height: 12),
                    _buildStatusCard(
                      icon: Icons.restaurant_rounded,
                      iconBg: AppColors.primary.withValues(alpha: 0.15),
                      iconColor: AppColors.primary,
                      title: 'Food',
                      subtitle: 'Hungry (last fed: 2h ago)',
                      buttonText: 'Check food >',
                      buttonColor: AppColors.primary,
                    ),
                    const SizedBox(height: 12),
                    _buildStatusCard(
                      icon: Icons.sentiment_satisfied_alt_rounded,
                      iconBg: AppColors.red.withValues(alpha: 0.15),
                      iconColor: AppColors.red,
                      title: 'Mood',
                      subtitle: 'Normal',
                      buttonText: 'Whistle >',
                      buttonColor: AppColors.red,
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.mutedBlue,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String buttonText,
    required Color buttonColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.mutedBlue,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonColor,
              foregroundColor: AppColors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              buttonText,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
