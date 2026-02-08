import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tz/data/repositories/character_repository.dart';
import 'package:tz/data/services/api_service.dart';
import 'package:tz/data/services/storage_service.dart';
import 'package:tz/presentation/controllers/character_controller.dart';
import 'package:tz/presentation/controllers/theme_controller.dart';


class AppTheme {
  static const Color portalGreen = Color(0xFF97ce4c);
  static const Color obsidian = Color(0xFF0F1218);

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: portalGreen,
          primary: portalGreen,
          onPrimary: Colors.white,
          surface: Colors.white,
          secondary: const Color(0xFF2DB2FF),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF1F4F9),
        textTheme: GoogleFonts.outfitTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.black87),
          titleTextStyle: TextStyle(color: Colors.black87, fontWeight: FontWeight.w900, letterSpacing: 1),
        ),
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
      );

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: portalGreen,
          brightness: Brightness.dark,
          primary: portalGreen,
          surface: obsidian,
        ),
        scaffoldBackgroundColor: obsidian,
        textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        cardTheme: CardTheme(
          color: const Color(0xFF1E242C),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        ),
      );
}

class DependencyInjection {
  static void init() {
    final apiService = ApiService();
    final storageService = StorageService();
    final repository = CharacterRepository(apiService, storageService);

    Get.put(repository);
    Get.put(CharacterController(repository));
    Get.put(FavoriteController(repository));
    Get.put(ThemeController(storageService));
  }
}
