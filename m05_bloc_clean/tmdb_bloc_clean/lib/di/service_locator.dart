// Lesson 5.8 — DI with get_it.
//
// Hand-written wiring; the student migrates to `injectable` if they want.

import 'package:get_it/get_it.dart';
import 'package:tmdb_bloc_clean/data/datasources/mock_movie_datasource.dart';
import 'package:tmdb_bloc_clean/data/datasources/remote_movie_datasource.dart';
import 'package:tmdb_bloc_clean/data/repositories/movie_repository_impl.dart';
import 'package:tmdb_bloc_clean/domain/repositories/movie_repository.dart';

final GetIt sl = GetIt.instance;

void configureDependencies({required String? apiKey}) {
  final hasKey = apiKey != null && apiKey.isNotEmpty;

  sl.registerLazySingleton(MockMovieDataSource.new);
  if (hasKey) {
    sl.registerLazySingleton<RemoteMovieDataSource>(
      () => RemoteMovieDataSource(apiKey: apiKey),
    );
  }
  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(
      mock: sl<MockMovieDataSource>(),
      remote: hasKey ? sl<RemoteMovieDataSource>() : null,
    ),
  );
}
