import 'package:fiziocare/models/categories_model.dart';
import 'package:fiziocare/services/assets_manager.dart';

class AppConstants {
  static const String imageUrl =
      "https://m.media-amazon.com/images/I/71nj3JM-igL._AC_UF894,1000_QL80_.jpg";

  static List<String> bannersImages = [
    "${AssetsManager.imagePath}/banners/fiziocare.jpg",
    "${AssetsManager.imagePath}/banners/fiziocare2.jpg",
  ];

  static List<CategoriesModel> categoriesList = [
    CategoriesModel(
        id: "${AssetsManager.imagePath}/categories/kineziterapija.png",
        name: "Kineziterapija",
        image: "${AssetsManager.imagePath}/categories/kineziterapija.png"),
    CategoriesModel(
        id: "${AssetsManager.imagePath}/categories/elektroterapija.png",
        name: "Elektroterapija",
        image: "${AssetsManager.imagePath}/categories/elektroterapija.png"),
    CategoriesModel(
        id: "${AssetsManager.imagePath}/categories/masaza.png",
        name: "Masaža",
        image: "${AssetsManager.imagePath}/categories/masaza.png"),
  ];
}