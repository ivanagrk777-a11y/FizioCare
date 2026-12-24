
import 'package:flutter/material.dart';
import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';
import 'package:fiziocare/widgets/title_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tamnaTema =
        Theme.of(context).brightness == Brightness.dark;

    final bojaKartice = Theme.of(context).cardColor;
    final bojaTeksta = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: "FizioCare",
          fontSize: 23,
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.lightPrimary,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Dobro došli u FizioCare!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Vaš put do zdravijeg i aktivnijeg života počinje ovdje.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const TitlesTextWidget(
              label: "Dobro zdravlje počinje brigom o sebi",
              fontSize: 21,
            ),

            const SizedBox(height: 10),

            SubtitleTextWidget(
              label:
                  "Pronađite tretmane i stručnu podršku za oporavak, pokretljivost i bolje osjećanje.",
              fontSize: 15,
              color: tamnaTema ? Colors.white70 : Colors.grey,
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: bojaKartice,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.health_and_safety_outlined,
                    color: AppColors.lightPrimary,
                    size: 38,
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitlesTextWidget(
                          label: "Briga o vašem zdravlju",
                          fontSize: 17,
                          color: bojaTeksta,
                        ),
                        const SizedBox(height: 5),
                        SubtitleTextWidget(
                          label: "Individualan pristup svakom korisniku.",
                          fontSize: 13,
                          color: tamnaTema
                              ? Colors.white70
                              : AppColors.lightTextColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
