
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';
import 'package:fiziocare/providers/order_provider.dart';
import 'package:fiziocare/providers/user_provider.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    final orderProvider = context.watch<OrderProvider>();

    final prijavljen = user.isLoggedIn;
    final isAdmin = user.isAdmin;

    final termini = prijavljen && !isAdmin && user.userId != null
        ? orderProvider.terminiKorisnika(user.userId!)
        : <Map<String, dynamic>>[];

    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: 'Moji termini',
          fontSize: 23,
        ),
      ),
      body: !prijavljen
          ? _poruka(
              ikona: Icons.lock_outline,
              naslov: 'Prijava je potrebna',
              opis: 'Prijavite se kao pacijent kako biste pregledali svoje zakazane termine.',
            )
          : isAdmin
              ? _poruka(
                  ikona: Icons.admin_panel_settings_outlined,
                  naslov: 'Administracija termina',
                  opis: 'Za pregled i upravljanje terminima pacijenata otvorite opciju Upravljanje terminima u svom profilu.',
                )
              : termini.isEmpty
                  ? _poruka(
                      ikona: Icons.calendar_month_rounded,
                      naslov: 'Nemate zakazanih termina',
                      opis: 'Kada zakažete tretman, ovdje ćete moći pratiti svoje termine i posjete.',
                    )
                  : ListView.builder(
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
                                    Text(termin['datum'] ?? ''),
                                    const SizedBox(width: 20),
                                    const Icon(
                                      Icons.access_time,
                                      size: 18,
                                      color: AppColors.lightTextColor,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(termin['vrijeme'] ?? ''),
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
                                        'Otkaži termin',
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
                    ),
    );
  }

  Widget _poruka({
    required IconData ikona,
    required String naslov,
    required String opis,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              ikona,
              size: 75,
              color: AppColors.lightPrimary.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 20),
            TitlesTextWidget(
              label: naslov,
              fontSize: 19,
            ),
            const SizedBox(height: 10),
            SubtitleTextWidget(
              label: opis,
              fontSize: 15,
            ),
          ],
        ),
      ),
    );
  }
}
