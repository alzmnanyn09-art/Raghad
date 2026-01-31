import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/language_controller.dart';

class SettingsPage extends StatelessWidget {
  final AuthController _authController = Get.find();
  final LanguageController _languageController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'.tr),
              subtitle: Text(_authController.currentUserName.value),
              onTap: () {
                // Edit profile
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.language),
              title: Text('language'.tr),
              subtitle: Obx(() => Text(
                _languageController.currentLanguage.value == 'en'
                    ? 'english'.tr
                    : 'arabic'.tr,
              )),
              trailing: DropdownButton<String>(
                value: _languageController.currentLanguage.value,
                items: [
                  DropdownMenuItem(
                    value: 'en',
                    child: Text('english'.tr),
                  ),
                  DropdownMenuItem(
                    value: 'ar',
                    child: Text('arabic'.tr),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    _languageController.changeLanguage(value);
                  }
                },
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.notifications),
              title: Text('Notifications'.tr),
              trailing: Switch(
                value: true,
                onChanged: (value) {},
              ),
            ),
          ),
          SizedBox(height: 20),
          Card(
            color: Colors.red[50],
            child: ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text('logout'.tr, style: TextStyle(color: Colors.red)),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Logout'.tr),
                    content: Text('Are you sure you want to logout?'.tr),
                    actions: [
                      TextButton(
                        onPressed: () => Get.back(),
                        child: Text('Cancel'.tr),
                      ),
                      TextButton(
                        onPressed: () {
                          _authController.logout();
                        },
                        child: Text('Logout'.tr, style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}