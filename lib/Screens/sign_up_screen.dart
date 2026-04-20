import 'package:eser/controller/sign_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpScreen extends StatefulWidget {
  SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  final SignController signController = Get.find<SignController>();

  // Parol görkezmek üçin üýtgeýänler
  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;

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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: screenHeight * 0.02),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.07),
                  child: Text(
                    'Ulanyjy döretmek',
                    style: TextStyle(
                      fontSize: (screenWidth * 0.08).clamp(24, 32),
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),

                _buildFieldSection(context, 'Ulanyjy ady', 'Adyňyz we familiýaňyz',
                    Icons.person_outline, usernameController, (value) {
                      if (value == null || value.isEmpty) return 'Haýyş adyňyzy ýazyň!';
                      if (value.length < 3) return 'Iň az 3 harp bolmaly!';
                      return null;
                    }),

                SizedBox(height: screenHeight * 0.025),

                _buildFieldSection(context, 'Poçta', 'Poçtaňyzy giriň',
                    Icons.email_outlined, emailController, (value) {
                      if (value == null || value.isEmpty) return 'Haýyş poçtaňyzy ýazyň!';
                      if (!GetUtils.isEmail(value)) return 'Dogry poçta giriziň!';
                      return null;
                    }),

                SizedBox(height: screenHeight * 0.025),

                // Parol meýdançasy
                _buildFieldSection(
                  context,
                  'Parol',
                  'Paroluňyzy giriň',
                  Icons.lock_outline,
                  passwordController,
                      (value) {
                    if (value == null || value.isEmpty) return 'Haýyş paroluňyzy ýazyň!';
                    if (value.length < 6) return 'Parol iň az 6 belgili bolmaly!';
                    return null;
                  },
                  isPass: true,
                  obscureText: _isPasswordObscured,
                  onSuffixTap: () {
                    setState(() {
                      _isPasswordObscured = !_isPasswordObscured;
                    });
                  },
                ),

                SizedBox(height: screenHeight * 0.025),

                // Paroly tassyklamak meýdançasy
                _buildFieldSection(
                  context,
                  'Paroly tassyklamak',
                  'Paroluňyzy gaýtadan giriň',
                  Icons.lock_reset_outlined,
                  confirmPasswordController,
                      (value) {
                    if (value == null || value.isEmpty) return 'Paroly tassyklalyň!';
                    if (value != passwordController.text) return 'Parollar birmeňzeş däl!';
                    return null;
                  },
                  isPass: true,
                  obscureText: _isConfirmPasswordObscured,
                  onSuffixTap: () {
                    setState(() {
                      _isConfirmPasswordObscured = !_isConfirmPasswordObscured;
                    });
                  },
                ),

                SizedBox(height: screenHeight * 0.05),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.07),
                  child: Obx(() => SizedBox(
                    width: double.infinity,
                    height: (screenHeight * 0.065).clamp(55, 70),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryBrandColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: signController.isLoading.value
                          ? null
                          : () {
                        if (_formKey.currentState!.validate()) {
                          signController.signUp(
                              emailController.text.trim(),
                              passwordController.text.trim(),
                              usernameController.text.trim(),
                              "Belgi ýok"
                          );
                        }
                      },
                      child: signController.isLoading.value
                          ? const SizedBox(
                        height: 25, width: 25,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                          : const Text(
                          'Agza bol',
                          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)
                      ),
                    ),
                  )),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Hasabyňyz barmy?',
                      style: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
                    ),
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text(
                        'Giriş',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primaryBrandColor,
                        ),
                      ),
                    )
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

  Widget _buildFieldSection(
      BuildContext context,
      String title,
      String label,
      IconData icon,
      TextEditingController controller,
      String? Function(String?)? validator,
      {bool isPass = false, bool obscureText = false, VoidCallback? onSuffixTap}) {

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.07),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: isDark ? Colors.white70 : Colors.black87,
              )
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: controller,
            obscureText: isPass ? obscureText : false,
            validator: validator,
            style: TextStyle(color: isDark ? Colors.white : Colors.black),
            decoration: InputDecoration(
              hintText: label,
              prefixIcon: Icon(icon, color: isDark ? Colors.white70 : Colors.black54),
              // Parol bolsa göz ikonasyny goşýarys
              suffixIcon: isPass
                  ? IconButton(
                icon: Icon(
                  obscureText ? Icons.visibility_off : Icons.visibility,
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
                onPressed: onSuffixTap,
              )
                  : null,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: isDark ? Colors.white24 : Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(color: Color(0xFFCA8385), width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}