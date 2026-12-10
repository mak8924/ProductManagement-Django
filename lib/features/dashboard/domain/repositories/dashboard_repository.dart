import '../entities/dashboard_summary.dart';

/// واجهة تحدد العمليات المطلوبة للحصول على بيانات لوحة التحكم.
abstract class DashboardRepository {
  /// جلب ملخص بيانات لوحة التحكم.
  Future<DashboardSummary> getDashboardSummary();
}
