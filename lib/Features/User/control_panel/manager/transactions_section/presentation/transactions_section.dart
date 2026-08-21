// ignore_for_file: deprecated_member_use

import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/control_panel/manager/transactions_section/cubit/transactions_section_cubit.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_metric_card.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_section_header.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_shimmer_box.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_total_metric_card.dart';
import 'package:division_head_application/Features/Widgets/custom_error.dart';
import 'package:division_head_application/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TransactionsSection extends StatefulWidget {
  const TransactionsSection({super.key});

  @override
  State<TransactionsSection> createState() => _TransactionsSectionState();
}

class _TransactionsSectionState extends State<TransactionsSection> {
  late final TransactionsSectionCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = getIt<TransactionsSectionCubit>();
    cubit.emittransactionsSection();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: BlocBuilder<TransactionsSectionCubit, TransactionsSectionState>(
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomSectionHeader(
                title: "إدارة المعاملات وأداء الشعبة",
                isLoading: isLoading,
                onRefresh: () => cubit.emittransactionsSection(),
              ),
              SizedBox(height: context.height(32)),
              state.when(
                initial: () => const SizedBox(),
                loading: () => _TransactionsShimmer(),
                error: (NetworkExceptions e) => CustomError(
                  width: context.screenWidth,
                  height: context.height(200),
                  iconsSize: context.iconSize(40),
                  error: NetworkExceptions.getErrorMessage(e),
                  onPressed: () => cubit.emittransactionsSection(),
                  errorTextSize: context.fontSize(12),
                ),
                success: (entity) => Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CustomTotalMetricCard(
                            icon: Icons.inbox_outlined,
                            title: "إجمالي المعاملات الواردة",
                            value: entity.data.totalReceivedCount,
                            backgroundColor: ColorConstant.deepGreen,
                          ),
                        ),
                        SizedBox(width: context.width(16)),
                        Expanded(
                          child: CustomTotalMetricCard(
                            icon: Icons.task_alt_outlined,
                            title: "إجمالي المعاملات المنتهية",
                            value: entity.data.totalFinishedCount,
                            backgroundColor: ColorConstant.deepGreenMedium,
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
                          caption: "معاملة بإنتظار الفرز",
                        ),
                        CustomMetricCard(
                          icon: Icons.hourglass_top_outlined,
                          badgeText: "قيد الدراسة",
                          badgeColor: ColorConstant.bronze.withOpacity(0.8),
                          value: entity.data.underReviewCount,
                          caption: "قيد المعالجة الفنية",
                        ),
                        CustomMetricCard(
                          icon: Icons.compare_arrows_outlined,
                          badgeText: "محولة",
                          badgeColor: ColorConstant.bronze.withOpacity(0.7),
                          value: entity.data.transferredCount,
                          caption: "محولة إلى الأقسام المختصة",
                        ),
                        CustomMetricCard(
                          icon: Icons.fast_forward_outlined,
                          badgeText: "محولة استثنائياً",
                          badgeColor: ColorConstant.khaki,
                          value: entity.data.exceptionalTransferredCount,
                          caption: "تحويل استثنائي خارج الآلية",
                        ),
                        CustomMetricCard(
                          icon: Icons.cancel_outlined,
                          badgeText: "مرفوضة",
                          badgeColor: ColorConstant.khaki.withOpacity(0.8),
                          value: entity.data.rejectedCount,
                          caption: "لم تستوفِ الشروط",
                        ),
                        CustomMetricCard(
                          icon: Icons.pause_circle_outlined,
                          badgeText: "معلقة",
                          badgeColor: ColorConstant.khaki.withOpacity(0.7),
                          value: entity.data.pendingCount,
                          caption: "بإنتظار مستندات إضافية",
                        ),
                      ],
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

class _TransactionsShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: CustomShimmerBox(
                width: double.infinity,
                height: context.height(100),
              ),
            ),
            SizedBox(width: context.width(18)),
            Expanded(
              child: CustomShimmerBox(
                width: double.infinity,
                height: context.height(100),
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
          children: List.generate(
            6,
            (index) => CustomShimmerBox(
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
      ],
    );
  }
}
