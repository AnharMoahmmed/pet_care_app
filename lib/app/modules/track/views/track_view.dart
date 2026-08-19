import 'package:flutter/material.dart';
import '../../../core/values/app_colors.dart';

class TrackView extends StatelessWidget {
  const TrackView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        leading: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.white, size: 20),
        title: const Text(
          'Track Your Pet',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: AppColors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          // Map Graphic Container Mockup
          Positioned.fill(
            child: Container(
              color: const Color(0xFFE8F2E6),
              child: CustomPaint(
                painter: MapPainter(),
              ),
            ),
          ),

          // Map Pins for Pets
          Positioned(
            top: 220,
            left: 140,
            child: _buildMapPin(
              imageUrl: 'assets/images/border_collie.jpg',
              name: 'Bella',
              isSelected: true,
            ),
          ),
          Positioned(
            top: 130,
            left: 70,
            child: _buildMapPin(
              imageUrl: 'assets/images/splash_1.jpg',
              name: 'Milo',
              isSelected: false,
            ),
          ),
          Positioned(
            top: 180,
            right: 80,
            child: _buildMapPin(
              imageUrl: 'assets/images/splash_2.jpg',
              name: 'Luna',
              isSelected: false,
            ),
          ),

          // Bottom Sheet Pet Tracking Info Card
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.all(16.0),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1A000000),
                    blurRadius: 16,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      // Pet Avatar
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          'assets/images/border_collie.jpg',
                          width: 54,
                          height: 54,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Name & Distance
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Text(
                                  'Bella',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.black,
                                  ),
                                ),
                                const Text(
                                  ' - Border Collie',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: AppColors.red.withValues(alpha: 0.15),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.favorite_rounded,
                                    color: AppColors.red,
                                    size: 16,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: const [
                                Icon(Icons.location_on, size: 14, color: AppColors.mutedBlue),
                                SizedBox(width: 4),
                                Text(
                                  '1.2 km away from you',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.mutedBlue,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Action Icons & Get Here Button
                  Row(
                    children: [
                      // Status Action Badges
                      _buildActionBadge(Icons.medical_services_rounded, AppColors.red),
                      const SizedBox(width: 8),
                      _buildActionBadge(Icons.kebab_dining_rounded, AppColors.primary),
                      const SizedBox(width: 8),
                      _buildActionBadge(Icons.navigation_rounded, AppColors.mutedBlue),
                      const Spacer(),

                      // Get Here Button
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          children: const [
                            Text(
                              'Get Here',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(Icons.chevron_right, size: 18),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPin({
    required String imageUrl,
    required String name,
    required bool isSelected,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.white,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(
                color: Color(0x29000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: CircleAvatar(
            radius: isSelected ? 24 : 18,
            backgroundImage: AssetImage(imageUrl),
          ),
        ),
        const Icon(
          Icons.arrow_drop_down_rounded,
          color: AppColors.primary,
          size: 24,
        ),
      ],
    );
  }

  Widget _buildActionBadge(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: color, size: 18),
    );
  }
}

// Custom Painter for Map Graphics (Roads & Landmarks)
class MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = AppColors.yellow.withValues(alpha: 0.6)
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final secondaryRoadPaint = Paint()
      ..color = AppColors.white
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;

    final path1 = Path()
      ..moveTo(size.width * 0.4, 0)
      ..lineTo(size.width * 0.42, size.height * 0.5)
      ..lineTo(size.width * 0.45, size.height);

    final path2 = Path()
      ..moveTo(0, size.height * 0.3)
      ..lineTo(size.width, size.height * 0.35);

    final path3 = Path()
      ..moveTo(0, size.height * 0.6)
      ..lineTo(size.width, size.height * 0.58);

    canvas.drawPath(path1, roadPaint);
    canvas.drawPath(path2, secondaryRoadPaint);
    canvas.drawPath(path3, secondaryRoadPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
