import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomSectionHeader extends StatelessWidget {
  final String title;
  final bool isLoading;
  final VoidCallback onRefresh;
  const CustomSectionHeader({
    super.key,
    required this.title,
    required this.isLoading,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomText(
          text: title,
          color: ColorConstant.black,
          size: context.fontSize(18),
          fontWeight: FontWeight.bold,
        ),
        Spacer(),
        InkWell(
          onTap: isLoading ? null : onRefresh,
          borderRadius: BorderRadius.circular(context.width(50)),
          child: Padding(
            padding: EdgeInsets.all(context.width(6)),
            child: isLoading
                ? SizedBox(
                    width: context.iconSize(18),
                    height: context.iconSize(18),
                    child: CircularProgressIndicator(
                      strokeWidth: context.width(3),
                      color: ColorConstant.bronze,
                    ),
                  )
                : Icon(
                    Icons.refresh_rounded,
                    size: context.iconSize(24),
                    color: ColorConstant.bronze,
                  ),
          ),
        ),
      ],
    );
  }
}
