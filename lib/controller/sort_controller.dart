import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/product_model.dart';

class SortController extends GetxController {
  var searchText = "".obs;
  var isFilteredByPrice = false.obs;
  var priceRange = const RangeValues(0, 500).obs;
  var isLowestPrice = false.obs;
  var isHighestRating = false.obs;

  // UI'daki String isimlerle Modeldeki Category Enum'ını eşleştirmek için
  var selectedCategory = 'Ählisi'.obs;

  void resetFilters() {
    searchText.value = "";
    isFilteredByPrice.value = false;
    priceRange.value = const RangeValues(0, 500);
    isLowestPrice.value = false;
    isHighestRating.value = false;
    selectedCategory.value = 'Ählisi';
  }

  List<ProductModel> applyFilters(List<ProductModel> originalList) {
    List<ProductModel> products = List.from(originalList);

    // 1. Kategori Filtreleme (Geliştirildi)
    if (selectedCategory.value != 'Ählisi' && selectedCategory.value != 'cat_all'.tr) {
      products = products.where((p) {
        // Modelindeki kategori string'i ile UI'daki seçimi karşılaştırıyoruz
        // Örn: p.category.name == 'bags'
        return p.category.toString().split('.').last.toLowerCase() ==
            selectedCategory.value.toLowerCase().replaceAll('cat_', '');
      }).toList();
    }

    // 2. Arama Filtreleme
    if (searchText.value.isNotEmpty) {
      products = products
          .where((p) => p.name.toLowerCase().contains(searchText.value.toLowerCase()))
          .toList();
    }

    // 3. Fiyat Filtreleme
    if (isFilteredByPrice.value) {
      products = products.where((p) =>
      p.price >= priceRange.value.start &&
          p.price <= priceRange.value.end
      ).toList();
    }

    // 4. Sıralama
    if (isLowestPrice.value) {
      products.sort((a, b) => a.price.compareTo(b.price));
    } else if (isHighestRating.value) {
      products.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return products;
  }
}