// Concrete repository. Falls back to the mock source when there is no
// TMDB key. Lesson 5.4 + 5.5.

import 'package:tmdb_bloc_clean/data/datasources/mock_movie_datasource.dart';
import 'package:tmdb_bloc_clean/data/datasources/remote_movie_datasource.dart';
import 'package:tmdb_bloc_clean/data/mappers/movie_mapper.dart';
import 'package:tmdb_bloc_clean/domain/entities/movie.dart';
import 'package:tmdb_bloc_clean/domain/repositories/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  MovieRepositoryImpl({
    required this.mock,
    this.remote,
  });

  final MockMovieDataSource mock;
  final RemoteMovieDataSource? remote;

  bool get useRemote => remote != null;

  @override
  Future<List<Movie>> popular({int page = 1}) async {
    final dtos = useRemote
        ? await remote!.popular(page: page)
        : await mock.popular();
    return dtos.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<Movie> details(int id) async {
    // TODO(student): hook remote.details(id) -> entity.
    throw UnimplementedError('lesson 5.11');
  }

  @override
  Future<List<Movie>> search(String query) async {
    // TODO(student): hook remote.search(query) -> entities.
    throw UnimplementedError('lesson 5.11');
  }
}
