import 'dart:ui';

class MascaraModel {
  String name;
  String image;
  Color colorBox;
  List<String> effectLevels;
  String description;
  double price;

  MascaraModel({
    required this.name,
    required this.image,
    required this.colorBox,
    required this.effectLevels,
    required this.description,
    required this.price,
  });

  static List<MascaraModel> getMainListMascaras() {
    List<MascaraModel> mainListMascaras = [];
    mainListMascaras = [
      MascaraModel(
        name: 'Volumizing Mascara',
        image: 'assets/images/My Lash Serum - 18g.jpeg',
        colorBox: const Color(0xffffffff),
        effectLevels: [
          'Natural Volume',
          'Medium Volume',
          'Dramatic Volume',
        ],
        description:
        'Adds volume to lashes without clumping. Waterproof formula for all-day wear.',
        price: 18.99,
      ),
      MascaraModel(
        name: 'Lengthening Mascara',
        image: 'assets/images/_ (8).jpeg',
        colorBox: const Color(0xffffffff),
        effectLevels: [
          'Natural Length',
          'Medium Length',
          'Extreme Length',
        ],
        description:
        'Extends lashes for a longer look. Fiber-infused for added length and definition.',
        price: 20.50,
      ),

      MascaraModel(
        name: 'Volumizing Mascara',
        image: 'assets/images/My Lash Serum - 18g.jpeg',
        colorBox: const Color(0xffffffff),
        effectLevels: [
          'Natural Volume',
          'Medium Volume',
          'Dramatic Volume',
        ],
        description:
        'Adds volume to lashes without clumping. Waterproof formula for all-day wear.',
        price: 18.99,
      ),
      MascaraModel(
        name: 'Lengthening Mascara',
        image: 'assets/images/_ (8).jpeg',
        colorBox: const Color(0xffffffff),
        effectLevels: [
          'Natural Length',
          'Medium Length',
          'Extreme Length',
        ],
        description:
        'Extends lashes for a longer look. Fiber-infused for added length and definition.',
        price: 20.50,
      ),

      MascaraModel(
        name: 'Volumizing Mascara',
        image: 'assets/images/My Lash Serum - 18g.jpeg',
        colorBox: const Color(0xffffffff),
        effectLevels: [
          'Natural Volume',
          'Medium Volume',
          'Dramatic Volume',
        ],
        description:
        'Adds volume to lashes without clumping. Waterproof formula for all-day wear.',
        price: 18.99,
      ),
      MascaraModel(
        name: 'Lengthening Mascara',
        image: 'assets/images/_ (8).jpeg',
        colorBox: const Color(0xffffffff),
        effectLevels: [
          'Natural Length',
          'Medium Length',
          'Extreme Length',
        ],
        description:
        'Extends lashes for a longer look. Fiber-infused for added length and definition.',
        price: 20.50,
      ),
    ];
    return mainListMascaras;
  }
}