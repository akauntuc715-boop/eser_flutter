import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset(
          'assets/logo2.png',
          height: (screenHeight * 0.05).clamp(30, 50),
          fit: BoxFit.contain,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double horizontalPadding = constraints.maxWidth > 600
                ? constraints.maxWidth * 0.2
                : screenWidth * 0.07;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: screenHeight * 0.04),

                  Text(
                    'create_new_password'.tr,
                    style: TextStyle(
                      fontSize: (constraints.maxWidth * 0.08).clamp(24, 32),
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    'enter_new_password_subtitle'.tr,
                    style: TextStyle(
                      fontSize: (constraints.maxWidth * 0.035).clamp(14, 16),
                      color: isDark ? Colors.white70 : Colors.grey[600],
                    ),
                  ),

                  SizedBox(height: screenHeight * 0.06),

                  _buildLabel(context, 'new_password_label'.tr),
                  const SizedBox(height: 8),
                  _buildPasswordInput(context, 'enter_new_password_hint'.tr),

                  const SizedBox(height: 25),

                  _buildLabel(context, 'confirm_password_label'.tr),
                  const SizedBox(height: 8),
                  _buildPasswordInput(context, 'confirm_password_hint'.tr),

                  SizedBox(height: screenHeight * 0.08),

                  SizedBox(
                    width: double.infinity,
                    height: (screenHeight * 0.065).clamp(55, 70),
                    child: ElevatedButton(
                      onPressed: () {
                        // Logika
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? const Color(0xFFCA8385) : const Color(0xFF333333),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child:  Text(
                        'update_button'.tr,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLabel(BuildContext context, String text) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      text,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: isDark ? Colors.white : Colors.black,
      ),
    );
  }

  Widget _buildPasswordInput(BuildContext context, String hintText) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextFormField(
      autofocus: false,
      obscureText: true,
      cursorColor: const Color(0xFFCA8385),
      maxLength: 8,
      style: TextStyle(color: isDark ? Colors.white : Colors.black),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
            color: isDark ? Colors.white38 : Colors.grey[400],
            fontSize: 14
        ),
        fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        filled: true,
        counterText: "",
        suffixIcon: IconButton(
          icon: Icon(
              Icons.visibility_off_outlined,
              color: isDark ? Colors.white54 : Colors.grey[500]
          ),
          onPressed: () {},
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
              color: isDark ? Colors.white12 : Colors.grey.shade300,
              width: 1.5
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFCA8385), width: 2),
        ),
      ),
    );
  }
}