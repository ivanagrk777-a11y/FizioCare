
import 'package:flutter/material.dart';

class ProductsProvider with ChangeNotifier {
  final List<Map<String, String>> _tretmani = [
    {
      'title': 'Kineziterapija',
      'image': 'tretman1.png',
    },
    {
      'title': 'Elektroterapija',
      'image': 'tretman2.png',
    },
    {
      'title': 'Masaža',
      'image': 'tretman3.png',
    },
    {
      'title': 'Rehabilitacija',
      'image': 'tretman4.png',
    },
    {
      'title': 'Medicinska masaža',
      'image': 'tretman5.png',
    },
    {
      'title': 'Terapijske vježbe',
      'image': 'tretman6.png',
    },
  ];

  List<Map<String, String>> get tretmani => _tretmani;

  Map<String, String>? getTretman(String title) {
    try {
      return _tretmani.firstWhere(
        (tretman) => tretman['title'] == title,
      );
    } catch (e) {
      return null;
    }
  }
}
