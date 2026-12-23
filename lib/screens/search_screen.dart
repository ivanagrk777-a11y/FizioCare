
import 'package:flutter/material.dart';
import 'package:fiziocare/consts/app_colors.dart';
import 'package:fiziocare/services/assets_manager.dart';
import 'package:fiziocare/widgets/title_text.dart';
import 'package:fiziocare/widgets/subtitle_text.dart';
import 'package:fiziocare/screens/inner_screen/product_details.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();

  final List<String> tretmani = [
    "Kineziterapija",
    "Elektroterapija",
    "Masaža",
    "Rehabilitacija",
    "Medicinska masaža",
    "Terapijske vježbe",
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtriraniTretmani = tretmani
        .where((tretman) => tretman
            .toLowerCase()
            .contains(searchController.text.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: "Naši tretmani",
          fontSize: 23,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SubtitleTextWidget(
              label: "Pronađite tretman koji vam odgovara.",
              fontSize: 15,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: "Pretražite tretmane...",
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.lightPrimary,
                ),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
              ),
            ),

            const SizedBox(height: 22),

            const TitlesTextWidget(
              label: "Dostupni tretmani",
              fontSize: 20,
            ),

            const SizedBox(height: 15),

            Expanded(
              child: filtriraniTretmani.isEmpty
                  ? const Center(
                      child: Text("Nema pronađenih tretmana."),
                    )
                  : GridView.builder(
                      itemCount: filtriraniTretmani.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        childAspectRatio: 0.85,
                      ),
                      itemBuilder: (context, index) {
                        final tretman = filtriraniTretmani[index];
                        final originalniIndex = tretmani.indexOf(tretman);

                        return InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetails(
                                  title: tretman,
                                  image:
                                      "${AssetsManager.imagePath}/tretman${originalniIndex + 1}.png",
                                ),
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.lightCardColor,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius:
                                        const BorderRadius.vertical(
                                      top: Radius.circular(18),
                                    ),
                                    child: Image.asset(
                                      "${AssetsManager.imagePath}/tretman${originalniIndex + 1}.png",
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return const Icon(
                                          Icons.spa_outlined,
                                          size: 55,
                                          color: AppColors.lightPrimary,
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Text(
                                    tretman,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.darkTextColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
