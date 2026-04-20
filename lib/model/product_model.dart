
enum Category { Sumkalar, Aynekler, Gysky, Ayakgaplar }

class ProductModel {
  final String id;
  final double price;
  final String name;
  final String description;
  final String ImageUrl;
  final Category category;
  final double rating;

  ProductModel({
    required this.id,
    required this.price,
    required this.name,
    required this.description,
    required this.ImageUrl,
    required this.category,
    required this.rating
  });
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      price: (json['price'] as num).toDouble(),
      name: json['name'],
      description: json['description'],
      ImageUrl: json['ImageUrl'],
      category: Category.values.firstWhere(
            (e) => e.toString() == json['category'],
        orElse: () => Category.Sumkalar,
      ),
      rating: (json['rating'] as num).toDouble(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'price': price,
      'name': name,
      'description': description,
      'ImageUrl': ImageUrl,
      'category': category.toString(),
      'rating': rating,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is ProductModel && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  static List<ProductModel> allProducts = [
    ProductModel(
      id: "s1",
      name: "Sumka KLL",
      description: "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem semper parturient. laoreet id sem semper parturient.",
      price: 213.99,
      ImageUrl: "assets/s1.jpg",
      category: Category.Sumkalar,
      rating: 4.9,
    ),
    ProductModel(
      id: "s2",
      name: "Sumka DXL",
      description: "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem semper parturient. laoreet id sem semper parturient. ",
      price: 245.99 ,
      ImageUrl: "assets/s2.png",
      category: Category.Sumkalar,
      rating: 4.5,
    ),
    ProductModel(
      id: "s3",
      name: "Sumka BBL",
      description: "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem semper parturient. laoreet id sem semper parturient. ",
      price: 213.99 ,
      ImageUrl: "assets/s3.png",
      category: Category.Sumkalar,
      rating: 4.9,
    ),
    ProductModel(
      id: "s4",
      name: "Sumka CK",
      description: "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem semper parturient. laoreet id sem semper parturient. ",
      price: 222.99 ,
      ImageUrl: "assets/s4.png",
      category: Category.Sumkalar,
      rating: 4.9,
    ),
    ProductModel(
      id: "s5",
      name:"Sumka GH",
      description: "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem semper parturient. laoreet id sem semper parturient. ",
      price: 287.99 ,
      ImageUrl: "assets/s5.png",
      category: Category.Sumkalar,
      rating: 4.8,
    ),
    ProductModel(
      id: "s6",
      name: "Woman Bag KLL",
      description: "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem semper parturient. laoreet id sem semper parturient. ",
      price: 213.99 ,
      ImageUrl: "assets/s6.jpg",
      category: Category.Sumkalar,
      rating: 4.3,
    ),
    ProductModel(
      id: "s7",
      name: "Woman Bag KLL",
      description: "Semper in cursus magna et eu varius nunc adipiscing. Elementum justo, laoreet id sem semper parturient. laoreet id sem semper parturient. ",
      price: 245.99 ,
      ImageUrl: "assets/s7.jpg",
      category: Category.Sumkalar,
      rating: 4.7,
    ),
  ];
}