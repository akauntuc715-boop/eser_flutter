import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    final double maxContentWidth = size.width > 900 ? 800 : size.width;
    const accentColor = Color(0xFFCA8385);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new,
              color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'privacy_policy_title'.tr,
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
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${'last_update'.tr}: 5-nji Aprel, 2026",
                  style: TextStyle(color: isDark ? Colors.white54 : Colors.grey[500], fontSize: 13),
                ),
                const SizedBox(height: 30),

                _buildSection(
                  context,
                  "section_1_title".tr,
                  "section_1_body".tr,
                ),

                const SizedBox(height: 30),

                _buildSecurityCard(isDark, accentColor),

                const SizedBox(height: 30),

                _buildSection(
                  context,
                  "section_2_title".tr,
                  "section_2_body".tr,
                ),

                const SizedBox(height: 30),

                _buildSection(
                  context,
                  "section_3_title".tr,
                  "section_3_body".tr,
                ),
                const SizedBox(height: 50),

                Center(
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      overlayColor: accentColor.withOpacity(0.1),
                    ),
                    child:  Text(
                      "have_questions".tr,
                      style: TextStyle(
                        color: accentColor,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String body) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          body,
          style: TextStyle(
            fontSize: 15,
            color: isDark ? Colors.white70 : Colors.black87,
            height: 1.7,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildSecurityCard(bool isDark, Color accent) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: accent.withOpacity(isDark ? 0.2 : 0.15), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.verified_user_rounded, color: accent, size: 24),
              const SizedBox(width: 12),
              Text(
                "security_guarantee_title".tr,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            "security_guarantee_body".tr,
            style: TextStyle(
              fontSize: 14,
              color: isDark ? Colors.white60 : Colors.black54,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}