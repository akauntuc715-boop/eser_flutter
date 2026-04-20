import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
          'about_app'.tr,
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
            child: Column(
              children: [
                const SizedBox(height: 30),

                _buildLogoHeader(isDark, size),

                const SizedBox(height: 40),

                _buildSection(
                  context,
                  title: "about_us_title".tr,
                  content: "about_us_desc".tr,
                ),

                const SizedBox(height: 30),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _buildInfoCard(context, Icons.description_outlined, "terms_use".tr, size, () {}),
                      _buildInfoCard(context, Icons.privacy_tip_outlined, "privacy_policy".tr, size, () {}),
                      _buildInfoCard(context, Icons.star_border_rounded, "rate_us".tr, size, () {}),
                      _buildInfoCard(context, Icons.share_outlined, "share_app".tr, size, () {}),
                    ],
                  ),
                ),

                const SizedBox(height: 50),

                _buildSocialSection(),

                const SizedBox(height: 20),
                Text(
                  "© 2026 Eser. " + "all_rights".tr,
                  style: TextStyle(color: isDark ? Colors.white38 : Colors.grey[600], fontSize: 12),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoHeader(bool isDark, Size size) {
    return Column(
      children: [
        Container(
          height: size.width > 600 ? 120 : 100,
          width: size.width > 600 ? 120 : 100,
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
                blurRadius: 30,
                offset: const Offset(0, 15),
              )
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Image.asset('assets/main_logo.png', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "ESER",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: 4),
        ),
        const SizedBox(height: 5),
        Text(
          "${'version'.tr} 1.0.4",
          style: TextStyle(color: Colors.grey[500], fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildSection(BuildContext context, {required String title, required String content}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isDark ? Colors.white : Colors.black)),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              color: isDark ? Colors.white70 : Colors.grey[700],
              height: 1.6,
              fontSize: 15,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, IconData icon, String title, Size size, VoidCallback onTap) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double cardWidth = size.width > 700 ? (800 / 2) - 25 : size.width - 40;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: cardWidth,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.03) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isDark ? Colors.white10 : Colors.grey[100]!),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFCA8385).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFFCA8385), size: 22),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  )
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialIcon(Icons.language),
        _buildSocialIcon(Icons.camera_alt_outlined),
        _buildSocialIcon(Icons.telegram),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: IconButton(
        onPressed: () {},
        icon: Icon(icon, color: Colors.grey[500], size: 22),
        splashRadius: 25,
      ),
    );
  }
}