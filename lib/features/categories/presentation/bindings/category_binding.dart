import 'package:get/get.dart';

import '../../domain/repositories/category_repository.dart';
import '../controllers/category_controller.dart';

class CategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CategoryController>(
      () => CategoryController(Get.find<CategoryRepository>()),
    );
  }
}
