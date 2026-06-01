// Lesson 4.6 — Now Playing / Popular screen.
//
// Fully wired against PopularProvider. Works on mock data when there is
// no TMDB key — see `lib/services/mock_data.dart`.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tmdb_provider/providers/favorites_provider.dart';
import 'package:tmdb_provider/providers/popular_provider.dart';

class PopularScreen extends StatefulWidget {
  const PopularScreen({super.key});

  @override
  State<PopularScreen> createState() => _PopularScreenState();
}

class _PopularScreenState extends State<PopularScreen> {
  @override
  void initState() {
    super.initState();
    // Kick off loading once the first frame is ready.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PopularProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Popular movies')),
      body: Consumer<PopularProvider>(
        builder: (context, popular, _) {
          switch (popular.status) {
            case PopularStatus.idle:
            case PopularStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case PopularStatus.error:
              return Center(child: Text('Error: ${popular.error}'));
            case PopularStatus.loaded:
              return RefreshIndicator(
                onRefresh: () => popular.load(),
                child: ListView.separated(
                  padding: const EdgeInsets.all(8),
                  itemCount: popular.movies.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final m = popular.movies[index];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(m.voteAverage.toStringAsFixed(1)),
                        ),
                        title: Text(m.title),
                        subtitle: Text(
                          m.overview,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: Selector<FavoritesProvider, bool>(
                          selector: (_, f) => f.contains(m.id),
                          builder: (_, isFav, _) => IconButton(
                            icon: Icon(
                              isFav
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                            ),
                            onPressed: () => context
                                .read<FavoritesProvider>()
                                .toggle(m.id),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
          }
        },
      ),
    );
  }
}
