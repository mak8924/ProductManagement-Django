import 'package:get/get.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/token_storage_service.dart';
import '../../data/datasources/auth_remote_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../controllers/auth_controller.dart';

/// تسجيل الاعتماديات الخاصة بنظام المصادقة.
class AuthBinding extends Bindings {
  @override
  void dependencies() {
    // الحصول على الخدمات الأساسية المسجلة مسبقاً.
    final dioClient = Get.find<DioClient>();
    final tokenStorage = Get.find<TokenStorageService>();

    // تسجيل مصدر البيانات.
    Get.lazyPut<AuthRemoteDataSource>(() => AuthRemoteDataSource(dioClient));

    // تسجيل تنفيذ Repository.
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(Get.find<AuthRemoteDataSource>()),
    );

    // تسجيل Controller.
    Get.lazyPut<AuthController>(
      () => AuthController(Get.find<AuthRepository>(), tokenStorage),
    );
  }
}
