import 'dart:async';

import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/complaints_page/Data/Model/complaints_page_entity.dart';
import 'package:division_head_application/Features/User/complaints_page/cubit/complaints_page_cubit.dart';
import 'package:division_head_application/Features/Widgets/complaints_page/custom_row_filter_search_complaints.dart';
import 'package:division_head_application/Features/Widgets/custom_error.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:division_head_application/Features/Widgets/filter/filter_options_data.dart';
import 'package:division_head_application/Features/Widgets/transactions_page/custom_container_row_titel.dart';
import 'package:division_head_application/Features/Widgets/transactions_page/custom_row_container_value.dart';
import 'package:division_head_application/app_router.dart';
import 'package:division_head_application/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ComplaintsPage extends StatefulWidget {
  const ComplaintsPage({super.key});

  @override
  State<ComplaintsPage> createState() => _ComplaintsPageState();
}

class _ComplaintsPageState extends State<ComplaintsPage> {
  late final ComplaintsPageCubit cubit;
  Timer? _searchDebounce;
  @override
  void initState() {
    super.initState();
    cubit = getIt<ComplaintsPageCubit>();
    cubit.emitcomplaintsPage(
      searchController.text,
      selectedTypeComplaint == "الكل" ? null : selectedTypeComplaint,
      selectedStatus == "الكل" ? null : selectedStatus,
      selectedDay == "الكل" ? null : selectedDay,
      selectedMonth == "الكل" ? null : selectedMonth,
      selectedYear == "الكل" ? null : selectedYear,
    );
  }

  @override
  void dispose() {
    cubit.close();
    searchController.dispose();
    _searchDebounce!.cancel();
    super.dispose();
  }

