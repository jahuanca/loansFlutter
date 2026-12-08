import 'package:loands_flutter/src/utils/core/local_preferences.dart';

/// Nombre del query param que agregó LL-12 en loans_node.
const String idAssignedRecoveryAgentQuery = 'idAssignedRecoveryAgent';

/// Query param del filtro por recuperador (LL-18) para GET /loan,
/// /utils/quotasOfDate, /utils/summary-of-calendar y /utils/summary-of-dashboard.
/// Con "Todos" devuelve un mapa vacío: no se envía el parámetro.
Map<String, dynamic> recoveryAgentFilterQuery() {
  final int idAssignedRecoveryAgent =
      LocalPreferences().filterByAssignedRecoveryAgent();
  if (idAssignedRecoveryAgent == allRecoveryAgents) return {};
  return {idAssignedRecoveryAgentQuery: idAssignedRecoveryAgent};
}
