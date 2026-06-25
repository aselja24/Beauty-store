class OrderModel {
  final String nameProduct;
  final int countProduct;
  final double sumProduct;
  final String variantLevel;
  final String clientAdress;

  OrderModel({
    required this.nameProduct,
    required this.countProduct,
    required this.sumProduct,
    required this.variantLevel,
    required this.clientAdress,
  });
}