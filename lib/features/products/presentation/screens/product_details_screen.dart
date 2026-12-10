import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/buttons/settings_button.dart';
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
      _loadProduct();
    });
  }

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
                  Center(
                    child: Text(
                      _product!.name,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildDetailCard(
                    icon: Icons.description_outlined,
                    label: 'description'.tr,
                    value: _product!.description.isEmpty
                        ? 'no_description'.tr
                        : _product!.description,
                  ),
                  _buildDetailCard(
                    icon: Icons.attach_money,
                    label: 'price'.tr,
                    value: _product!.price.toStringAsFixed(2),
                  ),
                  _buildDetailCard(
                    icon: Icons.inventory_outlined,
                    label: 'stock_quantity'.tr,
                    value: _product!.stockQuantity.toString(),
                  ),
                  _buildDetailCard(
                    icon: Icons.category_outlined,
                    label: 'category'.tr,
                    value: _product!.categoryName,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _editProduct,
                      icon: const Icon(Icons.edit_outlined),
                      label: Text('edit_product'.tr),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
