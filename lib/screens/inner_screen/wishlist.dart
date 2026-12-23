
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';
import 'package:fiziocare/screens/inner_screen/product_details.dart';
import 'package:fiziocare/providers/wishlist_provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    final omiljeniTretmani = wishlistProvider.omiljeniTretmani;

    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: "Omiljeni tretmani",
          fontSize: 23,
        ),
      ),
      body: omiljeniTretmani.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border_rounded,
                      size: 75,
                      color: AppColors.lightPrimary.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 20),
                    const TitlesTextWidget(
                      label: "Još nemate omiljenih tretmana",
                      fontSize: 19,
                    ),
                    const SizedBox(height: 10),
                    const SubtitleTextWidget(
                      label:
                          "Tretmani koje označite kao omiljene "
                          "pojaviće se ovdje.",
                      fontSize: 15,
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(18),
              itemCount: omiljeniTretmani.length,
              itemBuilder: (context, index) {
                final tretman = omiljeniTretmani[index];

                return Card(
                  color: AppColors.lightCardColor,
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'assets-user/${tretman['image']}',
                        width: 65,
                        height: 65,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      tretman['title']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkTextColor,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.favorite,
                        color: AppColors.lightPrimary,
                      ),
                      onPressed: () {
                        wishlistProvider.removeFavorite(
                          tretman['title']!,
                        );
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetails(
                            title: tretman['title']!,
                            image: tretman['image']!,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
