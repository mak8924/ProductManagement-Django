import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';
import '../models/product_request_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource _remoteDataSource;

  ProductRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<Product>> getProducts() {
    return _remoteDataSource.getProducts();
  }

  @override
  Future<Product> getProductById(int id) {
    return _remoteDataSource.getProductById(id);
  }

  @override
  Future<void> createProduct({
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    required int categoryId,
  }) {
    final request = ProductRequestModel(
      name: name,
      description: description,
      price: price,
      stockQuantity: stockQuantity,
      categoryId: categoryId,
    );

    return _remoteDataSource.createProduct(request);
  }

  @override
  Future<void> updateProduct({
    required int id,
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    required int categoryId,
  }) {
    final request = ProductRequestModel(
      name: name,
      description: description,
      price: price,
      stockQuantity: stockQuantity,
      categoryId: categoryId,
    );

    return _remoteDataSource.updateProduct(id, request);
  }

  @override
  Future<void> deleteProduct(int id) {
    return _remoteDataSource.deleteProduct(id);
  }
}
