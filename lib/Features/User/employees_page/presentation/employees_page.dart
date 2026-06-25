import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Core/extension/navigation_service.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/employees_page/Data/Model/employees_page_entity.dart';
import 'package:division_head_application/Features/User/employees_page/cubit/employees_page_cubit.dart';
import 'package:division_head_application/Features/Widgets/custom_error.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:division_head_application/Features/Widgets/transactions_page/custom_container_row_titel.dart';
import 'package:division_head_application/Features/Widgets/transactions_page/custom_row_container_value.dart';
import 'package:division_head_application/app_router.dart';
import 'package:division_head_application/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmployeesPage extends StatefulWidget {
  const EmployeesPage({super.key});

  @override
  State<EmployeesPage> createState() => _EmployeesPageState();
}

class _EmployeesPageState extends State<EmployeesPage> {
  late final EmployeesPageCubit cubit;
  @override
  void initState() {
    super.initState();
    cubit = getIt<EmployeesPageCubit>();
    cubit.fakEmitemployeesPage();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: "الموظفيين",
            color: ColorConstant.black,
            size: context.fontSize(24),
            fontWeight: FontWeight.bold,
            paddingRight: context.width(18),
            paddingTop: context.height(32),
          ),
          CustomContainerRowTitel(
            items: [
              "رقم الموظف",
              "صورة الموظف",
              "اسم الموظف",
              "الرقم الوطني",
              "رقم الهاتف",
              "العنوان",
              "تاريخ التوظيف",
              "تاريخ التعيين",
              "حالة الموظف",
              "الإجراءات",
            ],
          ),
          BlocBuilder<EmployeesPageCubit, EmployeesPageState>(
            builder: (context, state) {
              return state.when(
                error: (NetworkExceptions networkExceptions) {
                  return CustomError(
                    width: context.screenWidth,
                    height: context.height(745),
                    iconsSize: context.iconSize(50),
                    error: NetworkExceptions.getErrorMessage(networkExceptions),
                    onPressed: () {
                      cubit.fakEmitemployeesPage();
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
                success: (EmployeesPageEntity employeesPageEntity) {
                  return employeesPageEntity.data.isNotEmpty
                      ? Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: context.width(18),
                              right: context.width(18),
                              top: context.height(8),
                            ),
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: employeesPageEntity.data.length,
                              itemBuilder: (context, index) {
                                final item = employeesPageEntity.data[index];
                                return CustomRowContainerValue(
                                  items: [
                                    RowItem(text: item.employeeID),
                                    RowItem(
                                      type: 2,
                                      imageUrl: item.employeeUrlImage,
                                    ),
                                    RowItem(text: item.employeeName),
                                    RowItem(text: item.employeeNationalID),
                                    RowItem(text: item.employeePhone),
                                    RowItem(text: item.employeeAdress),
                                    RowItem(text: item.employeeEmploymentDate),
                                    RowItem(text: item.employeeAppointmentDate),
                                    RowItem(
                                      text: item.employeeStatus == "0".trim()
                                          ? "نشط"
                                          : item.employeeStatus == "1".trim()
                                          ? "غير نشط"
                                          : "",
                                      colortext:
                                          item.employeeStatus == "0".trim()
                                          ? ColorConstant.green
                                          : item.employeeStatus == "1".trim()
                                          ? ColorConstant.red
                                          : ColorConstant.khaki,
                                    ),
                                    RowItem(type: 1),
                                  ],
                                  onTap: () {
                                    context.goTo(
                                      AppRoutes.employeeDetails(
                                        item.employeeID,
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        )
                      : Expanded(
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.file_copy,
                                  size: context.iconSize(42),
                                  color: ColorConstant.grey,
                                ),
                                CustomText(
                                  text: "لا يوجد معاملات مقدمة حالياً",
                                  color: ColorConstant.grey,
                                  size: context.fontSize(12),
                                  fontWeight: FontWeight.bold,
                                  paddingTop: context.height(8),
                                ),
                              ],
                            ),
                          ),
                        );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
