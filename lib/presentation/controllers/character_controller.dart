import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tz/data/models/character.dart';
import 'package:tz/data/repositories/character_repository.dart';

class CharacterController extends GetxController {
  final CharacterRepository _repository;

  CharacterController(this._repository);

  var characters = <Character>[].obs;
  var isLoading = false.obs;
  var hasNext = true.obs;
  var page = 1;

  @override
  void onInit() {
    super.onInit();
    fetchCharacters();
  }

  Future<void> fetchCharacters() async {
    if (isLoading.value || !hasNext.value) return;

    isLoading.value = true;
    try {
      final data = await _repository.getCharacters(page: page);
      characters.addAll(data['characters']);
      hasNext.value = data['next'];
      page++;

      if (data['isOffline'] == true) {
        Get.snackbar(
          'OFFLINE MODE',
          'Showing previously downloaded characters.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFF97ce4c).withOpacity(0.8),
          colorText: Colors.black,
          margin: const EdgeInsets.all(20),
          duration: const Duration(seconds: 4),
        );
      }
    } catch (e) {
      Get.snackbar('CONNECTION ERROR', 'No internet and no cached data found.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshCharacters() async {
    page = 1;
    hasNext.value = true;
    characters.clear();
    await fetchCharacters();
  }
}

class FavoriteController extends GetxController {
  final CharacterRepository _repository;

  FavoriteController(this._repository);

  var favorites = <Character>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final list = await _repository.getFavorites();
    favorites.assignAll(list);
  }

  Future<void> toggleFavorite(Character character) async {
    await _repository.toggleFavorite(character);
    await loadFavorites();
  }

  bool isFavorite(int id) {
    return favorites.any((e) => e.id == id);
  }
}
