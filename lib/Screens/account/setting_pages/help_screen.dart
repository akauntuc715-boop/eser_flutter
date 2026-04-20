import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    final double maxContentWidth = size.width > 900 ? 800 : size.width;
    const accentColor = Color(0xFFCA8385);

    final Color textColor = isDark ? Colors.white : Colors.black;
    final Color subTextColor = isDark ? Colors.white70 : Colors.black54;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new,
              color: textColor, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'help_center'.tr,
          style: TextStyle(
            color: textColor,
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
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchBar(isDark, textColor),

                const SizedBox(height: 35),

                Text(
                  "faq_title".tr,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
                ),
                const SizedBox(height: 15),

                _buildFAQTile(
                  "faq_q1".tr,
                  "faq_a1".tr,
                  accentColor,
                  isDark,
                  textColor,
                  subTextColor,
                ),
                _buildFAQTile(
                  "faq_q2".tr,
                  "faq_a2".tr,
                  accentColor,
                  isDark,
                  textColor,
                  subTextColor,
                ),
                _buildFAQTile(
                  "faq_q3".tr,
                  "faq_a3".tr,
                  accentColor,
                  isDark,
                  textColor,
                  subTextColor,
                ),

                const SizedBox(height: 40),

                Text(
                  "still_have_questions".tr,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
                ),
                const SizedBox(height: 20),

                Wrap(
                  spacing: 15,
                  runSpacing: 15,
                  children: [
                    _buildContactCard(
                      context,
                      icon: Icons.headset_mic_outlined,
                      title: "online_support".tr,
                      subtitle: "chat_with_operator".tr,
                      color: accentColor,
                      width: size.width > 700 ? (maxContentWidth / 2) - 35 : double.infinity,
                      textColor: textColor,
                    ),
                    _buildContactCard(
                      context,
                      icon: Icons.mail_outline,
                      title: "send_email".tr,
                      subtitle: "write_to_support".tr,
                      color: Colors.blueGrey,
                      width: size.width > 700 ? (maxContentWidth / 2) - 35 : double.infinity,
                      textColor: textColor,
                    ),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(bool isDark, Color textColor) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
        ],
      ),
      child: TextField(
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          hintText: "search_hint".tr,
          hintStyle: TextStyle(fontSize: 14, color: isDark ? Colors.white54 : Colors.grey),
          prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 22),
          filled: true,
          fillColor: isDark ? Colors.white.withOpacity(0.08) : Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildFAQTile(String question, String answer, Color accent, bool isDark, Color textColor, Color subTextColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey[100]!),
      ),
      child: Theme(
        data: ThemeData().copyWith(
          dividerColor: Colors.transparent,
          unselectedWidgetColor: isDark ? Colors.white70 : Colors.black54, // Ok belgisiniň reňki
        ),
        child: ExpansionTile(
          title: Text(question,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: textColor)),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
          iconColor: accent,
          collapsedIconColor: isDark ? Colors.white70 : Colors.grey,
          children: [
            Text(answer,
                style: TextStyle(color: subTextColor, height: 1.6, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required double width,
    required Color textColor,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.08) : Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey[50]!),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: textColor)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: isDark ? Colors.white60 : Colors.grey[500], fontSize: 12)),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 12, color: isDark ? Colors.white38 : Colors.grey),
        ],
      ),
    );
  }
}