import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eser/controller/sort_controller.dart';
import 'package:eser/model/product_model.dart';
import 'package:eser/Screens/sort_screen.dart';
import 'package:eser/Screens/product_details_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SortController controller = Get.find<SortController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Icon(Icons.arrow_back_ios_new_rounded,
                  color: isDark ? Colors.white : Colors.black, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: TextField(
                  autofocus: true,
                  onChanged: (value) => controller.searchText.value = value,
                  decoration: InputDecoration(
                    hintText: 'search_hint'.tr,
                    border: InputBorder.none,
                    prefixIcon: const Icon(Icons.search, color: Color(0xFFCA8385)),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
      body: Obx(() {
        final results = controller.applyFilters(ProductModel.allProducts);

        if (controller.searchText.value.isEmpty) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSuggestions(isDark),
              ],
            ),
          );
        }

        if (results.isEmpty) {
          return Center(child: Text("no_products_found".tr));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: results.length,
          itemBuilder: (context, index) {
            final product = results[index];
            return ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(product.ImageUrl, width: 50, height: 50, fit: BoxFit.cover),
              ),
              title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text("${product.price} TMT", style: const TextStyle(color: Color(0xFFCA8385))),
              trailing: const Icon(Icons.north_west_rounded, size: 18, color: Colors.grey),
              onTap: () => Get.to(() => ProductDetailsScreen(), arguments: product),
            );
          },
        );
      }),
    );
  }



  Widget _buildSuggestions(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Teklipler",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),

          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              _suggestionCard("Täze önümler", "assets/s2.png", isDark),
              _suggestionCard("Promo", "assets/s3.png", isDark),
              _suggestionCard("Meşhurlar", "assets/s4.png", isDark),
            ],
          ),
        ],
      ),
    );
  }

  Widget _suggestionCard(String title, String imagePath, bool isDark) {
    return SizedBox(
      width: Get.width * 0.4,
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Image.asset(imagePath, fit: BoxFit.contain),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}