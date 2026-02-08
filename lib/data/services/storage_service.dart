import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tz/data/models/character.dart';

class StorageService {
  static const String _favoritesKey = 'favorites';
  static const String _cacheKey = 'characters_cache';

  Future<void> saveFavorites(List<Character> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(favorites.map((e) => e.toJson()).toList());
    await prefs.setString(_favoritesKey, encoded);
  }

  Future<List<Character>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encoded = prefs.getString(_favoritesKey);
    if (encoded == null) return [];
    final List decoded = jsonDecode(encoded);
    return decoded.map((e) => Character.fromJson(e)).toList();
  }

  Future<void> cacheCharacters(List<Character> characters) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(characters.map((e) => e.toJson()).toList());
    await prefs.setString(_cacheKey, encoded);
  }

  Future<List<Character>> getCachedCharacters() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encoded = prefs.getString(_cacheKey);
    if (encoded == null) return [];
    final List decoded = jsonDecode(encoded);
    return decoded.map((e) => Character.fromJson(e)).toList();
  }
  static const String _themeKey = 'is_dark_mode';

  Future<void> saveThemeMode(bool isDarkMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDarkMode);
  }

  Future<bool?> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey);
  }
}
