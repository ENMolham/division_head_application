import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomEmployeePerformanceBar extends StatelessWidget {
  final String employeeName;
  final double percentage;
  const CustomEmployeePerformanceBar({
    super.key,
    required this.employeeName,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: context.height(18),
        left: context.width(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomText(
                text: "${percentage.toStringAsFixed(0)} %",
                color: ColorConstant.black,
                size: context.fontSize(13),
                fontWeight: FontWeight.bold,
              ),
              Spacer(),
              CustomText(
                text: employeeName,
                color: ColorConstant.black,
                size: context.fontSize(14),
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(top: context.height(8)),
            child: Stack(
              children: [
                Container(
                  height: context.height(6),
                  width: context.screenWidth,
                  decoration: BoxDecoration(
                    color: ColorConstant.greyLight,
                    borderRadius: BorderRadius.circular(context.width(50)),
                  ),
                ),
                LayoutBuilder(
                  builder: (context, constraints) {
                    return Container(
                      height: context.height(6),
                      width: constraints.maxWidth * (percentage / 100),
                      decoration: BoxDecoration(
                        color: ColorConstant.deepGreenMedium,
                        borderRadius: BorderRadius.circular(context.width(50)),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
