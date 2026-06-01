// Lesson 4.4 — TMDB HTTP client.
//
// SKELETON: when no API key is configured we return mock data. Once the
// student wires up flutter_dotenv with their TMDB v3 API key, swap the
// implementation in `popular()` to a real Dio call. The rest of the
// scaffold — `search()`, `details()`, etc. — is the student's job.

import 'package:dio/dio.dart';
import 'package:tmdb_provider/models/movie.dart';
import 'package:tmdb_provider/services/mock_data.dart';

class TmdbService {
  TmdbService({this.apiKey})
      : _dio = Dio(
          BaseOptions(
            baseUrl: 'https://api.themoviedb.org/3',
            queryParameters: {'language': 'ru-RU'},
          ),
        );

  final String? apiKey;
  final Dio _dio;

  bool get hasApiKey => apiKey != null && apiKey!.isNotEmpty;

  Future<List<Movie>> popular({int page = 1}) async {
    if (!hasApiKey) {
      // Pretend network latency so the UI shows its loading state.
      await Future<void>.delayed(const Duration(milliseconds: 400));
      return mockMovies;
    }
    final response = await _dio.get<Map<String, dynamic>>(
      '/movie/popular',
      queryParameters: {'api_key': apiKey, 'page': page},
    );
    final data = response.data!;
    final results = data['results'] as List<dynamic>;
    return results
        .map((e) => Movie.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // TODO(student): implement in lesson 4.7 — fetch /movie/{id}.
  Future<Movie> details(int id) {
    throw UnimplementedError('Implement details() in lesson 4.7');
  }

  // TODO(student): implement in lesson 4.8 — debounced search.
  Future<List<Movie>> search(String query) {
    throw UnimplementedError('Implement search() in lesson 4.8');
  }
}
