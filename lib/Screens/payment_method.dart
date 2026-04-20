import 'package:eser/Screens/account/setting_pages/add_new_cart_screen.dart';
import 'package:eser/Screens/account/setting_pages/payment_screen.dart';
import 'package:eser/Screens/buy_otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BankModel {
  final String name;
  final String logoPath;

  BankModel({required this.name, required this.logoPath});
}

class PaymentMethodController extends GetxController {
  var selectedBankName = "Senagat bank".obs;
}

class PaymentMethodScreen extends StatelessWidget {
  const PaymentMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaymentMethodController());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final List<BankModel> bankList = [
      BankModel(name: "Senagat bank", logoPath: "assets/senagat.png"),
      BankModel(name: "Rysgal bank", logoPath: "assets/rysgal.png"),
      BankModel(name: "Daýhan Bank", logoPath: "assets/dayhan.png"),
      BankModel(name: "Halk bank", logoPath: "assets/halk.png"),
      BankModel(name: "Nagt tölemek", logoPath: "assets/nagt.png"),
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      // 1. AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black87),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Töleg görnüşi',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),

      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: bankList.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: _buildBankTile(controller, bankList[index], isDark),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Expanded(child: Divider(color: Colors.grey, thickness: 0.5)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Text("ýa-da", style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                      ),
                      const Expanded(child: Divider(color: Colors.grey, thickness: 0.5)),
                    ],
                  ),

                  const SizedBox(height: 25),

                  OutlinedButton(
                    onPressed: () {
                      Get.to(()=> PaymentScreen());
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: isDark ? Colors.white24 : Colors.black87),
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: Text(
                      "Başga kart goşmak",
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: ()=> Get.to(()=> BuyOtpScreen()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF333333),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text(
                  "Dowam",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBankTile(PaymentMethodController controller, BankModel bank, bool isDark) {
    return Obx(() {
      final bool isSelected = controller.selectedBankName.value == bank.name;

      return GestureDetector(
        onTap: () {
          controller.selectedBankName.value = bank.name;
        },
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: isSelected ? const Color(0xFF333333) : (isDark ? Colors.white10 : Colors.grey.shade300),
              width: isSelected ? 2.0 : 1.0,
            ),
            boxShadow: isDark ? [] : [
              BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 40,
                padding: const EdgeInsets.all(5),
                child: Image.asset(
                  bank.logoPath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.account_balance_rounded, color: Colors.grey), // Hata durumunda ikon göster
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  bank.name,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),

            ],
          ),
        ),
      );
    });
  }
}