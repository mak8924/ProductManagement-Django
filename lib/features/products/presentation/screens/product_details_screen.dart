import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/buttons/settings_button.dart';
import '../../../../core/widgets/dialogs/app_confirm_dialog.dart';
import '../../domain/entities/product.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_form_dialog.dart';
import '../../../categories/presentation/controllers/category_controller.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late final ProductController _controller;
  late final int _productId;

  Product? _product;
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();

    _controller = Get.find<ProductController>();
    _productId = Get.arguments as int;

    _loadProduct();
  }

  // تحميل تفاصيل المنتج.
  Future<void> _loadProduct() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    final result = await _controller.fetchProductById(_productId);

    if (!mounted) return;

    setState(() {
      _product = result;
      _isLoading = false;

      if (result == null) {
        _errorMessage = _controller.errorMessage.value;
      }
    });
  }

  // فتح نافذة تعديل المنتج.
  void _editProduct() {
    final product = _product;

    if (product == null) return;

    showDialog<void>(
      context: context,
      builder: (_) => ProductFormDialog(
        controller: _controller,
        categoryController: Get.find<CategoryController>(),
        product: product,
      ),
    ).then((_) {
      if (mounted) {
        _loadProduct();
      }
    });
  }

  // تأكيد حذف المنتج.
  Future<void> _confirmDelete() async {
    final product = _product;

    if (product == null) return;

    bool deleted = false;

    await AppConfirmDialog.show(
      context: context,
      title: 'delete_product'.tr,
      message: '${'delete_product_confirmation'.tr}\n\n${product.name}',
      cancelText: 'cancel'.tr,
      confirmText: 'delete'.tr,
      onConfirm: () async {
        final success = await _controller.removeProduct(product.id);

        if (success) {
          deleted = true;
          return true;
        }

        Get.snackbar(
          'error'.tr,
          _controller.errorMessage.value.isEmpty
              ? 'product_delete_error'.tr
              : _controller.errorMessage.value,
        );

        return false;
      },
    );

    // العودة إلى صفحة المنتجات بعد نجاح الحذف.
    if (deleted && mounted) {
      Get.back();

      Get.snackbar('success'.tr, 'product_deleted'.tr);
    }
  }

  // بناء بطاقة تفاصيل واحدة.
  Widget _buildDetailCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(label, style: Theme.of(context).textTheme.bodySmall),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(value, style: Theme.of(context).textTheme.titleMedium),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('product_details'.tr),
        centerTitle: true,
        actions: const [SettingsButton(), SizedBox(width: 8)],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _product == null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _errorMessage.isEmpty
                          ? 'product_not_found'.tr
                          : _errorMessage,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _loadProduct,
                      child: Text('retry'.tr),
                    ),
                  ],
                ),
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadProduct,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 42,
                      child: const Icon(Icons.inventory_2_outlined, size: 40),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // اسم المنتج.
                  Center(
                    child: Text(
                      _product!.name,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // وصف المنتج.
                  _buildDetailCard(
                    icon: Icons.description_outlined,
                    label: 'description'.tr,
                    value: _product!.description.isEmpty
                        ? 'no_description'.tr
                        : _product!.description,
                  ),

                  // السعر بالدولار الأمريكي.
                  _buildDetailCard(
                    icon: Icons.payments_rounded,
                    label: 'price'.tr,
                    value: '\$${_product!.price.toStringAsFixed(2)}',
                  ),

                  // الكمية المتوفرة.
                  _buildDetailCard(
                    icon: Icons.inventory_outlined,
                    label: 'stock_quantity'.tr,
                    value: _product!.stockQuantity.toString(),
                  ),

                  // التصنيف.
                  _buildDetailCard(
                    icon: Icons.category_outlined,
                    label: 'category'.tr,
                    value: _product!.categoryName,
                  ),

                  const SizedBox(height: 16),

                  // أزرار تعديل وحذف المنتج.
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _editProduct,
                          icon: const Icon(Icons.edit_outlined),
                          label: Text('edit_product'.tr),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 52,
                          child: OutlinedButton.icon(
                            onPressed: _confirmDelete,
                            icon: const Icon(Icons.delete_outline_rounded),
                            label: Text('delete'.tr),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Theme.of(
                                context,
                              ).colorScheme.onSurface,
                              side: BorderSide(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
