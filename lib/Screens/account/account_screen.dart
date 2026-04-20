import 'dart:io';
import 'package:eser/Screens/account/change_passwrod_screen.dart';
import 'package:eser/Screens/account/notification_screen.dart';
import 'package:eser/Screens/account/profil_screen.dart';
import 'package:eser/Screens/account/setting_pages/settings_screen.dart';
import 'package:eser/controller/sign_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SignController signController = Get.find<SignController>();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double horizontalPadding = screenWidth > 600 ? screenWidth * 0.15 : 0;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'profile'.tr,
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // --- GÜNCELLENEN PROFIL BÖLEGI (Obx) ---
                  // --- DÜZEDILEN PROFIL BÖLEGI ---
                  // --- DÜZEDILEN PROFIL BÖLEGI ---
                  Obx(() {
                    // SignController-dan maglumatlary alýarys
                    final String imgUrl = signController.userProfileImg.value;
                    final String name = signController.userName.value;
                    final String email = signController.userEmail.value;

                    return Column(
                      children: [
                        Center(
                          child: Container(
                            // Key suratyň dessine täzelenmegini üpjün edýär
                            key: ValueKey(imgUrl),
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: imgUrl.isEmpty
                                    ? const AssetImage('assets/profil.jfif')
                                    : NetworkImage(imgUrl) as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          name, // Awto-güncellenýän at
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          email, // Awto-güncellenýän email
                          style: const TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    );
                  }),

                  const SizedBox(height: 25),
                  Divider(color: Theme.of(context).dividerColor, thickness: 0.5),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionTitle(context, 'personal_info_section'.tr),

                        _buildAccountTile(
                            context,
                            icon: Icons.person_outline,
                            title: 'profile_details'.tr,
                            onTap: () => Get.to(() => const ProfilScreen())
                        ),

                        _buildAccountTile(
                            context,
                            icon: Icons.lock_outline,
                            title:'change_password'.tr,
                            onTap: () => Get.to(() => const ChangePasswordScreen())
                        ),

                        const SizedBox(height: 15),
                        Divider(color: Theme.of(context).dividerColor, thickness: 0.5),
                        const SizedBox(height: 15),

                        _buildSectionTitle(context,'general_section'.tr),

                        _buildAccountTile(
                            context,
                            icon: Icons.notifications_outlined,
                            title: 'notifications'.tr,
                            onTap: () => Get.to(() => const NotificationScreen())
                        ),

                        _buildAccountTile(
                            context,
                            icon: Icons.settings_outlined,
                            title: 'settings'.tr,
                            onTap: () => Get.to(() => const SettingsScreen())
                        ),

                        const SizedBox(height: 40),

                        Center(
                          child: ElevatedButton(
                            onPressed: () => _showLogoutDialog(context, signController),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isDark ? Colors.red.withOpacity(0.1) : Colors.white,
                              foregroundColor: Colors.red,
                              fixedSize: Size(
                                  screenWidth > 600 ? 400 : screenWidth * 0.85,
                                  56
                              ),
                              elevation: 0,
                              side: BorderSide(color: isDark ? Colors.red.withOpacity(0.3) : Colors.grey.shade200),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                            child: Text(
                              'logout'.tr,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, SignController controller) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('logout'.tr),
        content: const Text('Siz hakykatdan hem hasabyňyzdan çykmak isleýärsiňizmi?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('cancel'.tr, style: const TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () async {
              Get.back(); // Dialogy ýapýar
              await controller.logout(); // Çykyş edýär we ugradýar
            },
            child: Text('logout'.tr, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    final double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, bottom: 12, top: 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: screenWidth > 600 ? 18 : 16,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
        ),
      ),
    );
  }

  Widget _buildAccountTile(BuildContext context, {required IconData icon, required String title, required VoidCallback onTap}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double screenWidth = MediaQuery.of(context).size.width;

    return ListTile(
      onTap: onTap,
      leading: Icon(
          icon,
          size: screenWidth > 600 ? 30 : 26,
          color: isDark ? const Color(0xFFCA8385) : Colors.black87
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: screenWidth > 600 ? 18 : 16,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: isDark ? Colors.white30 : Colors.grey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
    );
  }
}