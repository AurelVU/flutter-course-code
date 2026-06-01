// Lesson 5.7 — BLoC with events and states.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmdb_bloc_clean/domain/repositories/movie_repository.dart';
import 'package:tmdb_bloc_clean/presentation/popular/popular_event.dart';
import 'package:tmdb_bloc_clean/presentation/popular/popular_state.dart';

class PopularBloc extends Bloc<PopularEvent, PopularState> {
  PopularBloc(this._repository) : super(const PopularInitial()) {
    on<PopularRequested>(_onRequested);
    on<PopularRefreshed>(_onRefreshed);
  }

  final MovieRepository _repository;

  Future<void> _onRequested(
    PopularRequested event,
    Emitter<PopularState> emit,
  ) async {
    emit(const PopularLoading());
    await _load(emit);
  }

  Future<void> _onRefreshed(
    PopularRefreshed event,
    Emitter<PopularState> emit,
  ) async {
    // Keep showing previous data while refreshing — UI does the spinner.
    await _load(emit);
  }

  Future<void> _load(Emitter<PopularState> emit) async {
    try {
      final movies = await _repository.popular();
      emit(PopularLoaded(movies));
    } on Exception catch (e) {
      emit(PopularError(e.toString()));
    }
  }
}
