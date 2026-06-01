import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Text(
            'TODO (lesson 5.11):\n'
            '- Add a DetailsBloc with Requested/Loaded/Error states\n'
            '- Trigger Requested with movieId on init\n'
            '- Render entity returned by MovieRepository.details(id)',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
