import '../../data/models/category_model.dart';

abstract class CategoryRepository {
  Future<List<CategoryModel>> getCategories();

  Future<CategoryModel> getCategoryById(int id);

  Future<void> createCategory(String name);

  Future<void> updateCategory(int id, String name);

  Future<void> deleteCategory(int id);
}
