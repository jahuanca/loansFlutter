import 'package:loands_flutter/src/notifications/data/datastores/notification_datastore.dart';
import 'package:loands_flutter/src/notifications/data/requests/get_notifications_request.dart';
import 'package:loands_flutter/src/notifications/data/requests/mark_notification_sent_request.dart';
import 'package:loands_flutter/src/notifications/domain/entities/notification_entity.dart';
import 'package:loands_flutter/src/notifications/domain/repositories/notification_repository.dart';
import 'package:utils/utils.dart';

class NotificationRepositoryImplementation extends NotificationRepository {
  NotificationDatastore datastore;

  NotificationRepositoryImplementation({
    required this.datastore,
  });

  @override
  Future<Result<List<NotificationEntity>>> getAll(
      GetNotificationsRequest request) {
    return datastore.getAll(request);
  }

  @override
  Future<Result<NotificationEntity>> markSent(
      MarkNotificationSentRequest request) {
    return datastore.markSent(request);
  }
}
