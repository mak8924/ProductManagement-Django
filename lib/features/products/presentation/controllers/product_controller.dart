import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../../../../core/errors/api_error_handler.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductController extends GetxController {
  final ProductRepository _repository;

  ProductController(this._repository);

  final RxList<Product> products = <Product>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _repository.getProducts();
      products.assignAll(result);
    } catch (error) {
      _handleError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<Product?> fetchProductById(int id) async {
    try {
      errorMessage.value = '';
      return await _repository.getProductById(id);
    } catch (error) {
      _handleError(error);
      return null;
    }
  }

  Future<bool> addProduct({
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    required int categoryId,
  }) async {
    try {
      errorMessage.value = '';

      await _repository.createProduct(
        name: name,
        description: description,
        price: price,
        stockQuantity: stockQuantity,
        categoryId: categoryId,
      );

      await fetchProducts();
      return errorMessage.isEmpty;
    } catch (error) {
      _handleError(error);
      return false;
    }
  }

  Future<bool> editProduct({
    required int id,
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    required int categoryId,
  }) async {
    try {
      errorMessage.value = '';

      await _repository.updateProduct(
        id: id,
        name: name,
        description: description,
        price: price,
        stockQuantity: stockQuantity,
        categoryId: categoryId,
      );

      await fetchProducts();
      return errorMessage.isEmpty;
    } catch (error) {
      _handleError(error);
      return false;
    }
  }

  Future<bool> removeProduct(int id) async {
    try {
      errorMessage.value = '';

      await _repository.deleteProduct(id);
      await fetchProducts();
      return errorMessage.isEmpty;
    } catch (error) {
      _handleError(error);
      return false;
    }
  }

  void _handleError(Object error) {
    if (error is DioException) {
      errorMessage.value = ApiErrorHandler.handleError(error);
    } else {
      errorMessage.value = 'product_operation_error'.tr;
    }
  }
}
