
import 'package:flutter/material.dart';
import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: "Moja korpa",
          fontSize: 23,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.lightCardColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 38,
                    color: AppColors.lightPrimary,
                  ),
                  SizedBox(height: 12),
                  TitlesTextWidget(
                    label: "Vaša korpa",
                    fontSize: 21,
                  ),
                  SizedBox(height: 6),
                  SubtitleTextWidget(
                    label: "Ovdje možete pregledati odabrane tretmane.",
                    fontSize: 14,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const TitlesTextWidget(
              label: "Odabrani tretmani",
              fontSize: 19,
            ),

            const Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 85,
                      color: AppColors.lightPrimary,
                    ),
                    SizedBox(height: 18),
                    Center(
                      child: TitlesTextWidget(
                        label: "Vaša korpa je prazna",
                        fontSize: 19,
                      ),
                    ),
                    SizedBox(height: 8),
                    Center(
                      child: SubtitleTextWidget(
                        label: "Kada odaberete tretman, ovdje će se prikazati njegovi detalji.",
                        fontSize: 14,
                        color: AppColors.lightTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text("Nastavi pregledati tretmane"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightPrimary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
