import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAddressScreen extends StatelessWidget {
  const AddAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    final double maxContentWidth = size.width > 900 ? 850 : size.width;
    final bool isWideScreen = size.width > 700;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'add_new_address'.tr,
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
              children: [
                Wrap(
                  spacing: 20,
                  runSpacing: 0,
                  children: [
                    _buildResponsiveField(isWideScreen, _buildInput(context, label: "full_name".tr, hint: "full_name_hint".tr)),
                    _buildResponsiveField(isWideScreen, _buildInput(context, label: "phone_number".tr, hint: "phone_hint".tr)),
                    _buildResponsiveField(isWideScreen, _buildDropdown(context, label: "province".tr, hint: "province_hint".tr)),
                    _buildResponsiveField(isWideScreen, _buildDropdown(context, label: "city_district".tr, hint: "city_hint".tr)),
                    _buildResponsiveField(false, _buildInput(context, label: "address_detail".tr, hint: "address_hint".tr)),
                    _buildResponsiveField(isWideScreen, _buildInput(context, label: "floor_lift".tr, hint: "floor_hint".tr)),
                    _buildResponsiveField(isWideScreen, _buildInput(context, label: "postal_code".tr, hint: "744000")),
                  ],
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: isWideScreen ? 350 : double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Get.back(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? Colors.white : const Color(0xFF2D2D2D),
                      foregroundColor: isDark ? Colors.black : Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: Text(
                      "save_address".tr,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResponsiveField(bool isWide, Widget child) {
    return SizedBox(
      width: isWide ? (425 - 35) : double.infinity,
      child: child,
    );
  }

  Widget _buildInput(BuildContext context, {required String label, required String hint}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: textColor)),
          const SizedBox(height: 10),
          TextField(
            style: TextStyle(color: textColor),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: isDark ? Colors.white30 : Colors.grey[400], fontSize: 14),
              filled: true,
              fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.grey[200]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.grey[200]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(color: Color(0xFFCA8385), width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(BuildContext context, {required String label, required String hint}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: textColor)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: isDark ? Colors.white10 : Colors.grey[200]!),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                dropdownColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                hint: Text(hint, style: TextStyle(color: isDark ? Colors.white30 : Colors.grey[400], fontSize: 14)),
                icon: Icon(Icons.keyboard_arrow_down, color: isDark ? Colors.white54 : Colors.grey),
                items: const [],
                onChanged: (v) {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}