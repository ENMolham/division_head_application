import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/control_panel/manager/division_section/cubit/division_section_cubit.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_employee_performance_bar.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_section_header.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_shimmer_box.dart';
import 'package:division_head_application/Features/Widgets/control_panel/custom_trend_chart.dart';
import 'package:division_head_application/Features/Widgets/custom_error.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DivisionSection extends StatefulWidget {
  const DivisionSection({super.key});

  @override
  State<DivisionSection> createState() => _DivisionSectionState();
}

class _DivisionSectionState extends State<DivisionSection> {
  late final DivisionSectionCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = getIt<DivisionSectionCubit>();
    cubit.emitdivisionSection();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: BlocBuilder<DivisionSectionCubit, DivisionSectionState>(
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomSectionHeader(
                title: "أداء الشعبة والموظفين",
                isLoading: isLoading,
                onRefresh: () => cubit.emitdivisionSection(),
              ),
              SizedBox(height: context.height(32)),
              state.when(
                initial: () => const SizedBox(),
                loading: () => _DivisionPerformanceShimmer(),
                error: (NetworkExceptions e) => CustomError(
                  width: context.screenWidth,
                  height: context.height(200),
                  iconsSize: context.iconSize(40),
                  error: NetworkExceptions.getErrorMessage(e),
                  onPressed: () => cubit.emitdivisionSection(),
                  errorTextSize: context.fontSize(12),
                ),
                success: (entity) => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 7,
                      child: Container(
                        padding: EdgeInsets.all(context.width(18)),
                        decoration: BoxDecoration(
                          color: ColorConstant.white,
                          borderRadius: BorderRadius.circular(
                            context.width(10),
                          ),
                          border: Border.all(
                            color: ColorConstant.greyLight,
                            width: 1,
                          ),
                        ),
                        child: CustomTrendChart(
                          weeklyPoints: entity.data.weeklyPerformance,
                          monthlyPoints: entity.data.monthlyPerformance,
                        ),
                      ),
                    ),
                    SizedBox(width: context.width(18)),
                    Expanded(
                      flex: 3,
                      child: Container(
                        padding: EdgeInsets.only(
                          right: context.width(18),
                          top: context.width(18),
                          bottom: context.width(18),
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstant.white,
                          borderRadius: BorderRadius.circular(
                            context.width(10),
                          ),
                          border: Border.all(
                            color: ColorConstant.greyLight,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: "أداء الموظفين (تنازلياً)",
                              color: ColorConstant.deepGreen,
                              size: context.fontSize(15),
                              fontWeight: FontWeight.bold,
                              paddingBottom: context.height(16),
                            ),
                            SizedBox(
                              height: context.height(350),
                              child: ListView.builder(
                                itemCount:
                                    entity.data.employeesPerformance.length,
                                itemBuilder: (context, index) {
                                  final employee =
                                      entity.data.employeesPerformance[index];
                                  return CustomEmployeePerformanceBar(
                                    employeeName: employee.employeeName,
                                    percentage: employee.completionPercentage
                                        .toDouble(),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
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

class _DivisionPerformanceShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 7,
          child: CustomShimmerBox(
            width: double.infinity,
            height: context.height(450),
          ),
        ),
        SizedBox(width: context.width(18)),
        Expanded(
          flex: 3,
          child: CustomShimmerBox(
            width: double.infinity,
            height: context.height(450),
          ),
        ),
      ],
    );
  }
}
