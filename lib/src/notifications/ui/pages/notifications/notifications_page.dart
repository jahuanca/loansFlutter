import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loands_flutter/src/notifications/domain/entities/notification_entity.dart';
import 'package:loands_flutter/src/notifications/ui/pages/notifications/notifications_controller.dart';
import 'package:loands_flutter/src/notifications/ui/widgets/notification_item_widget.dart';
import 'package:loands_flutter/src/utils/core/strings.dart';
import 'package:utils/utils.dart';

class NotificationsPage extends StatelessWidget {
  final NotificationsController controller =
      Get.find<NotificationsController>();

  NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationsController>(
      init: controller,
      id: pageIdGet,
      builder: (_) => Scaffold(
        appBar: appBarWidget(text: notificationsString, hasArrowBack: true),
        body: RefreshIndicator(
          onRefresh: controller.getNotifications,
          child: _body(),
        ),
      ),
    );
  }

  Widget _body() {
    final List<NotificationEntity> notifications =
        controller.notifications ?? [];

    if (notifications.isEmpty) return _empty();

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: notifications.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) => NotificationItemWidget(
        notification: notifications[index],
        onTap: () => controller.sendNotification(notifications[index]),
      ),
    );
  }

  // Con scroll aunque no haya items, para que funcione el pull-to-refresh.
  Widget _empty() {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: ChildOrElseWidget(
            condition: controller.notifications != null,
            child: EmptyWidget(
              title: noPendingNotificationsString,
              iconData: Icons.notifications_none,
            ),
          ),
        ),
      ],
    );
  }
}
