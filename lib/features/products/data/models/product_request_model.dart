class ProductRequestModel {
  final String name;
  final String description;
  final double price;
  final int stockQuantity;
  final int categoryId;

  const ProductRequestModel({
    required this.name,
    required this.description,
    required this.price,
    required this.stockQuantity,
    required this.categoryId,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'stockQuantity': stockQuantity,
      'categoryId': categoryId,
    };
  }
}
