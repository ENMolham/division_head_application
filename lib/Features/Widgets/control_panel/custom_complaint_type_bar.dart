import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomComplaintTypeBar extends StatelessWidget {
  final String typeName;
  final double percentage;
  final Color color;
  const CustomComplaintTypeBar({
    super.key,
    required this.typeName,
    required this.percentage,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.height(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: typeName,
            color: ColorConstant.black,
            size: context.fontSize(13),
            fontWeight: FontWeight.w400,
            paddingBottom: context.height(8),
          ),
          Stack(
            alignment: Alignment.centerRight,
            children: [
              Container(
                height: context.height(24),
                width: context.screenWidth,
                decoration: BoxDecoration(
                  color: ColorConstant.greyLight,
                  borderRadius: BorderRadius.circular(context.width(6)),
                ),
              ),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Container(
                    height: context.height(24),
                    width: (constraints.maxWidth * (percentage / 100)).clamp(
                      context.width(46),
                      constraints.maxWidth,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: context.width(10),
                    ),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(context.width(6)),
                    ),
                    child: CustomText(
                      text: "${percentage.toStringAsFixed(0)} %",
                      color: ColorConstant.white,
                      size: context.fontSize(11),
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
