
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';
import 'package:fiziocare/providers/viewed_recently_provider.dart';
import 'package:fiziocare/screens/inner_screen/product_details.dart';

class ViewRecentlyScreen extends StatelessWidget {
  const ViewRecentlyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: "Nedavno pregledano",
          fontSize: 23,
        ),
        actions: [
          Consumer<ViewedRecentlyProvider>(
            builder: (context, provider, child) {
              if (provider.pregledaniTretmani.isEmpty) {
                return const SizedBox.shrink();
              }

              return IconButton(
                onPressed: () {
                  provider.clearViewed();
                },
                icon: const Icon(Icons.delete_outline),
                tooltip: "Obriši historiju",
              );
            },
          ),
        ],
      ),
      body: Consumer<ViewedRecentlyProvider>(
        builder: (context, provider, child) {
          final tretmani = provider.pregledaniTretmani;

          if (tretmani.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.history_rounded,
                      size: 75,
                      color: AppColors.lightPrimary.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 20),
                    const TitlesTextWidget(
                      label: "Još nema pregledanih tretmana",
                      fontSize: 19,
                    ),
                    const SizedBox(height: 10),
                    const SubtitleTextWidget(
                      label:
                          "Tretmani koje pregledate pojaviće se "
                          "na ovom mjestu.",
                      fontSize: 15,
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tretmani.length,
            itemBuilder: (context, index) {
              final tretman = tretmani[index];

              return Card(
                color: AppColors.lightCardColor,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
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
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 65,
                          height: 65,
                          color: Colors.white,
                          child: const Icon(
                            Icons.spa_outlined,
                            color: AppColors.lightPrimary,
                          ),
                        );
                      },
                    ),
                  ),
                  title: Text(
                    tretman['title'] ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkTextColor,
                    ),
                  ),
                  subtitle: const Text("Pregledani tretman"),
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 17,
                    color: AppColors.lightPrimary,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetails(
                          title: tretman['title']!,
                          image: 'assets-user/${tretman['image']}',
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
