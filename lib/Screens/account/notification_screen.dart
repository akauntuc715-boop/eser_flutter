import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    final double horizontalPadding = screenWidth > 600 ? screenWidth * 0.15 : 20;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios,
              color: isDark ? Colors.white : Colors.black,
              size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'notifications_title'.tr,
          style: Theme.of(context).appBarTheme.titleTextStyle?.copyWith(fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child:  Text(
              "mark_as_read".tr,
              style: TextStyle(
                  color: Color(0xFFCA8385),
                  fontWeight: FontWeight.bold
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 10),
        children: [
          _buildSectionHeader(context, "new_section".tr),
          _buildNotificationItem(
            context,
            title: "notif_order_on_way".tr,
            subtitle: "notif_order_sub".tr,
            time: "time_2h_ago".tr,
            icon: Icons.local_shipping_outlined,
            isUnread: true,
          ),
          _buildNotificationItem(
            context,
            title: "notif_promo".tr,
            subtitle: "notif_promo_sub".tr,
            time: "time_5h_ago".tr,
            icon: Icons.confirmation_num_outlined,
            isUnread: true,
          ),

          const SizedBox(height: 20),
          _buildSectionHeader(context, "previous_section".tr),
          _buildNotificationItem(
            context,
            title: "notif_payment_success".tr,
            subtitle: "notif_payment_sub".tr,
            time: "time_yesterday".tr,
            icon: Icons.check_circle_outline,
            isUnread: false,
          ),
          _buildNotificationItem(
            context,
            title: "notif_profile_updated".tr,
            subtitle: "notif_profile_sub".tr,
            time: "time_2days_ago".tr,
            icon: Icons.person_outline,
            isUnread: false,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
    );
  }

  Widget _buildNotificationItem(
      BuildContext context, {
        required String title,
        required String subtitle,
        required String time,
        required IconData icon,
        required bool isUnread,
      }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnread
            ? const Color(0xFFCA8385).withOpacity(isDark ? 0.15 : 0.05)
            : (isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50]),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isUnread
              ? const Color(0xFFCA8385).withOpacity(0.2)
              : Colors.transparent,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isUnread ? const Color(0xFFCA8385) : (isDark ? Colors.grey[800] : Colors.grey[300]),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: screenWidth > 600 ? 24 : 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontWeight: isUnread ? FontWeight.bold : FontWeight.w600,
                          fontSize: screenWidth > 600 ? 17 : 15,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                    if (isUnread)
                      const CircleAvatar(radius: 4, backgroundColor: Color(0xFFCA8385)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: screenWidth > 600 ? 15 : 13,
                    color: isDark ? Colors.white70 : Colors.grey[600],
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? Colors.white38 : Colors.grey[400],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}