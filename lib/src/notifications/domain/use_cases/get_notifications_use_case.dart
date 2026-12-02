import 'package:loands_flutter/src/notifications/data/requests/get_notifications_request.dart';
import 'package:loands_flutter/src/notifications/domain/entities/notification_entity.dart';
import 'package:loands_flutter/src/notifications/domain/repositories/notification_repository.dart';
import 'package:utils/utils.dart';

class GetNotificationsUseCase {
  NotificationRepository repository;

  GetNotificationsUseCase(this.repository);

  Future<Result<List<NotificationEntity>>> execute(GetNotificationsRequest request) {
    return repository.getAll(request);
  }
}
