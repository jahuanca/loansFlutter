import 'package:loands_flutter/src/notifications/data/requests/get_notifications_request.dart';
import 'package:loands_flutter/src/notifications/data/requests/mark_notification_sent_request.dart';
import 'package:loands_flutter/src/notifications/domain/entities/notification_entity.dart';
import 'package:utils/utils.dart';

abstract class NotificationRepository {
  Future<Result<List<NotificationEntity>>> getAll(
      GetNotificationsRequest request);
  Future<Result<NotificationEntity>> markSent(
      MarkNotificationSentRequest request);
}
