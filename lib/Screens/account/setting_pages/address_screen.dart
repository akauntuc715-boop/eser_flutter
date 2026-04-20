import 'package:eser/Screens/account/setting_pages/add_address_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'delivery_address'.tr,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: (size.width * 0.05).clamp(18, 24),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
              children: [
                _buildAddressCard(
                  context,
                  name: "Jeýhun Amanow",
                  address: "G. Kuliýew köç., 39-njy jaý, «Ussat» binasy, 4-nji gat 18 otag",
                  isSelected: true,
                ),
                _buildAddressCard(
                  context,
                  name: "Jeýhun Amanow",
                  address: "Aşgabat, Atatürk köç., «Berkarar» işewürlik merkezi, ofis Z1212",
                  isSelected: false,
                ),

                const SizedBox(height: 20),
                Center(child: Text("or".tr, style: TextStyle(color: Colors.grey[500]))),
                const SizedBox(height: 20),

                OutlinedButton(
                  onPressed: () => Get.to(() => const AddAddressScreen()),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(double.infinity, size.height * 0.07),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    side: BorderSide(color: isDark ? Colors.white24 : Colors.black),
                  ),
                  child: Text(
                    "add_new_address".tr,
                    style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(size.width * 0.05),
            child: ElevatedButton(
              onPressed: () => Get.back(),
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? Colors.white : const Color(0xFF2D2D2D),
                minimumSize: Size(double.infinity, size.height * 0.07),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text(
                "continue".tr,
                style: TextStyle(color: isDark ? Colors.black : Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressCard(BuildContext context, {required String name, required String address, required bool isSelected}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              TextButton(
                onPressed: () {},
                child: Text("edit".tr, style: TextStyle(color: Colors.grey[600], decoration: TextDecoration.underline)),
              ),
            ],
          ),
          Text(address, style: TextStyle(color: Colors.grey[600], height: 1.4)),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(isSelected ? Icons.check_box : Icons.check_box_outline_blank,
                  color: isSelected ? const Color(0xFFCA8385) : Colors.grey),
              const SizedBox(width: 8),
              Text("use_as_delivery".tr, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
            ],
          ),
          const Divider(height: 40),
        ],
      ),
    );
  }
}