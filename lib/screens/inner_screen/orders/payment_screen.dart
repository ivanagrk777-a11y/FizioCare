
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/providers/order_provider.dart';
import 'package:fiziocare/providers/user_provider.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';

class PaymentScreen extends StatefulWidget {
  final String tretman;
  final String datum;
  final String vrijeme;

  const PaymentScreen({
    super.key,
    required this.tretman,
    required this.datum,
    required this.vrijeme,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _nacinPlacanja = 'Gotovina';
  bool _potvrdjeno = false;

  void _potvrdiPlacanje() {
    final user = context.read<UserProvider>();

    if (!user.isLoggedIn ||
        user.role != 'patient' ||
        user.userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Samo prijavljeni pacijenti mogu potvrditi termin.',
          ),
        ),
      );
      return;
    }

    if (_potvrdjeno) return;

    context.read<OrderProvider>().addTermin(
      tretman: widget.tretman,
      datum: widget.datum,
      vrijeme: widget.vrijeme,
      korisnikId: user.userId!,
      nacinPlacanja: _nacinPlacanja,
    );

    setState(() {
      _potvrdjeno = true;
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.check_circle_outline,
            color: AppColors.lightPrimary,
            size: 55,
          ),
          title: const Text('Uspješno zakazano!'),
          content: const Text(
            'Vaš termin je uspješno zakazan. '
            'Hvala što koristite FizioCare aplikaciju.',
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext)
                    .popUntil((route) => route.isFirst);
              },
              child: const Text(
                'Završi',
                style: TextStyle(
                  color: AppColors.lightPrimary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _opcijaPlacanja({
    required String naziv,
    required IconData ikona,
  }) {
    final izabrano = _nacinPlacanja == naziv;

    return GestureDetector(
      onTap: () {
        setState(() {
          _nacinPlacanja = naziv;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: izabrano
              ? AppColors.lightCardColor
              : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: izabrano
                ? AppColors.lightPrimary
                : Colors.grey.shade300,
            width: izabrano ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              ikona,
              color: AppColors.lightPrimary,
              size: 28,
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                naziv,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkTextColor,
                ),
              ),
            ),
            Icon(
              izabrano
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: AppColors.lightPrimary,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: 'Način plaćanja',
          fontSize: 21,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),
            const TitlesTextWidget(
              label: 'Odaberite način plaćanja',
              fontSize: 20,
            ),
            const SizedBox(height: 10),
            const SubtitleTextWidget(
              label: 'Izaberite kako želite platiti svoj termin.',
              fontSize: 14,
            ),
            const SizedBox(height: 30),
            _opcijaPlacanja(
              naziv: 'Gotovina',
              ikona: Icons.payments_outlined,
            ),
            _opcijaPlacanja(
              naziv: 'Kartica (demonstracija)',
              ikona: Icons.credit_card_outlined,
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.lightCardColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Detalji termina',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkTextColor,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text('Tretman: ${widget.tretman}'),
                  const SizedBox(height: 8),
                  Text('Datum: ${widget.datum}'),
                  const SizedBox(height: 8),
                  Text('Vrijeme: ${widget.vrijeme}'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _potvrdjeno ? null : _potvrdiPlacanje,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightPrimary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Potvrdi termin',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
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
