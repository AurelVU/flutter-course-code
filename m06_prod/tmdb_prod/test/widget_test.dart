import 'package:flutter_test/flutter_test.dart';
import 'package:tmdb_prod/models/favorite_movie.dart';

void main() {
  test('FavoriteMovie holds its data', () {
    final m = FavoriteMovie(
      id: 42,
      title: 'Foo',
      posterPath: '/x.jpg',
    );
    expect(m.id, 42);
    expect(m.title, 'Foo');
    expect(m.posterPath, '/x.jpg');
  });
}
