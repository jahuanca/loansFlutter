import 'package:get/get.dart';
import 'package:loands_flutter/src/notifications/core/notification_constants.dart';
import 'package:loands_flutter/src/notifications/data/requests/get_notifications_request.dart';
import 'package:loands_flutter/src/notifications/domain/entities/notification_entity.dart';
import 'package:loands_flutter/src/notifications/domain/use_cases/get_notifications_use_case.dart';
import 'package:loands_flutter/src/utils/ui/widgets/error/error_service.dart';
import 'package:loands_flutter/src/utils/ui/widgets/loading/loading_service.dart';
import 'package:utils/utils.dart';

class NotificationsController extends GetxController {
  final GetNotificationsUseCase getNotificationsUseCase;

  /// null = aún no se cargó. Así el estado vacío solo sale si el backend
  /// respondió sin pendientes, no mientras carga ni cuando hay un error.
  List<NotificationEntity>? notifications;

  NotificationsController({
    required this.getNotificationsUseCase,
  });

  @override
  void onReady() {
    getNotifications();
    super.onReady();
  }

  Future<void> getNotifications() async {
    showLoading();
    final Result<List<NotificationEntity>> result =
        await getNotificationsUseCase.execute(
      GetNotificationsRequest(idStateNotification: idOfPendingNotification),
    );
    hideLoading();
    switch (result) {
      case Success():
        notifications = result.value;
        break;
      case Error():
        showError(context: Get.context!, errorEntity: result.error);
        break;
    }
    update([pageIdGet]);
  }
}
