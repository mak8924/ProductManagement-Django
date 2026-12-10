import '../../domain/entities/dashboard_summary.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../../products/domain/repositories/product_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final CategoryRepository _categoryRepository;
  final ProductRepository _productRepository;

  DashboardRepositoryImpl(this._categoryRepository, this._productRepository);

  @override
  Future<DashboardSummary> getDashboardSummary() async {
    final results = await Future.wait([
      _categoryRepository.getCategories(),
      _productRepository.getProducts(),
    ]);

    final categories = results[0] as List;
    final products = results[1] as List;

    return DashboardSummary(
      totalCategories: categories.length,
      totalProducts: products.length,
    );
  }
}
