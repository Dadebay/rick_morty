import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tz/core/app_config.dart';
import 'package:tz/data/services/storage_service.dart';

class ThemeController extends GetxController {
  final StorageService _storageService;

  ThemeController(this._storageService);

  var isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadTheme();
  }

  void _loadTheme() async {
    final storedTheme = await _storageService.getThemeMode();
    if (storedTheme != null) {
      isDarkMode.value = storedTheme;
      _applyTheme();
    } else {
      isDarkMode.value = Get.isPlatformDarkMode;
    }
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    _applyTheme();
    _storageService.saveThemeMode(isDarkMode.value);
  }

  void _applyTheme() {
    Get.changeTheme(isDarkMode.value ? AppTheme.darkTheme : AppTheme.lightTheme);
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }
}
