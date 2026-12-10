import '../../domain/repositories/category_repository.dart';
import '../datasources/category_remote_data_source.dart';
import '../models/category_model.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource _remoteDataSource;

  CategoryRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<CategoryModel>> getCategories() {
    return _remoteDataSource.getCategories();
  }

  @override
  Future<CategoryModel> getCategoryById(int id) {
    return _remoteDataSource.getCategoryById(id);
  }

  @override
  Future<void> createCategory(String name) {
    return _remoteDataSource.createCategory(name);
  }

  @override
  Future<void> updateCategory(int id, String name) {
    return _remoteDataSource.updateCategory(id, name);
  }

  @override
  Future<void> deleteCategory(int id) {
    return _remoteDataSource.deleteCategory(id);
  }
}
