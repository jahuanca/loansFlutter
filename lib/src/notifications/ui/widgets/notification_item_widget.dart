import 'package:flutter/material.dart';
import 'package:loands_flutter/src/notifications/core/notification_constants.dart';
import 'package:loands_flutter/src/notifications/domain/entities/notification_entity.dart';
import 'package:loands_flutter/src/utils/core/format_date.dart';
import 'package:loands_flutter/src/utils/core/strings.dart';
import 'package:utils/utils.dart';

class NotificationItemWidget extends StatelessWidget {
  final NotificationEntity notification;
  final void Function()? onTap;

  const NotificationItemWidget({
    super.key,
    required this.notification,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text((notification.customer?.fullName).orEmpty()),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            (notification.notificationType?.name).orEmpty(),
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          Text(
            _messagePreview,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (notification.idStateNotification == idOfSentNotification)
            Text(
              _sentDetail,
              style: TextStyle(color: successColor),
            ),
        ],
      ),
      trailing: Text(notification.referenceDate.formatDMMYYY().orEmpty()),
    );
  }

  /// Ej.: "Enviada por WhatsApp, 02/12/2026 10:30". sentAt ya viene en hora
  /// local desde NotificationEntity.fromJson.
  String get _sentDetail {
    final String channel = notification.channel == whatsappNotificationChannel
        ? whatsAppString
        : smsString;
    final String date =
        notification.sentAt.format(formatDate: FormatDate.dateTime).orEmpty();
    return '$sentByString $channel, $date';
  }

  /// El mensaje trae saltos de línea; en una sola línea la vista previa
  /// aprovecha mejor el espacio.
  String get _messagePreview =>
      notification.messageWhatsapp.replaceAll(RegExp(r'\s+'), ' ').trim();
}
