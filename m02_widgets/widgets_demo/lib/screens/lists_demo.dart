// Lesson 2.4 — ListView, ListView.builder, GridView.

import 'package:flutter/material.dart';

class ListsDemoScreen extends StatelessWidget {
  const ListsDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('2.4 — Lists'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'ListView'),
              Tab(text: '.builder'),
              Tab(text: 'GridView'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _PlainListView(),
            _BuilderListView(),
            _GridViewSample(),
          ],
        ),
      ),
    );
  }
}

class _PlainListView extends StatelessWidget {
  const _PlainListView();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: const [
        ListTile(leading: Icon(Icons.flight), title: Text('Flights')),
        ListTile(leading: Icon(Icons.hotel), title: Text('Hotels')),
        ListTile(leading: Icon(Icons.car_rental), title: Text('Cars')),
        ListTile(leading: Icon(Icons.restaurant), title: Text('Food')),
      ],
    );
  }
}

class _BuilderListView extends StatelessWidget {
  const _BuilderListView();

  @override
  Widget build(BuildContext context) {
    final items = List<int>.generate(50, (i) => i + 1);
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final n = items[index];
        return ListTile(
          leading: CircleAvatar(child: Text('$n')),
          title: Text('Item #$n'),
          subtitle: const Text('Generated lazily by ListView.builder'),
        );
      },
    );
  }
}

class _GridViewSample extends StatelessWidget {
  const _GridViewSample();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemCount: 24,
      itemBuilder: (context, index) {
        return Card(
          color: Colors.primaries[index % Colors.primaries.length].shade200,
          child: Center(child: Text('#$index')),
        );
      },
    );
  }
}
