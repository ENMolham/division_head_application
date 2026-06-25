// ignore_for_file: deprecated_member_use

import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomAppbarRowTextButton extends StatelessWidget {
  final String text;
  final String textButton;
  final Color colorButton;
  final Color colorIcon;
  final Color colorTextButton;
  final IconData icon;
  final void Function()? onTap;
  const CustomAppbarRowTextButton({
    super.key,
    required this.text,
    required this.textButton,
    required this.colorButton,
    this.onTap,
    required this.icon,
    required this.colorIcon,
    required this.colorTextButton,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        right: context.width(18),
        left: context.width(18),
        top: context.height(32),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomText(
            text: text,
            color: ColorConstant.black,
            size: context.fontSize(24),
            fontWeight: FontWeight.bold,
          ),
          Spacer(),
          InkWell(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.width(24),
                vertical: context.height(12),
              ),
              margin: EdgeInsets.only(left: context.width(18)),
              decoration: BoxDecoration(
                color: ColorConstant.deepGreen,
                borderRadius: BorderRadius.circular(context.width(8)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: textButton,
                    color: colorTextButton,
                    size: context.fontSize(14),
                    fontWeight: FontWeight.bold,
                    paddingLeft: context.width(8),
                  ),
                  Icon(icon, color: colorIcon, size: context.iconSize(22)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
