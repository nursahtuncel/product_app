import 'package:flutter/material.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<int> _favorites = [];

  List<int> get favorites => _favorites;

  bool isFavorite(int id) {
    return _favorites.contains(id);
  }

  void toggleFavorite(int id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }

    notifyListeners();
  }
}
