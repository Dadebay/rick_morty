import 'package:tz/data/models/character.dart';
import 'package:tz/data/services/api_service.dart';
import 'package:tz/data/services/storage_service.dart';

class CharacterRepository {
  final ApiService _apiService;
  final StorageService _storageService;

  CharacterRepository(this._apiService, this._storageService);

  Future<Map<String, dynamic>> getCharacters({int page = 1}) async {
    try {
      final data = await _apiService.getCharacters(page: page);
      final List<Character> newCharacters = data['characters'];
      
      if (page == 1) {
        // Fresh start: clear cache and save first page
        await _storageService.cacheCharacters(newCharacters);
      } else {
        // Append to existing cache
        final currentCache = await _storageService.getCachedCharacters();
        // Avoid duplicates if any
        final Set<int> existingIds = currentCache.map((e) => e.id).toSet();
        for (var char in newCharacters) {
          if (!existingIds.contains(char.id)) {
            currentCache.add(char);
          }
        }
        await _storageService.cacheCharacters(currentCache);
      }
      return data;
    } catch (e) {
      if (page == 1) {
        final cached = await _storageService.getCachedCharacters();
        if (cached.isNotEmpty) {
          return {
            'characters': cached,
            'next': false, // No more pages when offline
            'isOffline': true,
          };
        }
      }
      rethrow;
    }
  }

  Future<List<Character>> getFavorites() async {
    return await _storageService.getFavorites();
  }

  Future<void> toggleFavorite(Character character) async {
    final favorites = await _storageService.getFavorites();
    final index = favorites.indexWhere((e) => e.id == character.id);
    if (index != -1) {
      favorites.removeAt(index);
    } else {
      favorites.add(character);
    }
    await _storageService.saveFavorites(favorites);
  }
}
