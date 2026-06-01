// Lesson 2.6 — ThemeData, ColorScheme, Material 3.

import 'package:flutter/material.dart';

class ThemesDemoScreen extends StatefulWidget {
  const ThemesDemoScreen({super.key});

  @override
  State<ThemesDemoScreen> createState() => _ThemesDemoScreenState();
}

class _ThemesDemoScreenState extends State<ThemesDemoScreen> {
  Color _seed = Colors.indigo;
  Brightness _brightness = Brightness.light;

  static const _seeds = <Color>[
    Colors.indigo,
    Colors.teal,
    Colors.orange,
    Colors.pink,
    Colors.green,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seed,
        brightness: _brightness,
      ),
    );

    return Theme(
      data: theme,
      // Wrapping the body in Material so the new theme paints correctly.
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: const Text('2.6 — Themes'),
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Seed colour',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _seeds.map((c) {
                  final selected = c == _seed;
                  return ChoiceChip(
                    selected: selected,
                    label: Text(_colorName(c)),
                    avatar: CircleAvatar(backgroundColor: c, radius: 8),
                    onSelected: (_) => setState(() => _seed = c),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                value: _brightness == Brightness.dark,
                onChanged: (v) => setState(
                  () => _brightness = v ? Brightness.dark : Brightness.light,
                ),
                title: const Text('Dark mode'),
              ),
              const SizedBox(height: 16),
              const _SwatchGrid(),
              const SizedBox(height: 16),
              const _ButtonsRow(),
            ],
          ),
        ),
      ),
    );
  }

  String _colorName(Color c) {
    if (c == Colors.indigo) return 'Indigo';
    if (c == Colors.teal) return 'Teal';
    if (c == Colors.orange) return 'Orange';
    if (c == Colors.pink) return 'Pink';
    if (c == Colors.green) return 'Green';
    return 'Custom';
  }
}

class _SwatchGrid extends StatelessWidget {
  const _SwatchGrid();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pairs = <(String, Color, Color)>[
      ('primary', scheme.primary, scheme.onPrimary),
      ('secondary', scheme.secondary, scheme.onSecondary),
      ('tertiary', scheme.tertiary, scheme.onTertiary),
      ('surface', scheme.surface, scheme.onSurface),
      ('error', scheme.error, scheme.onError),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: pairs
          .map(
            (e) => Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.all(12),
              color: e.$2,
              child: Text(
                e.$1,
                style: TextStyle(color: e.$3, fontWeight: FontWeight.w600),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _ButtonsRow extends StatelessWidget {
  const _ButtonsRow();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        FilledButton(onPressed: () {}, child: const Text('Filled')),
        FilledButton.tonal(onPressed: () {}, child: const Text('Tonal')),
        OutlinedButton(onPressed: () {}, child: const Text('Outlined')),
        TextButton(onPressed: () {}, child: const Text('Text')),
        ElevatedButton(onPressed: () {}, child: const Text('Elevated')),
      ],
    );
  }
}
