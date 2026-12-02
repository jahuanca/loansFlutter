import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loands_flutter/src/notifications/core/notification_constants.dart';
import 'package:loands_flutter/src/notifications/data/requests/get_notifications_request.dart';
import 'package:loands_flutter/src/notifications/data/requests/mark_notification_sent_request.dart';
import 'package:loands_flutter/src/notifications/domain/entities/notification_entity.dart';
import 'package:loands_flutter/src/notifications/domain/use_cases/get_notifications_use_case.dart';
import 'package:loands_flutter/src/notifications/domain/use_cases/mark_notification_sent_use_case.dart';
import 'package:loands_flutter/src/notifications/ui/widgets/notification_channel_bottom_sheet.dart';
import 'package:loands_flutter/src/utils/core/helpers.dart';
import 'package:loands_flutter/src/utils/core/strings.dart';
import 'package:loands_flutter/src/utils/ui/widgets/error/error_service.dart';
import 'package:loands_flutter/src/utils/ui/widgets/loading/loading_service.dart';
import 'package:utils/utils.dart';

class NotificationsController extends GetxController {
  final GetNotificationsUseCase getNotificationsUseCase;
  final MarkNotificationSentUseCase markNotificationSentUseCase;

  /// null = aún no se cargó. Así el estado vacío solo sale si el backend
  /// respondió sin resultados, no mientras carga ni cuando hay un error.
  List<NotificationEntity>? notifications;

  /// Filtro activo: idOfPendingNotification o idOfSentNotification.
  int idStateSelected = idOfPendingNotification;

  NotificationsController({
    required this.getNotificationsUseCase,
    required this.markNotificationSentUseCase,
  });

  @override
  void onReady() {
    getNotifications();
    super.onReady();
  }

  Future<void> onChangedState(int idState) async {
    if (idState == idStateSelected) return;
    idStateSelected = idState;
    // Se vacía para no mostrar la lista anterior bajo el filtro nuevo.
    notifications = null;
    update([pageIdGet]);
    await getNotifications();
  }

  Future<void> getNotifications() async {
    showLoading();
    final Result<List<NotificationEntity>> result =
        await getNotificationsUseCase.execute(
      GetNotificationsRequest(idStateNotification: idStateSelected),
    );
    hideLoading();
    switch (result) {
      case Success():
        notifications = result.value;
        break;
      case Error():
        showError(context: Get.context!, errorEntity: result.error);
        break;
    }
    update([pageIdGet]);
  }

  /// Pide el canal, abre WhatsApp o SMS con el mensaje y, solo si la app se
  /// abrió, marca la notificación como enviada. Con una ya enviada es un
  /// reenvío: el backend actualiza el canal y la fecha de envío.
  Future<void> sendNotification(NotificationEntity notification) async {
    final String phone = notification.phone.orEmpty().trim();
    if (phone.isEmpty) {
      await showAlertWidget(
        context: Get.context!,
        message: customerWithoutRegisteredPhoneString,
      );
      return;
    }

    final String? channel = await showModalBottomSheet<String>(
      context: Get.context!,
      builder: (_) => const NotificationChannelBottomSheet(),
    );
    if (channel == null) return;

    try {
      if (channel == whatsappNotificationChannel) {
        await sendingWhatsApp(
          phoneNumber: phone,
          message: notification.messageWhatsapp,
        );
      } else {
        await sendingSMSWithMessage(
          phoneNumber: phone,
          message: notification.messageSms,
        );
      }
    } catch (_) {
      _showErrorMessage(couldNotOpenAppString);
      return;
    }

    await _markAsSent(id: notification.id, channel: channel);
  }

  Future<void> _markAsSent({required int id, required String channel}) async {
    showLoading();
    try {
      final Result<NotificationEntity> result =
          await markNotificationSentUseCase.execute(
        MarkNotificationSentRequest(id: id, channel: channel),
      );
      switch (result) {
        case Success():
          break;
        case Error():
          showError(context: Get.context!, errorEntity: result.error);
          return;
      }
    } catch (_) {
      // Si el aviso ya no existe (p. ej. la cuota se pagó), el backend responde
      // 200 con null y falla la conversión. Se recarga para quitarlo de la lista.
      _showErrorMessage(couldNotMarkAsSentString);
    } finally {
      hideLoading();
    }
    // La respuesta no trae el cliente ni el tipo: se recarga la lista activa.
    await getNotifications();
  }

  void _showErrorMessage(String message) => showSnackbarWidget(
        context: Get.context!,
        typeSnackbar: TypeSnackbar.error,
        message: message,
      );
}
