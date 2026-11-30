import 'package:get/get.dart';
import 'package:loands_flutter/src/utils/core/session/session_service.dart';
import 'package:loands_flutter/src/utils/core/strings.dart';
import 'package:utils/utils.dart';

bool canAccessAdmin() {
  if (isAdminUser()) return true;
  showSnackbarWidget(
    context: Get.context!,
    typeSnackbar: TypeSnackbar.error,
    message: onlyAdminString,
  );
  return false;
}
