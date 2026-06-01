import 'package:flutter_test/flutter_test.dart';
import 'package:tmdb_bloc_clean/data/datasources/mock_movie_datasource.dart';
import 'package:tmdb_bloc_clean/data/dtos/movie_dto.dart';
import 'package:tmdb_bloc_clean/data/mappers/movie_mapper.dart';

void main() {
  test('MovieDto.fromJson parses', () {
    final dto = MovieDto.fromJson({
      'id': 1,
      'title': 'a',
      'overview': 'b',
      'poster_path': '/c.jpg',
      'vote_average': 6.5,
      'release_date': '2020-01-01',
    });
    expect(dto.id, 1);
    expect(dto.title, 'a');
  });

  test('MovieDto -> Movie mapping preserves fields', () {
    final dto = MovieDto.fromJson({
      'id': 1,
      'title': 'a',
      'overview': 'b',
      'poster_path': '/c.jpg',
      'vote_average': 6.5,
      'release_date': '2020-01-01',
    });
    final entity = dto.toEntity();
    expect(entity.id, dto.id);
    expect(entity.title, dto.title);
    expect(entity.overview, dto.overview);
  });

  test('MockMovieDataSource returns non-empty list', () async {
    final dtos = await MockMovieDataSource().popular();
    expect(dtos, isNotEmpty);
  });
}
