// Lesson 4.9 — Favorites.
// SKELETON: in-memory FavoritesProvider only. The student persists to
// SharedPreferences (load on app start, save on every toggle).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tmdb_provider/providers/favorites_provider.dart';
import 'package:tmdb_provider/providers/popular_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: Consumer2<FavoritesProvider, PopularProvider>(
        builder: (context, favs, popular, _) {
          final movies = popular.movies
              .where((m) => favs.contains(m.id))
              .toList();
          if (movies.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No favorites yet.\n'
                  'Open the Popular screen, tap the heart icon on a movie.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return ListView.builder(
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final m = movies[index];
              return ListTile(
                title: Text(m.title),
                subtitle: Text(m.releaseDate),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => favs.toggle(m.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
