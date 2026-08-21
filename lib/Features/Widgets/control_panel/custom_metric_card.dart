import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomMetricCard extends StatelessWidget {
  final IconData icon;
  final String badgeText;
  final Color badgeColor;
  final String value;
  final String caption;
  const CustomMetricCard({
    super.key,
    required this.icon,
    required this.badgeText,
    required this.badgeColor,
    required this.value,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.width(16)),
      decoration: BoxDecoration(
        color: ColorConstant.white,
        borderRadius: BorderRadius.circular(context.width(10)),
        border: Border(
          right: BorderSide(color: badgeColor, width: context.width(4)),
          bottom: BorderSide(color: badgeColor, width: context.width(2)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.width(16),
                  vertical: context.height(6),
                ),
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: badgeColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(context.width(50)),
                ),
                child: CustomText(
                  text: badgeText,
                  color: badgeColor,
                  size: context.fontSize(12),
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(
                icon,
                size: context.iconSize(26),
                color: ColorConstant.deepGreen,
              ),
            ],
          ),
          CustomText(
            text: value,
            color: ColorConstant.black,
            size: context.fontSize(26),
            fontWeight: FontWeight.bold,
            paddingTop: context.height(16),
          ),
          CustomText(
            text: caption,
            color: ColorConstant.grey,
            size: context.fontSize(12),
            fontWeight: FontWeight.w400,
            paddingTop: context.height(4),
          ),
        ],
      ),
    );
  }
}
