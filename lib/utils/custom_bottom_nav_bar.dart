import 'package:eser/controller/navigation_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController = Get.find<NavigationController>();

    // Temany we häzirki ýagdaýy (Dark/Light) anyklaýarys
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Obx(
          () => BottomNavigationBar(
        // 'Colors.white' deregine temanyň fon reňkini ulanýarys
        backgroundColor: theme.scaffoldBackgroundColor,
        type: BottomNavigationBarType.fixed,

        // Kölegäni aýyryp, has modern görünmegi üçin elevation-y 0 edýäris
        elevation: 0,

        showSelectedLabels: false,
        showUnselectedLabels: false,

        currentIndex: navigationController.currentIndex.value,
        onTap: (index) => navigationController.changeIndex(index),

        // Saýlanan ikonyň reňki (Primary color ýa-da reňkli pink)
        selectedItemColor: theme.primaryColor,

        // Saýlanmadyk ikonlaryň reňki
        unselectedItemColor: isDark ? Colors.white38 : Colors.black38,

        selectedIconTheme: const IconThemeData(size: 28),
        unselectedIconTheme: const IconThemeData(size: 24),

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore_rounded),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag_rounded),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            activeIcon: Icon(Icons.favorite_rounded),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long_rounded),
            label: 'Orders',
          ),
        ],
      ),
    );
  }
}