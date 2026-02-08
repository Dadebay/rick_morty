import 'package:dio/dio.dart';
import 'package:tz/data/models/character.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://rickandmortyapi.com/api',
  ));

  Future<Map<String, dynamic>> getCharacters({int page = 1}) async {
    try {
      final response =
          await _dio.get('/character', queryParameters: {'page': page});
      if (response.statusCode == 200) {
        final List results = response.data['results'];
        final Map<String, dynamic> info = response.data['info'];
        return {
          'characters': results.map((e) => Character.fromJson(e)).toList(),
          'next': info['next'] != null,
        };
      }
      throw Exception('Failed to load characters');
    } catch (e) {
      rethrow;
    }
  }
}
