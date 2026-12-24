
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/providers/user_provider.dart';
import 'package:fiziocare/screens/inner_screen/orders/payment_screen.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';

class BookingScreen extends StatefulWidget {
  final String tretman;

  const BookingScreen({
    super.key,
    required this.tretman,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _izabraniDatum;
  TimeOfDay? _izabranoVrijeme;

  Future<void> _izaberiDatum() async {
    final datum = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.lightPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (datum != null) {
      setState(() {
        _izabraniDatum = datum;
      });
    }
  }

  Future<void> _izaberiVrijeme() async {
    final vrijeme = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );

    if (vrijeme != null) {
      setState(() {
        _izabranoVrijeme = vrijeme;
      });
    }
  }

  void _nastaviNaPlacanje() {
    final user = context.read<UserProvider>();

    if (!user.isLoggedIn || user.role != 'patient') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Za zakazivanje termina morate se prijaviti kao pacijent.',
          ),
        ),
      );
      return;
    }

    if (_izabraniDatum == null || _izabranoVrijeme == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Izaberite datum i vrijeme termina.'),
        ),
      );
      return;
    }

    final datum =
        '${_izabraniDatum!.day.toString().padLeft(2, '0')}.'
        '${_izabraniDatum!.month.toString().padLeft(2, '0')}.'
        '${_izabraniDatum!.year}.';

    final vrijeme =
        '${_izabranoVrijeme!.hour.toString().padLeft(2, '0')}:'
        '${_izabranoVrijeme!.minute.toString().padLeft(2, '0')}';

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentScreen(
          tretman: widget.tretman,
          datum: datum,
          vrijeme: vrijeme,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: 'Zakazivanje termina',
          fontSize: 21,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),

            const SubtitleTextWidget(
              label: 'Izabrani tretman',
              fontSize: 16,
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: AppColors.lightCardColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                widget.tretman,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkTextColor,
                ),
              ),
            ),

            const SizedBox(height: 30),

            const SubtitleTextWidget(
              label: 'Izaberite datum',
              fontSize: 16,
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _izaberiDatum,
                icon: const Icon(Icons.calendar_month_outlined),
                label: Text(
                  _izabraniDatum == null
                      ? 'Odaberite datum'
                      : '${_izabraniDatum!.day.toString().padLeft(2, '0')}.'
                        '${_izabraniDatum!.month.toString().padLeft(2, '0')}.'
                        '${_izabraniDatum!.year}.',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.lightPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(
                    color: AppColors.lightPrimary,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const SubtitleTextWidget(
              label: 'Izaberite vrijeme',
              fontSize: 16,
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _izaberiVrijeme,
                icon: const Icon(Icons.access_time),
                label: Text(
                  _izabranoVrijeme == null
                      ? 'Odaberite vrijeme'
                      : _izabranoVrijeme!.format(context),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.lightPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(
                    color: AppColors.lightPrimary,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _nastaviNaPlacanje,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightPrimary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Nastavi na plaćanje',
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
