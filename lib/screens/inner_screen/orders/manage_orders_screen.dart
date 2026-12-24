
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/providers/order_provider.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';

class ManageOrdersScreen extends StatelessWidget {
  const ManageOrdersScreen({super.key});

  static const List<String> statusi = [
    'Na čekanju',
    'Potvrđen',
    'Završen',
    'Otkazan',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: 'Upravljanje terminima',
          fontSize: 22,
        ),
      ),
      body: Consumer<OrderProvider>(
        builder: (context, provider, child) {
          final termini = provider.termini;

          if (termini.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.calendar_month_outlined,
                      size: 75,
                      color: AppColors.lightPrimary,
                    ),
                    SizedBox(height: 20),
                    TitlesTextWidget(
                      label: 'Nema zakazanih termina',
                      fontSize: 19,
                    ),
                    SizedBox(height: 10),
                    SubtitleTextWidget(
                      label: 'Kada pacijenti zakažu termine, '
                          'oni će se prikazati ovdje.',
                      fontSize: 15,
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
              final id = termin['id'] as String;
              final trenutniStatus =
                  statusi.contains(termin['status'])
                      ? termin['status'] as String
                      : 'Na čekanju';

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
                      _detalj(
                        Icons.calendar_today_outlined,
                        termin['datum'] ?? '',
                      ),
                      const SizedBox(height: 10),
                      _detalj(
                        Icons.access_time,
                        termin['vrijeme'] ?? '',
                      ),
                      const SizedBox(height: 10),
                      _detalj(
                        Icons.payments_outlined,
                        termin['nacinPlacanja'] ?? 'Nije odabrano',
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Status termina',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.darkTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: trenutniStatus,
                        isExpanded: true,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        items: statusi.map((status) {
                          return DropdownMenuItem(
                            value: status,
                            child: Text(status),
                          );
                        }).toList(),
                        onChanged: (noviStatus) {
                          if (noviStatus == null) return;

                          provider.updateStatus(
                            id: id,
                            status: noviStatus,
                          );
                        },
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

  Widget _detalj(IconData ikona, String tekst) {
    return Row(
      children: [
        Icon(
          ikona,
          size: 18,
          color: AppColors.lightTextColor,
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            tekst,
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }
}
