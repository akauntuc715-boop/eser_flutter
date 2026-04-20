import 'package:eser/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class NumberScreen extends StatelessWidget {
  final TextEditingController phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final AuthController authController = Get.find<AuthController>();

  NumberScreen({super.key});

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
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: screenHeight * 0.05),

                    Text(
                      'Salam, Hoş geldiňiz!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: (screenWidth * 0.075).clamp(22, 32),
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.06),

                    _buildInputLabel(context, 'Telefon belgiňiz'),
                    const SizedBox(height: 10),

                    TextFormField(
                      autofocus: false,
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        fontSize: 17,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(8),
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Haýyş telefon belgiňizi ýazyň!';
                        }
                        if (value.length < 8) {
                          return 'Telefon belgiňiz 8 belgiden ybarat bolmaly!';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "6* ******",
                        hintStyle: TextStyle(
                            color: isDark ? Colors.white24 : Colors.grey[400],
                            letterSpacing: 1.5
                        ),
                        prefixIcon: IntrinsicWidth(
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: const Text(
                              "+993 ",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: primaryBrandColor,
                              ),
                            ),
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
                        fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.transparent,
                        filled: isDark,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                              color: isDark ? Colors.white12 : Colors.grey[300]!
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: primaryBrandColor, width: 2),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: Colors.red, width: 1),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: Colors.red, width: 2),
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.05),

                    Obx(() => SizedBox(
                      height: (screenHeight * 0.065).clamp(55, 70),
                      child: ElevatedButton(
                        onPressed: authController.isLoading.value
                            ? null
                            : () {
                          if (_formKey.currentState!.validate()) {
                            String fullPhoneNumber = "+993${phoneController.text.trim()}";
                            authController.sendOtp(fullPhoneNumber);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryBrandColor,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: authController.isLoading.value
                            ? const SizedBox(
                          height: 25,
                          width: 25,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                            : Text(
                          'Giriň',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: (screenWidth * 0.045).clamp(16, 20),
                              fontWeight: FontWeight.w600
                          ),
                        ),
                      ),
                    )),

                    SizedBox(height: screenHeight * 0.05),
                  ],
                ),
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