import 'package:get/get.dart';
import 'package:loands_flutter/src/notifications/data/datastores/notification_datastore.dart';
import 'package:loands_flutter/src/notifications/data/datastores/notification_online_datastore.dart';
import 'package:loands_flutter/src/notifications/data/repositories/notification_repository_implementation.dart';
import 'package:loands_flutter/src/notifications/domain/repositories/notification_repository.dart';
import 'package:loands_flutter/src/notifications/domain/use_cases/get_notifications_use_case.dart';
import 'package:loands_flutter/src/notifications/domain/use_cases/mark_notification_sent_use_case.dart';
import 'package:loands_flutter/src/notifications/ui/pages/notifications/notifications_controller.dart';

class NotificationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationDatastore>(() => NotificationOnlineDatastore());
    Get.lazyPut<NotificationRepository>(
        () => NotificationRepositoryImplementation(datastore: Get.find()));
    Get.lazyPut(() => GetNotificationsUseCase(Get.find()));
    Get.lazyPut(() => MarkNotificationSentUseCase(Get.find()));
    Get.lazyPut(() => NotificationsController(
          getNotificationsUseCase: Get.find(),
          markNotificationSentUseCase: Get.find(),
        ));
  }
}
