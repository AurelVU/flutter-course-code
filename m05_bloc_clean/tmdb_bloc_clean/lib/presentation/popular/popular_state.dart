// Lesson 5.7 — States.

import 'package:equatable/equatable.dart';
import 'package:tmdb_bloc_clean/domain/entities/movie.dart';

sealed class PopularState extends Equatable {
  const PopularState();

  @override
  List<Object?> get props => [];
}

final class PopularInitial extends PopularState {
  const PopularInitial();
}

final class PopularLoading extends PopularState {
  const PopularLoading();
}

final class PopularLoaded extends PopularState {
  const PopularLoaded(this.movies);
  final List<Movie> movies;

  @override
  List<Object?> get props => [movies];
}

final class PopularError extends PopularState {
  const PopularError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
