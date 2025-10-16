import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/services/auth_service.dart';
import '../../data/services/storage_sesrvice.dart';
import '../../routes/app_routes.dart';

class SettingsController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  final StorageService _storageService = Get.find<StorageService>();

  final RxBool notificationsEnabled = true.obs;
  final RxBool darkModeEnabled = false.obs;
  final RxBool biometricEnabled = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }

  void _loadSettings() {
    notificationsEnabled.value = _storageService.read('notifications') ?? true;
    darkModeEnabled.value = _storageService.read('darkMode') ?? false;
    biometricEnabled.value = _storageService.read('biometric') ?? false;
  }

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
    _storageService.write('notifications', value);
  }

  void toggleDarkMode(bool value) {
    darkModeEnabled.value = value;
    _storageService.write('darkMode', value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleBiometric(bool value) {
    biometricEnabled.value = value;
    _storageService.write('biometric', value);
  }

  void logout() {
    Get.dialog(
      AlertDialog(
        title: Text('Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              _authService.logout();
              Get.offAllNamed(Routes.LOGIN);
            },
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }

  void clearCache() {
    Get.dialog(
      AlertDialog(
        title: Text('Clear Cache'),
        content: Text('This will clear all cached data. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              // Simulate cache clearing
              Get.snackbar('Success', 'Cache cleared successfully');
            },
            child: Text('Clear'),
          ),
        ],
      ),
    );
  }

  void deleteAccount() {
    Get.dialog(
      AlertDialog(
        title: Text('Delete Account'),
        content: Text('This action cannot be undone. Are you sure?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Get.back();
              // Simulate account deletion
              _authService.logout();
              Get.offAllNamed(Routes.LOGIN);
              Get.snackbar('Account Deleted', 'Your account has been deleted');
            },
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }
}
