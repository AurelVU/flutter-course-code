# Example prompts — Flutter + AI agents

Copy / adapt these into Claude Code, Cursor Composer, or whichever
agent you use. The course covers them in lesson **7.7**.

## 1. Build a screen from a screenshot

> Attached is a screenshot of a Spotify-style "Now playing" screen.
> Build a Flutter widget `NowPlayingScreen` that reproduces the layout
> using Material 3, no third-party packages. Place it under
> `lib/presentation/now_playing/now_playing_screen.dart`. Make sure
> `flutter analyze` is clean. Use `Theme.of(context).colorScheme` for
> all colours; do not hard-code hex.

## 2. Generate tests for an existing bloc

> Open `lib/presentation/popular/popular_bloc.dart`. Generate a
> `test/presentation/popular/popular_bloc_test.dart` using `bloc_test`
> that covers:
>  - happy path: `PopularRequested` → `[Loading, Loaded]`
>  - error path: repository throws → `[Loading, Error]`
>  - refresh: `PopularRefreshed` after a loaded state → `[Loaded]`
>    (no Loading)
>
> Mock the `MovieRepository` with `mocktail`. Assume `Movie` and `Failure`
> are imported correctly. Run `flutter test test/presentation/popular/`
> at the end.

## 3. Refactor to Clean Architecture

> The class `lib/legacy/movies_cubit.dart` mixes HTTP, parsing, and state.
> Split it into:
>  - `domain/entities/movie.dart`, `domain/repositories/movie_repository.dart`
>  - `data/dtos/movie_dto.dart`, `data/repositories/movie_repository_impl.dart`
>  - `presentation/movies/movies_bloc.dart`
>
> Wire it through `get_it` in `di/service_locator.dart`. Don't change
> the screen-level UI; only the data flow. After the refactor, `flutter
> analyze` and `flutter test` must pass.

## 4. Add a loading skeleton

> Add a shimmer placeholder for `lib/presentation/popular/popular_screen.dart`
> when the bloc state is `PopularLoading`. Use `shimmer` from pub.dev.
> Update `pubspec.yaml` accordingly. Use a `ListView.builder` with 6
> grey card placeholders to match the loaded layout.

## 5. Write CHANGELOG.md from git log

> Look at the last 20 commits with `git log --oneline -20`. Group them
> into "Added", "Changed", "Fixed", "Removed" sections under a new
> `## [Unreleased]` heading at the top of `CHANGELOG.md` (create the
> file if absent). Use the Keep a Changelog format.

## 6. Convert a Provider feature to BLoC

> `lib/screens/favorites_screen.dart` uses `Consumer<FavoritesProvider>`.
> Re-implement it with `flutter_bloc`:
>  - `FavoritesBloc` with events `FavoritesRequested`, `FavoriteToggled(int id)`
>  - sealed states: `FavoritesInitial`, `FavoritesLoaded(Set<int>)`
>  - Bloc receives `FavoritesService` via constructor
> Make sure the screen still works in the existing `MultiProvider` setup;
> add a `BlocProvider` next to the `ChangeNotifierProvider`s.

## 7. Add bloc_test, mocktail to pubspec and run

> Add `bloc_test`, `mocktail` to `dev_dependencies` with the latest
> compatible versions. Then `flutter pub get`. Then implement a test
> for `lib/presentation/search/search_bloc.dart` that covers the
> debounce behaviour: emitting `QueryChanged('a')` then `QueryChanged('ab')`
> within 100 ms should only trigger one repository call.

## 8. Investigate a crash log

> Here's a stack trace from `flutter run`:
> ```
> ════════ Exception caught by widgets library ═══════════════════════
> RangeError (index): Invalid value: Only valid value is 0: 1
> When the exception was thrown, this was the stack:
> #0  ...
> ```
> Find the offending widget, propose a fix that handles an empty list,
> and add a test for the empty case.

## 9. Adapt a screen to landscape

> Open `lib/presentation/details/details_screen.dart`. Make it adapt to
> landscape (width ≥ 600): poster and synopsis side by side instead of
> stacked. Use `LayoutBuilder`. Keep the existing portrait behaviour
> unchanged.

## 10. Migrate to a new dependency major version

> `pubspec.yaml` pins `flutter_bloc: ^9.0.0`. `flutter_bloc` released
> v10. Read its CHANGELOG, list the breaking changes in this codebase,
> apply them, run tests. Do NOT silently upgrade other packages.
