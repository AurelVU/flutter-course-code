// Mapper DTO -> Entity. Lesson 5.5.

import 'package:tmdb_bloc_clean/data/dtos/movie_dto.dart';
import 'package:tmdb_bloc_clean/domain/entities/movie.dart';

extension MovieDtoMapper on MovieDto {
  Movie toEntity() => Movie(
        id: id,
        title: title,
        overview: overview,
        posterPath: posterPath,
        voteAverage: voteAverage,
        releaseDate: releaseDate,
      );
}
