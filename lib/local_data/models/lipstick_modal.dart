import 'dart:ui';

class LipstickModel {
  String name;
  String image;
  Color colorBox;
  List<String> shadeLevels;
  String description;
  double price;

  LipstickModel({
    required this.name,
    required this.image,
    required this.colorBox,
    required this.shadeLevels,
    required this.description,
    required this.price,
  });

  static List<LipstickModel> getMainListLipsticks() {
    List<LipstickModel> mainListLipsticks = [];
    mainListLipsticks = [
      LipstickModel(
        name: 'Matte Red Lipstick',
        image: 'assets/images/г1.jpeg',
        colorBox: const Color(0xffffffff),
        shadeLevels: [
          'Light Shade',
          'Medium Shade',
          'Deep Shade',
        ],
        description:
        'Long-lasting matte lipstick with vibrant color. Perfect for everyday wear or special occasions. Provides full coverage and hydration.',
        price: 15.99,
      ),
      LipstickModel(
        name: 'Glossy Pink Lipstick',
        image: 'assets/images/г2.jpeg',
        colorBox: const Color(0xffffffff),
        shadeLevels: [
          'Light Shade',
          'Medium Shade',
          'Deep Shade',
        ],
        description:
        'Shiny glossy lipstick that adds a pop of color and shine. Non-sticky formula with moisturizing benefits.',
        price: 12.50,
      ),
      LipstickModel(
        name: 'Nude Beige Lipstick',
        image: 'assets/images/г3.jpeg',
        colorBox: const Color(0xffffffff),
        shadeLevels: [
          'Light Shade',
          'Medium Shade',
          'Deep Shade',
        ],
        description:
        'Natural nude shade for a subtle look. Creamy texture that glides on smoothly and lasts all day.',
        price: 14.00,
      ),

      LipstickModel(
        name: 'Matte Red Lipstick',
        image: 'assets/images/г4.jpeg',
        colorBox: const Color(0xffffffff),
        shadeLevels: [
          'Light Shade',
          'Medium Shade',
          'Deep Shade',
        ],
        description:
        'Long-lasting matte lipstick with vibrant color. Perfect for everyday wear or special occasions. Provides full coverage and hydration.',
        price: 15.99,
      ),
      LipstickModel(
        name: 'Glossy Pink Lipstick',
        image: 'assets/images/г4.jpeg',
        colorBox: const Color(0xffffffff),
        shadeLevels: [
          'Light Shade',
          'Medium Shade',
          'Deep Shade',
        ],
        description:
        'Shiny glossy lipstick that adds a pop of color and shine. Non-sticky formula with moisturizing benefits.',
        price: 12.50,
      ),
      LipstickModel(
        name: 'Nude Beige Lipstick',
        image: 'assets/images/г3.jpeg',
        colorBox: const Color(0xffffffff),
        shadeLevels: [
          'Light Shade',
          'Medium Shade',
          'Deep Shade',
        ],
        description:
        'Natural nude shade for a subtle look. Creamy texture that glides on smoothly and lasts all day.',
        price: 14.00,
      ),
    ];
    return mainListLipsticks;
  }
}