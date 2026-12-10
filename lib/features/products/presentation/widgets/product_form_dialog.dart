import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/dialogs/app_dialog.dart';
import '../../../categories/presentation/controllers/category_controller.dart';
import '../../domain/entities/product.dart';
import '../controllers/product_controller.dart';

class ProductFormDialog extends StatefulWidget {
  final ProductController controller;
  final CategoryController categoryController;
  final Product? product;

  const ProductFormDialog({
    super.key,
    required this.controller,
    required this.categoryController,
    this.product,
  });

  @override
  State<ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends State<ProductFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _priceController;
  late final TextEditingController _stockController;

  int? _selectedCategoryId;
  bool _isSaving = false;

  bool get isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();

    final product = widget.product;

    _nameController = TextEditingController(text: product?.name ?? '');

    _descriptionController = TextEditingController(
      text: product?.description ?? '',
    );

    _priceController = TextEditingController(
      text: product?.price.toString() ?? '',
    );

    _stockController = TextEditingController(
      text: product?.stockQuantity.toString() ?? '',
    );

    _selectedCategoryId = product?.categoryId;

    if (widget.categoryController.categories.isEmpty &&
        !widget.categoryController.isLoading.value) {
      widget.categoryController.fetchCategories();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  Future<void> _saveProduct() async {
    if (_isSaving) return;

    if (!_formKey.currentState!.validate()) return;

    if (_selectedCategoryId == null) {
      Get.snackbar('error'.tr, 'required_category'.tr);
      return;
    }

    final price = double.tryParse(_priceController.text.trim());
    final stockQuantity = int.tryParse(_stockController.text.trim());

    if (price == null || stockQuantity == null) return;

    setState(() => _isSaving = true);

    try {
      final success = isEditing
          ? await widget.controller.editProduct(
              id: widget.product!.id,
              name: _nameController.text.trim(),
              description: _descriptionController.text.trim(),
              price: price,
              stockQuantity: stockQuantity,
              categoryId: _selectedCategoryId!,
            )
          : await widget.controller.addProduct(
              name: _nameController.text.trim(),
              description: _descriptionController.text.trim(),
              price: price,
              stockQuantity: stockQuantity,
              categoryId: _selectedCategoryId!,
            );

      if (!mounted) return;

      if (success) {
        Navigator.of(context).pop();

        Get.snackbar(
          'success'.tr,
          isEditing ? 'product_updated'.tr : 'product_added'.tr,
        );
      } else {
        setState(() => _isSaving = false);

        Get.snackbar(
          'error'.tr,
          widget.controller.errorMessage.value.isEmpty
              ? 'product_save_error'.tr
              : widget.controller.errorMessage.value,
        );
      }
    } catch (_) {
      if (!mounted) return;

      setState(() => _isSaving = false);
      Get.snackbar('error'.tr, 'product_save_error'.tr);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: isEditing ? 'edit_product'.tr : 'add_product'.tr,
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                autofocus: true,
                enabled: !_isSaving,
                textCapitalization: TextCapitalization.words,
                maxLength: 100,
                decoration: InputDecoration(
                  labelText: 'product_name'.tr,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'required_product_name'.tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _descriptionController,
                enabled: !_isSaving,
                maxLength: 500,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'description'.tr,
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _priceController,
                enabled: !_isSaving,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'price'.tr,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  final price = double.tryParse(value?.trim() ?? '');

                  if (price == null || price <= 0) {
                    return 'invalid_price'.tr;
                  }

                  return null;
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _stockController,
                enabled: !_isSaving,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'stock_quantity'.tr,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  final quantity = int.tryParse(value?.trim() ?? '');

                  if (quantity == null || quantity < 0) {
                    return 'invalid_stock_quantity'.tr;
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),

              Obx(() {
                final categories = widget.categoryController.categories;

                if (widget.categoryController.isLoading.value &&
                    categories.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(12),
                    child: CircularProgressIndicator(),
                  );
                }

                final selectedValue =
                    categories.any(
                      (category) => category.id == _selectedCategoryId,
                    )
                    ? _selectedCategoryId
                    : null;

                return DropdownButtonFormField<int>(
                  initialValue: selectedValue,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: 'category'.tr,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: categories.map((category) {
                    return DropdownMenuItem<int>(
                      value: category.id,
                      child: Text(category.name),
                    );
                  }).toList(),
                  onChanged: _isSaving
                      ? null
                      : (value) {
                          setState(() {
                            _selectedCategoryId = value;
                          });
                        },
                  validator: (value) {
                    if (value == null) {
                      return 'required_category'.tr;
                    }
                    return null;
                  },
                );
              }),
            ],
          ),
        ),
      ),
      cancelText: 'cancel'.tr,
      confirmText: isEditing ? 'update'.tr : 'add'.tr,
      isLoading: _isSaving,
      onCancel: () => Navigator.of(context).pop(),
      onConfirm: _saveProduct,
    );
  }
}
