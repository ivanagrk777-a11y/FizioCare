
import 'package:flutter/material.dart';

class WishlistProvider extends ChangeNotifier {
  final List<Map<String, String>> _omiljeniTretmani = [];

  List<Map<String, String>> get omiljeniTretmani =>
      List.unmodifiable(_omiljeniTretmani);

  bool isFavorite(String title) {
    return _omiljeniTretmani.any(
      (tretman) => tretman['title'] == title,
    );
  }

  void toggleFavorite({
    required String title,
    required String image,
  }) {
    if (isFavorite(title)) {
      _omiljeniTretmani.removeWhere(
        (tretman) => tretman['title'] == title,
      );
    } else {
      _omiljeniTretmani.add({
        'title': title,
        'image': image,
      });
    }

    notifyListeners();
  }

  void removeFavorite(String title) {
    _omiljeniTretmani.removeWhere(
      (tretman) => tretman['title'] == title,
    );

    notifyListeners();
  }
}
