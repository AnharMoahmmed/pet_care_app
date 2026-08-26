import 'package:get/get.dart';

import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/main_nav/bindings/main_nav_binding.dart';
import '../modules/main_nav/views/main_nav_view.dart';
import '../modules/notifications/bindings/notifications_binding.dart';
import '../modules/notifications/views/notifications_view.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/views/onboarding_view.dart';
import '../modules/pet_details/bindings/pet_details_binding.dart';
import '../modules/pet_details/views/pet_details_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/add_device_view.dart';
import '../modules/profile/views/add_pets_view.dart';
import '../modules/profile/views/user_profile_view.dart';
import '../modules/reviews/bindings/reviews_binding.dart';
import '../modules/reviews/views/add_review_view.dart';
import '../modules/reviews/views/reviews_view.dart';
import '../modules/services/bindings/services_binding.dart';
import '../modules/services/views/book_appointment_view.dart';
import '../modules/services/views/provider_details_view.dart';
import '../modules/services/views/services_view.dart';
import '../modules/shop/bindings/shop_binding.dart';
import '../modules/shop/views/cart_view.dart';
import '../modules/shop/views/product_details_view.dart';
import '../modules/shop/views/retail_stores_view.dart';
import '../modules/shop/views/shop_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.onboarding;

  static final routes = [
    GetPage(
      name: Paths.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Paths.home,
      page: () => const MainNavView(),
      binding: MainNavBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Paths.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.petDetails,
      page: () => const PetDetailsView(),
      binding: PetDetailsBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.shop,
      page: () => const ShopView(),
      binding: ShopBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.productDetails,
      page: () => const ProductDetailsView(),
      binding: ShopBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.cart,
      page: () => const CartView(),
      binding: ShopBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.retailStores,
      page: () => const RetailStoresView(),
      binding: ShopBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.services,
      page: () => const ServicesView(),
      binding: ServicesBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.providerDetails,
      page: () => const ProviderDetailsView(),
      binding: ServicesBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.bookAppointment,
      page: () => const BookAppointmentView(),
      binding: ServicesBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.reviews,
      page: () => const ReviewsView(),
      binding: ReviewsBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.addReview,
      page: () => const AddReviewView(),
      binding: ReviewsBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.notifications,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.userProfile,
      page: () => const UserProfileView(),
      binding: ProfileBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.addDevice,
      page: () => const AddDeviceView(),
      binding: ProfileBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage(
      name: Paths.addPets,
      page: () => const AddPetsView(),
      binding: ProfileBinding(),
      transition: Transition.rightToLeftWithFade,
    ),
  ];
}
