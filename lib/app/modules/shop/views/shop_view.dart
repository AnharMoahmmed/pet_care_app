import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care/app/core/values/app_colors.dart';
import 'package:pet_care/app/data/models/product_model.dart';
import 'package:pet_care/app/routes/app_routes.dart';
import '../controllers/shop_controller.dart';
import 'retail_stores_view.dart';

class ShopView extends GetView<ShopController> {
  const ShopView({super.key});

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
          'Shop',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.white),
            onPressed: () => Get.toNamed(Routes.cart),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Input Field
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search keywords...',
                  prefixIcon: const Icon(Icons.search, color: AppColors.mutedBlue),
                  fillColor: AppColors.white,
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Dynamic Category Chips (Food, Vet Service, Accessories, IOT Devices)
              Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildCategoryChip(
                        icon: Icons.kebab_dining_rounded,
                        label: 'Food',
                        categoryKey: 'Food',
                      ),
                      _buildCategoryChip(
                        icon: Icons.medical_services_outlined,
                        label: 'Vet Service',
                        categoryKey: 'Vet Service',
                      ),
                      _buildCategoryChip(
                        icon: Icons.pets_outlined,
                        label: 'Accessories',
                        categoryKey: 'Accessories',
                      ),
                      _buildCategoryChip(
                        icon: Icons.devices_other_outlined,
                        label: 'IOT Devices',
                        categoryKey: 'IOT Devices',
                      ),
                    ],
                  )),
              const SizedBox(height: 24),

              // Section Header: Recommended Title + Check Retail Stores Button
              Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _getRecommendedTitle(controller.selectedCategory.value),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => Get.to(() => const RetailStoresView()),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Check Retail Stores',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  )),
              const SizedBox(height: 12),

              // Recommended Products Grid
              Obx(() {
                final prods = controller.filteredProducts;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.72,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: prods.length,
                  itemBuilder: (context, index) {
                    final product = prods[index];
                    return _buildProductGridCard(product);
                  },
                );
              }),
              const SizedBox(height: 24),

              // Top Brands Section
              const Text(
                'Top Brands',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 12),
              Obx(() => SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _getBrandChips(controller.selectedCategory.value),
                    ),
                  )),
              const SizedBox(height: 24),

              // Top Selling Section
              Obx(() => Text(
                    'Top Selling ${_getCategoryShortLabel(controller.selectedCategory.value)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  )),
              const SizedBox(height: 12),
              Obx(() {
                final prods = controller.filteredProducts;
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: prods.length,
                  itemBuilder: (context, index) {
                    final product = prods[index];
                    return _buildTopSellingTile(product);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip({
    required IconData icon,
    required String label,
    required String categoryKey,
  }) {
    final isSelected = controller.selectedCategory.value == categoryKey;
    return GestureDetector(
      onTap: () => controller.selectCategory(categoryKey),
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
                width: 1.5,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : [],
            ),
            child: Icon(
              icon,
              color: isSelected ? AppColors.white : AppColors.black,
              size: 24,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? AppColors.primary : AppColors.mutedBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGridCard(ProductModel product) {
    return GestureDetector(
      onTap: () => Get.toNamed(Routes.productDetails, arguments: product),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    product.imageUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.pets, size: 40, color: AppColors.primary),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),

            // Price
            Text(
              'Rs ${product.price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 2),

            // Name
            Text(
              product.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 8),

            // Add to Cart Button
            SizedBox(
              width: double.infinity,
              height: 32,
              child: OutlinedButton(
                onPressed: () => controller.addToCart(product),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.zero,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.shopping_bag_outlined, size: 14, color: AppColors.black),
                    SizedBox(width: 4),
                    Text(
                      'Add to cart',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopSellingTile(ProductModel product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Image.asset(
            product.imageUrl,
            width: 44,
            height: 44,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.pets, size: 24, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.brand,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.mutedBlue,
                  ),
                ),
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                Text(
                  'Rs ${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.shopping_bag_outlined, size: 18, color: AppColors.primary),
            ),
            onPressed: () => controller.addToCart(product),
          ),
        ],
      ),
    );
  }

  String _getRecommendedTitle(String category) {
    switch (category) {
      case 'Accessories':
        return 'Recommended Accessories';
      case 'IOT Devices':
        return 'Recommended Accessories'; // Matches Photo Title for IOT screen
      case 'Vet Service':
        return 'Recommended Products';
      default:
        return 'Recommended Food';
    }
  }

  String _getCategoryShortLabel(String category) {
    switch (category) {
      case 'Accessories':
        return 'Accessories';
      case 'IOT Devices':
        return 'Accessories';
      case 'Vet Service':
        return 'Accessories';
      default:
        return '';
    }
  }

  List<Widget> _getBrandChips(String category) {
    if (category == 'Accessories') {
      return [
        _buildBrandChip('Rewlala', AppColors.mutedBlue),
        const SizedBox(width: 8),
        _buildBrandChip('RUFFWEAR', AppColors.black),
        const SizedBox(width: 8),
        _buildBrandChip('Fenwick', AppColors.primary),
      ];
    } else if (category == 'IOT Devices') {
      return [
        _buildBrandChip('Fi', AppColors.yellow),
        const SizedBox(width: 8),
        _buildBrandChip('Petcube', AppColors.primary),
        const SizedBox(width: 8),
        _buildBrandChip('Dogness', AppColors.mutedBlue),
      ];
    } else if (category == 'Vet Service') {
      return [
        _buildBrandChip('NexGard', AppColors.primary),
        const SizedBox(width: 8),
        _buildBrandChip('Frontline', AppColors.red),
        const SizedBox(width: 8),
        _buildBrandChip('Vetzyne', AppColors.yellow),
      ];
    }
    return [
      _buildBrandChip('Royal Canin', AppColors.mutedBlue),
      const SizedBox(width: 8),
      _buildBrandChip('Josera', AppColors.yellow),
      const SizedBox(width: 8),
      _buildBrandChip('HAPi', AppColors.primary),
      const SizedBox(width: 8),
      _buildBrandChip('Pedigree', AppColors.red),
    ];
  }

  Widget _buildBrandChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}
