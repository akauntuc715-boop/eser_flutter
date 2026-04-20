import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  String? selectedBank;
  String cardNumber = "**** **** **** ****";
  String cardHolder = "full_name_placeholder".tr;
  String expiryDate = "MM/YY";

  final List<String> banks = ["Senagat bank", "Rysgal bank", "Daýhan bank", "Halk bank"];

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
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
        title:  Text('add_new_card'.tr, style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Column(
              children: [
                _buildCardPreview(isDark),

                const SizedBox(height: 30),

                Wrap(
                  spacing: 20,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    _buildResponsiveField(isWideScreen, _buildBankDropdown(context)),
                    _buildResponsiveField(isWideScreen, _buildTextField(
                      label: "card_number".tr,
                      hint: "0000 0000 0000 0000",
                      keyboardType: TextInputType.number,
                      onChanged: (v) => setState(() => cardNumber = v.isEmpty ? "**** **** **** ****" : v),
                    )),
                    _buildResponsiveField(isWideScreen, _buildTextField(
                      label: "card_holder_label".tr,
                      hint: "card_holder_hint".tr,
                      onChanged: (v) => setState(() => cardHolder = v.isEmpty ? "full_name_placeholder".tr : v.toUpperCase()),
                    )),
                    _buildResponsiveField(isWideScreen, Row(
                      children: [
                        Expanded(child: _buildTextField(
                          label: "expiry_label".tr,
                          hint: "MM/YY",
                          keyboardType: TextInputType.datetime,
                          onChanged: (v) => setState(() => expiryDate = v.isEmpty ? "MM/YY" : v),
                        )),
                        const SizedBox(width: 15),
                        Expanded(child: _buildTextField(
                          label: "cvv".tr,
                          hint: "000",
                          obscure: true,
                          keyboardType: TextInputType.number,
                        )),
                      ],
                    )),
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
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 0,
                    ),
                    child:  Text("add_card_button".tr, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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

  Widget _buildCardPreview(bool isDark) {
    return AspectRatio(
      aspectRatio: 1.586,
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2D2D2D), Color(0xFF4A4A4A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 8))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(selectedBank?.toUpperCase() ?? "bank_name_preview".tr,
                    style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1)),
                const Icon(Icons.contactless, color: Colors.white, size: 28),
              ],
            ),
            Text(
              cardNumber,
              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 2, fontFamily: 'monospace'),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _cardInfoColumn("card_holder_preview".tr, cardHolder),
                _cardInfoColumn("expiry_date".tr, expiryDate),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _cardInfoColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
      ],
    );
  }

  Widget _buildResponsiveField(bool isWide, Widget child) {
    return SizedBox(
        width: isWide ? (Get.width > 900 ? 800 * 0.47 : Get.width * 0.44) : double.infinity,
        child: child
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    Function(String)? onChanged,
    bool obscure = false,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 8),
          TextField(
            obscureText: obscure,
            onChanged: onChanged,
            keyboardType: keyboardType,
            decoration: _inputDecoration(context, hint: hint),
          ),
        ],
      ),
    );
  }

  Widget _buildBankDropdown(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("select_bank".tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            decoration: _inputDecoration(context, hint: "select_bank_hint".tr),
            items: banks.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
            onChanged: (val) => setState(() => selectedBank = val),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(BuildContext context, {required String hint}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey[400], fontSize: 14),
      filled: true,
      fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: isDark ? Colors.white12 : Colors.grey[200]!)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: isDark ? Colors.white12 : Colors.grey[200]!)),
      focusedBorder:  OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Color(0xFFCA8385), width: 1.5)),
    );
  }
}