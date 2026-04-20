import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../model/product_model.dart';

class FavouriteController extends GetxController {
  final _box = GetStorage();
  var favItems = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    List? storedFavs = _box.read('favourites');
    if (storedFavs != null) {
      favItems.assignAll(
          storedFavs.map((e) => ProductModel.fromJson(e)).toList()
      );
    }
  }

  void toggleFavourite(ProductModel product) {
    if (favItems.contains(product)) {
      favItems.remove(product);
    } else {
      favItems.add(product);
    }
    _saveToDisk();
  }

  void _saveToDisk() {
    _box.write('favourites', favItems.map((e) => e.toJson()).toList());
  }

  bool isFavourite(ProductModel product) => favItems.contains(product);
}