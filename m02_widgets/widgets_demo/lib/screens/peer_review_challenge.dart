// Lesson 2.7 — Peer-review challenge.
//
// The student picks one of three mock layouts and reproduces it.
// This screen ships ONE reference implementation (profile card)
// so the student has something to compare against.

import 'package:flutter/material.dart';

class PeerReviewChallengeScreen extends StatelessWidget {
  const PeerReviewChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('2.7 — Peer-review reference')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                Container(
                  height: 120,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        theme.colorScheme.primaryContainer,
                        theme.colorScheme.tertiaryContainer,
                      ],
                    ),
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -40),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: theme.colorScheme.surface,
                    child: const CircleAvatar(
                      radius: 36,
                      child: Text('VU'),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    children: [
                      Text(
                        'Vladimir Ushakov',
                        style: theme.textTheme.titleLarge,
                      ),
                      Text(
                        'Flutter course author',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _Metric(label: 'Lessons', value: '65'),
                          _Metric(label: 'Modules', value: '9'),
                          _Metric(label: 'Hours', value: '50'),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              onPressed: () {},
                              child: const Text('Follow'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              child: const Text('Message'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Checklist:\n'
                '• Stateless widgets composed into a card\n'
                '• Image header (gradient placeholder is fine)\n'
                '• Avatar overlaps the header\n'
                '• 3 metrics in equal columns\n'
                '• Two action buttons taking full width',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Text(label),
      ],
    );
  }
}
