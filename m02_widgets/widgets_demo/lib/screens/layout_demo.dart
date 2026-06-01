// Lesson 2.3 — Row / Column / Expanded / Stack / constraints.

import 'package:flutter/material.dart';

class LayoutDemoScreen extends StatelessWidget {
  const LayoutDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('2.3 — Layout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _Section(
            title: 'Row + Expanded',
            child: _RowExpanded(),
          ),
          _Section(
            title: 'Row + flex ratios',
            child: _RowFlex(),
          ),
          _Section(
            title: 'Column with mainAxisAlignment',
            child: SizedBox(height: 150, child: _ColumnAligned()),
          ),
          _Section(
            title: 'Stack + Positioned',
            child: SizedBox(height: 150, child: _StackDemo()),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box(this.label, {this.color = Colors.blue});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      alignment: Alignment.center,
      color: color,
      child: Text(label, style: const TextStyle(color: Colors.white)),
    );
  }
}

class _RowExpanded extends StatelessWidget {
  const _RowExpanded();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        SizedBox(width: 60, child: _Box('60px')),
        Expanded(child: _Box('Expanded', color: Colors.green)),
        SizedBox(width: 80, child: _Box('80px', color: Colors.deepPurple)),
      ],
    );
  }
}

class _RowFlex extends StatelessWidget {
  const _RowFlex();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: _Box('flex 1')),
        Expanded(flex: 2, child: _Box('flex 2', color: Colors.green)),
        Expanded(flex: 3, child: _Box('flex 3', color: Colors.deepPurple)),
      ],
    );
  }
}

class _ColumnAligned extends StatelessWidget {
  const _ColumnAligned();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      padding: const EdgeInsets.all(8),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _Box('top'),
          _Box('middle', color: Colors.green),
          _Box('bottom', color: Colors.deepPurple),
        ],
      ),
    );
  }
}

class _StackDemo extends StatelessWidget {
  const _StackDemo();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: Colors.amber.shade100),
        const Positioned(
          left: 20,
          top: 20,
          child: _Box('top-left'),
        ),
        const Positioned(
          right: 20,
          bottom: 20,
          child: _Box('bottom-right', color: Colors.green),
        ),
        Align(
          child: Container(
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(8),
            child: const Text(
              'center',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
