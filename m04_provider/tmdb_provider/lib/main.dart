// TMDB Provider skeleton — M4 of the Stepik Flutter course.
//
// Architecture in place; the popular movies screen works against
// `mock_data.dart` so the app can be run without a TMDB key.
// Other screens (details, search, favorites) are scaffolded with TODOs
// that the student fills in as they go through lessons 4.7-4.9.

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:tmdb_provider/providers/favorites_provider.dart';
import 'package:tmdb_provider/providers/popular_provider.dart';
import 'package:tmdb_provider/screens/details_screen.dart';
import 'package:tmdb_provider/screens/favorites_screen.dart';
import 'package:tmdb_provider/screens/popular_screen.dart';
import 'package:tmdb_provider/screens/search_screen.dart';
import 'package:tmdb_provider/services/tmdb_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Try the real `.env` file first; fall back to the example so the
  // demo always runs. The example file ships with an empty key, which
  // makes TmdbService return mock data.
  try {
    await dotenv.load();
  } on Exception catch (_) {
    await dotenv.load(fileName: '.env.example');
  }

  final apiKey = dotenv.maybeGet('TMDB_API_KEY');
  final service = TmdbService(apiKey: apiKey);

  runApp(TmdbProviderApp(service: service));
}

class TmdbProviderApp extends StatelessWidget {
  const TmdbProviderApp({required this.service, super.key});

  final TmdbService service;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<TmdbService>.value(value: service),
        ChangeNotifierProvider<PopularProvider>(
          create: (_) => PopularProvider(service),
        ),
        ChangeNotifierProvider<FavoritesProvider>(
          create: (_) => FavoritesProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'TMDB (Provider) — skeleton',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        ),
        home: const HomeShell(),
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _screens = <Widget>[
    PopularScreen(),
    SearchScreen(),
    FavoritesScreen(),
    DetailsScreen(id: 0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.local_fire_department_outlined),
            selectedIcon: Icon(Icons.local_fire_department),
            label: 'Popular',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(Icons.movie_outlined),
            label: 'Details',
          ),
        ],
      ),
    );
  }
}
