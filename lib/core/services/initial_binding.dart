import 'package:get/get.dart';

import 'app_preferences_service.dart';
import 'token_storage_service.dart';
import 'session_handler.dart';
import '../network/dio_client.dart';

import '../../features/categories/data/datasources/category_remote_data_source.dart';
import '../../features/categories/data/repositories/category_repository_impl.dart';
import '../../features/categories/domain/repositories/category_repository.dart';
import '../../features/products/data/datasources/product_remote_data_source.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AppPreferencesService>(AppPreferencesService(), permanent: true);

    Get.put<TokenStorageService>(TokenStorageService(), permanent: true);

    Get.put<SessionHandler>(
      SessionHandler(Get.find<TokenStorageService>()),
      permanent: true,
    );

    Get.put<DioClient>(
      DioClient(Get.find<TokenStorageService>(), Get.find<SessionHandler>()),
      permanent: true,
    );

    Get.put<CategoryRemoteDataSource>(
      CategoryRemoteDataSource(Get.find<DioClient>()),
      permanent: true,
    );

    Get.put<CategoryRepository>(
      CategoryRepositoryImpl(Get.find<CategoryRemoteDataSource>()),
      permanent: true,
    );

    Get.put<ProductRemoteDataSource>(
      ProductRemoteDataSource(Get.find<DioClient>()),
      permanent: true,
    );

    Get.put<ProductRepository>(
      ProductRepositoryImpl(Get.find<ProductRemoteDataSource>()),
      permanent: true,
    );
  }
}
