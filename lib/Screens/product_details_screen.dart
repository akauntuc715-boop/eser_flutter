import 'package:eser/controller/cart_controller.dart';
import 'package:eser/controller/fav_controller.dart';
import 'package:flutter/material.dart';
import 'package:eser/model/product_model.dart';
import 'package:get/get.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FavouriteController favouriteController = Get.find<FavouriteController>();
    final ProductModel product = Get.arguments;

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "details_title".tr,
          style: theme.appBarTheme.titleTextStyle?.copyWith(fontSize: 18),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new,
              color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
        actions: [
          Obx(() {
            final bool isFav = favouriteController.isFavourite(product);
            return IconButton(
              onPressed: () => favouriteController.toggleFavourite(product),
              icon: Icon(
                isFav ? Icons.favorite : Icons.favorite_outline,
                color: isFav ? Colors.red : (isDark ? Colors.white : Colors.black),
              ),
            );
          }),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isTablet = constraints.maxWidth > 600;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Container(
                    height: isTablet ? 500 : MediaQuery.of(context).size.height * 0.45,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: Hero(
                        tag: "product_${product.name}",
                        child: Image.asset(
                          product.ImageUrl,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? constraints.maxWidth * 0.1 : 20,
                    vertical: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Üst Kısım: Sadece Ürün İsmi
                      Text(
                        product.name,
                        style: TextStyle(
                          fontSize: isTablet ? 32 : 26,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "${product.price} ",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: isDark ? Colors.white : Colors.black87,
                                  ),
                                ),
                                const TextSpan(
                                  text: "TMT ",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFCA8385),
                                  ),
                                ),
                                const WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: Icon(Icons.star_rounded, color: Colors.amber, size: 26),
                                ),
                                TextSpan(
                                  text: " ${product.rating}",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: isDark ? Colors.white70 : Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          )


                        ],
                      ),

                      const SizedBox(height: 24),
                      Divider(color: isDark ? Colors.white12 : Colors.grey[200]),
                      const SizedBox(height: 24),

                      Text(
                        "description_label".tr,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        product.description,
                        style: TextStyle(
                          color: isDark ? Colors.white60 : Colors.grey[600],
                          height: 1.6,
                          fontSize: isTablet ? 18 : 15,
                        ),
                      ),
                      const SizedBox(height: 120),
                    ],
                  )
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomAction(context, product),
    );
  }

  Widget _buildBottomAction(BuildContext context, ProductModel product) {
    final CartController cartController = Get.find<CartController>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade200)),
      ),
      child: SafeArea(
        child: ElevatedButton(
          onPressed: () {
            _showAddToCartDialog(context, product, cartController);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: isDark ? const Color(0xFFCA8385) : const Color(0xFF333333),
            minimumSize: const Size(double.infinity, 60),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            elevation: 0,
          ),
          child:  Text(
            "add_to_cart".tr,
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  void _showAddToCartDialog(BuildContext context, ProductModel product, CartController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Get.defaultDialog(
      title:"confirm_add_title".tr,
      middleText: "confirm_add_body".trParams({'name': product.name}),
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      titleStyle: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
      middleTextStyle: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
      radius: 15,
      textCancel: "no".tr,
      textConfirm: "yes".tr,
      confirmTextColor: Colors.white,
      cancelTextColor: const Color(0xFFCA8385),
      buttonColor: const Color(0xFFCA8385),
      onConfirm: () {
        controller.addToCart(product);
        Get.back();
        Get.snackbar(
          "success".tr,
          "added_to_cart_msg".tr,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green.withOpacity(0.4),
          colorText: Colors.white,
        );
      },
    );
  }
}