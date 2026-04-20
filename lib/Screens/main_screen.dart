import 'package:eser/Screens/Order_screen.dart';
import 'package:eser/Screens/cart_screen.dart';
import 'package:eser/Screens/explore_screen.dart';
import 'package:eser/Screens/favourite_screen.dart';
import 'package:eser/Screens/shop_screen.dart';
import 'package:eser/controller/navigation_controller.dart';
import 'package:eser/utils/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController = Get.find<NavigationController>();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      bottomNavigationBar: const SafeArea(child: CustomBottomNavBar()),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Obx(
                () => IndexedStack(
              index: navigationController.currentIndex.value,
              children: [
                ShopScreen(),
                ExploreScreen(),
                CartScreen(),
                FavouriteScreen(),
                OrderScreen(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}