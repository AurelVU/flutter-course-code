// Built-in mock movie list so the app runs without a TMDB key.
// Replace by real Dio calls in `tmdb_service.dart` once the student
// completes lesson 4.4.

import 'package:tmdb_provider/models/movie.dart';

const mockMovies = <Movie>[
  Movie(
    id: 1,
    title: 'Interstellar',
    overview:
        'A team of explorers travel through a wormhole in space in an attempt '
        "to ensure humanity's survival.",
    posterPath: '/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
    voteAverage: 8.4,
    releaseDate: '2014-11-05',
  ),
  Movie(
    id: 2,
    title: 'Inception',
    overview: 'A thief who steals corporate secrets through dream-sharing '
        'technology is given the inverse task of planting an idea.',
    posterPath: '/9gk7adHYeDvHkCSEqAvQNLV5Uge.jpg',
    voteAverage: 8.3,
    releaseDate: '2010-07-15',
  ),
  Movie(
    id: 3,
    title: 'The Matrix',
    overview: 'A computer hacker learns from mysterious rebels about the true '
        'nature of his reality.',
    posterPath: '/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg',
    voteAverage: 8.2,
    releaseDate: '1999-03-30',
  ),
  Movie(
    id: 4,
    title: 'Spirited Away',
    overview: "During her family's move to the suburbs, a sullen 10-year-old "
        'girl wanders into a world ruled by gods and witches.',
    posterPath: '/39wmItIWsg5sZMyRUHLkWBcuVCM.jpg',
    voteAverage: 8.5,
    releaseDate: '2001-07-20',
  ),
  Movie(
    id: 5,
    title: 'Parasite',
    overview: 'Greed and class discrimination threaten the newly formed '
        'symbiotic relationship between the wealthy Park family and the '
        'destitute Kim clan.',
    posterPath: '/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg',
    voteAverage: 8.5,
    releaseDate: '2019-05-30',
  ),
];
