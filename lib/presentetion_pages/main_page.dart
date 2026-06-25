import 'package:delicios_asel_ain_1_24/local_data/models/lipstick_modal.dart';
import 'package:delicios_asel_ain_1_24/local_data/models/perfume_modal.dart';
import 'package:delicios_asel_ain_1_24/local_data/models/cream_modal.dart';
import 'package:delicios_asel_ain_1_24/local_data/models/mascara_modal.dart';
import 'package:delicios_asel_ain_1_24/local_data/models/category.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:delicios_asel_ain_1_24/presentetion_pages/details.dart';
import 'package:audioplayers/audioplayers.dart';

class CosmeticsHomePage extends StatefulWidget {
  const CosmeticsHomePage({super.key});
  @override
  State<CosmeticsHomePage> createState() => CosmeticsHomePageState();
}

class CosmeticsHomePageState extends State<CosmeticsHomePage> {
  final List<LipstickModel> lipstickData = LipstickModel.getMainListLipsticks();
  final List<PerfumeModel> perfumeData = PerfumeModel.getMainListPerfumes();
  final List<CategoryModel> categoryData = CategoryModel.getCategories();
  final List<CreamModel> creamsData = CreamModel.getMainListCreams();
  final List<MascaraModel> mascaraData = MascaraModel.getMainListMascaras();
  final AudioPlayer player = AudioPlayer();

  List<Object> itemsToDisplay = [];

  int selectedCategoryIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  List<Object> allProducts = [];

  void initState() {
    super.initState();
    allProducts.addAll(lipstickData);
    allProducts.addAll(perfumeData);
    allProducts.addAll(creamsData);
    allProducts.addAll(mascaraData);
    _updateListOnCategory();
    // Прослушивание изменений в текстовом поле поиска
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
        _performSearch();
      });
    });
  }

  @override
  void dispose() {
    player.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _updateListOnCategory() {
    List<Object> currentCategoryList = [];
    switch (selectedCategoryIndex) {
      case 0:
        currentCategoryList = List.from(lipstickData);
        break;
      case 1:
        currentCategoryList = List.from(perfumeData);
        break;
      case 2:
        currentCategoryList = List.from(creamsData);
        break;
      case 3:
        currentCategoryList = List.from(mascaraData);
        break;
      default:
        currentCategoryList = List.from(lipstickData);
        break;
    }
    itemsToDisplay = currentCategoryList;
  }

  void _performSearch() {
    if (_searchQuery.isEmpty) {
      _updateListOnCategory();
    } else {
      //  поисковый запрос
      itemsToDisplay = allProducts.where((item) {
        String searchText = '';
        if (item is LipstickModel) {
          searchText = item.name;
        } else if (item is CreamModel) {
          searchText = item.name;
        } else if (item is PerfumeModel) {
          searchText = item.name;
        } else if (item is MascaraModel) {
          searchText = item.name;
        }
        return searchText.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            header(),
            categories(),
            products(),
          ],
        ),
      ),
    );
  }

  Container header() {
    return Container(
      height: 320,
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/milyi_fon.jpeg'),
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Beauty Cosmetics Shop',
                style: TextStyle(fontSize: 20, color: Color(0xff252525)),
              ),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(8),
                  borderRadius: BorderRadius.circular(22.0),
                  image: const DecorationImage(
                      image: AssetImage('assets/images/cosmetics_logo.jpeg')),
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Welcome\nto Beauty Cosmetics Shop!',
            style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 20,
                color: Color(0xff252525)),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search all products..',
              hintStyle: const TextStyle(fontWeight: FontWeight.w200),
              filled: true,
              fillColor: Colors.white,
              prefixIcon: const Icon(Icons.search, color: Colors.black, size: 25),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                },
              )
                  : null,
              border: const OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.all(Radius.circular(50.0)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Column categories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("Categories",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600))),
        Container(
          height: 70,
          margin: const EdgeInsets.all(10),
          child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      for (var cat in categoryData) {
                        cat.isSelected = false;
                      }
                      categoryData[index].isSelected = true;
                      selectedCategoryIndex = index;
                      _searchController.clear();
                      _searchQuery = '';
                      _updateListOnCategory();
                    });
                  },
                  child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: categoryData[index].isSelected
                                  ? const Color(0xffff76d3).withOpacity(0.9)
                                  : const Color(0xff2f4f73).withOpacity(0.22),
                              offset: const Offset(0, 4),
                              blurRadius: 25)
                        ],
                        color: categoryData[index].isSelected
                            ? const Color(0xffffa9df)
                            : Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image(
                          image: AssetImage(categoryData[index].vector),
                          fit: BoxFit.contain,
                        ),
                      )),
                );
              },
              separatorBuilder: (context, index) => const SizedBox(width: 20),
              itemCount: categoryData.length),
        )
      ],
    );
  }


  Widget products() {
    if (itemsToDisplay.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            _searchQuery.isNotEmpty
                ? 'No results found for "$_searchQuery"'
                : 'No items in this category yet.',
            style: TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    return ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemBuilder: (context, index) {
          dynamic universalModel = itemsToDisplay[index];
          String name = '';
          String imagePath = '';
          Color itemColorBox = Colors.grey;
          List<String> itemLevels = [];
          double itemPrice = 0.0;

          if (universalModel is LipstickModel) {
            name = universalModel.name;
            imagePath = universalModel.image;
            itemColorBox = universalModel.colorBox;
            itemLevels = universalModel.shadeLevels;
            itemPrice = universalModel.price;
          } else if (universalModel is CreamModel) {
            name = universalModel.name;
            imagePath = universalModel.image;
            itemColorBox = universalModel.colorBox;
            itemLevels = universalModel.formulaLevels;
            itemPrice = universalModel.price;
          } else if (universalModel is PerfumeModel) {
            name = universalModel.name;
            imagePath = universalModel.image;
            itemColorBox = universalModel.colorBox;
            itemLevels = universalModel.scentLevels;
            itemPrice = universalModel.price;
          } else if (universalModel is MascaraModel) {
            name = universalModel.name;
            imagePath = universalModel.image;
            itemColorBox = universalModel.colorBox;
            itemLevels = universalModel.effectLevels;
            itemPrice = universalModel.price;
          }

          return GestureDetector(
            onTap: () async {

              await player.play(AssetSource('sounds/click.mp3'));

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    productModel: itemsToDisplay[index],
                  ),
                ),
              );
            },
            child: Container(
              height: 110,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: const Color(0xff2f4f73).withOpacity(0.22),
                        offset: const Offset(0, 4),
                        blurRadius: 20)
                  ]),
              child: Row(
                children: [
                  Container(
                    width: 120,
                    decoration: BoxDecoration(
                        color: itemColorBox,
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                            alignment: Alignment.bottomCenter,
                            image: AssetImage(imagePath))),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(name,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w600),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (itemLevels.isNotEmpty)
                            Text(
                              itemLevels.length > 1
                                  ? itemLevels[1]
                                  : itemLevels[0],
                            ),
                          Spacer(),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: const BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(
                                            'assets/images/priceRedSmolliconLable.png'),
                                      )),
                                ),
                              ),
                              Text(
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 16),
                                itemPrice.toString(),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemCount: itemsToDisplay.length);
  }
}