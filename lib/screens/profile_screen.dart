
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/services/assets_manager.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';
import 'package:fiziocare/widgets/title_text.dart';

import 'package:fiziocare/providers/user_provider.dart';

import 'package:fiziocare/screens/auth/login.dart';
import 'package:fiziocare/screens/auth/register.dart';
import 'package:fiziocare/screens/inner_screen/orders/orders_screen.dart';
import 'package:fiziocare/screens/inner_screen/orders/manage_orders_screen.dart';
import 'package:fiziocare/screens/inner_screen/wishlist.dart';
import 'package:fiziocare/screens/inner_screen/view_recently.dart';
import 'package:fiziocare/screens/settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _odjava(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Odjava'),
          content: const Text(
            'Da li ste sigurni da želite da se odjavite?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Odustani'),
            ),
            TextButton(
              onPressed: () {
                context.read<UserProvider>().logout();
                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Uspješno ste se odjavili.'),
                  ),
                );
              },
              child: const Text(
                'Odjavi se',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  void _prikaziInfo(
    BuildContext context,
    String naslov,
    String poruka,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(naslov),
        content: Text(poruka),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'U redu',
              style: TextStyle(
                color: AppColors.lightPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();

    final prijavljen = user.isLoggedIn;
    final ime = user.name ?? 'Gost';
    final email = user.email ?? 'Niste prijavljeni';
    final uloga = user.role == 'admin'
        ? 'Fizioterapeut'
        : 'Pacijent';
    final isAdmin = user.isAdmin;

    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: 'Moj profil',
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
                          '${AssetsManager.imagePath}/avatar.png',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitlesTextWidget(
                          label: ime,
                          fontSize: 20,
                        ),
                        const SizedBox(height: 7),
                        SubtitleTextWidget(
                          label: email,
                          fontSize: 13,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          prijavljen ? uloga : 'Gost',
                          style: const TextStyle(
                            color: AppColors.lightPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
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

            // GOST
            if (!prijavljen) ...[
              const SizedBox(height: 25),
              const TitlesTextWidget(
                label: 'Dobro došli!',
                fontSize: 20,
              ),
              const SizedBox(height: 8),
              const SubtitleTextWidget(
                label: 'Prijavite se ili napravite nalog '
                    'kako biste mogli zakazivati termine i '
                    'koristiti sve mogućnosti aplikacije.',
                fontSize: 14,
                color: AppColors.lightTextColor,
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lightPrimary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Prijavi se',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegisterScreen(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.lightPrimary,
                    side: const BorderSide(
                      color: AppColors.lightPrimary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text('Registruj se'),
                ),
              ),
            ],

            // FIZIOTERAPEUT
            if (prijavljen && isAdmin) ...[
              const SizedBox(height: 25),
              const TitlesTextWidget(
                label: 'Administracija',
                fontSize: 19,
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: CustomListTile(
                  icon: Icons.assignment_outlined,
                  text: 'Upravljanje terminima',
                  function: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const ManageOrdersScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
              _dugmeOdjava(context),
            ],

            // PACIJENT
            if (prijavljen && !isAdmin) ...[
              const SizedBox(height: 30),
              const TitlesTextWidget(
                label: 'Opšte informacije',
                fontSize: 19,
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    CustomListTile(
                      icon: Icons.calendar_month_outlined,
                      text: 'Moji termini',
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
                      text: 'Omiljeni tretmani',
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
                      text: 'Nedavno pregledano',
                      function: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ViewRecentlyScreen(),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1, indent: 55),
                    CustomListTile(
                      icon: Icons.medical_services_outlined,
                      text: 'Istorija terapija',
                      function: () {
                        _prikaziInfo(
                          context,
                          'Istorija terapija',
                          'Ovdje će biti prikazane završene terapije.',
                        );
                      },
                    ),
                    const Divider(height: 1, indent: 55),
                    CustomListTile(
                      icon: Icons.location_on_outlined,
                      text: 'Adresa ordinacije',
                      function: () {
                        _prikaziInfo(
                          context,
                          'Adresa ordinacije',
                          'Informacije o lokaciji ordinacije '
                              'biće prikazane ovdje.',
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const TitlesTextWidget(
                label: 'Podešavanja',
                fontSize: 19,
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: CustomListTile(
                  icon: Icons.settings_outlined,
                  text: 'Podešavanja aplikacije',
                  function: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
              _dugmeOdjava(context),
            ],
          ],
        ),
      ),
    );
  }

  Widget _dugmeOdjava(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: () => _odjava(context),
        icon: const Icon(Icons.logout_rounded),
        label: const Text(
          'Odjava',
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
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.white
            : AppColors.darkTextColor,
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 16,
        color: AppColors.lightTextColor,
      ),
    );
  }
}
