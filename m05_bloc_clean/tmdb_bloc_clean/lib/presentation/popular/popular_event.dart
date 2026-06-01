// Lesson 5.7 — Events.

import 'package:equatable/equatable.dart';

sealed class PopularEvent extends Equatable {
  const PopularEvent();

  @override
  List<Object?> get props => [];
}

final class PopularRequested extends PopularEvent {
  const PopularRequested();
}

final class PopularRefreshed extends PopularEvent {
  const PopularRefreshed();
}
