import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageController extends GetxController {
  final SharedPreferences prefs;

  LanguageController({required this.prefs});

  final Rx<Locale> locale = Rx<Locale>(Locale('en', 'US'));
  final RxString currentLanguage = 'en'.obs;

  @override
  void onInit() {
    super.onInit();
    loadSavedLanguage();
  }

  void loadSavedLanguage() {
    final savedLang = prefs.getString('language') ?? 'en';
    currentLanguage.value = savedLang;
    locale.value = savedLang == 'ar'
        ? Locale('ar', 'SA')
        : Locale('en', 'US');
  }

  void changeLanguage(String langCode) async {
    currentLanguage.value = langCode;
    locale.value = langCode == 'ar'
        ? Locale('ar', 'SA')
        : Locale('en', 'US');

    await prefs.setString('language', langCode);
    await Get.updateLocale(locale.value);
  }
}