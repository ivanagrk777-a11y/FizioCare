
import 'package:flutter/material.dart';
import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/services/assets_manager.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';
import 'package:fiziocare/widgets/title_text.dart';

import 'package:fiziocare/screens/inner_screen/orders/orders_screen.dart';
import 'package:fiziocare/screens/inner_screen/wishlist.dart';
import 'package:fiziocare/screens/inner_screen/view_recently.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: "Moj profil",
          fontSize: 23,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.lightCardColor,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    width: 75,
                    height: 75,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                      image: DecorationImage(
                        image: AssetImage(
                          "${AssetsManager.imagePath}/avatar.png",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitlesTextWidget(
                          label: "Ivana Grk",
                          fontSize: 20,
                        ),
                        SizedBox(height: 7),
                        SubtitleTextWidget(
                          label: "ivana.fiziocare@gmail.com",
                          fontSize: 13,
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.verified_user_outlined,
                    color: AppColors.lightPrimary,
                    size: 25,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const TitlesTextWidget(
              label: "Opšte informacije",
              fontSize: 19,
            ),

            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  CustomListTile(
                    icon: Icons.calendar_month_outlined,
                    text: "Moji termini",
                    function: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OrdersScreen(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1, indent: 55),

                  CustomListTile(
                    icon: Icons.favorite_border,
                    text: "Omiljeni tretmani",
                    function: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const WishlistScreen(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1, indent: 55),

                  CustomListTile(
                    icon: Icons.history,
                    text: "Nedavno pregledano",
                    function: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ViewRecentlyScreen(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1, indent: 55),

                  CustomListTile(
                    icon: Icons.medical_services_outlined,
                    text: "Istorija terapija",
                    function: () {},
                  ),
                  const Divider(height: 1, indent: 55),

                  CustomListTile(
                    icon: Icons.location_on_outlined,
                    text: "Adresa ordinacije",
                    function: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const TitlesTextWidget(
              label: "Podešavanja",
              fontSize: 19,
            ),

            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: CustomListTile(
                icon: Icons.settings_outlined,
                text: "Podešavanja aplikacije",
                function: () {},
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout_rounded),
                label: const Text(
                  "Odjava",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightCardColor,
                  foregroundColor: AppColors.darkTextColor,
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

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.icon,
    required this.text,
    required this.function,
  });

  final IconData icon;
  final String text;
  final VoidCallback function;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: function,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 4,
      ),
      leading: Icon(
        icon,
        size: 25,
        color: AppColors.lightPrimary,
      ),
      title: SubtitleTextWidget(
        label: text,
        fontSize: 15,
        color: AppColors.darkTextColor,
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 16,
        color: AppColors.lightTextColor,
      ),
    );
  }
}
