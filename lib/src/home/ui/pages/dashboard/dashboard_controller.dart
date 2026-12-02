import 'dart:async';
import 'package:get/get.dart';
import 'package:loands_flutter/src/home/data/responses/dashboard_quota_response.dart';
import 'package:loands_flutter/src/home/data/responses/summary_of_dashboard_response.dart';
import 'package:loands_flutter/src/home/di/capital_movements_binding.dart';
import 'package:loands_flutter/src/home/di/customers_withou_loan_binding.dart';
import 'package:loands_flutter/src/home/di/injections_binding.dart';
import 'package:loands_flutter/src/home/di/next_renewal_binding.dart';
import 'package:loands_flutter/src/home/di/payment_summary_binding.dart';
import 'package:loands_flutter/src/home/domain/use_cases/get_summary_of_dasboard_use_case.dart';
import 'package:loands_flutter/src/home/ui/pages/capital_movements/capital_movements_page.dart';
import 'package:loands_flutter/src/home/ui/pages/customers_without_loan/customers_without_loan_page.dart';
import 'package:loands_flutter/src/home/ui/pages/injections/injections_page.dart';
import 'package:loands_flutter/src/home/ui/pages/next_renewal/next_renewal_page.dart';
import 'package:loands_flutter/src/home/ui/pages/payment_summary/payment_summary_page.dart';
import 'package:loands_flutter/src/loans/data/requests/get_quotas_by_date_request.dart';
import 'package:loands_flutter/src/home/domain/use_cases/get_quotas_by_date_use_case.dart';
import 'package:loands_flutter/src/notifications/di/notifications_binding.dart';
import 'package:loands_flutter/src/notifications/ui/pages/notifications/notifications_page.dart';
import 'package:loands_flutter/src/utils/core/helpers.dart';
import 'package:loands_flutter/src/utils/core/session/admin_guard.dart';
import 'package:loands_flutter/src/utils/ui/widgets/error/error_service.dart';
import 'package:loands_flutter/src/utils/ui/widgets/loading/loading_service.dart';
import 'package:loands_flutter/src/utils/core/ids_get.dart';
import 'package:loands_flutter/src/utils/domain/entities/activity_log_entity.dart';
import 'package:loands_flutter/src/utils/domain/use_cases/get_logs_use_case.dart';
import 'package:utils/utils.dart';

class DashboardController extends GetxController {
  final GetSummaryOfDasboardUseCase getSummaryDasboardUseCase;
  final GetQuotasByDateUseCase getQuotasByDateUseCase;
  final GetLogsUseCase getLogsUseCase;
  SummaryOfDashboardResponse? summaryOfDashboardResponse;
  List<DashboardQuotaResponse> quotasByDate = [];
  List<ActivityLogEntity> logs = [];
  DateTime dateSelected = defaultDate;

  DashboardController({
    required this.getSummaryDasboardUseCase,
    required this.getQuotasByDateUseCase,
    required this.getLogsUseCase,
  });

  @override
  void onReady() {
    getAll();
    super.onReady();
  }

  Future<void> getAll() async {
    showLoading();
    await Future.wait([
      getLogs(),
      getSummary(),
    ]).then((_) {}).catchError((err) async {
      if (await setAllException(err)) {
        getAll();
      }
    });
    hideLoading();
    update([pageIdGet]);
  }

  Future<void> getLogs() async {
    Result<List<ActivityLogEntity>> resultType =
        await getLogsUseCase.execute();
    switch (resultType) {
      case Success():
        logs = resultType.value;
        break;
      case Error():
        showError(context: Get.context!, errorEntity: resultType.error);
        break;
    }
  }

  Future<void> getSummary([bool updateDateSelected = true]) async {
    Result<SummaryOfDashboardResponse> resultType =
        await getSummaryDasboardUseCase.execute();
    switch (resultType) {
      case Success():
        summaryOfDashboardResponse = resultType.value;
        break;
      case Error():
        showError(context: Get.context!, errorEntity: resultType.error);
        break;
    }

    await getQuotasByDay(dateSelected);
  }

  Future<void> getQuotasByDay(DateTime dateTime) async {
    dateSelected = dateTime;
    update([calendarIdGet]);
    showLoading();
    GetQuotasByDateRequest request =
        GetQuotasByDateRequest(fromDate: dateTime, untilDate: dateTime);
    Result<List<DashboardQuotaResponse>> resultType =
        await getQuotasByDateUseCase.execute(request);
    switch (resultType) {
      case Success():
        quotasByDate = resultType.value;
        update([quotasIdGet]);
        break;
      case Error():
        showError(context: Get.context!, errorEntity: resultType.error);
        break;
    }
    hideLoading();
  }

  void goToPaymentSummary() {
    if (canAccessAdmin().not()) return;
    Get.to(() => PaymentSummaryPage(), binding: PaymentSummaryBinding());
  }

  void goToNextRenewal() {
    Get.to(() => const NextRenewalPage(), binding: NextRenewalBinding());
  }

  void goToInjections() {
    if (canAccessAdmin().not()) return;
    Get.to(() => InjectionsPage(), binding: InjectionsBinding());
  }

  void goToCustomersWithoutLoan() {
    Get.to(() => CustomersWithoutLoanPage(), binding: CustomersWithouLoanBinding());
  }

  void goToCapitalMovements() {
    if (canAccessAdmin().not()) return;
    Get.to(() => CapitalMovementsPage(), binding: CapitalMovementsBinding());
  }

  void goToNotifications() {
    Get.to(() => NotificationsPage(), binding: NotificationsBinding());
  }

  void changeDatePicker(DateTime? dateTime) {
    if (dateTime == null) return;
    dateSelected = dateTime;
    getQuotasByDay(dateTime);
  }
}
