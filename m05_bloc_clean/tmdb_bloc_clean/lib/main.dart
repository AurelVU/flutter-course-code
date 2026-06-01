// TMDB BLoC + Clean Architecture skeleton — M5 of the Stepik Flutter course.
//
// SKELETON: the Popular screen is fully wired (BLoC + repository + mock).
// Other screens are scaffolds with TODOs.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:tmdb_bloc_clean/di/service_locator.dart';
import 'package:tmdb_bloc_clean/domain/repositories/movie_repository.dart';
import 'package:tmdb_bloc_clean/presentation/details/details_screen.dart';
import 'package:tmdb_bloc_clean/presentation/favorites/favorites_screen.dart';
import 'package:tmdb_bloc_clean/presentation/popular/popular_bloc.dart';
import 'package:tmdb_bloc_clean/presentation/popular/popular_event.dart';
import 'package:tmdb_bloc_clean/presentation/popular/popular_screen.dart';
import 'package:tmdb_bloc_clean/presentation/search/search_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load();
  } on Exception catch (_) {
    await dotenv.load(fileName: '.env.example');
  }

  final apiKey = dotenv.maybeGet('TMDB_API_KEY');
  configureDependencies(apiKey: apiKey);

  runApp(const TmdbBlocCleanApp());
}

class TmdbBlocCleanApp extends StatelessWidget {
  const TmdbBlocCleanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TMDB (BLoC + Clean) — skeleton',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
      ),
      home: BlocProvider(
        create: (_) => PopularBloc(sl<MovieRepository>())
          ..add(const PopularRequested()),
        child: const HomeShell(),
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
    DetailsScreen(),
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
