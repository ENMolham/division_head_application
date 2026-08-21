import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/control_panel/manager/complaints_section/presentation/complaints_section.dart';
import 'package:division_head_application/Features/User/control_panel/manager/division_section/presentation/division_section.dart';
import 'package:division_head_application/Features/User/control_panel/manager/transactions_section/presentation/transactions_section.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_appbar_control_panel.dart';
import 'package:flutter/material.dart';

class ControlPanelPage extends StatelessWidget {
  const ControlPanelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomAppbarControlPanel(),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              right: context.width(18),
              left: context.width(24),
              top: context.height(24),
              bottom: context.height(32),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TransactionsSection(),
                SizedBox(height: context.height(32)),
                const DivisionSection(),
                SizedBox(height: context.height(32)),
                const ComplaintsSection(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
