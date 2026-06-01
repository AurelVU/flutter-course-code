// Abstract repository — lives in domain, implemented in data.
// Lesson 5.4.

import 'package:tmdb_bloc_clean/domain/entities/movie.dart';

abstract interface class MovieRepository {
  Future<List<Movie>> popular({int page = 1});
  Future<Movie> details(int id);
  Future<List<Movie>> search(String query);
}
