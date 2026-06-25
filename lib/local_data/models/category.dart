class CategoryModel {
  int position;
  String vector;
  bool isSelected;

  CategoryModel({
    required this.position,
    required this.vector,
    required this.isSelected,
  });

  static List<CategoryModel> getCategories() {
    List<CategoryModel> categories = [];
    categories.add(CategoryModel(
        position: 1,
        vector: 'assets/images/lips.png',
        isSelected: true));
    categories.add(CategoryModel(
        position: 2,
        vector: 'assets/images/par.png',
        isSelected: false));
    categories.add(CategoryModel(
        position: 3,
        vector: 'assets/images/cren.png',
        isSelected: false));
    categories.add(CategoryModel(
        position: 4,
        vector: 'assets/images/mascara.png',
        isSelected: false));

    return categories;
  }
}