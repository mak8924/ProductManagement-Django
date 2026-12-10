import 'package:get/get.dart';

import '../../data/repositories/dashboard_repository_impl.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../controllers/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardRepository>(
      () => DashboardRepositoryImpl(Get.find<CategoryRepository>()),
    );

    Get.lazyPut<DashboardController>(
      () => DashboardController(Get.find<DashboardRepository>()),
    );
  }
}
