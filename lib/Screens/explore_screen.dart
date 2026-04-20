import 'package:eser/Screens/product_details_screen.dart';
import 'package:eser/Screens/product_list_screen.dart';
import 'package:eser/Screens/sort_screen.dart';
import 'package:eser/controller/sort_controller.dart';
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

    final SortController controller = Get.find<SortController>();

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
                  IconButton(
                      onPressed: () async {
                        final result = await Get.to(() => const SortScreen());

                        if (result != null && result is RangeValues) {
                          controller.priceRange.value = result;
                          controller.isFilteredByPrice.value = true;
                        }
                      },
                      icon: Icon(Icons.filter_list_rounded,
                          color: isDark ? Colors.white : Colors.black87)
                  ),
                  Obx(() => (controller.isLowestPrice.value ||
                      controller.isHighestRating.value ||
                      controller.isFilteredByPrice.value)
                      ? IconButton(
                      onPressed: () {
                        controller.isLowestPrice.value = false;
                        controller.isHighestRating.value = false;
                        controller.isFilteredByPrice.value = false;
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
            if (controller.isLowestPrice.value ||
                controller.isHighestRating.value ||
                controller.isFilteredByPrice.value) {
              return _buildFilteredProductGrid(controller);
            }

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

  Widget _buildFilteredProductGrid(SortController controller) {
    List<ProductModel> products = List.from(ProductModel.allProducts);

    if (controller.isFilteredByPrice.value) {
      products = products.where((p) =>
      p.price >= controller.priceRange.value.start &&
          p.price <= controller.priceRange.value.end
      ).toList();
    }

    if (controller.isLowestPrice.value) {
      products.sort((a, b) => a.price.compareTo(b.price));
    } else if (controller.isHighestRating.value) {
      products.sort((a, b) => b.rating.compareTo(a.rating));
    }

    if (products.isEmpty) {
      return Center(
        child: Text(
          "no_product_found".tr,
          style: const TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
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
        return _SimpleProductCard(product: products[index]);
      },
    );
  }
}

class _SimpleProductCard extends StatelessWidget {
  final ProductModel product;
  const _SimpleProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailsScreen(), arguments: product),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDark ? Colors.white10 : Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: isDark ? [] : [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Column(
          children: [
            Expanded(child: Image.asset(product.ImageUrl, fit: BoxFit.contain)),
            const SizedBox(height: 8),
            Text(product.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis
            ),
            Text("${product.price} TMT", style: const TextStyle(color: Color(0xFFCA8385), fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(product.rating.toString()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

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