import 'package:eser/Screens/product_details_screen.dart';
import 'package:eser/controller/navigation_controller.dart';
import 'package:flutter/material.dart';
import 'package:eser/model/product_model.dart';
import 'package:get/get.dart';

class SeeAllScreen2 extends StatelessWidget {
  const SeeAllScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final NavigationController controller = Get.find<NavigationController>();

    // Ekran ilk açıldığında listeyi doldur
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.sortedProducts.value = List.from(ProductModel.allProducts);
    });

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'for_you_section'.tr,
          style: theme.appBarTheme.titleTextStyle?.copyWith(fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new,
              color: isDark ? Colors.white : Colors.black,
              size: 20),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            // DÜZELTİLEN YER: Fonksiyon adı _showSortBottomSheet olarak güncellendi
            onPressed: () => _showSortBottomSheet(context, controller),
            icon: Icon(Icons.filter_list_rounded,
                color: isDark ? Colors.white : Colors.black),
          )
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
          double aspectRatio = constraints.maxWidth > 400 ? 0.75 : 0.68;

          return Obx(() {
            final list = controller.sortedProducts;

            if (list.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            return GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: list.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: aspectRatio,
              ),
              itemBuilder: (context, index) {
                return _buildProductCard(context, list[index]);
              },
            );
          });
        },
      ),
    );
  }

  void _showSortBottomSheet(BuildContext context, NavigationController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const Color primaryColor = Color(0xFFCA8385);

    Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'sort_title'.tr,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ),
            Divider(color: isDark ? Colors.white10 : Colors.grey[100], height: 1),

            Obx(() => _buildSortOption(
              context,
              title: 'low_price'.tr,
              isSelected: controller.isLowestPrice.value,
              onTap: () {
                controller.isLowestPrice.value = true;
                controller.isHighestRating.value = false;
                _applySorting(controller); // Sıralamayı uygula
                Get.back();
              },
            )),

            Obx(() => _buildSortOption(
              context,
              title: 'star'.tr,
              isSelected: controller.isHighestRating.value,
              onTap: () {
                controller.isHighestRating.value = true;
                controller.isLowestPrice.value = false;
                _applySorting(controller); // Sıralamayı uygula
                Get.back();
              },
            )),
            const SizedBox(height: 30),
          ],
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  Widget _buildSortOption(BuildContext context,
      {required String title, required bool isSelected, required VoidCallback onTap}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const Color primaryColor = Color(0xFFCA8385);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                border: isSelected ? null : Border.all(color: Colors.grey.shade300, width: 1.5),
                color: isSelected ? primaryColor : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  void _applySorting(NavigationController controller) {
    // Listeyi kopyalayarak sıralama yapıyoruz ki Rx tetiklensin
    var list = List<ProductModel>.from(ProductModel.allProducts);

    if (controller.isLowestPrice.value) {
      list.sort((a, b) => a.price.compareTo(b.price));
    } else if (controller.isHighestRating.value) {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    }

    controller.sortedProducts.value = list;
  }

  Widget _buildProductCard(BuildContext context, ProductModel product) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailsScreen(), arguments: product),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isDark ? [] : [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Hero(
                    tag: "foryou_${product.name}",
                    child: Image.asset(
                      product.ImageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image_outlined, color: Colors.grey, size: 40),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: isDark ? Colors.white : const Color(0xFF333333),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${product.price} TMT",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xFFCA8385),
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                          const SizedBox(width: 2),
                          Text(
                            product.rating.toString(),
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white70 : Colors.black87
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}