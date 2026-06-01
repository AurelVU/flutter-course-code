// Lesson 2.2 — Material vs Cupertino, side by side.
//
// We don't decide platform automatically here — both styles are shown
// so the student can compare. Lesson 6.1 covers adaptive choice later.

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MaterialCupertinoScreen extends StatelessWidget {
  const MaterialCupertinoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('2.2 — Material vs Cupertino')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _Group(
            title: 'Material',
            child: _MaterialSamples(),
          ),
          SizedBox(height: 24),
          _Group(
            title: 'Cupertino',
            child: _CupertinoSamples(),
          ),
        ],
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: child,
          ),
        ),
      ],
    );
  }
}

class _MaterialSamples extends StatelessWidget {
  const _MaterialSamples();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
          onPressed: () {},
          child: const Text('ElevatedButton'),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () {},
          child: const Text('TextButton'),
        ),
        const SizedBox(height: 8),
        const TextField(
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'TextField',
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Switch(value: true, onChanged: (_) {}),
            const SizedBox(width: 8),
            const Text('Switch'),
          ],
        ),
      ],
    );
  }
}

class _CupertinoSamples extends StatelessWidget {
  const _CupertinoSamples();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CupertinoButton.filled(
          onPressed: () {},
          child: const Text('CupertinoButton.filled'),
        ),
        const SizedBox(height: 8),
        CupertinoButton(
          onPressed: () {},
          child: const Text('CupertinoButton'),
        ),
        const SizedBox(height: 8),
        const CupertinoTextField(
          placeholder: 'CupertinoTextField',
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            CupertinoSwitch(value: true, onChanged: (_) {}),
            const SizedBox(width: 8),
            const Text('CupertinoSwitch'),
          ],
        ),
      ],
    );
  }
}
