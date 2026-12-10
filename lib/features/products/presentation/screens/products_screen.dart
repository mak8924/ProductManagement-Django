import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/buttons/settings_button.dart';
import '../../../../core/widgets/dialogs/app_confirm_dialog.dart';
import '../../../../routes/app_routes.dart';
import '../../../categories/presentation/controllers/category_controller.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_form_dialog.dart';

class ProductsScreen extends GetView<ProductController> {
  const ProductsScreen({super.key});

  void _showProductDialog(BuildContext context, {int? productId}) {
    final product = productId == null
        ? null
        : controller.products.firstWhere((item) => item.id == productId);

    showDialog<void>(
      context: context,
      builder: (_) => ProductFormDialog(
        controller: controller,
        categoryController: Get.find<CategoryController>(),
        product: product,
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, int id, String name) async {
    await AppConfirmDialog.show(
      context: context,
      title: 'delete_product'.tr,
      message: '${'delete_product_confirmation'.tr}\n\n$name',
      cancelText: 'cancel'.tr,
      confirmText: 'delete'.tr,
      onConfirm: () async {
        final success = await controller.removeProduct(id);

        if (success) {
          Get.snackbar('success'.tr, 'product_deleted'.tr);
          return true;
        }

        Get.snackbar(
          'error'.tr,
          controller.errorMessage.value.isEmpty
              ? 'product_delete_error'.tr
              : controller.errorMessage.value,
        );

        return false;
      },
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
        actions: const [SettingsButton(), SizedBox(width: 8)],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showProductDialog(context),
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.products.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty && controller.products.isEmpty) {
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

        if (controller.products.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.fetchProducts,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 250),
                Center(child: Text('no_products'.tr)),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchProducts,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: controller.products.length,
            itemBuilder: (context, index) {
              final product = controller.products[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(
                    product.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${'price'.tr}: ${product.price.toStringAsFixed(2)}',
                        ),
                        Text(
                          '${'stock_quantity'.tr}: ${product.stockQuantity}',
                        ),
                        Text('${'category'.tr}: ${product.categoryName}'),
                      ],
                    ),
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'edit') {
                        _showProductDialog(context, productId: product.id);
                      } else if (value == 'delete') {
                        _confirmDelete(context, product.id, product.name);
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(value: 'edit', child: Text('edit'.tr)),
                      PopupMenuItem(value: 'delete', child: Text('delete'.tr)),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
