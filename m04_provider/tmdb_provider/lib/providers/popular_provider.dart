// Lesson 4.3 — Provider + ChangeNotifier.

import 'package:flutter/foundation.dart';
import 'package:tmdb_provider/models/movie.dart';
import 'package:tmdb_provider/services/tmdb_service.dart';

enum PopularStatus { idle, loading, loaded, error }

class PopularProvider extends ChangeNotifier {
  PopularProvider(this._service);

  final TmdbService _service;

  PopularStatus _status = PopularStatus.idle;
  List<Movie> _movies = [];
  String? _error;

  PopularStatus get status => _status;
  List<Movie> get movies => _movies;
  String? get error => _error;

  Future<void> load() async {
    _status = PopularStatus.loading;
    _error = null;
    notifyListeners();
    try {
      _movies = await _service.popular();
      _status = PopularStatus.loaded;
    } on Exception catch (e) {
      _error = e.toString();
      _status = PopularStatus.error;
    }
    notifyListeners();
  }
}
