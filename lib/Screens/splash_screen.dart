import 'package:eser/Screens/main_screen.dart';
import 'package:eser/Screens/onboarding_screen.dart';
import 'package:eser/Screens/sign_screen.dart';
import 'package:eser/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  final AuthController authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);
    _animationController.forward();

    _navigateToNext();
  }

  void _navigateToNext() async {
    await Future.delayed(const Duration(milliseconds: 2500));

    if (authController.isLoggedIn) {
      Get.offAll(() => const MainScreen(), transition: Transition.fadeIn);
    } else if (authController.isFirstTime) {
      Get.offAll(() => const OnboardingScreen(), transition: Transition.fadeIn);
    } else {
      Get.offAll(() => const SignScreen(), transition: Transition.fadeIn);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
            child: Image.asset(
              'assets/Layer_1.png',
              height: screenHeight * 0.25,
              width: screenWidth * 0.6,
              fit: BoxFit.contain,
              color: isDark ? Colors.white : null,
            ),
          ),
        ),
      ),
    );
  }
}