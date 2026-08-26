import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/values/app_colors.dart';
import '../../home/views/home_view.dart';
import '../../pet_health/views/pet_health_view.dart';
import '../../profile/views/user_profile_view.dart';
import '../../shop/views/shop_view.dart';
import '../../track/views/track_view.dart';
import '../controllers/main_nav_controller.dart';

class MainNavView extends GetView<MainNavController> {
  const MainNavView({super.key});

  static final List<Widget> _pages = [
    const HomeView(),
    const PetHealthView(),
    const TrackView(),
    const ShopView(),
    const UserProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(
            index: controller.currentIndex.value,
            children: _pages,
          )),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: const BoxDecoration(
            color: AppColors.primary,
          ),
          child: BottomNavigationBar(
            currentIndex: controller.currentIndex.value,
            onTap: controller.changePage,
            backgroundColor: AppColors.primary,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppColors.white,
            unselectedItemColor: const Color(0xB2FFFFFF),
            selectedLabelStyle: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              fontFamily: 'Fredoka',
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 10,
              fontFamily: 'Fredoka',
            ),
            items: const [
              BottomNavigationBarStyleItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home_rounded),
                label: 'HOME',
              ),
              BottomNavigationBarStyleItem(
                icon: Icon(Icons.explore_outlined),
                activeIcon: Icon(Icons.explore_rounded),
                label: 'DISCOVER',
              ),
              BottomNavigationBarStyleItem(
                icon: Icon(Icons.location_on_outlined),
                activeIcon: Icon(Icons.location_on_rounded),
                label: 'EXPLORE',
              ),
              BottomNavigationBarStyleItem(
                icon: Icon(Icons.shopping_bag_outlined),
                activeIcon: Icon(Icons.shopping_bag_rounded),
                label: 'MANAGE',
              ),
              BottomNavigationBarStyleItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person_rounded),
                label: 'PROFILE',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomNavigationBarStyleItem extends BottomNavigationBarItem {
  const BottomNavigationBarStyleItem({
    required super.icon,
    required super.activeIcon,
    required super.label,
  });
}
