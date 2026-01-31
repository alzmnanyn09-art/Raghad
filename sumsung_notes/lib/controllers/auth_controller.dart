import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart';
import '../database/models.dart';

class AuthController extends GetxController {
  final SharedPreferences prefs;

  AuthController({required this.prefs});

  final RxBool isLoggedIn = false.obs;
  final RxInt currentUserId = 0.obs;
  final RxString currentUserName = ''.obs;

  Future<bool> checkLoginStatus() async {
    final userId = prefs.getInt('user_id');
    if (userId != null) {
      currentUserId.value = userId;
      currentUserName.value = prefs.getString('user_name') ?? '';
      isLoggedIn.value = true;
      return true;
    }
    return false;
  }

  Future<bool> login(String email, String password) async {
    try {
      final dbHelper = DatabaseHelper();
      final user = await dbHelper.getUserByEmail(email);

      if (user != null && user.password == password) {
        await prefs.setInt('user_id', user.id!);
        await prefs.setString('user_name', user.name);
        await prefs.setString('user_email', email);

        currentUserId.value = user.id!;
        currentUserName.value = user.name;
        isLoggedIn.value = true;

        return true;
      }
      return false;
    } catch (e) {
      print('Login error: $e');
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    try {
      final dbHelper = DatabaseHelper();

      // Check if user exists
      final existingUser = await dbHelper.getUserByEmail(email);
      if (existingUser != null) {
        Get.snackbar(
          'Error'.tr,
          'Email already exists'.tr,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return false;
      }

      // Create new user
      final user = User(
        name: name,
        email: email,
        password: password,
        createdAt: DateTime.now().toIso8601String(),
      );

      final id = await dbHelper.insertUser(user);
      if (id > 0) {
        Get.snackbar(
          'Success'.tr,
          'Registration successful'.tr,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return true;
      }
      return false;
    } catch (e) {
      print('Registration error: $e');
      return false;
    }
  }

  Future<void> logout() async {
    await prefs.remove('user_id');
    await prefs.remove('user_name');
    await prefs.remove('user_email');

    isLoggedIn.value = false;
    currentUserId.value = 0;
    currentUserName.value = '';

    Get.offAllNamed('/');
  }
}