import 'package:dio/dio.dart';

import '../../../../core/network/dio_client.dart';
import '../models/product_model.dart';
import '../models/product_request_model.dart';

class ProductRemoteDataSource {
  final Dio _dio;

  ProductRemoteDataSource(DioClient dioClient) : _dio = dioClient.dio;

  Future<List<ProductModel>> getProducts() async {
    final response = await _dio.get('/Products');

    final List<dynamic> data = response.data as List<dynamic>;

    return data
        .map(
          (item) =>
              ProductModel.fromJson(Map<String, dynamic>.from(item as Map)),
        )
        .toList();
  }

  Future<ProductModel> getProductById(int id) async {
    final response = await _dio.get('/Products/$id');

    return ProductModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  Future<void> createProduct(ProductRequestModel request) async {
    await _dio.post('/Products/', data: request.toJson());
  }

  Future<void> updateProduct(int id, ProductRequestModel request) async {
    await _dio.put('/Products/$id', data: request.toJson());
  }

  Future<void> deleteProduct(int id) async {
    await _dio.delete('/Products/$id');
  }
}