  final TextEditingController searchController = TextEditingController();
  String selectedTypeComplaint =
      FilterOptionsData.typeComplaintOptions.keys.first;
  String selectedStatus = FilterOptionsData.statusComplaintOptions.keys.first;
  String selectedDay = FilterOptionsData.dayOptions.keys.first;
  String selectedMonth = FilterOptionsData.monthOptions.keys.first;
  String selectedYear = FilterOptionsData.yearOptions().keys.first;
  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: "الشكاوى",
            color: ColorConstant.black,
            size: context.fontSize(24),
            fontWeight: FontWeight.bold,
            paddingRight: context.width(18),
            paddingTop: context.height(32),
          ),
          CustomRowFilterSearchComplaints(
            searchController: searchController,
            selectedStatus: selectedStatus,
            selectedDay: selectedDay,
            selectedMonth: selectedMonth,
            selectedYear: selectedYear,
            selectedTypeComplaint: selectedTypeComplaint,
            onTypeComplaintChanged: (value) {
              setState(() => selectedTypeComplaint = value);
              cubit.emitcomplaintsPage(
                searchController.text,
                selectedTypeComplaint == "الكل" ? null : selectedTypeComplaint,
                selectedStatus == "الكل" ? null : selectedStatus,
                selectedDay == "الكل" ? null : selectedDay,
                selectedMonth == "الكل" ? null : selectedMonth,
                selectedYear == "الكل" ? null : selectedYear,
              );
            },
            onStatusChanged: (value) {
              setState(() => selectedStatus = value);
              cubit.emitcomplaintsPage(
                searchController.text,
                selectedTypeComplaint == "الكل" ? null : selectedTypeComplaint,
                selectedStatus == "الكل" ? null : selectedStatus,
                selectedDay == "الكل" ? null : selectedDay,
                selectedMonth == "الكل" ? null : selectedMonth,
                selectedYear == "الكل" ? null : selectedYear,
              );
            },
            onDayChanged: (value) {
              setState(() => selectedDay = value);
              cubit.emitcomplaintsPage(
                searchController.text,
                selectedTypeComplaint == "الكل" ? null : selectedTypeComplaint,
                selectedStatus == "الكل" ? null : selectedStatus,
                selectedDay == "الكل" ? null : selectedDay,
                selectedMonth == "الكل" ? null : selectedMonth,
                selectedYear == "الكل" ? null : selectedYear,
              );
            },
            onMonthChanged: (value) {
              setState(() => selectedMonth = value);
              cubit.emitcomplaintsPage(
                searchController.text,
                selectedTypeComplaint == "الكل" ? null : selectedTypeComplaint,
                selectedStatus == "الكل" ? null : selectedStatus,
                selectedDay == "الكل" ? null : selectedDay,
                selectedMonth == "الكل" ? null : selectedMonth,
                selectedYear == "الكل" ? null : selectedYear,
              );
            },
            onYearChanged: (value) {
              setState(() => selectedYear = value);
              cubit.emitcomplaintsPage(
                searchController.text,
                selectedTypeComplaint == "الكل" ? null : selectedTypeComplaint,
                selectedStatus == "الكل" ? null : selectedStatus,
                selectedDay == "الكل" ? null : selectedDay,
                selectedMonth == "الكل" ? null : selectedMonth,
                selectedYear == "الكل" ? null : selectedYear,
              );
            },
            onSearchChanged: (String value) {
              _searchDebounce?.cancel();
              _searchDebounce = Timer(const Duration(milliseconds: 700), () {
                if (!mounted) return;
                cubit.emitcomplaintsPage(
                  searchController.text,
                  selectedTypeComplaint == "الكل"
                      ? null
                      : selectedTypeComplaint,
                  selectedStatus == "الكل" ? null : selectedStatus,
                  selectedDay == "الكل" ? null : selectedDay,
                  selectedMonth == "الكل" ? null : selectedMonth,
                  selectedYear == "الكل" ? null : selectedYear,
                );
              });
            },
          ),
          CustomContainerRowTitel(
            items: [
              "رقم الشكوى",
              "نوع الشكوى",
              "اسم مقدم الشكوى",
              "الرقم الوطني",
              "تاريخ&وقت تقديم الشكوى",
              "تاريخ&وقت الوصول",
              "تاريخ&وقت الإنتهاء",
              "حالة الشكوى",
              "الإجراءات",
            ],
          ),
          BlocBuilder<ComplaintsPageCubit, ComplaintsPageState>(
            builder: (context, state) {
              return state.when(
                error: (NetworkExceptions networkExceptions) {
                  return CustomError(
                    width: context.screenWidth,
                    height: context.height(745),
                    iconsSize: context.iconSize(50),
                    error: NetworkExceptions.getErrorMessage(networkExceptions),
                    onPressed: () {
                      cubit.emitcomplaintsPage(
                        searchController.text,
                        selectedTypeComplaint == "الكل"
                            ? null
                            : selectedTypeComplaint,
                        selectedStatus == "الكل" ? null : selectedStatus,
                        selectedDay == "الكل" ? null : selectedDay,
                        selectedMonth == "الكل" ? null : selectedMonth,
                        selectedYear == "الكل" ? null : selectedYear,
                      );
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
                success: (ComplaintsPageEntity complaintsPageEntity) {
                  return complaintsPageEntity.data.isNotEmpty
                      ? Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: context.width(18),
                              right: context.width(18),
                              top: context.height(8),
                            ),
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: complaintsPageEntity.data.length,
                              itemBuilder: (context, index) {
                                final item = complaintsPageEntity.data[index];
                                return CustomRowContainerValue(
                                  items: [
                                    RowItem(text: item.complaintID),
                                    RowItem(
                                      text: item.complaintType == "0".trim()
                                          ? "شكوى إدارية"
                                          : item.complaintType == "1".trim()
                                          ? "شكوى على معاملة"
                                          : item.complaintType == "2".trim()
                                          ? "شكوى على شكوى سابقة"
                                          : item.complaintType == "3".trim()
                                          ? "شكوى عامة"
                                          : "---",
                                    ),
                                    RowItem(
                                      text: item.nameUserSubmitedComplaint,
                                    ),
                                    RowItem(text: item.userNationalID),
                                    RowItem(
                                      text: item.complaintSubmitedDateAndTime,
                                    ),
                                    RowItem(
                                      text: item.complaintReciveDateAndTime,
                                    ),
                                    RowItem(
                                      text:
                                          item.complaintEndDateAndTime ?? "---",
                                    ),
                                    RowItem(
                                      text: item.complaintStatus == "1".trim()
                                          ? "جديدة"
                                          : item.complaintStatus == "2".trim()
                                          ? "قيد الدراسة"
                                          : item.complaintStatus == "3".trim()
                                          ? "معلقة"
                                          : item.complaintStatus == "9".trim()
                                          ? "تمت المعالجة"
                                          : item.complaintStatus == "6".trim()
                                          ? "مرفوضة"
                                          : "---",
                                      colortext:
                                          item.complaintStatus == "1".trim()
                                          ? ColorConstant.blue
                                          : item.complaintStatus == "2".trim()
                                          ? ColorConstant.yellow
                                          : item.complaintStatus == "3".trim()
                                          ? ColorConstant.orange
                                          : item.complaintStatus == "9".trim()
                                          ? ColorConstant.green
                                          : item.complaintStatus == "6".trim()
                                          ? ColorConstant.red
                                          : ColorConstant.khaki,
                                    ),
                                    RowItem(type: 1),
                                  ],
                                  onTap: () {
                                    context.go(
                                      AppRoutes.complaintDetails(
                                        item.complaintID,
                                      ),
                                      extra: false,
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
                                  Icons.report_problem_outlined,
                                  size: context.iconSize(42),
                                  color: ColorConstant.grey,
                                ),
                                CustomText(
                                  text: "لا يوجد شكاوى مقدمة حالياً",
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
