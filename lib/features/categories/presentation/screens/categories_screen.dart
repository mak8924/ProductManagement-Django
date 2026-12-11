import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/buttons/settings_button.dart';
import '../../../../core/widgets/dialogs/app_confirm_dialog.dart';
import '../../../../routes/app_routes.dart';
import '../controllers/category_controller.dart';
import '../widgets/category_form_dialog.dart';

class CategoriesScreen extends GetView<CategoryController> {
  const CategoriesScreen({super.key});

  void _showCategoryDialog(
    BuildContext context, {
    int? id,
    String initialName = '',
  }) {
    showDialog<void>(
      context: context,
      builder: (_) => CategoryFormDialog(
        controller: controller,
        categoryId: id,
        initialName: initialName,
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, int id, String name) async {
    await AppConfirmDialog.show(
      context: context,
      title: 'delete_category'.tr,
      message: '${'delete_category_confirmation'.tr}\n\n$name',
      cancelText: 'cancel'.tr,
      confirmText: 'delete'.tr,
      onConfirm: () async {
        final success = await controller.removeCategory(id);

        if (success) {
          Get.snackbar('success'.tr, 'category_deleted'.tr);
          return true;
        }

        Get.snackbar(
          'error'.tr,
          controller.errorMessage.value.isEmpty
              ? 'category_delete_error'.tr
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
        title: Text('categories'.tr),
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
        onPressed: () => _showCategoryDialog(context),
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.categories.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty &&
            controller.categories.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.fetchCategories,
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
                        onPressed: controller.fetchCategories,
                        child: Text('retry'.tr),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        if (controller.categories.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.fetchCategories,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 250),
                Center(child: Text('no_categories'.tr)),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchCategories,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: controller.categories.length,
            itemBuilder: (context, index) {
              final category = controller.categories[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(category.name),
                  onTap: () {
                    Get.toNamed(AppRoutes.products, arguments: category.id);
                  },
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'edit') {
                        _showCategoryDialog(
                          context,
                          id: category.id,
                          initialName: category.name,
                        );
                      } else if (value == 'delete') {
                        _confirmDelete(context, category.id, category.name);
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
