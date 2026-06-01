// Lesson 4.8 — Search with debounce.
// SKELETON: stub UI. The student wires the Dio call + Timer-based debounce.

import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search, size: 96),
            SizedBox(height: 16),
            Text(
              'TODO (lesson 4.8):\n\n'
              '1. add a TextField in the AppBar\n'
              '2. debounce input by ~400 ms using Timer\n'
              '3. call TmdbService.search(query) and show results\n'
              '4. handle empty / loading / error states',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
