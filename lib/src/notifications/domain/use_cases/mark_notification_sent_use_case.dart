import 'package:loands_flutter/src/notifications/data/requests/mark_notification_sent_request.dart';
import 'package:loands_flutter/src/notifications/domain/entities/notification_entity.dart';
import 'package:loands_flutter/src/notifications/domain/repositories/notification_repository.dart';
import 'package:utils/utils.dart';

class MarkNotificationSentUseCase {
  NotificationRepository repository;

  MarkNotificationSentUseCase(this.repository);

  Future<Result<NotificationEntity>> execute(MarkNotificationSentRequest request) {
    return repository.markSent(request);
  }
}
