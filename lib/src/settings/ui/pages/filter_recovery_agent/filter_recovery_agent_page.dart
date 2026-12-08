import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loands_flutter/src/settings/ui/pages/filter_recovery_agent/filter_recovery_agent_controller.dart';
import 'package:loands_flutter/src/utils/core/ids_get.dart';
import 'package:loands_flutter/src/utils/core/strings.dart';
import 'package:loands_flutter/src/utils/ui/widgets/bottom_buttons_widget.dart';
import 'package:utils/utils.dart';

class FilterRecoveryAgentPage extends StatelessWidget {
  final FilterRecoveryAgentController controller =
      Get.find<FilterRecoveryAgentController>();

  FilterRecoveryAgentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FilterRecoveryAgentController>(
      id: pageIdGet,
      builder: (controller) => Scaffold(
        appBar: appBarWidget(text: filterByRecoveryAgentString),
        body: _body(),
        bottomNavigationBar: BottomButtonsWidget(items: [
          ItemBottomButtonWidget(
            title: acceptString,
            onTap: controller.goToAccept,
          )
        ]),
      ),
    );
  }

  Widget _body() {
    return SingleChildScrollView(
      child: GetBuilder<FilterRecoveryAgentController>(
        id: assignedRecoveryIdGet,
        builder: (controller) => DropdownWidget(
          idLabel: 'fullName',
          label: assignedRecoveryAgentString,
          hintText: 'Seleccione al recuperador',
          items: controller.users,
          value: controller.idRecoveryAgentSelected,
          onChanged: controller.onChangedRecoveryAgent,
        ),
      ),
    );
  }
}
