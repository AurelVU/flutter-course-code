// Remote source — TODO for the student in lesson 5.5.

import 'package:dio/dio.dart';
import 'package:tmdb_bloc_clean/data/dtos/movie_dto.dart';

class RemoteMovieDataSource {
  RemoteMovieDataSource({required this.apiKey, Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://api.themoviedb.org/3',
                queryParameters: {'language': 'ru-RU'},
              ),
            );

  final String apiKey;
  final Dio _dio;

  Future<List<MovieDto>> popular({int page = 1}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/movie/popular',
      queryParameters: {'api_key': apiKey, 'page': page},
    );
    final data = response.data!;
    final results = data['results'] as List<dynamic>;
    return results
        .map((e) => MovieDto.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // TODO(student): /movie/{id} (lesson 5.11).
  Future<MovieDto> details(int id) =>
      throw UnimplementedError('lesson 5.11');

  // TODO(student): /search/movie (lesson 5.11).
  Future<List<MovieDto>> search(String query) =>
      throw UnimplementedError('lesson 5.11');
}
