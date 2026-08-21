// ignore_for_file: deprecated_member_use

import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/control_panel/manager/complaints_section/cubit/complaints_section_cubit.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_complaint_type_bar.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_metric_card.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_section_header.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_shimmer_box.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_total_metric_card.dart';
import 'package:division_head_application/Features/Widgets/custom_error.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:division_head_application/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ComplaintsSection extends StatefulWidget {
  const ComplaintsSection({super.key});

  @override
  State<ComplaintsSection> createState() => _ComplaintsSectionState();
}

class _ComplaintsSectionState extends State<ComplaintsSection> {
  late final ComplaintsSectionCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = getIt<ComplaintsSectionCubit>();
    cubit.emitcomplaintsSection();
  }

  static const List<Color> _typeColors = [
    ColorConstant.deepGreenDark,
    ColorConstant.deepGreenMedium,
    ColorConstant.deepGreenLight,
    ColorConstant.deepGreenSoft,
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: BlocBuilder<ComplaintsSectionCubit, ComplaintsSectionState>(
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomSectionHeader(
                title: "إدارة الشكاوى والمقترحات",
                isLoading: isLoading,
                onRefresh: () => cubit.emitcomplaintsSection(),
              ),
              SizedBox(height: context.height(32)),
              state.when(
                initial: () => const SizedBox(),
                loading: () => _ComplaintsShimmer(),
                error: (NetworkExceptions e) => CustomError(
                  width: context.screenWidth,
                  height: context.height(200),
                  iconsSize: context.iconSize(40),
                  error: NetworkExceptions.getErrorMessage(e),
                  onPressed: () => cubit.emitcomplaintsSection(),
                  errorTextSize: context.fontSize(12),
                ),
                success: (entity) => Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CustomTotalMetricCard(
                            icon: Icons.mark_email_unread_outlined,
                            title: "إجمالي الشكاوى الواردة",
                            value: entity.data.totalReceivedCount,
                            backgroundColor: ColorConstant.deepGreen,
                          ),
                        ),
                        SizedBox(width: context.width(18)),
                        Expanded(
                          child: CustomTotalMetricCard(
                            icon: Icons.done_all_outlined,
                            title: "الشكاوى المنجزة",
                            value: entity.data.totalFinishedCount,
                            backgroundColor: ColorConstant.deepGreenMedium,
                          ),
                        ),
                        SizedBox(width: context.width(18)),
                        Expanded(
                          child: CustomTotalMetricCard(
                            icon: Icons.pending_actions_outlined,
                            title: "الشكاوى غير المنجزة",
                            value: entity.data.totalUnfinishedCount,
                            backgroundColor: ColorConstant.bronze,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.height(24)),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 4,
                      crossAxisSpacing: context.width(18),
                      mainAxisSpacing: context.height(18),
                      childAspectRatio: 2.85,
                      children: [
                        CustomMetricCard(
                          icon: Icons.fiber_new_outlined,
                          badgeText: "جديدة",
                          badgeColor: ColorConstant.bronze,
                          value: entity.data.newCount,
                          caption: "شكوى بإنتظار المراجعة",
                        ),
                        CustomMetricCard(
                          icon: Icons.hourglass_top_outlined,
                          badgeText: "قيد الدراسة",
                          badgeColor: ColorConstant.bronze.withOpacity(0.8),
                          value: entity.data.underReviewCount,
                          caption: "قيد المعالجة",
                        ),
                        CustomMetricCard(
                          icon: Icons.autorenew_outlined,
                          badgeText: "محولة تلقائياً",
                          badgeColor: ColorConstant.bronze.withOpacity(0.6),
                          value: entity.data.autoTransferredCount,
                          caption: "محولة عبر الآلية التلقائية",
                        ),
                        CustomMetricCard(
                          icon: Icons.cancel_outlined,
                          badgeText: "مرفوضة",
                          badgeColor: ColorConstant.khaki,
                          value: entity.data.rejectedCount,
                          caption: "غير مستوفية للشروط",
                        ),
                        CustomMetricCard(
                          icon: Icons.check_circle_outline,
                          badgeText: "تمت المعالجة",
                          badgeColor: ColorConstant.khaki.withOpacity(0.8),
                          value: entity.data.processedCount,
                          caption: "تم إغلاقها بنجاح",
                        ),
                        CustomMetricCard(
                          icon: Icons.pause_circle_outlined,
                          badgeText: "معلقة",
                          badgeColor: ColorConstant.khaki.withOpacity(0.6),
                          value: entity.data.pendingCount,
                          caption: "بإنتظار إجراء إضافي",
                        ),
                      ],
                    ),
                    SizedBox(height: context.height(24)),
                    Container(
                      width: context.screenWidth,
                      padding: EdgeInsets.all(context.width(18)),
                      decoration: BoxDecoration(
                        color: ColorConstant.white,
                        borderRadius: BorderRadius.circular(context.width(10)),
                        border: Border.all(
                          color: ColorConstant.greyLight,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "أنواع الشكاوى",
                            color: ColorConstant.deepGreen,
                            size: context.fontSize(15),
                            fontWeight: FontWeight.bold,
                            paddingBottom: context.height(16),
                          ),
                          ...List.generate(
                            entity.data.complaintTypes.length,
                            (index) => CustomComplaintTypeBar(
                              typeName:
                                  entity.data.complaintTypes[index].typeName,
                              percentage: entity
                                  .data
                                  .complaintTypes[index]
                                  .percentage
                                  .toDouble(),
                              color: _typeColors[index % _typeColors.length],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ComplaintsShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: List.generate(
            3,
            (i) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: i == 2 ? 0 : context.width(16)),
                child: CustomShimmerBox(
                  width: double.infinity,
                  height: context.height(100),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: context.height(24)),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          crossAxisSpacing: context.width(18),
          mainAxisSpacing: context.height(18),
          childAspectRatio: 2.85,
          children: List.generate(
            6,
            (index) => CustomShimmerBox(
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
        SizedBox(height: context.height(24)),
        CustomShimmerBox(width: double.infinity, height: context.height(220)),
      ],
    );
  }
}
