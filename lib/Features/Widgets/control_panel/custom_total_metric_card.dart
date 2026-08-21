// custom_total_metric_card.dart
import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomTotalMetricCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color backgroundColor;
  const CustomTotalMetricCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.backgroundColor = ColorConstant.deepGreen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.width(18)),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(context.width(10)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(context.width(10)),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: ColorConstant.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(context.width(50)),
            ),
            child: Icon(
              icon,
              size: context.iconSize(24),
              color: ColorConstant.khaki,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: title,
                  color: ColorConstant.greyLight,
                  size: context.fontSize(12),
                  fontWeight: FontWeight.w400,
                  paddingRight: context.width(12),
                ),
                CustomText(
                  text: value,
                  color: ColorConstant.white,
                  size: context.fontSize(22),
                  fontWeight: FontWeight.bold,
                  paddingRight: context.width(12),
                  paddingTop: context.height(4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
