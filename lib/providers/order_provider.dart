
import 'package:flutter/material.dart';

class OrderProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _termini = [];

  List<Map<String, dynamic>> get termini =>
      List.unmodifiable(_termini);

  void addTermin({
    required String tretman,
    required String datum,
    required String vrijeme,
    String status = 'Na čekanju',
  }) {
    _termini.add({
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'tretman': tretman,
      'datum': datum,
      'vrijeme': vrijeme,
      'status': status,
    });

    notifyListeners();
  }

  void removeTermin(String id) {
    _termini.removeWhere(
      (termin) => termin['id'] == id,
    );

    notifyListeners();
  }

  void updateStatus({
    required String id,
    required String status,
  }) {
    final index = _termini.indexWhere(
      (termin) => termin['id'] == id,
    );

    if (index != -1) {
      _termini[index]['status'] = status;
      notifyListeners();
    }
  }
}
