import 'package:division_head_application/Features/Widgets/control_panel/custom_appbar_control_panel.dart';
import 'package:flutter/material.dart';

class ControlPanelPage extends StatelessWidget {
  const ControlPanelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [CustomAppbarControlPanel()],
    );
  }
}
