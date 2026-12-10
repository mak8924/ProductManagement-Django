import 'package:get/get.dart';

import '../../data/repositories/dashboard_repository_impl.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../controllers/dashboard_controller.dart';
import '../../../products/domain/repositories/product_repository.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardRepository>(
      () => DashboardRepositoryImpl(
        Get.find<CategoryRepository>(),
        Get.find<ProductRepository>(),
      ),
    );

    Get.lazyPut<DashboardController>(
      () => DashboardController(Get.find<DashboardRepository>()),
    );
  }
}
