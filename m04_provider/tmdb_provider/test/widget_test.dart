import 'package:flutter_test/flutter_test.dart';
import 'package:tmdb_provider/models/movie.dart';
import 'package:tmdb_provider/providers/favorites_provider.dart';
import 'package:tmdb_provider/services/mock_data.dart';

void main() {
  test('mock list is non-empty and has unique ids', () {
    expect(mockMovies, isNotEmpty);
    final ids = mockMovies.map((m) => m.id).toSet();
    expect(ids.length, equals(mockMovies.length));
  });

  test('Movie.fromJson parses minimum fields', () {
    final m = Movie.fromJson({
      'id': 99,
      'title': 'Test',
      'overview': 'Synopsis',
      'poster_path': '/x.jpg',
      'vote_average': 7.2,
      'release_date': '2020-01-01',
    });
    expect(m.id, 99);
    expect(m.title, 'Test');
    expect(m.posterUrl, 'https://image.tmdb.org/t/p/w500/x.jpg');
  });

  test('FavoritesProvider toggles ids', () {
    final favs = FavoritesProvider();
    expect(favs.contains(1), isFalse);
    favs.toggle(1);
    expect(favs.contains(1), isTrue);
    favs.toggle(1);
    expect(favs.contains(1), isFalse);
  });
}
