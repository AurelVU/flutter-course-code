// Capstone starter — replace this scaffold with your own app.
//
// Before you start:
//  1. Read ../RUBRIC.md and ../README.md.
//  2. Decide which stack you're going to use (Provider+ChangeNotifier
//     from M4 OR BLoC+Clean from M5). Stick to one — see rubric #4.
//  3. Pick a data source (public API or local DB). Rubric #3.
//  4. Sketch at least three screens. Rubric #2.
//
// TODO(you): replace the placeholder home screen with your real entry point.

import 'package:flutter/material.dart';

void main() {
  runApp(const CapstoneApp());
}

class CapstoneApp extends StatelessWidget {
  const CapstoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Capstone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),
      home: const _PlaceholderHome(),
    );
  }
}

class _PlaceholderHome extends StatelessWidget {
  const _PlaceholderHome();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Capstone starter')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Text(
            'Replace this widget with your app\n'
            'and tick off the rubric in m08_capstone/RUBRIC.md',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
