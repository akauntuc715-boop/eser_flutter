import 'package:eser/Screens/login_screen.dart';
import 'package:eser/Screens/number_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignScreen extends StatelessWidget {
  const SignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.06),

            SafeArea(
              child: SizedBox(
                height: screenHeight * 0.40,
                child: Center(
                  child: Hero(
                    tag: 'auth_image',
                    child: Image.asset(
                      'assets/Layer_1.png',
                      width: screenWidth * 0.7,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
              child: Text(
                'Hasap döret ýa-da\nhasabyňa gir',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: (screenWidth * 0.075).clamp(24, 32),
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                  height: 1.2,
                ),
              ),
            ),

            SizedBox(height: screenHeight * 0.06),

            // Google Button
            _buildSocialButton(
              context,
              text: 'Google bilen gir',
              icon: Icons.g_mobiledata_rounded,
              color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFF5F5F5),
              textColor: isDark ? Colors.white : Colors.black87,
              iconColor: const Color(0xFF5383EC),
              onPressed: () => Get.to(() => LoginScreen()),
              screenWidth: screenWidth,
              screenHeight: screenHeight,
            ),

            SizedBox(height: screenHeight * 0.02),

            _buildSocialButton(
              context,
              text: 'Telefon belgiň bilen gir',
              icon: Icons.phone_android_rounded,
              color: const Color(0xFFCA8385),
              textColor: Colors.white,
              iconColor: Colors.white,
              onPressed: () => Get.to(() => NumberScreen()),
              screenWidth: screenWidth,
              screenHeight: screenHeight,
            ),

            SizedBox(height: screenHeight * 0.05),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton(
      BuildContext context, {
        required String text,
        required IconData icon,
        required Color color,
        required Color textColor,
        required Color iconColor,
        required VoidCallback onPressed,
        required double screenWidth,
        required double screenHeight,
      }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
          minimumSize: Size(double.infinity, (screenHeight * 0.07).clamp(55, 70)),
          elevation: isDark ? 0 : 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: isDark && color != const Color(0xFFCA8385)
                ? const BorderSide(color: Colors.white10)
                : BorderSide.none,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: screenWidth * 0.065),
            SizedBox(width: screenWidth * 0.03),
            Flexible(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: (screenWidth * 0.042).clamp(14, 17),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}