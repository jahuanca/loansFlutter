import 'package:get/get.dart';
import 'package:loands_flutter/src/chats/domain/entities/user_entity.dart';
import 'package:loands_flutter/src/chats/domain/use_cases/get_users_use_case.dart';
import 'package:loands_flutter/src/utils/core/helpers.dart';
import 'package:loands_flutter/src/utils/core/ids_get.dart';
import 'package:loands_flutter/src/utils/core/local_preferences.dart';
import 'package:loands_flutter/src/utils/core/strings.dart';
import 'package:loands_flutter/src/utils/ui/widgets/loading/loading_service.dart';
import 'package:utils/utils.dart';

/// Opción "Todos" del dropdown. Usa el id [allRecoveryAgents] (0), que ningún
/// usuario tiene, para que el DropdownWidget la trate como un usuario más.
final UserEntity allRecoveryAgentsOption = UserEntity(
  id: allRecoveryAgents,
  name: allRecoveryAgentsString,
  lastName: emptyString,
  email: emptyString,
  phoneNumber: emptyString,
  isValidated: true,
);

class FilterRecoveryAgentController extends GetxController {
  final GetUsersUseCase getUsersUseCase;

  List<UserEntity> users = [allRecoveryAgentsOption];
  int idRecoveryAgentSelected = allRecoveryAgents;

  FilterRecoveryAgentController({required this.getUsersUseCase});

  @override
  void onInit() {
    idRecoveryAgentSelected =
        LocalPreferences().filterByAssignedRecoveryAgent();
    super.onInit();
  }

  @override
  void onReady() {
    getUsers();
    super.onReady();
  }

  Future<void> getUsers() async {
    showLoading();
    Result<List<UserEntity>> resultType = await getUsersUseCase.execute();
    hideLoading();
    final data = executeResultUI<List<UserEntity>>(resultType);
    if (data != null) {
      users = [allRecoveryAgentsOption, ...data];
    }
    // Si el recuperador guardado ya no existe, se muestra "Todos".
    if (users.every((e) => e.id != idRecoveryAgentSelected)) {
      idRecoveryAgentSelected = allRecoveryAgents;
    }
    update([assignedRecoveryIdGet]);
  }

  void onChangedRecoveryAgent(dynamic value) {
    idRecoveryAgentSelected = value ?? allRecoveryAgents;
    update([assignedRecoveryIdGet]);
  }

  Future<void> goToAccept() async {
    await LocalPreferences()
        .setFilterByAssignedRecoveryAgent(idRecoveryAgentSelected);
    Get.back(result: true);
  }
}
