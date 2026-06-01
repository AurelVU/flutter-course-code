// Lesson 2.5 — StatefulWidget, setState, lifecycle.

import 'package:flutter/material.dart';

class StatefulSetStateScreen extends StatefulWidget {
  const StatefulSetStateScreen({super.key});

  @override
  State<StatefulSetStateScreen> createState() => _StatefulSetStateScreenState();
}

class _StatefulSetStateScreenState extends State<StatefulSetStateScreen> {
  int _count = 0;
  bool _liked = false;
  final _log = <String>[];

  @override
  void initState() {
    super.initState();
    _log.add('initState');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _log.add('didChangeDependencies');
  }

  @override
  void dispose() {
    // Disposed when the widget leaves the tree — we cannot log here
    // because the widget is gone. Just shown for completeness.
    super.dispose();
  }

  void _increment() {
    setState(() {
      _count++;
    });
  }

  void _reset() {
    setState(() {
      _count = 0;
      _liked = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    _log.add('build (count=$_count)');
    return Scaffold(
      appBar: AppBar(title: const Text('2.5 — StatefulWidget')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '$_count',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FilledButton.icon(
                          onPressed: _increment,
                          icon: const Icon(Icons.add),
                          label: const Text('Increment'),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: _reset,
                          child: const Text('Reset'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              value: _liked,
              onChanged: (v) => setState(() => _liked = v),
              title: const Text('Liked'),
              secondary: Icon(_liked ? Icons.favorite : Icons.favorite_border),
            ),
            const SizedBox(height: 16),
            Text(
              'Lifecycle log (last 6):',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Expanded(
              child: ListView(
                children: _log
                    .reversed
                    .take(6)
                    .map((e) => ListTile(dense: true, title: Text(e)))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
