import 'package:eser/Screens/buy_otp_screen.dart';
import 'package:eser/Screens/payment_method.dart';
import 'package:eser/Screens/product_details_screen.dart';
import 'package:eser/controller/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/product_model.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
            'cart_title'.tr,
            style: theme.appBarTheme.titleTextStyle?.copyWith(fontSize: 20)
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              showSearch(
                context: context,
                delegate: ProductSearchDelegate(),
              );
            },
            icon: const Icon(Icons.search),
          )
        ],
      ),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return _buildEmptyCart(context);
        } else {
          return _buildResponsiveCartList(context, cartController);
        }
      }),
      bottomNavigationBar: Obx(() =>
      cartController.cartItems.isNotEmpty
          ? _buildCheckoutSection(context, cartController)
          : const SizedBox.shrink()
      ),
    );
  }

  Widget _buildResponsiveCartList(BuildContext context, CartController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 700 ? 2 : 1;

        return GridView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: controller.cartItems.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            mainAxisExtent: 150,
          ),
          itemBuilder: (context, index) {
            return _buildCartItem(context, controller.cartItems[index], controller);
          },
        );
      },
    );
  }

  Widget _buildCartItem(BuildContext context, ProductModel product, CartController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade100),
        boxShadow: isDark ? [] : [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 15,
              offset: const Offset(0, 5)
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 100,
            height: double.infinity,
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
              borderRadius: BorderRadius.circular(15),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Hero(
                  tag: "cart_${product.id}",
                  child: Image.asset(product.ImageUrl, fit: BoxFit.contain)
              ),
            ),
          ),
          const SizedBox(width: 15),

          Expanded(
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
                            fontSize: 16,
                            color: isDark ? Colors.white : Colors.black87
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.more_vert, color: isDark ? Colors.white70 : Colors.black54, size: 22),
                      onPressed: () => _showItemOptions(context, product, controller),
                    ),
                  ],
                ),
                Text(
                  "${product.price} TMT",
                  style: const TextStyle(
                      color: Color(0xFFCA8385),
                      fontWeight: FontWeight.bold,
                      fontSize: 15
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    _qtyBtn(context, Icons.remove, () {
                      controller.decreaseQuantity(product);
                    }),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Obx(() {
                        final count = controller.itemCounts[product] ?? 1;
                        return Text(
                            "$count",
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                        );
                      }),
                    ),

                    _qtyBtn(context, Icons.add, () {
                      controller.addToCart(product);
                    }),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  void _showItemOptions(BuildContext context, ProductModel product, CartController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
              title: Text('remove_item'.tr, style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600)),
              onTap: () {
                Get.back();
                _showDeleteConfirm(context, product, controller);
              },
            ),
            ListTile(
              leading: Icon(Icons.close, color: isDark ? Colors.white70 : Colors.black54),
              title: Text('cancel'.tr),
              onTap: () => Get.back(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckoutSection(BuildContext context, CartController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
      decoration: BoxDecoration(
        color: isDark ? theme.scaffoldBackgroundColor : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        border: Border(top: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade100)),
        boxShadow: isDark ? [] : [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -5)),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Icon(Icons.confirmation_number_outlined, color: Colors.grey, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "promo_code_hint".tr,
                        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text("add_button".tr, style: const TextStyle(color: Color(0xFFCA8385), fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Text(
                  'delivery'.tr,
                  style: TextStyle(fontSize: 16, color: isDark ? Colors.white70 : Colors.grey[600]),
                ),
                const Spacer(),
                Text(
                  "free".tr,
                  style: TextStyle(fontSize: 16, color: Theme.of(context).primaryColor),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Divider(color: Colors.grey, thickness: 0.5),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "total_price".tr,
                  style: TextStyle(fontSize: 16, color: isDark ? Colors.white70 : Colors.grey[600]),
                ),
                Obx(() => Text(
                  "${controller.totalPrice.toStringAsFixed(2)} TMT",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black
                  ),
                )),
              ],
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => Get.to(() => const PaymentMethodScreen()),
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? const Color(0xFFCA8385) : const Color(0xFF333333),
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                elevation: 0,
              ),
              child: Text(
                "confirm_order".tr,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _qtyBtn(BuildContext context, IconData icon, VoidCallback onTap) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: isDark ? Colors.white10 : Colors.grey[100],
            borderRadius: BorderRadius.circular(10)
        ),
        child: Icon(icon, size: 16, color: isDark ? Colors.white : Colors.black),
      ),
    );
  }

  void _showDeleteConfirm(BuildContext context, ProductModel product, CartController controller) {
    Get.defaultDialog(
        title: "confirm_delete_title".tr,
        middleText: "confirm_remove_cart".tr,
        textConfirm: "yes".tr,
        textCancel: "no".tr,
        confirmTextColor: Colors.white,
        buttonColor: Colors.redAccent,
        onConfirm: () {
          controller.removeFromCart(product);
          Get.back();
        }
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.shopping_basket_outlined, size: 80, color: isDark ? Colors.white24 : Colors.grey[300]),
          ),
          const SizedBox(height: 25),
          Text(
            "empty_cart_msg".tr,
            style: TextStyle(
                fontSize: 18,
                color: isDark ? Colors.white54 : Colors.grey[600],
                fontWeight: FontWeight.w500
            ),
          ),
        ],
      ),
    );
  }
}

class ProductSearchDelegate extends SearchDelegate {
  final CartController cartController = Get.find<CartController>();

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

    final results = cartController.cartItems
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
            tag: "cart_${product.id}",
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