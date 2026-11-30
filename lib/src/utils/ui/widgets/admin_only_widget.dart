import 'package:flutter/material.dart';
import 'package:loands_flutter/src/utils/core/session/session_service.dart';
import 'package:utils/utils.dart';

/// Muestra [child] solo si el usuario logueado es administrador.
/// Para los demás muestra [elseWidget] (por defecto, nada).
class AdminOnlyWidget extends StatelessWidget {
  final Widget child;
  final Widget elseWidget;

  const AdminOnlyWidget({
    super.key,
    required this.child,
    this.elseWidget = const SizedBox(),
  });

  @override
  Widget build(BuildContext context) => ChildOrElseWidget(
        condition: isAdminUser(),
        elseWidget: elseWidget,
        child: child,
      );
}
