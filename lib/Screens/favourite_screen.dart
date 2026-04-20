import 'package:eser/controller/cart_controller.dart';
import 'package:eser/controller/fav_controller.dart';
import 'package:eser/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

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
      ),
      body: Column(
        children: [
          Divider(
            color: isDark ? Colors.white10 : Colors.grey[300],
            thickness: 0.5,
            height: 1,
          ),
          Expanded(
            child: Obx(() {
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

  Widget _buildResponsiveGrid(BuildContext context, FavouriteController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 950 ? 3 : (constraints.maxWidth > 600 ? 2 : 1);

        double horizontalPadding = constraints.maxWidth > 1200
            ? constraints.maxWidth * 0.1
            : 16.0;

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
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.shade100,
        ),
        boxShadow: isDark ? [] : [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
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
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: isDark ? Colors.white : Colors.black,
                        ),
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
                    Text(
                      "${product.price} TMT",
                      style: const TextStyle(
                        color: Color(0xFFCA8385),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.star, size: 15, color: Colors.orange),
                    const SizedBox(width: 2),
                    Text(
                      product.rating.toString(),
                      style: TextStyle(
                          fontSize: 14,
                          color: isDark ? Colors.white60 : Colors.grey
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () {
                    _showAddToCartDialog(context, product, cartController);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? Colors.white.withOpacity(0.1) : Colors.white,
                    foregroundColor: isDark ? Colors.white : Colors.black,
                    side: BorderSide(
                        color: isDark ? Colors.white24 : Colors.grey.shade300,
                        width: 1
                    ),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.shopping_bag_outlined, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        "add_to_cart_btn".tr,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                      ),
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

  void _showAddToCartDialog(BuildContext context, ProductModel product, CartController cartController) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Get.defaultDialog(
      title: "confirm_add_title".tr,
      middleText: "confirm_add_cart_body".trParams({'name': product.name}),
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      titleStyle: TextStyle(color: isDark ? Colors.white : Colors.black),
      middleTextStyle: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
      radius: 20,
      textCancel: "no".tr,
      textConfirm: "yes".tr,
      confirmTextColor: Colors.white,
      cancelTextColor: const Color(0xFFCA8385),
      buttonColor: const Color(0xFFCA8385),
      onConfirm: () {
        Get.back();
        cartController.addToCart(product);
        Get.snackbar(
          "success".tr,
          "added_to_cart_msg".tr,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green.withOpacity(0.8),
          colorText: Colors.white,
          margin: const EdgeInsets.all(15),
          borderRadius: 15,
          duration: const Duration(seconds: 2),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
              Icons.favorite_border_rounded,
              size: 80,
              color: isDark ? Colors.white12 : Colors.grey[200]
          ),
          const SizedBox(height: 16),
          Text(
            "empty_fav_msg".tr,
            style: TextStyle(
                fontSize: 18,
                color: isDark ? Colors.white54 : Colors.grey,
                fontWeight: FontWeight.w500
            ),
          ),
        ],
      ),
    );
  }
}