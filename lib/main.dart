
import 'package:flutter/material.dart';
import 'package:fiziocare/screens/root_screen.dart';
import 'package:fiziocare/consts/theme_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FizioCare',
      debugShowCheckedModeBanner: false,
      theme: Styles.themeData(context: context),
      home: const RootScreen(),
    );
  }
}
