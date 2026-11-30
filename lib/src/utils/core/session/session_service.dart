import 'package:get/get.dart';
import 'package:loands_flutter/src/utils/core/local_preferences.dart';

/// Ids de `TypeUser` (loans_node) que se consideran administradores.
/// Solo 1 = Super-Admin (ver `defaultTypeUsers` en el backend).
const List<int> adminTypeUserIds = [1];

/// Valor que se guarda cuando no hay sesión (ningún TypeUser tiene id 0).
const int withoutTypeUser = 0;

/// Servicio global con los datos de la sesión del usuario logueado.
/// Se registra con `Get.put` en `main.dart`, igual que `FeatureFlagService`.
class SessionService extends GetxService {
  int _idTypeUser = withoutTypeUser;

  int get idTypeUser => _idTypeUser;

  bool get isAdmin => adminTypeUserIds.contains(_idTypeUser);

  @override
  void onInit() {
    // Al abrir la app se recupera el rol guardado en el último login.
    _idTypeUser = LocalPreferences().idTypeUser() ?? withoutTypeUser;
    super.onInit();
  }

  Future<void> saveSession({required int? idTypeUser}) async {
    _idTypeUser = idTypeUser ?? withoutTypeUser;
    await LocalPreferences().setIdTypeUser(_idTypeUser);
  }

  void clear() => _idTypeUser = withoutTypeUser;
}

bool isAdminUser() => Get.find<SessionService>().isAdmin;
