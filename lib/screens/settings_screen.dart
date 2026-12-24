
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/providers/theme_provider.dart';
import 'package:fiziocare/consts/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Podešavanja'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                'Izgled aplikacije',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: SwitchListTile(
                  secondary: Icon(
                    themeProvider.isDarkMode
                        ? Icons.dark_mode
                        : Icons.light_mode,
                    color: AppColors.lightPrimary,
                  ),
                  title: const Text('Tamna tema'),
                  subtitle: Text(
                    themeProvider.isDarkMode
                        ? 'Tamni izgled je uključen'
                        : 'Svijetli izgled je uključen',
                  ),
                  value: themeProvider.isDarkMode,
                  onChanged: themeProvider.toggleTheme,
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'O aplikaciji',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Card(
                child: ListTile(
                  leading: Icon(
                    Icons.info_outline,
                    color: AppColors.lightPrimary,
                  ),
                  title: Text('FizioCare'),
                  subtitle: Text(
                    'Aplikacija za fizioterapiju, tretmane i zakazivanje termina.',
                  ),
                ),
              ),
              const Card(
                child: ListTile(
                  leading: Icon(
                    Icons.numbers,
                    color: AppColors.lightPrimary,
                  ),
                  title: Text('Verzija aplikacije'),
                  subtitle: Text('1.0.0'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
