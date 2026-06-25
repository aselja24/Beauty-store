import 'package:flutter/material.dart';

class CreamModel {
  String name;
  String image;
  Color colorBox;
  List<String> formulaLevels;
  String description;
  double price;

  CreamModel({
    required this.name,
    required this.image,
    required this.colorBox,
    required this.formulaLevels,
    required this.description,
    required this.price,
  });

  static List<CreamModel> getMainListCreams() {
    List<CreamModel> mainListCreams = [];

    mainListCreams.add(CreamModel(
      name: 'Hydrating Face Cream',
      image: 'assets/images/_ (6).jpeg',
      colorBox: const Color(0xffffffff),
      formulaLevels: ['Light Formula', 'Medium Formula', 'Rich Formula'],
      description:
      'Deeply moisturizing cream for all skin types. Enriched with hyaluronic acid for lasting hydration.',
      price: 25.99,
    ));

    mainListCreams.add(CreamModel(
      name: 'Anti-Aging Night Cream',
      image: 'assets/images/_ (7).jpeg',
      colorBox: const Color(0xffffffff),
      description:
      'Night cream that reduces fine lines and wrinkles. Contains retinol and peptides for skin renewal.',
      formulaLevels: ['Light Formula', 'Medium Formula', 'Rich Formula'],
      price: 35.50,
    ));

    mainListCreams.add(CreamModel(
      name: 'Brightening Day Cream',
      image: 'assets/images/FRUDIA  Green Grape Pore Control Cream 55gr.jpeg',
      colorBox: const Color(0xffffffff),
      formulaLevels: ['Light Formula', 'Medium Formula', 'Rich Formula'],
      description:
      'Day cream that brightens skin tone. Infused with vitamin C for a radiant complexion.',
      price: 28.00,
    ));

    mainListCreams.add(CreamModel(
      name: 'Brightening Day Cream',
      image: 'assets/images/FRUDIA  Green Grape Pore Control Cream 55gr.jpeg',
      colorBox: const Color(0xffffffff),
      formulaLevels: ['Light Formula', 'Medium Formula', 'Rich Formula'],
      description:
      'Day cream that brightens skin tone. Infused with vitamin C for a radiant complexion.',
      price: 28.00,
    ));

    mainListCreams.add(CreamModel(
      name: 'Brightening Day Cream',
      image: 'assets/images/FRUDIA  Green Grape Pore Control Cream 55gr.jpeg',
      colorBox: const Color(0xffffffff),
      formulaLevels: ['Light Formula', 'Medium Formula', 'Rich Formula'],
      description:
      'Day cream that brightens skin tone. Infused with vitamin C for a radiant complexion.',
      price: 28.00,
    ));

    mainListCreams.add(CreamModel(
      name: 'Brightening Day Cream',
      image: 'assets/images/FRUDIA  Green Grape Pore Control Cream 55gr.jpeg',
      colorBox: const Color(0xffffffff),
      formulaLevels: ['Light Formula', 'Medium Formula', 'Rich Formula'],
      description:
      'Day cream that brightens skin tone. Infused with vitamin C for a radiant complexion.',
      price: 28.00,
    ));


    return mainListCreams;
  }
}