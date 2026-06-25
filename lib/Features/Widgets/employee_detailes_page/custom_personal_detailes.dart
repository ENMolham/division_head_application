import 'package:cached_network_image/cached_network_image.dart';
import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/Data/Model/employee_detailes_page_entity.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:division_head_application/Features/Widgets/detailes_transactions_page/custom_row_data.dart';
import 'package:flutter/material.dart';

class CustomPersonalDetailes extends StatelessWidget {
  final EmployeeDetailesPageEntity entity;
  const CustomPersonalDetailes({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      margin: EdgeInsets.only(
        top: context.height(18),
        right: context.width(18),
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
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.width(24),
            vertical: context.height(24),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: CachedNetworkImage(
                  imageUrl: entity.employeeUrlImage,
                  width: context.width(100),
                  height: context.width(100),
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Center(
                    child: SizedBox(
                      width: context.width(14),
                      height: context.width(14),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                  errorWidget: (context, url, error) => Icon(
                    Icons.person,
                    size: context.iconSize(20),
                    color: ColorConstant.grey,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text:
                        "${entity.employeeFirstName} ${entity.employeeLasttName}",
                    color: ColorConstant.black,
                    size: context.fontSize(20),
                    fontWeight: FontWeight.bold,
                    paddingRight: context.width(18),
                    paddingTop: context.height(18),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      right: context.width(6),
                      top: context.height(6),
                    ),
                    child: Wrap(
                      spacing: context.width(40),
                      runSpacing: context.height(10),
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomRowData(
                              keyText: "اسم الأب :",
                              valueText: entity.employeeFathertName,
                            ),
                            CustomRowData(
                              keyText: "اسم الأم :",
                              valueText: entity.employeeMotherName,
                            ),
                            CustomRowData(
                              keyText: "الرقم الوطني :",
                              valueText: entity.employeeNationalID,
                            ),
                            CustomRowData(
                              keyText: "مكان الولادة :",
                              valueText: entity.employeeBirthPlace,
                            ),
                            CustomRowData(
                              keyText: "تاريخ الولادة :",
                              valueText: entity.employeeBirthDate,
                            ),
                            CustomRowData(
                              keyText: "العنوان التفصيلي :",
                              valueText: entity.employeeAdress,
                            ),
                            CustomRowData(
                              keyText: "رقم الجوال :",
                              valueText: entity.employeePhone,
                            ),
                            CustomRowData(
                              keyText: "رقم الهاتف الأرضي :",
                              valueText: entity.employeeTelePhone,
                            ),
                            CustomRowData(
                              keyText: "البريد الإلكتروني :",
                              valueText: entity.employeeEmail,
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: context.width(42)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomRowData(
                                keyText: "الرقم الوظيفي :",
                                valueText: entity.employeeEmploymentNumber,
                              ),
                              CustomRowData(
                                keyText: "الرول الوظيفي :",
                                valueText: entity.employeeRole,
                              ),
                              CustomRowData(
                                keyText: "تاريخ التوظيف :",
                                valueText: entity.employeeEmploymentDate,
                              ),
                              CustomRowData(
                                keyText: "تاريخ التعيين :",
                                valueText: entity.employeeAppointmentDate,
                              ),
                              CustomRowData(
                                keyText: "حالة الموظف :",
                                valueText: entity.employeeStatus == "0".trim()
                                    ? "نشط"
                                    : entity.employeeStatus == "1".trim()
                                    ? "غير نشط"
                                    : "",
                                colorValueText:
                                    entity.employeeStatus == "0".trim()
                                    ? ColorConstant.green
                                    : entity.employeeStatus == "1".trim()
                                    ? ColorConstant.red
                                    : ColorConstant.khaki,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
