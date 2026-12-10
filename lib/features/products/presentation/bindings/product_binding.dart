import 'package:get/get.dart';

import '../../domain/repositories/product_repository.dart';
import '../controllers/product_controller.dart';
import '../../../categories/presentation/bindings/category_binding.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    CategoryBinding().dependencies();

    Get.lazyPut<ProductController>(
      () => ProductController(Get.find<ProductRepository>()),
    );
  }
}
