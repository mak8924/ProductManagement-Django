import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/category_model.dart';

class CategoryRemoteDataSource {
  final Dio _dio;

  CategoryRemoteDataSource(DioClient dioClient) : _dio = dioClient.dio;

  Future<List<CategoryModel>> getCategories() async {
    final response = await _dio.get('/Categories');

    final List<dynamic> data = response.data as List<dynamic>;

    return data
        .map(
          (item) =>
              CategoryModel.fromJson(Map<String, dynamic>.from(item as Map)),
        )
        .toList();
  }

  Future<CategoryModel> getCategoryById(int id) async {
    final response = await _dio.get('/Categories/$id');

    return CategoryModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  Future<void> createCategory(String name) async {
    await _dio.post('/Categories/', data: {'name': name});
  }

  Future<void> updateCategory(int id, String name) async {
    await _dio.put('/Categories/$id', data: {'name': name});
  }

  Future<void> deleteCategory(int id) async {
    await _dio.delete('/Categories/$id');
  }
}
