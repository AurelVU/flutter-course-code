// Wrapper around a single Hive box. Lesson 6.2.

import 'package:hive_ce/hive.dart';
import 'package:tmdb_prod/models/favorite_movie.dart';

class FavoritesService {
  FavoritesService(this._box);
  final Box<FavoriteMovie> _box;

  static const _boxName = 'favorites';

  static Future<FavoritesService> open() async {
    final box = await Hive.openBox<FavoriteMovie>(_boxName);
    return FavoritesService(box);
  }

  List<FavoriteMovie> all() => _box.values.toList();

  bool contains(int id) => _box.containsKey(id);

  Future<void> add(FavoriteMovie movie) async {
    await _box.put(movie.id, movie);
  }

  Future<void> remove(int id) async {
    await _box.delete(id);
  }

  Stream<void> watch() => _box.watch().map((_) {});
}
