import '../../domain/entities/dashboard_summary.dart';

/// موديل يمثل بيانات ملخص لوحة التحكم.
class DashboardModel extends DashboardSummary {
  const DashboardModel({
    required super.totalCategories,
    required super.totalProducts,
  });

  /// تحويل JSON إلى DashboardModel.
  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalCategories: json['totalCategories'] as int? ?? 0,
      totalProducts: json['totalProducts'] as int? ?? 0,
    );
  }

  /// تحويل DashboardModel إلى JSON.
  Map<String, dynamic> toJson() {
    return {'totalCategories': totalCategories, 'totalProducts': totalProducts};
  }
}
