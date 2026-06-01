import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('M3 — Navigation & Forms')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Tile(
            title: 'List → details (go_router params)',
            subtitle: 'lessons 3.1, 3.2',
            onTap: () => context.go('/list'),
          ),
          _Tile(
            title: 'Form with validation',
            subtitle: 'lesson 3.3',
            onTap: () => context.go('/feedback'),
          ),
          _Tile(
            title: 'Dialog, SnackBar, BottomSheet',
            subtitle: 'lesson 3.4',
            onTap: () => context.go('/dialogs'),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
