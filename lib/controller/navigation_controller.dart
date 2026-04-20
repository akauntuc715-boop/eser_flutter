import 'package:get/get.dart';
import 'package:eser/model/product_model.dart';

class NavigationController extends GetxController {
  var sortedProducts = <ProductModel>[].obs;
  var isLowestPrice = false.obs;
  var isHighestRating = false.obs;
  final RxInt currentIndex = 0.obs;

  void changeIndex(int index) {
    currentIndex.value = index;
  }

  var selectedCategoryIndex = 0.obs;

  var searchText = "".obs;

  void changeCategory(int index) {
    selectedCategoryIndex.value = index;
  }

  void updateSearchText(String text) {
    searchText.value = text;
  }

  List<ProductModel> get filteredProducts {
    List<ProductModel> products = ProductModel.allProducts;

    if (selectedCategoryIndex.value != 0) {
      Category targetCategory = Category.values[selectedCategoryIndex.value - 1];
      products = products.where((product) => product.category == targetCategory).toList();
    }

    if (searchText.value.isNotEmpty) {
      products = products
          .where((product) => product.name
          .toLowerCase()
          .contains(searchText.value.toLowerCase()))
          .toList();
    }

    return products;
  }
  void initProducts() {
    sortedProducts.value = List.from(ProductModel.allProducts);
  }

  void applySorting() {
    if (isLowestPrice.value) {
      sortedProducts.sort((a, b) => a.price.compareTo(b.price));
    } else if (isHighestRating.value) {
      sortedProducts.sort((a, b) => b.rating.compareTo(a.rating));
    } else {
      sortedProducts.value = List.from(ProductModel.allProducts);
    }
  }
}