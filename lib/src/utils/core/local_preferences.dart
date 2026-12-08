import 'package:utils/utils.dart';

const String keepSesionKey = 'keepSesionKey';
const String emailKey = 'emailKey';
const String isOfflineKey = 'isOfflineKey';
const String idTypeUserKey = 'idTypeUserKey';
const String filterByAssignedRecoveryAgentKey =
    'filterByAssignedRecoveryAgentKey';

/// Valor de filterByAssignedRecoveryAgent cuando se elige "Todos"
/// (ningún usuario tiene id 0, igual que `withoutTypeUser`).
const int allRecoveryAgents = 0;

class LocalPreferences {
  bool keepSesion() => UserPreferences().getBool(keepSesionKey);

  Future<void> setKeepSesion(bool value) =>
      UserPreferences().setBool(keepSesionKey, value);

  bool isOffLine() => UserPreferences().getBool(isOfflineKey); 

  Future<void> setisOffline(bool value) =>
      UserPreferences().setBool(isOfflineKey, value);

  String? email() => UserPreferences().getString(emailKey);

  Future<void> setEmail(String value) =>
      UserPreferences().setString(emailKey, value);

  int? idTypeUser() => UserPreferences().getInt(idTypeUserKey);

  Future<void> setIdTypeUser(int value) =>
      UserPreferences().setInt(idTypeUserKey, value);

  /// Id del recuperador elegido en Ajustes > Filtrar por recuperador.
  /// Devuelve [allRecoveryAgents] si nunca se eligió o se eligió "Todos".
  int filterByAssignedRecoveryAgent() =>
      UserPreferences().getInt(filterByAssignedRecoveryAgentKey) ??
      allRecoveryAgents;

  Future<void> setFilterByAssignedRecoveryAgent(int value) =>
      UserPreferences().setInt(filterByAssignedRecoveryAgentKey, value);
}
