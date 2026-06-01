import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Text(
            'TODO (lesson 5.11):\n'
            '- Hive box for favorite movie ids\n'
            '- FavoritesBloc emits set of ids\n'
            '- Cross-reference with popular state on this screen',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
