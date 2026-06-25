import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/navigation_service.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Model/employee_detailes_page_entity.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:division_head_application/Features/Widgets/transactions_page/custom_container_row_titel.dart';
import 'package:division_head_application/Features/Widgets/transactions_page/custom_row_container_value.dart';
import 'package:division_head_application/app_router.dart';
import 'package:flutter/material.dart';

class CustomTransactionEmployee extends StatelessWidget {
  final EmployeeDetailesPageEntity entity;
  const CustomTransactionEmployee({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: context.height(18),
        horizontal: context.width(18),
      ),
      decoration: BoxDecoration(
        color: ColorConstant.white,
        border: BoxBorder.fromLTRB(
          right: BorderSide(color: ColorConstant.grey, width: context.width(2)),
          bottom: BorderSide(
            color: ColorConstant.grey,
            width: context.width(2),
          ),
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: "معاملات الموظف",
            color: ColorConstant.black,
            size: context.fontSize(18),
            fontWeight: FontWeight.bold,
            paddingRight: context.width(18),
            paddingTop: context.height(18),
          ),
          CustomContainerRowTitel(
            items: [
              "رقم المعاملة",
              "اسم المعاملة",
              "اسم مقدم المعاملة",
              "الرقم الوطني",
              "تاريخ تقديم المعاملة",
              "تاريخ&وقت الوصول",
              "تاريخ الإنتهاء",
              "حالة المعاملة",
              "الإجراءات",
            ],
          ),
          entity.transactions.isNotEmpty
              ? Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: context.width(18),
                      right: context.width(18),
                      top: context.height(8),
                    ),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: entity.transactions.length,
                      itemBuilder: (context, index) {
                        final item = entity.transactions[index];
                        return CustomRowContainerValue(
                          items: [
                            RowItem(text: item.transactionID),
                            RowItem(text: item.transactionName),
                            RowItem(text: item.nameUserSubmaitTransaction),
                            RowItem(text: item.nationalId, type: 0),
                            RowItem(text: item.dateSubmaitTransaction),
                            RowItem(text: item.dateReceiveTransaction),
                            RowItem(text: item.dateEndTransaction ?? "---"),
                            RowItem(
                              text: item.statusTransaction == "1".trim()
                                  ? "جديدة"
                                  : item.statusTransaction == "2".trim()
                                  ? "قيد الدراسة"
                                  : item.statusTransaction == "3".trim()
                                  ? "معلقة"
                                  : item.statusTransaction == "4".trim()
                                  ? "محولة"
                                  : item.statusTransaction == "5".trim()
                                  ? "محولة استثنائياً"
                                  : item.statusTransaction == "6".trim()
                                  ? "مرفوضة"
                                  : "منتهية",
                              colortext: item.statusTransaction == "1".trim()
                                  ? ColorConstant.blue
                                  : item.statusTransaction == "2".trim()
                                  ? ColorConstant.yellow
                                  : item.statusTransaction == "3".trim()
                                  ? ColorConstant.orange
                                  : item.statusTransaction == "4".trim()
                                  ? ColorConstant.green
                                  : item.statusTransaction == "5".trim()
                                  ? ColorConstant.bronze
                                  : item.statusTransaction == "6".trim()
                                  ? ColorConstant.red
                                  : ColorConstant.khaki,
                            ),
                            RowItem(type: 1),
                          ],
                          onTap: () {
                            context.goTo(
                              AppRoutes.employeeTransactionDetails(
                                entity.employeeID,
                                item.transactionID,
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
                ),
        ],
      ),
    );
  }
}
