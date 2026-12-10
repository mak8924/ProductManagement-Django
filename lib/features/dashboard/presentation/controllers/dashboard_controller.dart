import 'package:get/get.dart';

import '../../domain/entities/dashboard_summary.dart';
import '../../domain/repositories/dashboard_repository.dart';

class DashboardController extends GetxController {
  final DashboardRepository _repository;

  DashboardController(this._repository);

  final Rxn<DashboardSummary> summary = Rxn<DashboardSummary>();
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDashboardSummary();
  }

  Future<void> fetchDashboardSummary() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _repository.getDashboardSummary();
      summary.value = result;
    } catch (error) {
      errorMessage.value = 'dashboard_load_error'.tr;
    } finally {
      isLoading.value = false;
    }
  }
}
