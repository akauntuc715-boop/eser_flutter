import 'package:eser/Screens/Order_screen.dart';
import 'package:eser/Screens/account/setting_pages/about_screen.dart';
import 'package:eser/Screens/account/setting_pages/address_screen.dart';
import 'package:eser/Screens/account/setting_pages/help_screen.dart';
import 'package:eser/Screens/account/setting_pages/payment_screen.dart';
import 'package:eser/Screens/account/setting_pages/privacy_screen.dart';
import 'package:eser/controller/language_controller.dart';
import 'package:eser/controller/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final Size size = MediaQuery.of(context).size;
    final LanguageController langController = Get.find<LanguageController>();
    final double maxContentWidth = size.width > 800 ? 700 : size.width;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new,
              color: isDark ? Colors.white : Colors.black,
              size: 20
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'settings'.tr,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: size.width > 600 ? 22 : 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader("profile_account".tr),
                  _buildSettingsItem(context, Icons.shopping_cart_outlined, "order_history".tr, () => Get.to(() => const OrderScreen())),
                  _buildSettingsItem(context, Icons.location_on_outlined, "my_addresses".tr, () => Get.to(() => const AddressScreen())),
                  _buildSettingsItem(context, Icons.account_balance_wallet_outlined, "my_cards".tr, () => Get.to(() => const PaymentScreen())),

                  _buildSectionDivider(context),
                  _buildSectionHeader("information".tr),

                  _buildSettingsItem(context, Icons.info_outline, "about_us".tr, () => Get.to(() => const AboutScreen())),
                  _buildSettingsItem(context, Icons.verified_user_outlined, "privacy_policy".tr, () => Get.to(() => const PrivacyScreen())),
                  _buildSettingsItem(context, Icons.help_outline, "help_contact".tr, () => Get.to(() => const HelpScreen())),

                  _buildSectionDivider(context),
                  _buildSectionHeader("system".tr),

                  _buildSettingsItem(context, Icons.language_outlined, "language".tr, () {
                    Get.dialog(
                      AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        title: Center(
                          child: Text("select_language".tr, style: const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildLanguageOption("Türkmençe", "tk", "TM"),
                            _buildLanguageOption("Русский", "ru", "RU"),
                            _buildLanguageOption("English", "en", "US"),
                          ],
                        ),
                      ),
                    );
                  }),
                  _buildThemeSwitch(context),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 15, 25, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey[500],
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsItem(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        hoverColor: const Color(0xFFCA8385).withOpacity(0.05),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFFCA8385), size: 22),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
      ),
    );
  }

  Widget _buildSectionDivider(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Divider(indent: 25, endIndent: 25, thickness: 0.5),
    );
  }

  Widget _buildThemeSwitch(BuildContext context) {
    final ThemeController controller = Get.find<ThemeController>();
    final bool isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      bool isDark = controller.isDarkMode.value;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDarkTheme ? Colors.white.withOpacity(0.05) : Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
              color: const Color(0xFFCA8385),
              size: 22,
            ),
          ),
          title: Text(
            isDark ? "dark_theme".tr : "light_theme".tr,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
          trailing: Switch.adaptive(
            value: isDark,
            onChanged: (val) => controller.toggleTheme(),
            activeColor: const Color(0xFFCA8385),
          ),
        ),
      );
    });
  }
  Widget _buildLanguageOption(String title, String langCode, String countryCode) {
    final LanguageController langController = Get.find<LanguageController>();

    return Obx(() => ListTile(
      leading: Checkbox(
        value: langController.selectedLanguage.value == langCode,
        activeColor: const Color(0xFFCA8385),
        onChanged: (bool? value) {
          langController.changeLanguage(langCode, countryCode);
        },
      ),
      title: Text(title),
      onTap: () {
        langController.changeLanguage(langCode, countryCode);
      },
    ));
  }
}