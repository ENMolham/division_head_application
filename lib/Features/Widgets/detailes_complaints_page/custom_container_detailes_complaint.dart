import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/Data/Model/detailes_complaints_page_entity.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:division_head_application/Features/User/detailes_transactions_page/manager/change_status/presentation/change_status_dialog.dart';
import 'package:division_head_application/Features/Widgets/detailes_transactions_page/custom_row_data.dart';
import 'package:division_head_application/Features/Widgets/transaction_status_enum.dart';
import 'package:flutter/material.dart';

class CustomContainerDetailesComplaint extends StatefulWidget {
  final DetailesComplaintsPageEntity entity;
  const CustomContainerDetailesComplaint({super.key, required this.entity});

  @override
  State<CustomContainerDetailesComplaint> createState() =>
      _CustomContainerDetailesComplaintState();
}

class _CustomContainerDetailesComplaintState
    extends State<CustomContainerDetailesComplaint> {
  late TransactionStatus currentStatus;
  late TransactionStatus prevState;

  @override
  void initState() {
    super.initState();
    currentStatus = TransactionStatusX.fromCode(widget.entity.complaintStatus);
    prevState = TransactionStatusX.fromCode(
      widget.entity.transactionNowStatus ??
          widget.entity.transactionNowStatus ??
          "",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: context.height(18),
        right: context.width(18),
        bottom: context.height(18),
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
          Padding(
            padding: EdgeInsets.only(
              right: context.width(12),
              left: context.width(12),
              top: context.height(18),
              bottom: context.height(6),
            ),
            child: Row(
              children: [
                CustomText(
                  text: "تفاصيل الشكوى",
                  color: ColorConstant.black,
                  size: context.fontSize(16),
                  fontWeight: FontWeight.bold,
                ),
                Spacer(),
                if (currentStatus.canChangeStatus(isTransaction: false))
                  InkWell(
                    onTap: () async {
                      await showChangeStatusDialog(
                        context: context,
                        currentStatus: currentStatus,
                        transactionId: widget.entity.complaintID,
                        isTransaction: false,
                      );
                    },
                    borderRadius: BorderRadius.circular(50),
                    child: Padding(
                      padding: EdgeInsets.all(context.width(4)),
                      child: Icon(
                        Icons.more_vert,
                        size: context.iconSize(24),
                        color: ColorConstant.grey,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: context.height(18)),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomRowData(
                      keyText: "رقم الشكوى :",
                      valueText: widget.entity.complaintID,
                    ),
                    CustomRowData(
                      keyText: "نوع الشكوى :",
                      valueText: widget.entity.complaintType == "0".trim()
                          ? "شكوى إدارية"
                          : widget.entity.complaintType == "1".trim()
                          ? "شكوى على معاملة"
                          : widget.entity.complaintType == "2".trim()
                          ? "شكوى على شكوى سابقة"
                          : widget.entity.complaintType == "3".trim()
                          ? "شكوى عامة"
                          : "---",
                    ),
                    CustomRowData(
                      keyText: "تاريخ ووقت تقديم الشكوى :",
                      valueText: widget.entity.complaintSubmitedDateAndTime,
                    ),
                    if (widget.entity.complaintEndDateAndTime != null)
                      CustomRowData(
                        keyText: "تاريخ انتهاء الشكوى :",
                        valueText:
                            widget.entity.complaintEndDateAndTime ?? "---",
                      ),
                    CustomRowData(
                      keyText: "حالة الشكوى :",
                      valueText: widget.entity.complaintStatus == "1".trim()
                          ? "جديدة"
                          : widget.entity.complaintStatus == "2".trim()
                          ? "قيد الدراسة"
                          : widget.entity.complaintStatus == "3".trim()
                          ? "معلقة"
                          : widget.entity.complaintStatus == "9".trim()
                          ? "تمت المعالجة"
                          : widget.entity.complaintStatus == "6".trim()
                          ? "مرفوضة"
                          : "---",
                      colorValueText:
                          widget.entity.complaintStatus == "1".trim()
                          ? ColorConstant.blue
                          : widget.entity.complaintStatus == "2".trim()
                          ? ColorConstant.yellow
                          : widget.entity.complaintStatus == "3".trim()
                          ? ColorConstant.orange
                          : widget.entity.complaintStatus == "9".trim()
                          ? ColorConstant.green
                          : widget.entity.complaintStatus == "6".trim()
                          ? ColorConstant.red
                          : ColorConstant.khaki,
                    ),
                    CustomRowData(
                      keyText: "اسم مقدم الشكوى :",
                      valueText: widget.entity.nameUserSubmitedComplaint,
                    ),
                    CustomRowData(
                      keyText: "الرقم الوطني :",
                      valueText: widget.entity.userNationalID,
                    ),
                    CustomRowData(
                      keyText: "عنوان الشكوى :",
                      valueText: widget.entity.complaintTitle,
                    ),
                    if (widget.entity.employeeName != null)
                      CustomRowData(
                        keyText: "اسم الموظف :",
                        valueText: widget.entity.employeeName!,
                      ),
                    if (widget.entity.transactionId != null)
                      CustomRowData(
                        keyText: "رقم المعاملة :",
                        valueText: widget.entity.transactionId!,
                      ),
                    if (widget.entity.transactionName != null)
                      CustomRowData(
                        keyText: "اسم المعاملة :",
                        valueText: widget.entity.transactionName!,
                      ),
                    if (widget.entity.employeeName != null)
                      CustomRowData(
                        keyText: "تاريخ تقديم المعاملة :",
                        valueText: widget.entity.transactionDateSubmitted!,
                      ),
                    if (widget.entity.transactionNowStatus != null)
                      CustomRowData(
                        keyText: "الحالة الحالية للمعاملة :",
                        valueText: prevState.label,
                      ),

                    if (widget.entity.complaintPreviousId != null)
                      CustomRowData(
                        keyText: "رقم الشكوى السابقة :",
                        valueText: widget.entity.complaintPreviousId!,
                      ),
                    if (widget.entity.complaintPreviousTitle != null)
                      CustomRowData(
                        keyText: "اسم الشكوى السابقة :",
                        valueText: widget.entity.complaintPreviousTitle!,
                      ),
                    if (widget.entity.complaintPreviousDateSubmitted != null)
                      CustomRowData(
                        keyText: "تاريخ تقديم الشكوى السابقة :",
                        valueText:
                            widget.entity.complaintPreviousDateSubmitted!,
                      ),
                    if (widget.entity.complaintPreviousNowStatus != null)
                      CustomRowData(
                        keyText: "الحالة الحالية للشكوى السابقة :",
                        valueText: prevState.label,
                        colorValueText: prevState.color,
                      ),
                    CustomText(
                      text: "وصف الشكوى :",
                      color: ColorConstant.grey,
                      size: context.fontSize(12),
                      fontWeight: FontWeight.bold,
                      paddingTop: context.height(18),
                      paddingRight: context.width(12),
                    ),
                    CustomText(
                      text: widget.entity.complaintDescription,
                      color: ColorConstant.black,
                      size: context.fontSize(12),
                      fontWeight: FontWeight.bold,
                      paddingRight: context.width(12),
                      paddingTop: context.height(12),
                      overflow: TextOverflow.fade,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
