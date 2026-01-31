import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:samsung_notes/controllers/auth_controller.dart';
import 'package:samsung_notes/controllers/notes_controller.dart';  // أضف هذا
import 'package:samsung_notes/controllers/language_controller.dart';
import 'package:samsung_notes/pages/home_page.dart';
import 'package:samsung_notes/pages/login_page.dart';
import 'package:samsung_notes/utils/localization.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SharedPreferences
  final prefs = await SharedPreferences.getInstance();

  // Initialize controllers
  Get.put(LanguageController(prefs: prefs));
  Get.put(AuthController(prefs: prefs));
  Get.put(NotesController());  // أضف هذا السطر

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final languageController = Get.find<LanguageController>();

    return GetMaterialApp(
      title: 'Samsung Notes',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
      home: FutureBuilder(
        future: Get.find<AuthController>().checkLoginStatus(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return snapshot.data == true ? HomePage() : LoginPage();
        },
      ),
      translations: Localization(),
      locale: languageController.locale.value,
      fallbackLocale: Locale('en', 'US'),
      debugShowCheckedModeBanner: false,
    );
  }
}