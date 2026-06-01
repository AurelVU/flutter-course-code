# M4 — Provider + ChangeNotifier (SKELETON)

> **This is a skeleton.** It boots, the Popular Movies screen works against
> mock data, but `details`, `search` and `favorites` are scaffolded with
> `TODO` notes. The full implementation is the student's project, guided
> by lessons 4.4-4.10 on Stepik.

The architecture is on Provider + ChangeNotifier, single layer (no Clean
Architecture yet — that's M5).

## Run

```bash
cd tmdb_provider
flutter pub get
flutter run
```

Without a TMDB key the app falls back to mock data — you'll still see
the popular movies screen scroll, the heart toggle update the favorites
tab, etc.

### Bringing in a real key

```bash
cp .env.example .env
# then edit .env and paste your TMDB v3 API key
```

Re-run the app; `TmdbService.popular()` will hit `api.themoviedb.org/3`.

## File map

| Path | What it is |
|---|---|
| `lib/main.dart` | App entry, MultiProvider, NavigationBar shell |
| `lib/models/movie.dart` | Movie entity + manual `fromJson` (4.5) |
| `lib/services/mock_data.dart` | Hand-built sample list, no key required |
| `lib/services/tmdb_service.dart` | Dio wrapper; mock-data fallback on missing key (4.4) |
| `lib/providers/popular_provider.dart` | ChangeNotifier wrapping Popular flow (4.3) |
| `lib/providers/favorites_provider.dart` | Favorites; needs SharedPreferences (4.9) |
| `lib/screens/popular_screen.dart` | **Implemented** — Consumer + RefreshIndicator |
| `lib/screens/details_screen.dart` | TODO 4.7 |
| `lib/screens/search_screen.dart` | TODO 4.8 |
| `lib/screens/favorites_screen.dart` | In-memory list; persist in 4.9 |

## What the student does

1. Lesson 4.4 — register at TMDB, paste key into `.env`.
2. Lesson 4.7 — implement `TmdbService.details(id)` and the Details screen with Hero.
3. Lesson 4.8 — wire `TmdbService.search(query)` and the Search screen with debounce.
4. Lesson 4.9 — persist favorites to SharedPreferences.
5. Lesson 4.10 — add proper error / retry handling in `PopularProvider.load()`.
