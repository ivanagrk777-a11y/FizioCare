
import 'package:flutter/material.dart';

class ViewedRecentlyProvider with ChangeNotifier {
  final List<Map<String, String>> _pregledaniTretmani = [];

  List<Map<String, String>> get pregledaniTretmani =>
      List.unmodifiable(_pregledaniTretmani);

  void addViewed({
    required String title,
    required String image,
  }) {
    _pregledaniTretmani.removeWhere(
      (tretman) => tretman['title'] == title,
    );

    _pregledaniTretmani.insert(0, {
      'title': title,
      'image': image,
    });

    if (_pregledaniTretmani.length > 10) {
      _pregledaniTretmani.removeLast();
    }

    notifyListeners();
  }

  void clearViewed() {
    _pregledaniTretmani.clear();
    notifyListeners();
  }
}
