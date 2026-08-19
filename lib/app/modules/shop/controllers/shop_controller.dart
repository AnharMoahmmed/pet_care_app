import 'package:get/get.dart';
import 'package:pet_care/app/data/models/cart_item_model.dart';
import 'package:pet_care/app/data/models/product_model.dart';

class ShopController extends GetxController {
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxList<CartItemModel> cartItems = <CartItemModel>[].obs;
  final RxInt selectedDetailQuantity = 3.obs;
  final RxString selectedCategory = 'Food'.obs;

  final double shippingCharges = 520.0;

  @override
  void onInit() {
    super.onInit();
    loadProducts();
    initMockCart();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void loadProducts() {
    products.assignAll([
      // --- FOOD CATEGORY ---
      ProductModel(
        id: '1',
        name: 'Josi Dog Master Mix - 900g',
        brand: 'Josera',
        price: 2900.0,
        rating: 4.5,
        reviewCount: 218,
        imageUrl: 'assets/images/josidog_food.jpg',
        category: 'Food',
        recommendedFor: 'Puppy',
        description:
            'Brighten up your pet\'s bowl with the crunchy full-corn and beef-soft kibble in JosiDog MasterMix! Crunchy and flavourful variety for adult dogs of all sizes.',
      ),
      ProductModel(
        id: '2',
        name: 'Pedigree Chicken & Vegs 3kg',
        brand: 'Pedigree',
        price: 5390.0,
        rating: 4.8,
        reviewCount: 154,
        imageUrl: 'assets/images/pedigree_food.jpg',
        category: 'Food',
        recommendedFor: 'Adult',
        description:
            'Pedigree Chicken & Vegetables provides balanced nutrition with high quality protein to build strong muscles.',
      ),
      ProductModel(
        id: '3',
        name: 'BlackHawk Puppy Lamb & Rice 250g',
        brand: 'BlackHawk',
        price: 1850.0,
        rating: 4.6,
        reviewCount: 92,
        imageUrl: 'assets/images/royal_canin_food.jpg',
        category: 'Food',
        recommendedFor: 'Puppy',
        description:
            'Real Australian lamb meal and rice for growing puppies with sensitive stomachs.',
      ),
      ProductModel(
        id: '4',
        name: 'Royal Canin Rottweiler Puppy 1kg',
        brand: 'Royal Canin',
        price: 1950.0,
        rating: 4.9,
        reviewCount: 310,
        imageUrl: 'assets/images/royal_canin_food.jpg',
        category: 'Food',
        recommendedFor: 'Puppy',
        description:
            'Tailor-made nutrition for pure breed Rottweiler puppies up to 18 months old.',
      ),

      // --- ACCESSORIES CATEGORY ---
      ProductModel(
        id: '10',
        name: 'Dog Collar',
        brand: 'Furry',
        price: 1390.0,
        rating: 4.7,
        reviewCount: 142,
        imageUrl: 'assets/images/accessory_collar.jpg',
        category: 'Accessories',
        recommendedFor: 'All Dogs',
        description: 'Durable leather dog collar with heavy-duty metal buckle.',
      ),
      ProductModel(
        id: '11',
        name: 'Warm fleece vest',
        brand: 'Bella',
        price: 1780.0,
        rating: 4.9,
        reviewCount: 89,
        imageUrl: 'assets/images/accessory_collar.jpg',
        category: 'Accessories',
        recommendedFor: 'Small/Medium',
        description: 'Soft thermal fleece vest to keep your pet warm during winter.',
      ),
      ProductModel(
        id: '12',
        name: 'Pet Nail Clipper & Claws Scissors',
        brand: 'Roudy',
        price: 900.0,
        rating: 4.5,
        reviewCount: 67,
        imageUrl: 'assets/images/accessory_collar.jpg',
        category: 'Accessories',
        recommendedFor: 'All Pets',
        description: 'Stainless steel pet claw trimmer with non-slip grip.',
      ),
      ProductModel(
        id: '13',
        name: 'Flea Comb',
        brand: 'Furry',
        price: 285.0,
        rating: 4.6,
        reviewCount: 110,
        imageUrl: 'assets/images/accessory_collar.jpg',
        category: 'Accessories',
        recommendedFor: 'Cats & Dogs',
        description: 'Fine-toothed stainless steel comb for removing fleas and debris.',
      ),

      // --- IOT DEVICES CATEGORY ---
      ProductModel(
        id: '20',
        name: 'Automatic Pet Feeder',
        brand: 'Furry',
        price: 29989.0,
        rating: 4.9,
        reviewCount: 230,
        imageUrl: 'assets/images/iot_feeder.jpg',
        category: 'IOT Devices',
        recommendedFor: 'Smart Home',
        description: 'Smart automatic pet food dispenser with HD camera and app control.',
      ),
      ProductModel(
        id: '21',
        name: 'GPS Pet Tracker',
        brand: 'Bella',
        price: 10580.0,
        rating: 4.8,
        reviewCount: 175,
        imageUrl: 'assets/images/iot_feeder.jpg',
        category: 'IOT Devices',
        recommendedFor: 'Outdoor Dogs',
        description: 'Real-time 24/7 GPS location tracking collar attachment.',
      ),
      ProductModel(
        id: '22',
        name: 'Fi Smart Collar',
        brand: 'Roudy',
        price: 9200.0,
        rating: 4.7,
        reviewCount: 120,
        imageUrl: 'assets/images/iot_feeder.jpg',
        category: 'IOT Devices',
        recommendedFor: 'Fitness Tracking',
        description: 'Waterproof smart collar tracking step activity and sleep quality.',
      ),
      ProductModel(
        id: '23',
        name: 'Petcube Pet Camera',
        brand: 'Furry',
        price: 15965.0,
        rating: 4.9,
        reviewCount: 310,
        imageUrl: 'assets/images/iot_feeder.jpg',
        category: 'IOT Devices',
        recommendedFor: 'Monitoring',
        description: '1080p HD pet monitoring camera with 2-way audio and treat dispenser.',
      ),

      // --- VET ITEMS CATEGORY ---
      ProductModel(
        id: '30',
        name: 'Wet Dog - Flea & Tick Shampoo 210ml',
        brand: 'Furry',
        price: 700.0,
        rating: 4.8,
        reviewCount: 204,
        imageUrl: 'assets/images/vet_shampoo.jpg',
        category: 'Vet Service',
        recommendedFor: 'Flea Control',
        description: 'Medicated soothing shampoo eliminating fleas, ticks, and skin irritation.',
      ),
      ProductModel(
        id: '31',
        name: 'Orondo Spray 250ml',
        brand: 'Bella',
        price: 2800.0,
        rating: 4.6,
        reviewCount: 95,
        imageUrl: 'assets/images/vet_shampoo.jpg',
        category: 'Vet Service',
        recommendedFor: 'Wound Care',
        description: 'Antiseptic healing spray for minor cuts, scrapes, and skin allergies.',
      ),
      ProductModel(
        id: '32',
        name: 'Nexgard - Afoxolaner 136mg',
        brand: 'Roudy',
        price: 3480.0,
        rating: 4.9,
        reviewCount: 420,
        imageUrl: 'assets/images/vet_shampoo.jpg',
        category: 'Vet Service',
        recommendedFor: 'Oral Treatment',
        description: 'Beef-flavored chewable tablet for month-long flea and tick prevention.',
      ),
      ProductModel(
        id: '33',
        name: 'Petro Mange Cream 70g',
        brand: 'Furry',
        price: 650.0,
        rating: 4.7,
        reviewCount: 112,
        imageUrl: 'assets/images/vet_shampoo.jpg',
        category: 'Vet Service',
        recommendedFor: 'Skin Relief',
        description: 'Topical antibacterial cream treating mange and fungal infections.',
      ),
    ]);
  }

  void initMockCart() {
    if (products.length >= 4) {
      cartItems.assignAll([
        CartItemModel(product: products[3], quantity: 3),
        CartItemModel(product: products[0], quantity: 5),
        CartItemModel(product: products[1], quantity: 1),
      ]);
    }
  }

  List<ProductModel> get filteredProducts {
    final cat = selectedCategory.value;
    final list = products.where((p) => p.category == cat).toList();
    if (list.isEmpty) return products;
    return list;
  }

  void addToCart(ProductModel product, {int qty = 1}) {
    final existingIndex = cartItems.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      cartItems[existingIndex].quantity += qty;
      cartItems.refresh();
    } else {
      cartItems.add(CartItemModel(product: product, quantity: qty));
    }
    Get.snackbar(
      'Cart Updated',
      'Added ${product.name} to cart',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void updateQuantity(CartItemModel item, int delta) {
    item.quantity += delta;
    if (item.quantity <= 0) {
      cartItems.remove(item);
    } else {
      cartItems.refresh();
    }
  }

  void removeFromCart(CartItemModel item) {
    cartItems.remove(item);
    Get.snackbar(
      'Item Removed',
      'Removed ${item.product.name} from cart',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  double get subtotal => cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  double get total => subtotal + (cartItems.isEmpty ? 0 : shippingCharges);
}
