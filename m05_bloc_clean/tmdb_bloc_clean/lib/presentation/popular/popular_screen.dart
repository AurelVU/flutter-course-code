import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmdb_bloc_clean/presentation/popular/popular_bloc.dart';
import 'package:tmdb_bloc_clean/presentation/popular/popular_event.dart';
import 'package:tmdb_bloc_clean/presentation/popular/popular_state.dart';

class PopularScreen extends StatelessWidget {
  const PopularScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Popular movies (BLoC)')),
      body: BlocBuilder<PopularBloc, PopularState>(
        builder: (context, state) {
          return switch (state) {
            PopularInitial() || PopularLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
            PopularError(:final message) =>
              Center(child: Text('Error: $message')),
            PopularLoaded(:final movies) => RefreshIndicator(
                onRefresh: () async => context
                    .read<PopularBloc>()
                    .add(const PopularRefreshed()),
                child: ListView.separated(
                  padding: const EdgeInsets.all(8),
                  itemCount: movies.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final m = movies[i];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(m.voteAverage.toStringAsFixed(1)),
                        ),
                        title: Text(m.title),
                        subtitle: Text(
                          m.overview,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    );
                  },
                ),
              ),
          };
        },
      ),
    );
  }
}
