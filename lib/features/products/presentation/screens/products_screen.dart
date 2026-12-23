import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/buttons/settings_button.dart';
import '../../../../routes/app_routes.dart';
import '../../../categories/presentation/controllers/category_controller.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_form_dialog.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late final ProductController controller;
  late final CategoryController categoryController;

  int? _selectedCategoryId;

  @override
  void initState() {
    super.initState();

    controller = Get.find<ProductController>();
    categoryController = Get.find<CategoryController>();

    // قراءة رقم التصنيف المرسل من صفحة التصنيفات.
    final arguments = Get.arguments;

    if (arguments is int) {
      _selectedCategoryId = arguments;
    }
  }

  // فتح نافذة إضافة منتج جديد.
  void _showProductDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => ProductFormDialog(
        controller: controller,
        categoryController: categoryController,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('products'.tr),
        centerTitle: true,
        leading: IconButton(
          tooltip: 'dashboard'.tr,
          onPressed: () {
            Get.offNamed(AppRoutes.dashboard);
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        actions: const [
          SettingsButton(),
          SizedBox(width: 8),
        ],
      ),

      // زر إضافة منتج جديد.
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showProductDialog(context),
        child: const Icon(Icons.add),
      ),

      body: Obx(() {
        final categories = categoryController.categories;

        // التأكد من أن التصنيف المحدد ما زال موجوداً.
        final selectedCategoryExists = categories.any(
          (category) => category.id == _selectedCategoryId,
        );

        final activeCategoryId = selectedCategoryExists
            ? _selectedCategoryId
            : null;

        // تطبيق فلترة المنتجات حسب التصنيف.
        final filteredProducts = activeCategoryId == null
            ? controller.products.toList()
            : controller.products
                .where(
                  (product) => product.categoryId == activeCategoryId,
                )
                .toList();

        if (controller.isLoading.value &&
            controller.products.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.errorMessage.isNotEmpty &&
            controller.products.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.fetchProducts,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 250),
                Center(
                  child: Column(
                    children: [
                      Text(controller.errorMessage.value),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: controller.fetchProducts,
                        child: Text('retry'.tr),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            // فلتر التصنيفات - دون تغيير وظيفته.
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
              child: DropdownButtonFormField<int?>(
                initialValue: activeCategoryId,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: 'category'.tr,
                  prefixIcon: const Icon(Icons.category_outlined),
                  border: const OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem<int?>(
                    value: null,
                    child: Text('all_categories'.tr),
                  ),
                  ...categories.map(
                    (category) => DropdownMenuItem<int?>(
                      value: category.id,
                      child: Text(category.name),
                    ),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedCategoryId = value;
                  });
                },
              ),
            ),

            // قائمة المنتجات.
            Expanded(
              child: RefreshIndicator(
                onRefresh: controller.fetchProducts,
                child: filteredProducts.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          const SizedBox(height: 180),
                          Center(
                            child: Text('no_products'.tr),
                          ),
                        ],
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: filteredProducts.length,
                        itemBuilder: (context, index) {
                          final product = filteredProducts[index];

                          return Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            child: ListTile(
                              contentPadding:
                                  const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              leading: CircleAvatar(
                                child: Text('${index + 1}'),
                              ),
                              title: Text(
                                product.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${'price'.tr}: '
                                      '\$${product.price.toStringAsFixed(2)}',
                                    ),
                                    Text(
                                      '${'stock_quantity'.tr}: '
                                      '${product.stockQuantity}',
                                    ),
                                    Text(
                                      '${'category'.tr}: '
                                      '${product.categoryName}',
                                    ),
                                  ],
                                ),
                              ),

                              // الضغط على الكارد يفتح التفاصيل.
                              onTap: () {
                                Get.toNamed(
                                  AppRoutes.productDetails,
                                  arguments: product.id,
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
