import 'package:flutter/material.dart';

import 'app_dialog.dart';

class AppConfirmDialog extends StatefulWidget {
  final String title;
  final String message;
  final String cancelText;
  final String confirmText;
  final Future<bool> Function()? onConfirm;
  final bool isDestructive;

  const AppConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    required this.cancelText,
    required this.confirmText,
    this.onConfirm,
    this.isDestructive = true,
  });

  static Future<bool?> show({
    required BuildContext context,
    required String title,
    required String message,
    required String cancelText,
    required String confirmText,
    Future<bool> Function()? onConfirm,
    bool isDestructive = true,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => AppConfirmDialog(
        title: title,
        message: message,
        cancelText: cancelText,
        confirmText: confirmText,
        onConfirm: onConfirm,
        isDestructive: isDestructive,
      ),
    );
  }

  @override
  State<AppConfirmDialog> createState() => _AppConfirmDialogState();
}

class _AppConfirmDialogState extends State<AppConfirmDialog> {
  bool _isLoading = false;

  Future<void> _handleConfirm() async {
    if (_isLoading) return;

    if (widget.onConfirm == null) {
      Navigator.of(context).pop(true);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final success = await widget.onConfirm!();

      if (!mounted) return;

      if (success) {
        Navigator.of(context).pop(true);
      } else {
        setState(() => _isLoading = false);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: widget.title,
      content: Text(widget.message),
      cancelText: widget.cancelText,
      confirmText: widget.confirmText,
      isLoading: _isLoading,
      isDestructive: widget.isDestructive,
      onCancel: () => Navigator.of(context).pop(false),
      onConfirm: _handleConfirm,
    );
  }
}
