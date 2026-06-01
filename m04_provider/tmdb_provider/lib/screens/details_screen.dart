// Lesson 4.7 — Movie details.
// SKELETON: shows a placeholder. The student wires up two parallel
// requests (movie + credits) and the Hero animation.

import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({required this.id, super.key});

  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Movie #$id')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.movie_outlined, size: 96),
            SizedBox(height: 16),
            Text(
              'TODO (lesson 4.7):\n\n'
              '1. fetch /movie/{id} + /movie/{id}/credits in parallel\n'
              '2. show poster, overview, genres, top-billed cast\n'
              '3. wrap the poster in a Hero with tag = id',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
