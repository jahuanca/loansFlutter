import 'package:loands_flutter/src/notifications/data/datastores/notification_datastore.dart';
import 'package:loands_flutter/src/notifications/data/requests/get_notifications_request.dart';
import 'package:loands_flutter/src/notifications/data/requests/mark_notification_sent_request.dart';
import 'package:loands_flutter/src/notifications/domain/entities/notification_entity.dart';
import 'package:loands_flutter/src/utils/core/helpers.dart';
import 'package:utils/utils.dart';

class NotificationOnlineDatastore extends NotificationDatastore {
  @override
  Future<Result<List<NotificationEntity>>> getAll(
      GetNotificationsRequest request) async {
    final AppHttpManager appHttpManager = AppHttpManager();
    final Result<AppResponseHttp> response = await appHttpManager.get(
        url: '/notification', query: request.toJson());
    return executeResponseList<NotificationEntity>(
        response: response, convert: notificationEntityFromJson);
  }

  @override
  Future<Result<NotificationEntity>> markSent(
      MarkNotificationSentRequest request) async {
    final AppHttpManager appHttpManager = AppHttpManager();
    final Result<AppResponseHttp> response = await appHttpManager.put(
        url: '/notification/sent', body: request.toJson());
    return executeResponseObject<NotificationEntity>(
        response: response, convert: NotificationEntity.fromJson);
  }
}
