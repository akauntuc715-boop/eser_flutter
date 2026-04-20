import 'package:flutter/material.dart';

class AppThemes {
  static const Color nectarPink = Color(0xFFCA8385);

  static const Color darkBackground = Color(0xFF1F1F23);
  static const Color darkCard = Color(0xFF2A2A2F);
  static const Color darkInput = Color(0xFF25252A);

  static final light = ThemeData(
    useMaterial3: true,
    primaryColor: nectarPink,
    scaffoldBackgroundColor: Colors.white,
    brightness: Brightness.light,
    fontFamily: 'Gilroy',

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
          color: Color(0xFF181725), fontSize: 20, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: Colors.black),
    ),

    colorScheme: ColorScheme.fromSeed(
      seedColor: nectarPink,
      primary: nectarPink,
      onPrimary: Colors.white,
      brightness: Brightness.light,
      surface: Colors.white,
      onSurface: Colors.black,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
    ),

    dividerColor: Colors.grey.shade200,
    cardColor: Colors.white,

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: nectarPink,
      unselectedItemColor: Colors.black54,
      type: BottomNavigationBarType.fixed,
      elevation: 10,
    ),
  );

  static final dark = ThemeData(
    useMaterial3: true,
    primaryColor: nectarPink,
    scaffoldBackgroundColor: darkBackground,
    brightness: Brightness.dark,
    fontFamily: 'Gilroy',

    appBarTheme: const AppBarTheme(
      backgroundColor: darkBackground,
      elevation: 0,
      centerTitle: true,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: Colors.white),
    ),

    colorScheme: ColorScheme.fromSeed(
      seedColor: nectarPink,
      primary: nectarPink,
      onPrimary: Colors.white,
      brightness: Brightness.dark,
      surface: darkCard,
      onSurface: Colors.white.withOpacity(0.9),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkInput,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.white10),
      ),
    ),

    dividerColor: Colors.white10,
    cardColor: darkCard,

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: darkBackground,
      selectedItemColor: nectarPink,
      unselectedItemColor: Colors.white38,
      type: BottomNavigationBarType.fixed,
      elevation: 10,
    ),
  );
}