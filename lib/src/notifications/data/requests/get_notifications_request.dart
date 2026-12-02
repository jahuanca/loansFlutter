import 'package:loands_flutter/src/notifications/core/notification_constants.dart';
import 'package:utils/utils.dart';

/// Filtros opcionales de GET /notification. Los null no viajan en la URL.
class GetNotificationsRequest {
  int? idStateNotification;
  String? code;
  int? idCustomer;
  DateTime? dateFrom;
  DateTime? dateTo;

  GetNotificationsRequest({
    this.idStateNotification,
    this.code,
    this.idCustomer,
    this.dateFrom,
    this.dateTo,
  });

  // Sin toServer(): pasa a UTC con hora y el backend espera solo YYYY-MM-DD.
  Map<String, dynamic> toJson() => {
        'idStateNotification': idStateNotification,
        'code': code,
        'idCustomer': idCustomer,
        'dateFrom': dateFrom?.format(formatDate: notificationDateFormat),
        'dateTo': dateTo?.format(formatDate: notificationDateFormat),
      };
}
