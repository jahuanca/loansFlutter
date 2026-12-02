import 'package:flutter/material.dart';
import 'package:loands_flutter/src/notifications/domain/entities/notification_entity.dart';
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
        ],
      ),
      trailing: Text(notification.referenceDate.formatDMMYYY().orEmpty()),
    );
  }

  /// El mensaje trae saltos de línea; en una sola línea la vista previa
  /// aprovecha mejor el espacio.
  String get _messagePreview =>
      notification.messageWhatsapp.replaceAll(RegExp(r'\s+'), ' ').trim();
}
