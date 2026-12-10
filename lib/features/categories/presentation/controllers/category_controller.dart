import 'package:get/get.dart';
import 'package:dio/dio.dart';

import '../../../../core/errors/api_error_handler.dart';
import '../../data/models/category_model.dart';
import '../../domain/repositories/category_repository.dart';

class CategoryController extends GetxController {
  final CategoryRepository _repository;

  CategoryController(this._repository);

  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _repository.getCategories();
      categories.assignAll(result);
    } catch (error) {
      if (error is DioException) {
        errorMessage.value = ApiErrorHandler.handleError(error);
      } else {
        errorMessage.value = 'categories_load_error'.tr;
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> addCategory(String name) async {
    try {
      errorMessage.value = '';

      await _repository.createCategory(name);
      await fetchCategories();

      return true;
    } catch (error) {
      _handleError(error);
      return false;
    }
  }

  Future<bool> editCategory(int id, String name) async {
    try {
      errorMessage.value = '';

      await _repository.updateCategory(id, name);
      await fetchCategories();

      return true;
    } catch (error) {
      _handleError(error);
      return false;
    }
  }

  Future<bool> removeCategory(int id) async {
    try {
      errorMessage.value = '';

      await _repository.deleteCategory(id);
      await fetchCategories();

      return true;
    } catch (error) {
      _handleError(error);
      return false;
    }
  }

  void _handleError(Object error) {
    if (error is DioException) {
      errorMessage.value = ApiErrorHandler.handleError(error);
    } else {
      errorMessage.value = 'category_operation_error'.tr;
    }
  }
}
