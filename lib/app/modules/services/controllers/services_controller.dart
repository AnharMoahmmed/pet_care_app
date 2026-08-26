import 'package:get/get.dart';
import 'package:pet_care/app/data/models/service_provider_model.dart';

class ServicesController extends GetxController {
  final RxString selectedCategory = 'Veterinary'.obs;
  final RxList<ServiceProviderModel> providers = <ServiceProviderModel>[].obs;
  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final RxString selectedTimeSlot = '11:30'.obs;

  final List<String> timeSlots = [
    '9:30',
    '10:30',
    '11:30',
    '3:30',
    '4:30',
    '5:30',
  ];

  @override
  void onInit() {
    super.onInit();
    loadProviders();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void selectTimeSlot(String slot) {
    selectedTimeSlot.value = slot;
  }

  void loadProviders() {
    providers.assignAll([
      // --- VETERINARY ---
      ServiceProviderModel(
        id: '1',
        name: 'Dr. Nambuvaan',
        title: 'Bachelor of Veterinary Science',
        category: 'Veterinary',
        rating: 5.0,
        reviewCount: 100,
        distance: '2.4 km',
        price: '100\$ LKR',
        hours: 'Monday - Friday: 9:00am - 7:00pm',
        imageUrl: 'assets/images/vet_doctor.jpg',
        description:
            'Dr. Nambuvaan is one of the most celebrated and experienced veterinarians with 12+ years of animal health care expertise. Specializing in pet health, rabies vaccinations, and general wellness checkups.',
        isRecommended: true,
        recommendedFor: 'Rabies',
      ),
      ServiceProviderModel(
        id: '2',
        name: 'Dr. Sambuvaan',
        title: 'Senior Veterinary Surgeon',
        category: 'Veterinary',
        rating: 5.0,
        reviewCount: 120,
        distance: '3.1 km',
        price: '120\$ LKR',
        hours: 'Monday - Friday: 9:00am - 6:00pm',
        imageUrl: 'assets/images/vet_doctor.jpg',
        description: 'Expert in small animal emergency surgery, diagnostics, and dental care.',
      ),

      // --- GROOMING ---
      ServiceProviderModel(
        id: '10',
        name: 'Comb and Collar',
        title: 'Premium Pet Salon',
        category: 'Grooming',
        rating: 5.0,
        reviewCount: 150,
        distance: '2.0 km',
        price: '150\$ LKR',
        hours: 'Monday - Friday: 9:00am - 5:00pm',
        imageUrl: 'assets/images/accessory_collar.jpg',
        description: 'Full-service grooming salon offering bath, hair trim, claw styling, and fur massage.',
      ),
      ServiceProviderModel(
        id: '11',
        name: 'Cosmo Dog Cares',
        title: 'Grooming & Spa Center',
        category: 'Grooming',
        rating: 5.0,
        reviewCount: 110,
        distance: '3.5 km',
        price: '125\$ LKR',
        hours: 'Monday - Saturday: 9:00am - 6:00pm',
        imageUrl: 'assets/images/accessory_collar.jpg',
        description: 'Specialized dog washing, flea dip treatments, and de-shedding spa packages.',
      ),
      ServiceProviderModel(
        id: '12',
        name: 'Dirty Paws Dog Spa',
        title: 'Luxury Spa Room',
        category: 'Grooming',
        rating: 5.0,
        reviewCount: 200,
        distance: '1.5 km',
        price: '160\$ LKR',
        hours: 'Monday - Sunday: 8:30am - 6:30pm',
        imageUrl: 'assets/images/accessory_collar.jpg',
        description: 'High-end organic shampoo wash, blueberry facial, and nail grinding.',
        isRecommended: true,
      ),

      // --- BOARDING ---
      ServiceProviderModel(
        id: '20',
        name: 'Tails of the city',
        title: 'Luxury Dog Boarding',
        category: 'Boarding',
        rating: 5.0,
        reviewCount: 180,
        distance: '1.8 km',
        price: '180\$ LKR',
        hours: '24/7 Overnight Stay',
        imageUrl: 'assets/images/border_collie.jpg',
        description: 'Climate-controlled private suites, outdoor play areas, and live camera feed for owners.',
      ),
      ServiceProviderModel(
        id: '21',
        name: 'Cutie Paws',
        title: 'Daycare & Boarding Lodge',
        category: 'Boarding',
        rating: 5.0,
        reviewCount: 150,
        distance: '3.0 km',
        price: '135\$ LKR',
        hours: '24/7 Care & Support',
        imageUrl: 'assets/images/splash_2.jpg',
        description: 'Spacious play yards, social group activities, and customized feeding routines.',
      ),
      ServiceProviderModel(
        id: '22',
        name: 'Silver Paw Lodge',
        title: 'Resort & Pet Hotel',
        category: 'Boarding',
        rating: 5.0,
        reviewCount: 220,
        distance: '2.2 km',
        price: '200\$ LKR',
        hours: '24/7 Premium Service',
        imageUrl: 'assets/images/splash_3.jpg',
        description: '5-star pet resort with swimming pool, agility courses, and night checkups.',
        isRecommended: true,
      ),
    ]);
  }

  List<ServiceProviderModel> get nearbyProviders {
    return providers.where((p) => p.category == selectedCategory.value).toList();
  }

  List<ServiceProviderModel> get recommendedProviders {
    return providers
        .where((p) => p.category == selectedCategory.value && p.isRecommended)
        .toList();
  }
}
