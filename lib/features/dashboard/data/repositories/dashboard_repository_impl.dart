import '../../domain/entities/dashboard_summary.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../../categories/domain/repositories/category_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final CategoryRepository _categoryRepository;

  DashboardRepositoryImpl(this._categoryRepository);

  @override
  Future<DashboardSummary> getDashboardSummary() async {
    final categories = await _categoryRepository.getCategories();

    return DashboardSummary(
      totalCategories: categories.length,
      totalProducts: 0,
    );
  }
}
