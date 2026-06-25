import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Model/employee_detailes_page_entity.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/cubit/employee_detailes_page_cubit.dart';
import 'package:division_head_application/Features/Widgets/custom_error.dart';
import 'package:division_head_application/Features/Widgets/employee_detailes_page/custom_chart_transaction_employee.dart';
import 'package:division_head_application/Features/Widgets/employee_detailes_page/custom_personal_detailes.dart';
import 'package:division_head_application/Features/Widgets/employee_detailes_page/custom_transaction_employee.dart';
import 'package:division_head_application/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmployeeDetailesPage extends StatefulWidget {
  final String idEmployee;
  const EmployeeDetailesPage({super.key, required this.idEmployee});

  @override
  State<EmployeeDetailesPage> createState() => _EmployeeDetailesPageState();
}

class _EmployeeDetailesPageState extends State<EmployeeDetailesPage> {
  late final EmployeeDetailesPageCubit cubit;
  @override
  void initState() {
    super.initState();
    cubit = getIt<EmployeeDetailesPageCubit>();
    cubit.fakEmitemployeeDetailesPage(widget.idEmployee);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: BlocBuilder<EmployeeDetailesPageCubit, EmployeeDetailesPageState>(
        builder: (context, state) {
          return state.when(
            error: (NetworkExceptions networkExceptions) {
              return CustomError(
                width: context.screenWidth,
                height: context.screenHeight,
                iconsSize: context.iconSize(50),
                error: NetworkExceptions.getErrorMessage(networkExceptions),
                onPressed: () {
                  cubit.fakEmitemployeeDetailesPage(widget.idEmployee);
                },
                errorTextSize: context.fontSize(12),
              );
            },
            initial: () => SizedBox(),
            loading: () {
              return SizedBox(
                height: context.height(745),
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: context.width(4),
                  ),
                ),
              );
            },
            success: (EmployeeDetailesPageEntity employeeDetailesPageEntity) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: CustomPersonalDetailes(
                            entity: employeeDetailesPageEntity,
                          ),
                        ),
                        Expanded(
                          child: CustomChartTransactionEmployee(
                            entity: employeeDetailesPageEntity,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: CustomTransactionEmployee(
                      entity: employeeDetailesPageEntity,
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
