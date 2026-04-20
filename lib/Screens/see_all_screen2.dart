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

    controller.sortedProducts.value = List.from(ProductModel.allProducts);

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
            onPressed: () => _showSortDialog(context, controller),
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

  void _showSortDialog(BuildContext context, NavigationController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Get.dialog(
      AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title:  Text(
          'filter'.tr,
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() => CheckboxListTile(
              title:  Text('low_price'.tr),
              value: controller.isLowestPrice.value,
              activeColor: const Color(0xFFCA8385),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              onChanged: (val) {
                controller.isLowestPrice.value = val!;
                if (val) controller.isHighestRating.value = false;
              },
            )),
            Obx(() => CheckboxListTile(
              title:  Text('star'.tr),
              value: controller.isHighestRating.value,
              activeColor: const Color(0xFFCA8385),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              onChanged: (val) {
                controller.isHighestRating.value = val!;
                if (val) controller.isLowestPrice.value = false;
              },
            )),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFCA8385),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  _applySorting(controller);
                  Get.back();
                },
                child:  Text('select'.tr,
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }

  void _applySorting(NavigationController controller) {
    if (controller.isLowestPrice.value) {
      controller.sortedProducts.sort((a, b) => a.price.compareTo(b.price));
    } else if (controller.isHighestRating.value) {
      controller.sortedProducts.sort((a, b) => b.rating.compareTo(a.rating));
    } else {
      controller.sortedProducts.value = List.from(ProductModel.allProducts);
    }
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