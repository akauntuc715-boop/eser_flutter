import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LanguageController extends GetxController {
  final _box = GetStorage();
  final _key = 'language_code';
  final _countryKey = 'country_code';

  var selectedLanguage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    selectedLanguage.value = _box.read(_key) ?? 'tk';
  }

  Locale get currentLocale {
    String lang = _box.read(_key) ?? 'tk';
    String country = _box.read(_countryKey) ?? 'TM';
    return Locale(lang, country);
  }

  void changeLanguage(String langCode, String countryCode) {
    var locale = Locale(langCode, countryCode);

    Get.updateLocale(locale);

    selectedLanguage.value = langCode;

    _box.write(_key, langCode);
    _box.write(_countryKey, countryCode);

    Get.back();
  }
}