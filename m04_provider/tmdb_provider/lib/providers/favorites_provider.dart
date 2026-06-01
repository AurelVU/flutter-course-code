// Lesson 4.9 — Favorites via SharedPreferences.
// SKELETON: in-memory only. The student persists to SharedPreferences.

import 'package:flutter/foundation.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<int> _ids = <int>{};

  Set<int> get ids => Set.unmodifiable(_ids);

  bool contains(int id) => _ids.contains(id);

  void toggle(int id) {
    if (_ids.contains(id)) {
      _ids.remove(id);
    } else {
      _ids.add(id);
    }
    notifyListeners();
  }

  // TODO(student): load/save to SharedPreferences in lesson 4.9.
}
