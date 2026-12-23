
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/theme_data.dart';
import 'package:fiziocare/screens/root_screen.dart';

import 'package:fiziocare/providers/order_provider.dart';
import 'package:fiziocare/providers/products_provider.dart';
import 'package:fiziocare/providers/user_provider.dart';
import 'package:fiziocare/providers/viewed_recently_provider.dart';
import 'package:fiziocare/providers/wishlist_provider.dart';
import 'package:fiziocare/providers/reviews_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ProductsProvider()),
        ChangeNotifierProvider(create: (context) => WishlistProvider()),
        ChangeNotifierProvider(create: (context) => ViewedRecentlyProvider()),
        ChangeNotifierProvider(create: (context) => OrderProvider()),
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => ReviewsProvider()),
      ],
      child: MaterialApp(
        title: 'FizioCare',
        debugShowCheckedModeBanner: false,
        theme: Styles.themeData(context: context),
        home: const RootScreen(),
      ),
    );
  }
}
