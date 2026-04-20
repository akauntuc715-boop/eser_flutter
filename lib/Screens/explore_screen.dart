import 'package:eser/Screens/product_details_screen.dart';
import 'package:eser/Screens/product_list_screen.dart';
import 'package:eser/controller/navigation_controller.dart';
import 'package:eser/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final double screenWidth = MediaQuery.of(context).size.width;

    final NavigationController controller = Get.find<NavigationController>();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                backgroundColor: theme.appBarTheme.backgroundColor,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                floating: true,
                pinned: true,
                centerTitle: true,
                automaticallyImplyLeading: false,
                title: Text(
                  "explore_title".tr,
                  style: theme.appBarTheme.titleTextStyle?.copyWith(
                    fontSize: screenWidth > 600 ? 28 : 22,
                  ),
                ),
                actions: [
                  // Süzgüç düwmesi
                  IconButton(
                      onPressed: () => _showSortDialog(context, controller),
                      icon: Icon(Icons.filter_list_rounded,
                          color: isDark ? Colors.white : Colors.black87)
                  ),
                  // Eger süzgüç işjeň bolsa, ony arassalamak üçin düwme
                  Obx(() => (controller.isLowestPrice.value || controller.isHighestRating.value)
                      ? IconButton(
                      onPressed: () {
                        controller.isLowestPrice.value = false;
                        controller.isHighestRating.value = false;
                      },
                      icon: const Icon(Icons.close, color: Colors.red))
                      : const SizedBox.shrink()),
                ],
                bottom: TabBar(
                  labelColor: const Color(0xFFCA8385),
                  unselectedLabelColor: isDark ? Colors.white38 : Colors.grey[600],
                  indicatorColor: const Color(0xFFCA8385),
                  tabs: [
                    Tab(text: "tab_clothes".tr),
                    Tab(text: "tab_cosmetic".tr),
                    Tab(text: "tab_bags".tr),
                  ],
                ),
              ),
            ];
          },
          body: Obx(() {
            // Eger süzgüçleriň biri saýlanan bolsa, harytlar sanawyny görkezýäris
            if (controller.isLowestPrice.value || controller.isHighestRating.value) {
              return _buildFilteredProductGrid(controller);
            }

            // Hiç zat saýlanmadyk bolsa, öňki kategoriýalary görkezýäris
            return TabBarView(
              children: [
                _CategoryGrid(
                  categoryName: "tab_clothes".tr,
                  items: ["cat_dresses".tr, "cat_pants".tr, "cat_sportswear".tr, "cat_shoes".tr, "cat_skirts".tr, "cat_jackets".tr, "cat_socks".tr, "cat_collars".tr, "cat_winter".tr],
                ),
                _CategoryGrid(
                  categoryName: "tab_cosmetic".tr,
                  items: ["cat_perfumes".tr, "cat_creams".tr, "cat_lipsticks".tr],
                ),
                _CategoryGrid(
                  categoryName: "tab_bags".tr,
                  items: ["cat_backpacks".tr, "cat_hardbags".tr, "cat_wallets".tr, "cat_ladybags".tr],
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  // Süzülen harytlaryň sanawy (Kategoriýalaryň ýerine çykýan grid)
  Widget _buildFilteredProductGrid(NavigationController controller) {
    // Ähli harytlary alýarys we tertipleýäris
    List<ProductModel> products = List.from(ProductModel.allProducts);

    if (controller.isLowestPrice.value) {
      products.sort((a, b) => a.price.compareTo(b.price));
    } else if (controller.isHighestRating.value) {
      products.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.7,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        // Öňki buildProductCard-yňyzyň logikasyny bärde ulanyp bilersiňiz
        return _SimpleProductCard(product: product);
      },
    );
  }

  void _showSortDialog(BuildContext context, NavigationController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Get.dialog(
      AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'filter'.tr,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() => CheckboxListTile(
              title: Text('low_price'.tr),
              value: controller.isLowestPrice.value,
              activeColor: const Color(0xFFCA8385),
              onChanged: (val) {
                controller.isLowestPrice.value = val!;
                if (val) controller.isHighestRating.value = false;
              },
            )),
            Obx(() => CheckboxListTile(
              title: Text('star'.tr),
              value: controller.isHighestRating.value,
              activeColor: const Color(0xFFCA8385),
              onChanged: (val) {
                controller.isHighestRating.value = val!;
                if (val) controller.isLowestPrice.value = false;
              },
            )),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFCA8385),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Get.back(),
                child: Text('select'.tr, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// Haryt kartoçkasy (Dizaynyňyza görä gysgaça taýýarlandy)
class _SimpleProductCard extends StatelessWidget {
  final ProductModel product;
  const _SimpleProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailsScreen(), arguments: product),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? Colors.white10 : Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: isDark ? [] : [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Column(
          children: [
            Expanded(child: Image.asset(product.ImageUrl, fit: BoxFit.contain)),
            Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text("${product.price} TMT", style: const TextStyle(color: Color(0xFFCA8385))),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                Text(product.rating.toString()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Öňki _CategoryGrid we beýlekiler şol durşuna galýar...

class _CategoryGrid extends StatelessWidget {
  final String categoryName;
  final List<String> items;

  const _CategoryGrid({required this.categoryName, required this.items});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 700 ? 2 : 1;
        double childAspectRatio = constraints.maxWidth > 700 ? 4.8 : 5.8;

        return GridView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 12,
            crossAxisSpacing: 15,
            childAspectRatio: childAspectRatio,
          ),
          itemBuilder: (context, index) {
            return _buildCategoryItem(context, items[index], isDark);
          },
        );
      },
    );
  }

  Widget _buildCategoryItem(BuildContext context, String title, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey[100]!),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () => Get.to(() => ProductListScreen(categoryName: title)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: isDark ? Colors.white38 : Colors.grey[400]
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}