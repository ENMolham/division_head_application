import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomNavbarElemnts extends StatelessWidget {
  final String text;
  final void Function()? onTap;
  final int value;
  final int index;
  const CustomNavbarElemnts({
    super.key,
    required this.text,
    this.onTap,
    required this.value,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      child: Container(
        width: context.width(300),
        height: context.height(60),
        color: index == value ? ColorConstant.white : ColorConstant.deepGreen,
        margin: EdgeInsets.only(bottom: context.height(18)),
        alignment: Alignment.center,
        child: CustomText(
          text: text,
          color: index == value ? ColorConstant.deepGreen : ColorConstant.white,
          size: context.fontSize(16),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
