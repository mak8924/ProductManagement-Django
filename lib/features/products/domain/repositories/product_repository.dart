import '../entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();

  Future<Product> getProductById(int id);

  Future<void> createProduct({
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    required int categoryId,
  });

  Future<void> updateProduct({
    required int id,
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    required int categoryId,
  });

  Future<void> deleteProduct(int id);
}
