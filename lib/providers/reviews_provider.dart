
import 'package:flutter/material.dart';

class ReviewsProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _recenzije = [];

  List<Map<String, dynamic>> get recenzije =>
      List.unmodifiable(_recenzije);

  List<Map<String, dynamic>> getRecenzije(String tretman) {
    return _recenzije
        .where((recenzija) => recenzija['tretman'] == tretman)
        .toList();
  }

  double getProsjecnaOcjena(String tretman) {
    final lista = getRecenzije(tretman);

    if (lista.isEmpty) return 0;

    final ukupno = lista.fold<double>(
      0,
      (suma, recenzija) =>
          suma + (recenzija['ocjena'] as int).toDouble(),
    );

    return ukupno / lista.length;
  }

  void addRecenzija({
    required String tretman,
    required String korisnik,
    required int ocjena,
    required String komentar,
  }) {
    _recenzije.insert(0, {
      'tretman': tretman,
      'korisnik': korisnik,
      'ocjena': ocjena,
      'komentar': komentar,
      'datum': DateTime.now(),
    });

    notifyListeners();
  }
}
