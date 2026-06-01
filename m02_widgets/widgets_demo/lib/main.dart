// Home screen with one button per M2 lesson.
// Tapping a button pushes the corresponding demo screen.

import 'package:flutter/material.dart';
import 'package:widgets_demo/screens/layout_demo.dart';
import 'package:widgets_demo/screens/lists_demo.dart';
import 'package:widgets_demo/screens/material_cupertino.dart';
import 'package:widgets_demo/screens/peer_review_challenge.dart';
import 'package:widgets_demo/screens/stateful_setstate.dart';
import 'package:widgets_demo/screens/stateless_demo.dart';
import 'package:widgets_demo/screens/themes_demo.dart';

void main() {
  runApp(const WidgetsDemoApp());
}

class WidgetsDemoApp extends StatelessWidget {
  const WidgetsDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'M2 — Widgets demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const HomeScreen(),
    );
  }
}

class _DemoEntry {
  const _DemoEntry({
    required this.title,
    required this.lesson,
    required this.builder,
  });
  final String title;
  final String lesson;
  final WidgetBuilder builder;
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final _demos = <_DemoEntry>[
    _DemoEntry(
      title: 'StatelessWidget & widget tree',
      lesson: '2.1',
      builder: (_) => const StatelessDemoScreen(),
    ),
    _DemoEntry(
      title: 'Material vs Cupertino',
      lesson: '2.2',
      builder: (_) => const MaterialCupertinoScreen(),
    ),
    _DemoEntry(
      title: 'Layout (Row, Column, Expanded, Stack)',
      lesson: '2.3',
      builder: (_) => const LayoutDemoScreen(),
    ),
    _DemoEntry(
      title: 'Lists (ListView.builder, GridView)',
      lesson: '2.4',
      builder: (_) => const ListsDemoScreen(),
    ),
    _DemoEntry(
      title: 'StatefulWidget & setState',
      lesson: '2.5',
      builder: (_) => const StatefulSetStateScreen(),
    ),
    _DemoEntry(
      title: 'Themes (Material 3, ColorScheme)',
      lesson: '2.6',
      builder: (_) => const ThemesDemoScreen(),
    ),
    _DemoEntry(
      title: 'Peer-review challenge',
      lesson: '2.7',
      builder: (_) => const PeerReviewChallengeScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('M2 — Widgets demo'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _demos.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final demo = _demos[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(demo.lesson)),
              title: Text(demo.title),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push<void>(
                MaterialPageRoute(builder: demo.builder),
              ),
            ),
          );
        },
      ),
    );
  }
}
