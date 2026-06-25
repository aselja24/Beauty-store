import 'package:flutter/material.dart';
import 'package:delicios_asel_ain_1_24/local_data/models/order_model.dart';
import 'package:audioplayers/audioplayers.dart';

class DetailPage extends StatefulWidget {
  final dynamic productModel;

  const DetailPage({super.key, required this.productModel});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final TextEditingController textAddressReader = TextEditingController();
  final AudioPlayer player = AudioPlayer();

  int counter = 1;
  int _selectedVariantIndex = 0;


  void increment() {
    setState(() {
      counter++;
    });
  }

  Future<void> _showConfirmationDialog(OrderModel currentOrder) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Your Order'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                const Text('Product:'),
                Text(currentOrder.nameProduct,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xfff392cf))),
                const SizedBox(height: 12),
                const Text('Quantity:'),
                Text('${currentOrder.countProduct}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xfff392cf))),
                const SizedBox(height: 12),
                const Text('Variant:'),
                Text(currentOrder.variantLevel,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xfff392cf))),
                const SizedBox(height: 12),
                const Text('Total Price:'),
                Text('\$${currentOrder.sumProduct.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xfff392cf))),
                const SizedBox(height: 12),
                const Text('Delivery Address:'),
                Text(
                  currentOrder.clientAdress.isEmpty
                      ? "Not provided"
                      : currentOrder.clientAdress,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Color(0xfff392cf)),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel',
                  style: TextStyle(color: Color(0xfff392cf))),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            TextButton(
              child: const Text('Confirm',
                  style: TextStyle(color: Colors.green)),
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _showOrderAcceptedDialog(acceptedOrder: currentOrder);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _showOrderAcceptedDialog({
    required OrderModel acceptedOrder,
  }) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Order Accepted!'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                const Text('Thank you! Your order for:'),
                Text(acceptedOrder.nameProduct,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xfff392cf))),
                const SizedBox(height: 16),
                const Text('Quantity:'),
                Text('${acceptedOrder.countProduct} pcs'),
                const SizedBox(height: 8),
                const Text('Variant:'),
                Text(acceptedOrder.variantLevel),
                const SizedBox(height: 8),
                Text('Total: \$${acceptedOrder.sumProduct.toStringAsFixed(2)}'),
                const SizedBox(height: 16),
                Text(
                  'Will be delivered to:\n${acceptedOrder.clientAdress.isEmpty ? "Not specified" : acceptedOrder.clientAdress}',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                const Text('We will contact you soon!', style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('OK', style: TextStyle(color: Color(0xfff392cf))),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
          ],
        );
      },
    );
  }

  Widget counterProduct() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: decrement,
          icon: const Icon(Icons.remove_circle_outline, size: 32),
          color: Color(0xff666060),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            '$counter',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
        IconButton(
          onPressed: increment,
          icon: const Icon(Icons.add_circle_outline, size: 32),
          color: Color(0xfff392cf),
        ),
      ],
    );
  }

  void decrement() {
    setState(() {
      if (counter > 1) {
        counter--;
      }
    });
  }

  @override
  void dispose() {
    textAddressReader.dispose();
    super.dispose();
  }

  String _getProductName() {
    try {
      return widget.productModel.name ?? 'Unknown Product';
    } catch (e) {
      return 'Unknown Product';
    }
  }

  double _getProductPrice() {
    try {
      return (widget.productModel.price as num?)?.toDouble() ?? 0.0;
    } catch (e) {
      return 0.0;
    }
  }

  String _getProductImage() {
    try {
      return widget.productModel.image?.toString() ?? '';
    } catch (e) {
      return '';
    }
  }

  String _getProductDescription() {
    try {
      return widget.productModel.description?.toString() ?? '';
    } catch (e) {
      return '';
    }
  }

  List<String>? _getVariantsList() {
    try {
      final dynamic levels =
          widget.productModel.shadeLevels ?? // Для Lipstick
          widget.productModel.scentLevels ?? // Для Perfume
          widget.productModel.formulaLevels ?? // Для Cream
          widget.productModel.effectLevels; // Для Mascara
      return (levels as List?)?.map((e) => e.toString()).toList();
    } catch (ex) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final String productName = _getProductName();
    final double productPrice = _getProductPrice();
    final String productImage = _getProductImage();
    final String productDescription = _getProductDescription();
    final List<String>? variantsList = _getVariantsList();

    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      appBar: AppBar(
          backgroundColor: const Color(0xffffffff),
          centerTitle: true,
          toolbarHeight: 44,
          leadingWidth: 100,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                    color: const Color(0xffffffff),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                          color: const Color(0xff151414).withOpacity(0.7),
                          offset: const Offset(0, 4),
                          blurRadius: 20)
                    ]),
                child: const Icon(Icons.arrow_back),
              )),
          title: const Text(
            'Beauty Cosmetics',
            style: TextStyle(fontSize: 16),
          )),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              infoProductDescription(productName, productPrice, productImage,
                  productDescription, variantsList),
              const SizedBox(height: 16),
              counterProduct(),
              const SizedBox(height: 16),
              makeOrder(productName, productPrice, variantsList ?? [])
            ],
          ),
        ),
      ),
    );
  }

  Widget infoProductDescription(String productName, double productPrice,
      String productImage, String productDescription, List<String>? variantsList) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 180,
          child: Row(
            children: [
              Container(
                  width: 186,
                  decoration: BoxDecoration(
                      color: Colors.white60,
                      borderRadius: BorderRadius.circular(16),
                      image: productImage.isNotEmpty
                          ? DecorationImage(
                          alignment: Alignment.center,
                          image: AssetImage(productImage))
                          : null)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        productName,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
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
                            productPrice.toStringAsFixed(2),
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 16),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          productDescription,
          style: const TextStyle(
              fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black),
        ),
        const SizedBox(height: 16),
        (variantsList != null && variantsList.isNotEmpty)
            ? SizedBox(
          height: 50,
          child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: variantsList.length,
              separatorBuilder: (context, index) =>
              const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final bool isSelected = index == _selectedVariantIndex;
                return ChoiceChip(
                  label: Text(variantsList[index]),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() => _selectedVariantIndex = index);
                  },
                  selectedColor: Color(0xfff392cf),
                  labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Color(0xfff392cf)),
                );
              }),
        )
            : const SizedBox.shrink(),
      ],
    );
  }

  Column makeOrder(String productName, double productPrice,
      List<String> productVariantLevels) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Delivery Address',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
        TextField(
          controller: textAddressReader,
          decoration: const InputDecoration(
              hintText: 'Enter your address',
              hintStyle: TextStyle(fontWeight: FontWeight.w200),
              filled: true,
              fillColor: Color(0xffe8ede8),
              border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.all(Radius.circular(6.0)))),
        ),
        const SizedBox(height: 8),
        MaterialButton(
            height: 36,
            minWidth: double.infinity,
            elevation: 0,
            color: const Color(0xfff392cf),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
            child: const Text(
              'Place Order',
              style: TextStyle(
                  color: Color(0xffffffff),
                  fontSize: 12,
                  fontWeight: FontWeight.w300),
            ),
          onPressed: () async {
            String clientAddress = textAddressReader.text;
            if (clientAddress.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Please enter a delivery address.'),
                  backgroundColor: Color(0xffffffff),
                ),
              );
              return;
            }

            String selectedVariant;
            if (productVariantLevels.isEmpty) {
              selectedVariant = 'Standard';
            } else if (_selectedVariantIndex >= 0 &&
                _selectedVariantIndex < productVariantLevels.length) {
              selectedVariant = productVariantLevels[_selectedVariantIndex];
            } else {
              selectedVariant = productVariantLevels[0];
            }

            OrderModel currentOrder = OrderModel(
                nameProduct: productName,
                countProduct: counter,
                sumProduct: productPrice * counter,
                variantLevel: selectedVariant,
                clientAdress: clientAddress);

            _showConfirmationDialog(currentOrder);


            await player.play(AssetSource('sounds/6bf632aa59d6f2f.mp3'));
          },),
      ],
    );
  }
}