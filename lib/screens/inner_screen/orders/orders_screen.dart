
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';
import 'package:fiziocare/providers/order_provider.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: "Moji termini",
          fontSize: 23,
        ),
      ),
      body: Consumer<OrderProvider>(
        builder: (context, orderProvider, child) {
          final termini = orderProvider.termini;

          if (termini.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.calendar_month_rounded,
                      size: 75,
                      color: AppColors.lightPrimary.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 20),
                    const TitlesTextWidget(
                      label: "Nemate zakazanih termina",
                      fontSize: 19,
                    ),
                    const SizedBox(height: 10),
                    const SubtitleTextWidget(
                      label:
                          "Kada zakažete tretman, ovdje ćete moći pratiti sve svoje termine i posjete.",
                      fontSize: 15,
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.search_rounded),
                      label: const Text("Pregledaj tretmane"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.lightPrimary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(18),
            itemCount: termini.length,
            itemBuilder: (context, index) {
              final termin = termini[index];

              return Card(
                color: AppColors.lightCardColor,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.spa_outlined,
                            color: AppColors.lightPrimary,
                            size: 25,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TitlesTextWidget(
                              label: termin['tretman'] ?? '',
                              fontSize: 17,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 18,
                            color: AppColors.lightTextColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            termin['datum'] ?? '',
                            style: const TextStyle(fontSize: 14),
                          ),
                          const SizedBox(width: 20),
                          const Icon(
                            Icons.access_time,
                            size: 18,
                            color: AppColors.lightTextColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            termin['vrijeme'] ?? '',
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              termin['status'] ?? 'Na čekanju',
                              style: const TextStyle(
                                color: AppColors.lightPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              orderProvider.removeTermin(
                                termin['id'],
                              );
                            },
                            child: const Text(
                              "Otkaži termin",
                              style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
