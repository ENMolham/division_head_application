import 'dart:async';

import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Core/extension/navigation_service.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/transactions_page/Data/Model/transactions_page_entity.dart';
import 'package:division_head_application/Features/User/transactions_page/cubit/transactions_page_cubit.dart';
import 'package:division_head_application/Features/Widgets/custom_appbar_row_text_button.dart';
import 'package:division_head_application/Features/Widgets/custom_error.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:division_head_application/Features/Widgets/transactions_page/custom_container_row_titel.dart';
import 'package:division_head_application/Features/Widgets/transactions_page/custom_row_container_value.dart';
import 'package:division_head_application/Features/Widgets/transactions_page/custom_row_filter_search_transaction.dart';
import 'package:division_head_application/Features/Widgets/filter/filter_options_data.dart';
import 'package:division_head_application/app_router.dart';
import 'package:division_head_application/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class TransactionsPage extends StatefulWidget {
  final bool isArchived;
  const TransactionsPage({super.key, required this.isArchived});
  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  late final TransactionsPageCubit cubit;
  Timer? _searchDebounce;
  @override
  void initState() {
    super.initState();
    cubit = getIt<TransactionsPageCubit>();
    cubit.emittransactionsPage(
      searchController.text,
      selectedWhoTransaction == 'معاملات الشعبة' ? "0" : selectedWhoTransaction,
      selectedStatus == "الكل" ? null : selectedStatus,
      selectedDay == "الكل" ? null : selectedDay,
      selectedMonth == "الكل" ? null : selectedMonth,
      selectedYear == "الكل" ? null : selectedYear,
      widget.isArchived,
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
  String selectedWhoTransaction =
      FilterOptionsData.whoTransactionOptions.keys.first;
  String selectedStatus = FilterOptionsData.statusOptions.keys.first;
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
          if (!widget.isArchived)
            CustomAppbarRowTextButton(
              text: "المعاملات",
              textButton: "الأرشيف",
              colorButton: ColorConstant.deepGreen,
              icon: Icons.archive,
              colorIcon: ColorConstant.white,
              colorTextButton: ColorConstant.white,
              onTap: () {
                context.goTo(AppRoutes.archivedTransactions);
              },
            ),
          if (widget.isArchived)
            CustomText(
              text: "الأرشيف",
              color: ColorConstant.black,
              size: context.fontSize(24),
              fontWeight: FontWeight.bold,
              paddingRight: context.width(18),
              paddingTop: context.height(32),
            ),
          CustomRowFilterSearchTransaction(
            searchController: searchController,
            selectedWhoTransaction: selectedWhoTransaction,
            selectedStatus: selectedStatus,
            selectedDay: selectedDay,
            selectedMonth: selectedMonth,
            selectedYear: selectedYear,
            onWhoTransactionChanged: (value) {
              setState(() => selectedWhoTransaction = value);
              cubit.emittransactionsPage(
                searchController.text,
                selectedWhoTransaction == 'معاملات الشعبة'
                    ? "0"
                    : selectedWhoTransaction,
                selectedStatus == "الكل" ? null : selectedStatus,
                selectedDay == "الكل" ? null : selectedDay,
                selectedMonth == "الكل" ? null : selectedMonth,
                selectedYear == "الكل" ? null : selectedYear,
                widget.isArchived,
              );
            },
            onStatusChanged: (value) {
              setState(() => selectedStatus = value);
              cubit.emittransactionsPage(
                searchController.text,
                selectedWhoTransaction == 'معاملات الشعبة'
                    ? "0"
                    : selectedWhoTransaction,
                selectedStatus == "الكل" ? null : selectedStatus,
                selectedDay == "الكل" ? null : selectedDay,
                selectedMonth == "الكل" ? null : selectedMonth,
                selectedYear == "الكل" ? null : selectedYear,
                widget.isArchived,
              );
            },
            onDayChanged: (value) {
              setState(() => selectedDay = value);
              cubit.emittransactionsPage(
                searchController.text,
                selectedWhoTransaction == 'معاملات الشعبة'
                    ? "0"
                    : selectedWhoTransaction,
                selectedStatus == "الكل" ? null : selectedStatus,
                selectedDay == "الكل" ? null : selectedDay,
                selectedMonth == "الكل" ? null : selectedMonth,
                selectedYear == "الكل" ? null : selectedYear,
                widget.isArchived,
              );
            },
            onMonthChanged: (value) {
              setState(() => selectedMonth = value);
              cubit.emittransactionsPage(
                searchController.text,
                selectedWhoTransaction == 'معاملات الشعبة'
                    ? "0"
                    : selectedWhoTransaction,
                selectedStatus == "الكل" ? null : selectedStatus,
                selectedDay == "الكل" ? null : selectedDay,
                selectedMonth == "الكل" ? null : selectedMonth,
                selectedYear == "الكل" ? null : selectedYear,
                widget.isArchived,
              );
            },
            onYearChanged: (value) {
              setState(() => selectedYear = value);
              cubit.emittransactionsPage(
                searchController.text,
                selectedWhoTransaction == 'معاملات الشعبة'
                    ? "0"
                    : selectedWhoTransaction,
                selectedStatus == "الكل" ? null : selectedStatus,
                selectedDay == "الكل" ? null : selectedDay,
                selectedMonth == "الكل" ? null : selectedMonth,
                selectedYear == "الكل" ? null : selectedYear,
                widget.isArchived,
              );
            },
            onSearchChanged: (String value) {
              _searchDebounce?.cancel();
              _searchDebounce = Timer(const Duration(milliseconds: 700), () {
                if (!mounted) return;
                cubit.emittransactionsPage(
                  searchController.text,
                  selectedWhoTransaction == 'معاملات الشعبة'
                      ? "0"
                      : selectedWhoTransaction,
                  selectedStatus == "الكل" ? null : selectedStatus,
                  selectedDay == "الكل" ? null : selectedDay,
                  selectedMonth == "الكل" ? null : selectedMonth,
                  selectedYear == "الكل" ? null : selectedYear,
                  widget.isArchived,
                );
              });
            },
          ),
          selectedWhoTransaction.trim() == "0"
              ? CustomContainerRowTitel(
                  items: [
                    "رقم المعاملة",
                    "اسم المعاملة",
                    "اسم مقدم المعاملة",
                    "الرقم الوطني",
                    "تاريخ تقديم المعاملة",
                    "الموظف المسؤول",
                    "تاريخ&وقت الوصول",
                    "تاريخ الإنتهاء",
                    "حالة المعاملة",
                    "الإجراءات",
                  ],
                )
              : CustomContainerRowTitel(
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
          BlocBuilder<TransactionsPageCubit, TransactionsPageState>(
            builder: (context, state) {
              return state.when(
                error: (NetworkExceptions networkExceptions) {
                  return CustomError(
                    width: context.screenWidth,
                    height: context.height(745),
                    iconsSize: context.iconSize(50),
                    error: NetworkExceptions.getErrorMessage(networkExceptions),
                    onPressed: () {
                      cubit.emittransactionsPage(
                        searchController.text,
                        selectedWhoTransaction == 'معاملات الشعبة'
                            ? null
                            : selectedWhoTransaction,
                        selectedStatus == "الكل" ? null : selectedStatus,
                        selectedDay == "الكل" ? null : selectedDay,
                        selectedMonth == "الكل" ? null : selectedMonth,
                        selectedYear == "الكل" ? null : selectedYear,
                        widget.isArchived,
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
                success: (TransactionsPageEntity transactionsPageEntity) {
                  return transactionsPageEntity.data.isNotEmpty
                      ? Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: context.width(18),
                              right: context.width(18),
                              top: context.height(8),
                            ),
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: transactionsPageEntity.data.length,
                              itemBuilder: (context, index) {
                                final item = transactionsPageEntity.data[index];
                                return CustomRowContainerValue(
                                  items: [
                                    RowItem(text: item.transactionID),
                                    RowItem(text: item.transactionName),
                                    RowItem(
                                      text: item.nameUserSubmaitTransaction,
                                    ),
                                    RowItem(text: item.nationalId, type: 0),
                                    RowItem(text: item.dateSubmaitTransaction),
                                    if (selectedWhoTransaction == "0")
                                      RowItem(text: item.employeeName ?? "---"),
                                    RowItem(text: item.dateReceiveTransaction),
                                    RowItem(
                                      text: item.dateEndTransaction ?? "---",
                                    ),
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
                                      colortext:
                                          item.statusTransaction == "1".trim()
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
                                    if (widget.isArchived == true) {
                                      context.go(
                                        AppRoutes.archivedTransactionDetails(
                                          item.transactionID,
                                        ),
                                        extra: item.isMyTransaction,
                                      );
                                    } else {
                                      context.go(
                                        AppRoutes.transactionDetails(
                                          item.transactionID,
                                        ),
                                        extra: item.isMyTransaction,
                                      );
                                    }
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
