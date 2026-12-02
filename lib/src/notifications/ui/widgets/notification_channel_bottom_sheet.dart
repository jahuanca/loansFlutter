import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:loands_flutter/src/notifications/core/notification_constants.dart';
import 'package:loands_flutter/src/utils/core/strings.dart';

/// Opciones de envío. Al elegir, se cierra y devuelve el canal
/// (null si el usuario la descarta).
class NotificationChannelBottomSheet extends StatelessWidget {
  const NotificationChannelBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.whatsapp),
            title: const Text(whatsAppString),
            onTap: () => Navigator.of(context).pop(whatsappNotificationChannel),
          ),
          ListTile(
            leading: const Icon(Icons.sms),
            title: const Text(smsString),
            onTap: () => Navigator.of(context).pop(smsNotificationChannel),
          ),
        ],
      ),
    );
  }
}
