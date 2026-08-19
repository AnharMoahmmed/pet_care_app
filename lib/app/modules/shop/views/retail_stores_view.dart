import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/app/core/values/app_colors.dart';

class RetailStoresView extends StatelessWidget {
  const RetailStoresView({super.key});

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
          'Find Retail Stores',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner_rounded, color: AppColors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          // Map Background Painter
          Positioned.fill(
            child: Container(
              color: const Color(0xFFE8F2E6),
              child: CustomPaint(
                painter: StoreMapPainter(),
              ),
            ),
          ),

          // Shopping Bag Store Markers on Map
          Positioned(
            top: 140,
            left: 60,
            child: _buildStoreMarker(AppColors.red),
          ),
          Positioned(
            top: 200,
            left: 170,
            child: _buildStoreMarker(AppColors.mutedBlue),
          ),
          Positioned(
            top: 290,
            left: 100,
            child: _buildStoreMarker(AppColors.accent),
          ),
          Positioned(
            top: 360,
            left: 150,
            child: _buildStoreMarker(AppColors.primary, isSelected: true),
          ),
          Positioned(
            top: 400,
            right: 50,
            child: _buildStoreMarker(AppColors.red),
          ),
          Positioned(
            top: 470,
            left: 210,
            child: _buildStoreMarker(AppColors.yellow),
          ),

          // Bottom Store Detail Card
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.all(16.0),
              padding: const EdgeInsets.all(18.0),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1F000000),
                    blurRadius: 16,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Keells Pet Foods',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                      Row(
                        children: const [
                          Text(
                            '5.0',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(Icons.star_rounded, color: AppColors.yellow, size: 18),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: const [
                      Icon(Icons.location_on, size: 14, color: AppColors.mutedBlue),
                      SizedBox(width: 4),
                      Text(
                        '700 m away from you',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.mutedBlue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            'Call Now',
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
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoreMarker(Color color, {bool isSelected = false}) {
    return Container(
      padding: EdgeInsets.all(isSelected ? 10 : 8),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x29000000),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Icon(
        Icons.shopping_bag_rounded,
        color: AppColors.white,
        size: isSelected ? 24 : 18,
      ),
    );
  }
}

class StoreMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = AppColors.yellow.withValues(alpha: 0.6)
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path1 = Path()
      ..moveTo(size.width * 0.45, 0)
      ..lineTo(size.width * 0.48, size.height * 0.5)
      ..lineTo(size.width * 0.5, size.height);

    canvas.drawPath(path1, roadPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
