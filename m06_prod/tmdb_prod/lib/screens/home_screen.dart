import 'package:flutter/material.dart';
import 'package:tmdb_prod/models/favorite_movie.dart';
import 'package:tmdb_prod/services/connectivity_service.dart';
import 'package:tmdb_prod/services/favorites_service.dart';
import 'package:tmdb_prod/theme/theme_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.themeController,
    required this.favorites,
    required this.connectivity,
    super.key,
  });

  final ThemeController themeController;
  final FavoritesService favorites;
  final ConnectivityService connectivity;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _nextSampleIndex = 0;

  // Hand-built sample list. The non-const constructor blocks a `const`
  // declaration, so we keep it as a late final field.
  late final List<FavoriteMovie> _samples = [
    FavoriteMovie(id: 1, title: 'Interstellar', posterPath: null),
    FavoriteMovie(id: 2, title: 'Inception', posterPath: null),
    FavoriteMovie(id: 3, title: 'The Matrix', posterPath: null),
    FavoriteMovie(id: 4, title: 'Spirited Away', posterPath: null),
  ];

  Future<void> _addSampleFavorite() async {
    final next = _samples[_nextSampleIndex % _samples.length];
    _nextSampleIndex++;
    if (widget.favorites.contains(next.id)) {
      await widget.favorites.remove(next.id);
    } else {
      await widget.favorites.add(next);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TMDB prod skeleton'),
        actions: [
          AnimatedBuilder(
            animation: widget.themeController,
            builder: (context, _) {
              final mode = widget.themeController.mode;
              return PopupMenuButton<ThemeMode>(
                icon: Icon(switch (mode) {
                  ThemeMode.dark => Icons.dark_mode,
                  ThemeMode.light => Icons.light_mode,
                  ThemeMode.system => Icons.brightness_auto,
                }),
                onSelected: widget.themeController.set,
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: ThemeMode.system,
                    child: Text('System'),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.light,
                    child: Text('Light'),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.dark,
                    child: Text('Dark'),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _ConnectivityBanner(connectivity: widget.connectivity),
          Expanded(
            child: StreamBuilder<void>(
              stream: widget.favorites.watch(),
              builder: (context, _) {
                final items = widget.favorites.all();
                if (items.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'No favorites yet.\n'
                        'Tap the + button to add a sample.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final m = items[index];
                    return ListTile(
                      leading: CircleAvatar(child: Text('${m.id}')),
                      title: Text(m.title),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => widget.favorites.remove(m.id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addSampleFavorite,
        tooltip: 'Toggle a sample favorite',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _ConnectivityBanner extends StatelessWidget {
  const _ConnectivityBanner({required this.connectivity});
  final ConnectivityService connectivity;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: connectivity.onConnectivityChanged,
      initialData: true,
      builder: (context, snap) {
        final online = snap.data ?? true;
        if (online) return const SizedBox.shrink();
        return Container(
          width: double.infinity,
          color: Theme.of(context).colorScheme.errorContainer,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          child: Row(
            children: [
              const Icon(Icons.wifi_off, size: 18),
              const SizedBox(width: 8),
              Text(
                'Offline — showing cached favorites',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onErrorContainer,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
