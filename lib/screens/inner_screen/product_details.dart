
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';

import 'package:fiziocare/providers/wishlist_provider.dart';
import 'package:fiziocare/providers/viewed_recently_provider.dart';
import 'package:fiziocare/providers/reviews_provider.dart';
import 'package:fiziocare/providers/user_provider.dart';

import 'package:fiziocare/screens/inner_screen/orders/booking_screen.dart';

class ProductDetails extends StatefulWidget {
  final String title;
  final String image;

  const ProductDetails({
    super.key,
    required this.title,
    required this.image,
  });

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<ViewedRecentlyProvider>().addViewed(
            title: widget.title,
            image: widget.image,
          );
    });
  }

  void _provjeriPrijavu(BuildContext context) {
    final user = context.read<UserProvider>();

    if (!user.isLoggedIn || user.role != 'patient') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Prijavite se kao pacijent kako biste koristili ovu opciju.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: 'Detalji tretmana',
          fontSize: 21,
        ),
        actions: [
          Consumer<WishlistProvider>(
            builder: (context, wishlistProvider, child) {
              final isFavorite =
                  wishlistProvider.isFavorite(widget.title);

              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(30),
                  onTap: () {
                    final user = context.read<UserProvider>();

                    if (!user.isLoggedIn || user.role != 'patient') {
                      _provjeriPrijavu(context);
                      return;
                    }

                    wishlistProvider.toggleFavorite(
                      title: widget.title,
                      image: widget.image,
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isFavorite
                              ? 'Uklonjeno iz omiljenih tretmana'
                              : 'Dodano u omiljene tretmane',
                        ),
                      ),
                    );
                  },
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.lightCardColor,
                    child: Text(
                      isFavorite ? '♥' : '♡',
                      style: TextStyle(
                        fontSize: 29,
                        color: isFavorite
                            ? Colors.red
                            : AppColors.lightPrimary,
                        height: 1,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                widget.image,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 250,
                    width: double.infinity,
                    color: AppColors.lightCardColor,
                    child: const Icon(
                      Icons.spa_outlined,
                      size: 65,
                      color: AppColors.lightPrimary,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            TitlesTextWidget(
              label: widget.title,
              fontSize: 24,
            ),
            const SizedBox(height: 18),
            const SubtitleTextWidget(
              label: 'O tretmanu',
              fontSize: 18,
            ),
            const SizedBox(height: 10),
            const Text(
              'Detaljnije informacije o tretmanu '
              'biće dostupne nakon povezivanja sa bazom podataka.',
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
                color: AppColors.lightTextColor,
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingScreen(
                        tretman: widget.title,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.calendar_month_outlined),
                label: const Text(
                  'Zakaži termin',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightPrimary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 35),
            ReviewsSection(tretman: widget.title),
          ],
        ),
      ),
    );
  }
}

class ReviewsSection extends StatelessWidget {
  final String tretman;

  const ReviewsSection({
    super.key,
    required this.tretman,
  });

  void _otvoriFormu(BuildContext context) {
    final user = context.read<UserProvider>();

    if (!user.isLoggedIn || user.role != 'patient') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Samo prijavljeni pacijenti mogu ostaviti recenziju.',
          ),
        ),
      );
      return;
    }

    final reviewsProvider = context.read<ReviewsProvider>();
    final imeKorisnika = user.name ?? 'Pacijent';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return _ReviewDialog(
          onSubmit: (ocjena, komentar) {
            reviewsProvider.addRecenzija(
              tretman: tretman,
              korisnik: imeKorisnika,
              ocjena: ocjena,
              komentar: komentar,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ReviewsProvider>(
      builder: (context, provider, child) {
        final recenzije = provider.getRecenzije(tretman);
        final prosjek = provider.getProsjecnaOcjena(tretman);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TitlesTextWidget(
              label: 'Recenzije i ocjene',
              fontSize: 21,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.lightCardColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.star_rounded,
                    color: AppColors.accentColor,
                    size: 35,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    prosjek == 0
                        ? 'Još nema ocjena'
                        : '${prosjek.toStringAsFixed(1)} / 5',
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkTextColor,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${recenzije.length} recenzija',
                    style: const TextStyle(
                      color: AppColors.lightTextColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _otvoriFormu(context),
                icon: const Icon(Icons.rate_review_outlined),
                label: const Text('Ostavi recenziju'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.lightPrimary,
                  side: const BorderSide(
                    color: AppColors.lightPrimary,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (recenzije.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: SubtitleTextWidget(
                    label: 'Još nema recenzija za ovaj tretman.',
                    fontSize: 14,
                  ),
                ),
              ),
            ...recenzije.map((recenzija) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recenzija['korisnik'],
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkTextColor,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          index < recenzija['ocjena']
                              ? Icons.star_rounded
                              : Icons.star_border_rounded,
                          color: AppColors.accentColor,
                          size: 19,
                        );
                      }),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      recenzija['komentar'],
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: AppColors.lightTextColor,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        );
      },
    );
  }
}

class _ReviewDialog extends StatefulWidget {
  final Function(int ocjena, String komentar) onSubmit;

  const _ReviewDialog({
    required this.onSubmit,
  });

  @override
  State<_ReviewDialog> createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<_ReviewDialog> {
  int ocjena = 5;
  String komentar = '';

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Napiši recenziju'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Ocijeni tretman:'),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    setState(() {
                      ocjena = index + 1;
                    });
                  },
                  icon: Icon(
                    index < ocjena
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    color: AppColors.accentColor,
                    size: 32,
                  ),
                );
              }),
            ),
            const SizedBox(height: 15),
            TextField(
              maxLines: 4,
              onChanged: (value) {
                komentar = value;
              },
              decoration: InputDecoration(
                hintText: 'Napiši svoje iskustvo...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Odustani'),
        ),
        ElevatedButton(
          onPressed: () {
            final tekst = komentar.trim();

            if (tekst.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Unesi komentar.'),
                ),
              );
              return;
            }

            widget.onSubmit(ocjena, tekst);
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.lightPrimary,
            foregroundColor: Colors.white,
          ),
          child: const Text('Objavi'),
        ),
      ],
    );
  }
}
