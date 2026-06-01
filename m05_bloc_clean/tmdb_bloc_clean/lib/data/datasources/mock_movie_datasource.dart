// Stub local data source — used when no TMDB key is configured.
//
// In production the student wires up Remote (Dio) + Local (Hive) sources;
// here we ship a hand-built JSON sample so the app compiles and runs.

import 'package:tmdb_bloc_clean/data/dtos/movie_dto.dart';

const mockJsonList = <Map<String, dynamic>>[
  {
    'id': 1,
    'title': 'Interstellar',
    'overview': 'A team of explorers travel through a wormhole in space.',
    'poster_path': '/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
    'vote_average': 8.4,
    'release_date': '2014-11-05',
  },
  {
    'id': 2,
    'title': 'Inception',
    'overview': 'A thief who steals corporate secrets through dream-sharing.',
    'poster_path': '/9gk7adHYeDvHkCSEqAvQNLV5Uge.jpg',
    'vote_average': 8.3,
    'release_date': '2010-07-15',
  },
  {
    'id': 3,
    'title': 'The Matrix',
    'overview': 'A computer hacker learns the true nature of reality.',
    'poster_path': '/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg',
    'vote_average': 8.2,
    'release_date': '1999-03-30',
  },
];

class MockMovieDataSource {
  Future<List<MovieDto>> popular() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return mockJsonList.map(MovieDto.fromJson).toList();
  }
}
