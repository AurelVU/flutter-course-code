// TMDB production-polish skeleton — M6.
//
// Shows the three M6 cornerstones in one screen:
// 1. Hive-backed Favorites with a hand-written TypeAdapter (lesson 6.2)
// 2. Dark theme switch persisted via SharedPreferences (6.6)
// 3. connectivity_plus banner that appears when the device goes offline (6.4)
//
// A real polished app would have all the M5 BLoC layers, plus splash,
// signing, and so on — see docs/SIGNING.md for the release recipe (6.8).

import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmdb_prod/models/favorite_movie.dart';
import 'package:tmdb_prod/screens/home_screen.dart';
import 'package:tmdb_prod/services/connectivity_service.dart';
import 'package:tmdb_prod/services/favorites_service.dart';
import 'package:tmdb_prod/theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(FavoriteMovieAdapter());

  final prefs = await SharedPreferences.getInstance();
  final favorites = await FavoritesService.open();
  final themeController = ThemeController(prefs);
  final connectivity = ConnectivityService();

  runApp(
    TmdbProdApp(
      themeController: themeController,
      favorites: favorites,
      connectivity: connectivity,
    ),
  );
}

class TmdbProdApp extends StatelessWidget {
  const TmdbProdApp({
    required this.themeController,
    required this.favorites,
    required this.connectivity,
    super.key,
  });

  final ThemeController themeController;
  final FavoritesService favorites;
  final ConnectivityService connectivity;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeController,
      builder: (context, _) => MaterialApp(
        title: 'TMDB prod skeleton',
        debugShowCheckedModeBanner: false,
        themeMode: themeController.mode,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.purple,
            brightness: Brightness.dark,
          ),
        ),
        home: HomeScreen(
          themeController: themeController,
          favorites: favorites,
          connectivity: connectivity,
        ),
      ),
    );
  }
}
