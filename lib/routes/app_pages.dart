import 'package:get/get.dart';

import 'app_routes.dart';
import 'auth_guard_middleware.dart';

import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/register_screen.dart';
import '../features/auth/presentation/bindings/auth_binding.dart';

import '../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../features/dashboard/presentation/bindings/dashboard_binding.dart';

import '../features/categories/presentation/screens/categories_screen.dart';
import '../features/categories/presentation/bindings/category_binding.dart';

import '../features/products/presentation/screens/products_screen.dart';
import '../features/products/presentation/screens/product_details_screen.dart';
import '../features/products/presentation/bindings/product_binding.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardScreen(),
      binding: DashboardBinding(),
      middlewares: [AuthGuardMiddleware()],
    ),
    GetPage(
      name: AppRoutes.categories,
      page: () => const CategoriesScreen(),
      binding: CategoryBinding(),
      middlewares: [AuthGuardMiddleware()],
    ),
    GetPage(
      name: AppRoutes.products,
      page: () => const ProductsScreen(),
      binding: ProductBinding(),
      middlewares: [AuthGuardMiddleware()],
    ),
    GetPage(
      name: AppRoutes.productDetails,
      page: () => const ProductDetailsScreen(),
      binding: ProductBinding(),
      middlewares: [AuthGuardMiddleware()],
    ),
  ];
}
