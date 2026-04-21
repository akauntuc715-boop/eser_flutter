import 'package:eser/Screens/splash_screen.dart';
import 'package:eser/controller/auth_controller.dart';
import 'package:eser/controller/cart_controller.dart';
import 'package:eser/controller/fav_controller.dart';
import 'package:eser/controller/language_controller.dart';
import 'package:eser/controller/navigation_controller.dart';
import 'package:eser/controller/comment_controller.dart';
import 'package:eser/controller/sign_controller.dart';
import 'package:eser/controller/sort_controller.dart';
import 'package:eser/controller/theme_controller.dart';
import 'package:eser/theme.dart';
import 'package:eser/utils/my_translations.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await GetStorage.init();
  Get.put(SignController());
  Get.put(ThemeController());
  Get.put(AuthController());
  Get.put(NavigationController());
  Get.put(CartController());
  Get.put(FavouriteController());
  Get.put(LanguageController());
  Get.put(SortController());
  Get.put(CommentController());


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final langController = Get.find<LanguageController>();
    return GetMaterialApp(
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
      title: 'Eser',
      translations: MyTranslations(),
      locale: langController.currentLocale,
      fallbackLocale: const Locale('en', 'US'),
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      themeMode: themeController.theme,


    );
  }
}