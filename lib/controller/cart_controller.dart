import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../model/product_model.dart';

class CartController extends GetxController {

  final _box = GetStorage();
  var _cartItems = <ProductModel, int>{}.obs;

  List<ProductModel> get cartItems => _cartItems.keys.toList();
  Map<ProductModel, int> get itemCounts => _cartItems;



  @override
  void onInit() {
    super.onInit();
    Map? storedCart = _box.read('cart_map');
    if (storedCart != null) {
      storedCart.forEach((key, value) {
        _cartItems[ProductModel.fromJson(key)] = value;
      });
    }
  }

  void _saveToDisk() {
    Map<String, int> dataToStore = {};
    _cartItems.forEach((product, quantity) {
      _box.write('cart_item_${product.id}', product.toJson());
    });

    var cartList = _cartItems.entries.map((e) => {
      'product': e.key.toJson(),
      'quantity': e.value
    }).toList();

    _box.write('cart_data', cartList);
  }

  @override
  void onReady() {
    super.onReady();
    List? data = _box.read('cart_data');
    if (data != null) {
      _cartItems.clear();
      for (var item in data) {
        _cartItems[ProductModel.fromJson(item['product'])] = item['quantity'];
      }
    }
  }

  void addToCart(ProductModel product) {
    if (_cartItems.containsKey(product)) {
      _cartItems[product] = _cartItems[product]! + 1;
    } else {
      _cartItems[product] = 1;
    }
    _saveToDisk();
  }

  void decreaseQuantity(ProductModel product) {
    if (_cartItems.containsKey(product)) {
      if (_cartItems[product] == 1) {
        removeFromCart(product);
      } else {
        _cartItems[product] = _cartItems[product]! - 1;
        _saveToDisk();
      }
    }
  }

  void removeFromCart(ProductModel product) {
    _cartItems.remove(product);
    _saveToDisk();
  }

  void clearCart() {
    _cartItems.clear();
    _box.remove('cart_data');
  }

  double get totalPrice {
    double total = 0.0;
    _cartItems.forEach((product, quantity) {
      total += product.price * quantity;
    });
    return total;
  }
}