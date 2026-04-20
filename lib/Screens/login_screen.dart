import 'package:eser/controller/sign_controller.dart';
import 'package:eser/Screens/sign_up_screen.dart';
import 'package:eser/utils/textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  final SignController signController = Get.find<SignController>();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    const Color primaryBrandColor = Color(0xFFCA8385);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        toolbarHeight: (screenHeight * 0.08).clamp(60, 100),
        title: Image.asset(
          'assets/logo2.png',
          height: (screenHeight * 0.05).clamp(35, 55),
          fit: BoxFit.contain,
          color: isDark ? Colors.white : null,
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.07),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: screenHeight * 0.02),

                  Text(
                    'Salam, Hoş geldiňiz!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: (screenWidth * 0.08).clamp(24, 34),
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),

                  SizedBox(height: screenHeight * 0.04),

                  _buildInputLabel(context, 'Poçta'),
                  const SizedBox(height: 8),
                  CustomTextfield(
                    label: 'Poçtaňyzy giriň',
                    prefixIcon: Icons.email_outlined,
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Haýyş poçtaňyzy ýazyň!';
                      }
                      if (!GetUtils.isEmail(value)) {
                        return 'Dogry e-poçtanizi giriň!';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: screenHeight * 0.025),

                  _buildInputLabel(context, 'Parol'),
                  const SizedBox(height: 8),
                  CustomTextfield(
                    label: 'Paroluňyzy giriň',
                    prefixIcon: Icons.lock_outline,
                    controller: passwordController,
                    isPassword: true,
                    keyboardType: TextInputType.visiblePassword,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Haýyş paroluňyzy ýazyň!';
                      }
                      if (value.length < 6) {
                        return 'Parol iň az 6 belgiden ybarat bolmaly!';
                      }
                      return null;
                    },
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        if (emailController.text.isNotEmpty) {
                        } else {
                          Get.snackbar("Üns beriň", "Paroly dikeltmek üçin poçtaňyzy ýazyň");
                        }
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                      ),
                      child: Text(
                        'Paroluňyzy ýatdan çykardyňyzmy?',
                        style: TextStyle(
                          fontSize: (screenWidth * 0.035).clamp(12, 15),
                          color: isDark ? Colors.white54 : Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: screenHeight * 0.03),

                  Obx(() => SizedBox(
                    height: (screenHeight * 0.065).clamp(55, 70),
                    child: ElevatedButton(
                      onPressed: signController.isLoading.value
                          ? null
                          : () {
                        if (_formKey.currentState!.validate()) {
                          signController.login(
                            emailController.text.trim(),
                            passwordController.text.trim(),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryBrandColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: signController.isLoading.value
                          ? const SizedBox(
                        height: 25,
                        width: 25,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                          : Text(
                        'Hasabyňyza Giriň',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: (screenWidth * 0.045).clamp(16, 20),
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  )),

                  SizedBox(height: screenHeight * 0.04),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Ulanyjyňyz ýokmy?',
                        style: TextStyle(
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                      TextButton(
                        onPressed: () => Get.to(() => SignUpScreen()),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                        child: Text(
                          'Ulanyjy döretmek',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: primaryBrandColor,
                            fontSize: (screenWidth * 0.035).clamp(13, 16),
                          ),
                        ),
                      )
                    ],
                  ),

                  SizedBox(height: screenHeight * 0.02),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputLabel(BuildContext context, String text) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(left: 4.0),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: isDark ? Colors.white70 : Colors.black87,
        ),
      ),
    );
  }
}