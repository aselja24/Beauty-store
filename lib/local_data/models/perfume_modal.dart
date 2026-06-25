import 'dart:ui';

class PerfumeModel {
  String name;
  String image;
  Color colorBox;
  List<String> scentLevels;
  String description;
  double price;

  PerfumeModel({
    required this.name,
    required this.image,
    required this.colorBox,
    required this.scentLevels,
    required this.description,
    required this.price,
  });

  static List<PerfumeModel> getMainListPerfumes() {
    List<PerfumeModel> mainListPerfumes = [];
    mainListPerfumes = [
      PerfumeModel(
        name: 'Citrus Fresh Perfume',
        image: 'assets/images/п1.jpeg',
        colorBox: const Color(0xffffffff),
        scentLevels: ['Eau de Toilette', 'Eau de Parfum', 'Parfum'],
        description: 'A refreshing citrus scent with notes of lemon and orange. '
            'Ideal for daytime wear, light and invigorating.',
        price: 45.00,
      ),
      PerfumeModel(
        name: 'Citrus Fresh Perfume',
        image: 'assets/images/п2.jpeg',
        colorBox: const Color(0xffffffff),
        scentLevels: ['Eau de Toilette', 'Eau de Parfum', 'Parfum'],
        description: 'A refreshing citrus scent with notes of lemon and orange. '
            'Ideal for daytime wear, light and invigorating.',
        price: 45.00,
      ),
      PerfumeModel(
        name: 'Citrus Fresh Perfume',
        image: 'assets/images/п3.jpeg',
        colorBox: const Color(0xffffffff),
        scentLevels: ['Eau de Toilette', 'Eau de Parfum', 'Parfum'],
        description: 'A refreshing citrus scent with notes of lemon and orange. '
            'Ideal for daytime wear, light and invigorating.',
        price: 45.00,
      ),
      PerfumeModel(
        name: 'Citrus Fresh Perfume',
        image: 'assets/images/п4.jpeg',
        colorBox: const Color(0xffffffff),
        scentLevels: ['Eau de Toilette', 'Eau de Parfum', 'Parfum'],
        description: 'A refreshing citrus scent with notes of lemon and orange. '
            'Ideal for daytime wear, light and invigorating.',
        price: 45.00,
      ),
      PerfumeModel(
        name: 'Citrus Fresh Perfume',
        image: 'assets/images/п5.jpeg',
        colorBox: const Color(0xffffffff),
        scentLevels: ['Eau de Toilette', 'Eau de Parfum', 'Parfum'],
        description: 'A refreshing citrus scent with notes of lemon and orange. '
            'Ideal for daytime wear, light and invigorating.',
        price: 45.00,
      ),
      PerfumeModel(
        name: 'Citrus Fresh Perfume',
        image: 'assets/images/п2.jpeg',
        colorBox: const Color(0xffffffff),
        scentLevels: ['Eau de Toilette', 'Eau de Parfum', 'Parfum'],
        description: 'A refreshing citrus scent with notes of lemon and orange. '
            'Ideal for daytime wear, light and invigorating.',
        price: 45.00,
      ),
    ];
    return mainListPerfumes;
  }
}