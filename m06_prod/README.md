# M6 — Production polish (SKELETON)

> **This is a skeleton.** It demonstrates three M6 cornerstones in a
> single tiny app: Hive favorites with a hand-written TypeAdapter,
> a persistent dark theme switch, and a connectivity_plus banner.
> The full M6 work (tests, splash, signed APK, ProGuard, etc.) is the
> student's task — guided by lessons 6.1-6.10.

## What's here

| Feature | Lesson | File |
|---|---|---|
| Hive box with a hand-written `TypeAdapter` | 6.2 | `lib/models/favorite_movie.dart`, `lib/services/favorites_service.dart` |
| connectivity_plus + offline banner | 6.4 | `lib/services/connectivity_service.dart`, `_ConnectivityBanner` |
| Dark theme switch persisted in SharedPreferences | 6.6 | `lib/theme/theme_controller.dart`, app bar PopupMenuButton |
| Release signing recipe | 6.8 | [`docs/SIGNING.md`](tmdb_prod/docs/SIGNING.md) |

## Run

```bash
cd tmdb_prod
flutter pub get
flutter run
```

Tap the **+** FAB to toggle a sample favourite; reopen the app, your
Hive box persists the data. Use the icon in the AppBar to flip between
system / light / dark themes. Toggle airplane mode on the device to see
the connectivity banner.
