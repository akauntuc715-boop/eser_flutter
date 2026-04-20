import 'package:eser/Screens/sign_screen.dart';
import 'package:eser/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const Color primaryBrandColor = Color(0xFFCA8385);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Column(
        children: [
          SafeArea(
            child: SizedBox(
              height: (screenHeight * 0.12).clamp(60, 100),
              child: Center(
                child: Image.asset(
                  'assets/logo2.png',
                  width: screenWidth * 0.4,
                  fit: BoxFit.contain,
                  color: isDark ? Colors.white : null,
                ),
              ),
            ),
          ),

          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const BouncingScrollPhysics(),
              onPageChanged: (value) {
                setState(() {
                  _currentPage = value;
                });
              },
              children: [
                _buildPage(
                  context,
                  "assets/on1.png",
                  "Siziň üçin iň oňat \neşikler ýygyndysy",
                  "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem semper parturient.",
                ),
                _buildPage(
                  context,
                  "assets/on3.png",
                  "Ýokary hilli \nkosmetika ýygyndysy",
                  "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem semper parturient.",
                ),
                _buildPage(
                  context,
                  "assets/on2.png",
                  "Iň oňat elýeterli \nbahadan sumkalar",
                  "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem semper parturient.",
                ),
              ],
            ),
          ),

          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) => _buildDot(index, isDark)),
              ),

              SizedBox(height: screenHeight * 0.02),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.08,
                  vertical: screenHeight * 0.04,
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBrandColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    minimumSize: Size(double.infinity, (screenHeight * 0.065).clamp(55, 70)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    if (_currentPage < 2) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeOutQuart,
                      );
                    } else {
                      Get.find<AuthController>().setFirstTimeDone();
                      Get.offAll(() => const SignScreen(), transition: Transition.rightToLeftWithFade);
                    }
                  },
                  child: Text(
                    _currentPage == 2 ? "BAŞLA" : "DOWAM ET",
                    style: TextStyle(
                      fontSize: (screenWidth * 0.045).clamp(16, 20),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index, bool isDark) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(right: 8),
      height: 8,
      width: _currentPage == index ? 28 : 8,
      decoration: BoxDecoration(
        color: _currentPage == index
            ? primaryBrandColor
            : (isDark ? Colors.white24 : Colors.black12),
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

  Widget _buildPage(BuildContext context, String img, String title, String desc) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
              img,
              height: screenHeight * 0.35,
              fit: BoxFit.contain
          ),
          SizedBox(height: screenHeight * 0.05),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: (screenWidth * 0.07).clamp(22, 30),
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
              height: 1.2,
            ),
          ),
          SizedBox(height: screenHeight * 0.02),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isDark ? Colors.white54 : Colors.grey[600],
              fontSize: (screenWidth * 0.038).clamp(14, 16),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}