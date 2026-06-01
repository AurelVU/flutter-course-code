# M5 — BLoC + Clean Architecture (SKELETON)

> **This is a skeleton.** Architecture and DI are wired; the Popular
> screen works against a mock data source so the app boots and renders
> a list. Details, Search and Favorites are scaffolds with TODOs. The
> full implementation is the student's project — see lessons 5.1-5.13.

Same domain as M4 (TMDB), now properly layered.

## Layers

```
lib/
├── domain/                              # pure Dart, no Flutter
│   ├── entities/movie.dart              # Movie entity (Equatable)
│   ├── failures/failure.dart            # sealed Failure
│   └── repositories/movie_repository.dart  # abstract interface
├── data/
│   ├── dtos/movie_dto.dart              # JSON-shape twin
│   ├── mappers/movie_mapper.dart        # DTO -> Entity
│   ├── datasources/
│   │   ├── mock_movie_datasource.dart   # used when no TMDB key
│   │   └── remote_movie_datasource.dart # Dio (popular implemented)
│   └── repositories/movie_repository_impl.dart
├── di/service_locator.dart              # get_it wiring
├── presentation/
│   ├── popular/
│   │   ├── popular_bloc.dart            # implemented end-to-end
│   │   ├── popular_event.dart
│   │   ├── popular_state.dart
│   │   └── popular_screen.dart          # implemented end-to-end
│   ├── details/details_screen.dart      # TODO 5.11
│   ├── search/search_screen.dart        # TODO 5.11
│   └── favorites/favorites_screen.dart  # TODO 5.11
└── main.dart
```

## Run

```bash
cd tmdb_bloc_clean
flutter pub get
flutter run
```

Without a key the app uses the mock data source. With a key — copy
`.env.example` to `.env`, paste TMDB v3 key, the remote source kicks in.

## What the student does

1. Lessons 5.1-5.6 — copy this skeleton, follow the diff with M4.
2. Lesson 5.8 — optionally migrate to `injectable` with build_runner.
3. Lesson 5.9 — migrate DTOs to freezed + json_serializable.
4. Lesson 5.10 — extract use cases, decide where they pay off.
5. Lesson 5.11 — finish Details / Search / Favorites screens and BLoCs.
6. Lesson 5.13 — at least one bloc_test for `PopularBloc`.
