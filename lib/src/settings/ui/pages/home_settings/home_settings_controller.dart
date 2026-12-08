import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:loands_flutter/src/chats/ui/pages/home_chat/home_chat_page.dart';
import 'package:loands_flutter/src/home/ui/pages/dashboard/dashboard_controller.dart';
import 'package:loands_flutter/src/home/ui/pages/home_calendar/home_calendar_controller.dart';
import 'package:loands_flutter/src/loans/ui/pages/loans/loans_controller.dart';
import 'package:loands_flutter/src/login/di/login_binding.dart';
import 'package:loands_flutter/src/login/ui/pages/login/login_page.dart';
import 'package:loands_flutter/src/settings/di/filter_recovery_agent_binding.dart';
import 'package:loands_flutter/src/settings/di/settings_binding.dart';
import 'package:loands_flutter/src/settings/ui/pages/filter_recovery_agent/filter_recovery_agent_page.dart';
import 'package:loands_flutter/src/settings/ui/pages/home_settings/home_settings_enum.dart';
import 'package:loands_flutter/src/settings/ui/pages/settings_option_enum.dart';
import 'package:loands_flutter/src/settings/ui/pages/update_password/update_password_page.dart';
import 'package:loands_flutter/src/utils/core/ids_get.dart';
import 'package:loands_flutter/src/utils/core/session/admin_guard.dart';
import 'package:loands_flutter/src/utils/core/session/session_service.dart';
import 'package:loands_flutter/src/utils/core/strings.dart';
import 'package:loands_flutter/src/utils/ui/pages/routes_app.dart';
import 'package:loands_flutter/src/utils/ui/pages/video_player/video_page.dart';
import 'package:utils/utils.dart';

class HomeSettingsController extends GetxController {

  void _logout() async {
    await UserPreferences().clearAll();
    Get.find<SessionService>().clear();
    await Hive.deleteFromDisk();
    Get.offAll(() => LoginPage(), binding: LoginBinding());
  }

  void _goLogout() async {
    bool result = await showDialogWidget(
        context: Get.context!, message: '¿Está seguro de cerrar sesión?');
    if (result) _logout();
  }

  Future<void> goToEventEnum(HomeSettingsEnum value) async {
    switch (value) {
      case HomeSettingsEnum.changeEmail:
        
        break;
      case HomeSettingsEnum.changePassword:
        _goToUpdatePassword();
        break;
      case HomeSettingsEnum.viewTutorial:
        _goVideo();
        break;
      case HomeSettingsEnum.chat:
        _goChats();
        break;
      case HomeSettingsEnum.filterByRecoveryAgent:
        _goToFilterRecoveryAgent();
        break;
      case HomeSettingsEnum.logout:
        _goLogout();
        break;
      case HomeSettingsEnum.exit:
        RoutesApp.goToBackToSesion();
        break;
    }
  }

  Future<void> _goToUpdatePassword() async {
    final result = await Get.to<SettingsOptionEnum>(()=> UpdatePasswordPage(), binding: SettingsBinding());

    if (result != null) {
      showSnackbarWidget(
        context: Get.context!, 
        typeSnackbar: TypeSnackbar.success, 
        message: result.messageSuccess);
    }
  }

  Future<void> _goToFilterRecoveryAgent() async {
    if (!canAccessAdmin()) return;

    final bool? result = await Get.to<bool>(() => FilterRecoveryAgentPage(),
        binding: FilterRecoveryAgentBinding());
    if (result != true) return;

    _reloadFilteredTabs();
    showSnackbarWidget(
      context: Get.context!,
      typeSnackbar: TypeSnackbar.success,
      message: filterAppliedString,
    );
  }

  /// Las pestañas de NavigationContentPage cargan sus datos una sola vez
  /// (onReady), así que se recargan para que usen el filtro nuevo.
  void _reloadFilteredTabs() {
    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().getAll();
    }
    if (Get.isRegistered<HomeCalendarController>()) {
      Get.find<HomeCalendarController>().getSummaryOfCalendar();
    }
    if (Get.isRegistered<LoansController>(tag: allLoansTag)) {
      Get.find<LoansController>(tag: allLoansTag).getLoans();
    }
  }

  void _goVideo() async {
    Get.to(() => const VideoPage());
  }

  void _goChats() {
    Get.to(() => HomeChatPage());
  }

}
