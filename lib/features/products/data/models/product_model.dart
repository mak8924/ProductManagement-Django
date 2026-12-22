import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.stockQuantity,
    required super.categoryId,
    required super.categoryName,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final categoryData = json['category'];

    final category = categoryData is Map
        ? Map<String, dynamic>.from(categoryData)
        : <String, dynamic>{};

    return ProductModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',

      // دعم السعر سواء وصل من API كنص أو كرقم.
      price: double.parse(json['price'].toString()),

      stockQuantity: json['stockQuantity'] as int,
      categoryId: json['categoryId'] as int,
      categoryName:
          json['categoryName'] as String? ?? category['name'] as String? ?? '',
    );
  }
}
