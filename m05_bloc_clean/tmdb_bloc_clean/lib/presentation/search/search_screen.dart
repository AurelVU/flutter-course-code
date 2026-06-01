import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Text(
            'TODO (lesson 5.11):\n'
            '- SearchBloc with QueryChanged event\n'
            '- debounce by 400 ms inside the bloc (transformers)\n'
            '- list MovieRepository.search(query) results',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
