import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/dialogs/app_dialog.dart';
import '../controllers/category_controller.dart';

class CategoryFormDialog extends StatefulWidget {
  final CategoryController controller;
  final int? categoryId;
  final String initialName;

  const CategoryFormDialog({
    super.key,
    required this.controller,
    this.categoryId,
    this.initialName = '',
  });

  @override
  State<CategoryFormDialog> createState() => _CategoryFormDialogState();
}

class _CategoryFormDialogState extends State<CategoryFormDialog> {
  late final TextEditingController _nameController;
  bool _isSaving = false;

  bool get isEditing => widget.categoryId != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveCategory() async {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      Get.snackbar('error'.tr, 'required_category_name'.tr);
      return;
    }

    if (_isSaving) return;

    setState(() => _isSaving = true);

    try {
      final success = isEditing
          ? await widget.controller.editCategory(widget.categoryId!, name)
          : await widget.controller.addCategory(name);

      if (!mounted) return;

      if (success) {
        Navigator.of(context).pop();

        Get.snackbar(
          'success'.tr,
          isEditing ? 'category_updated'.tr : 'category_added'.tr,
        );
      } else {
        setState(() => _isSaving = false);

        Get.snackbar(
          'error'.tr,
          widget.controller.errorMessage.value.isEmpty
              ? 'category_save_error'.tr
              : widget.controller.errorMessage.value,
        );
      }
    } catch (_) {
      if (!mounted) return;

      setState(() => _isSaving = false);

      Get.snackbar('error'.tr, 'category_save_error'.tr);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: isEditing ? 'edit_category'.tr : 'add_category'.tr,
      content: TextField(
        controller: _nameController,
        autofocus: true,
        textCapitalization: TextCapitalization.words,
        enabled: !_isSaving,
        decoration: InputDecoration(
          labelText: 'category_name'.tr,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      cancelText: 'cancel'.tr,
      confirmText: isEditing ? 'update'.tr : 'add'.tr,
      isLoading: _isSaving,
      onCancel: () => Navigator.of(context).pop(),
      onConfirm: _saveCategory,
    );
  }
}
