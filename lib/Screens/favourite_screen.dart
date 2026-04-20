import 'package:eser/controller/cart_controller.dart';
import 'package:eser/controller/fav_controller.dart';
import 'package:eser/model/product_model.dart';
import 'package:eser/Screens/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  final RxString selectedCategory = 'Ählisi'.obs;
  final List<String> categories = ['Ählisi', 'Promo', 'Soňky harytlar', 'Täze harytlar'];

  @override
  Widget build(BuildContext context) {
    final FavouriteController favController = Get.find<FavouriteController>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'fav_title'.tr,
          style: theme.appBarTheme.titleTextStyle?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              showSearch(
                context: context,
                delegate: FavouriteSearchDelegate(),
              );
            },
            icon: const Icon(Icons.search),
          )
        ],
      ),
      body: Column(
        children: [
          _buildCategoryChips(isDark),

          Divider(
            color: isDark ? Colors.white10 : Colors.grey[300],
            thickness: 0.5,
            height: 1,
          ),

          Expanded(
            child: Obx(() {
              if (selectedCategory.value != 'Ählisi') {
                return _buildNoProductState(context);
              }

              if (favController.favItems.isEmpty) {
                return _buildEmptyState(context);
              } else {
                return _buildResponsiveGrid(context, favController);
              }
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips(bool isDark) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Obx(() {
              bool isSelected = selectedCategory.value == categories[index];
              return ChoiceChip(
                label: Text(categories[index]),
                selected: isSelected,
                onSelected: (bool selected) {
                  if (selected) selectedCategory.value = categories[index];
                },
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black54),
                  fontWeight: FontWeight.w500,
                ),
                backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
                selectedColor: const Color(0xFF333333),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: isSelected ? Colors.transparent : (isDark ? Colors.white10 : Colors.grey.shade300),
                  ),
                ),
                elevation: 0,
                pressElevation: 0,
              );
            }),
          );
        },
      ),
    );
  }

  Widget _buildNoProductState(BuildContext context) {
    return Center(
      child: Text(
        "Haryt ýok",
        style: TextStyle(
          fontSize: 16,
          color: Theme.of(context).brightness == Brightness.dark ? Colors.white38 : Colors.grey,
        ),
      ),
    );
  }

  Widget _buildResponsiveGrid(BuildContext context, FavouriteController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 950 ? 3 : (constraints.maxWidth > 600 ? 2 : 1);
        double horizontalPadding = constraints.maxWidth > 1200 ? constraints.maxWidth * 0.1 : 16.0;

        return GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 16),
          itemCount: controller.favItems.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            mainAxisExtent: 165,
          ),
          itemBuilder: (context, index) {
            final product = controller.favItems[index];
            return _buildFavItemCard(context, product, controller);
          },
        );
      },
    );
  }

  Widget _buildFavItemCard(BuildContext context, ProductModel product, FavouriteController controller) {
    final CartController cartController = Get.find<CartController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade100),
        boxShadow: isDark ? [] : [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        children: [
          Flexible(
            flex: 2,
            child: Container(
              height: double.infinity,
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.03) : Colors.grey[50],
                borderRadius: BorderRadius.circular(15),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Hero(
                    tag: "fav_${product.id}",
                    child: Image.asset(product.ImageUrl, fit: BoxFit.contain)
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Flexible(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        product.name,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: isDark ? Colors.white : Colors.black),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      onPressed: () => controller.toggleFavourite(product),
                      icon: Icon(Icons.close, size: 18, color: isDark ? Colors.white38 : Colors.grey),
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text("${product.price} TMT", style: const TextStyle(color: Color(0xFFCA8385), fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(width: 8),
                    const Icon(Icons.star, size: 15, color: Colors.orange),
                    const SizedBox(width: 2),
                    Text(product.rating.toString(), style: TextStyle(fontSize: 14, color: isDark ? Colors.white60 : Colors.grey)),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => _showAddToCartDialog(context, product, cartController),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? Colors.white.withOpacity(0.1) : Colors.white,
                    foregroundColor: isDark ? Colors.white : Colors.black,
                    side: BorderSide(color: isDark ? Colors.white24 : Colors.grey.shade300),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.shopping_bag_outlined, size: 14),
                      const SizedBox(width: 6),
                      Text("add_to_cart_btn".tr, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border_rounded, size: 80, color: isDark ? Colors.white12 : Colors.grey[200]),
          const SizedBox(height: 16),
          Text("empty_fav_msg".tr, style: TextStyle(fontSize: 18, color: isDark ? Colors.white54 : Colors.grey, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  void _showAddToCartDialog(BuildContext context, ProductModel product, CartController cartController) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Get.defaultDialog(
      title: "confirm_add_title".tr,
      middleText: "confirm_add_cart_body".trParams({'name': product.name}),
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      radius: 20,
      onConfirm: () {
        Get.back();
        cartController.addToCart(product);
      },
    );
  }
}

class FavouriteSearchDelegate extends SearchDelegate {
  final FavouriteController favController = Get.find<FavouriteController>();

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _searchLogic(context);

  @override
  Widget buildSuggestions(BuildContext context) => _searchLogic(context);

  Widget _searchLogic(BuildContext context) {
    if (query.isEmpty) {
      return const Center(child: Text("Harydyn adyny yazyn"));
    }

    final results = favController.favItems
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    if (results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 80, color: Colors.grey),
            const SizedBox(height: 16),
            Text("no_product_found".tr,
                style: const TextStyle(color: Colors.grey, fontSize: 18)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final product = results[index];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          leading: Hero(
            tag: "fav_${product.id}",
            child: Image.asset(product.ImageUrl, width: 50, fit: BoxFit.contain),
          ),
          title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text("${product.price} TMT", style: const TextStyle(color: Color(0xFFCA8385))),
          onTap: () {
            close(context, null);
            Get.to(() => ProductDetailsScreen(), arguments: product);
          },
        );
      },
    );
  }
}