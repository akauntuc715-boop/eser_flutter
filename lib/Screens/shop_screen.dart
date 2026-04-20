import 'dart:io';

import 'package:eser/Screens/account/account_screen.dart';
import 'package:eser/Screens/account/notification_screen.dart';
import 'package:eser/Screens/product_details_screen.dart';
import 'package:eser/Screens/search_screen.dart';
import 'package:eser/Screens/see_all_screen.dart';
import 'package:eser/Screens/see_all_screen2.dart';
import 'package:eser/controller/navigation_controller.dart';
import 'package:eser/controller/sign_controller.dart';
import 'package:eser/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShopScreen extends StatelessWidget {
  ShopScreen({super.key});

  final List<String> categories = [
    "cat_all".tr,
    "cat_bags".tr,
    "cat_glasses".tr,
    "cat_winter".tr,
    "cat_shoes".tr
  ];

  final NavigationController controller = Get.find<NavigationController>();

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final double screenWidth = MediaQuery.of(context).size.width;

    final double horizontalPadding = screenWidth > 600 ? screenWidth * 0.05 : 20.0;
    final double meshurlarCardWidth = screenWidth > 600 ? 300 : screenWidth * 0.65;
    final double seninUcinCardWidth = screenWidth > 600 ? 280 : screenWidth * 0.75;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: Row(
                      children: [
                        Expanded(child: _buildSearchBar(context)),
                        _buildNotificationIcon(context),
                        const SizedBox(width: 8),
                        _buildProfileIcon(context),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                _buildSectionHeader(
                    context,
                    title: 'popular_section'.tr,
                    onTap: () => Get.to(() => const SeeAllScreen())
                ),
                const SizedBox(height: 15),

                _buildCategoryList(context),

                const SizedBox(height: 20),

                Obx(() {
                  final filteredList = controller.filteredProducts;

                  if (filteredList.isEmpty) {
                    return SizedBox(
                      height: 200,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.search_off, size: 50, color: Colors.grey),
                            const SizedBox(height: 10),
                            Text("no_products_found".tr),
                          ],
                        ),
                      ),
                    );
                  }

                  return SizedBox(
                    height: screenWidth > 600 ? 400 : 360,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: filteredList.length,
                      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 15, bottom: 10),
                          child: SizedBox(
                            width: meshurlarCardWidth,
                            child: _buildProductCard(context, filteredList[index]),
                          ),
                        );
                      },
                    ),
                  );
                }),

                const SizedBox(height: 10),

                _buildSectionHeader(
                    context,
                    title: 'for_you_section'.tr,
                    onTap: () => Get.to(() => const SeeAllScreen2())
                ),
                const SizedBox(height: 15),

                Obx(() {
                  final filteredList = controller.filteredProducts;

                  return SizedBox(
                    height: 110,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: filteredList.length,
                      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 15, bottom: 10),
                          child: SizedBox(
                            width: seninUcinCardWidth,
                            child: _buildForYouCard(context, filteredList[index]),
                          ),
                        );
                      },
                    ),
                  );
                }),
                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: GestureDetector(
        onTap: () => Get.to(() => const SearchScreen()),
        child: Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: isDark ? [] : [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, spreadRadius: 1),
            ],
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: Color(0xFFCA8385), size: 24),
              const SizedBox(width: 10),
              Text(
                'search_hint'.tr,
                style: TextStyle(color: isDark ? Colors.white38 : Colors.grey[500], fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildSectionHeader(BuildContext context, {required String title, required VoidCallback onTap}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final double horizontalPadding = screenWidth > 600 ? screenWidth * 0.05 : 20.0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: screenWidth > 600 ? 32 : 28,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          GestureDetector(
            onTap: onTap,
            child: Text(
              'see_all'.tr,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: isDark ? Colors.white38 : Colors.grey[500],
              ),
            ),
          )
        ],
      ),
    );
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
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Hero(
                    tag: product.id.toString(),
                    child: Image.asset(product.ImageUrl, fit: BoxFit.contain),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isDark ? Colors.white : Colors.black),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("${product.price} TMT", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Color(0xFFCA8385))),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
                          Text(product.rating.toString(), style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : Colors.black)),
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

  Widget _buildForYouCard(BuildContext context, ProductModel product) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailsScreen(), arguments: product),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: isDark ? [] : [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 4)),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 100,
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(15)),
              ),
              padding: const EdgeInsets.all(8),
              child: Image.asset(product.ImageUrl, fit: BoxFit.contain),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(product.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? Colors.white : Colors.black), maxLines: 1, overflow: TextOverflow.ellipsis),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("${product.price.toInt()} TMT", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFFCA8385))),
                        Row(
                          children: [
                            const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                            Text(product.rating.toString(), style: TextStyle(fontSize: 12, color: isDark ? Colors.white60 : Colors.black)),
                          ],
                        ),
                      ],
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

  Widget _buildCategoryList(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: 45,
      child: Obx(() {
        final int currentSelected = controller.selectedCategoryIndex.value;
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            final bool isSelected = currentSelected == index;
            return GestureDetector(
              onTap: () => controller.changeCategory(index),
              child: Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(horizontal: 25),
                decoration: BoxDecoration(
                  color: isSelected ? (isDark ? Colors.white : const Color(0xFF333333)) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade300),
                ),
                child: Text(
                  categories[index],
                  style: TextStyle(
                    color: isSelected ? (isDark ? Colors.black : Colors.white) : (isDark ? Colors.white60 : Colors.grey.shade600),
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildNotificationIcon(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      onPressed: () => Get.to(() => const NotificationScreen()),
      icon: Stack(
        children: [
          Icon(Icons.notifications_none_rounded, color: isDark ? Colors.white : Colors.grey[800], size: 28),
          Positioned(
            right: 2,
            top: 2,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Color(0xFFCA8385), shape: BoxShape.circle),
              constraints: const BoxConstraints(minWidth: 8, minHeight: 8),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildProfileIcon(BuildContext context) {
    final SignController signController = Get.find<SignController>();
    return GestureDetector(
      onTap: () => Get.to(() => const AccountScreen()),
      child: Obx(() {
        final img = signController.userProfileImg.value;
        return Container(
          width: 40, height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: img.isEmpty
                  ? const AssetImage('assets/profil.jfif')
                  : NetworkImage(img) as ImageProvider,
              fit: BoxFit.cover,
            ),
          ),
        );
      }),
    );
  }
}