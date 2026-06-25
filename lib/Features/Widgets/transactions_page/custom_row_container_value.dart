import 'package:cached_network_image/cached_network_image.dart';
import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:flutter/material.dart';

class RowItem {
  final String? text;
  final int type;
  final Color? colortext;
  final int flex;
  final String? imageUrl;

  RowItem({
    this.text,
    this.type = 0,
    this.colortext,
    this.flex = 1,
    this.imageUrl,
  });
}

class CustomRowContainerValue extends StatelessWidget {
  final List<RowItem> items;
  final void Function() onTap;

  const CustomRowContainerValue({
    super.key,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: context.height(16)),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: ColorConstant.greyLight,
            width: context.height(2),
          ),
        ),
      ),
      child: Row(
        children: items.map((item) {
          return item.type == 0
              ? Expanded(
                  flex: item.flex,
                  child: CustomText(
                    text: item.text ?? "",
                    color: item.colortext ?? ColorConstant.black,
                    size: context.fontSize(12),
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.fade,
                  ),
                )
              : item.type == 2
              ? Expanded(
                  flex: item.flex,
                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: CachedNetworkImage(
                        imageUrl: item.imageUrl!,
                        width: context.width(42),
                        height: context.width(42),
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Center(
                          child: SizedBox(
                            width: context.width(14),
                            height: context.width(14),
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        errorWidget: (context, url, error) => Icon(
                          Icons.person,
                          size: context.iconSize(20),
                          color: ColorConstant.grey,
                        ),
                      ),
                    ),
                  ),
                )
              : Expanded(
                  flex: item.flex,
                  child: Center(
                    child: InkWell(
                      onTap: onTap,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.width(12),
                          vertical: context.height(12),
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstant.greyLight,
                          borderRadius: BorderRadius.circular(
                            context.width(50),
                          ),
                        ),
                        child: CustomText(
                          text: "عرض التفاصيل",
                          color: ColorConstant.black,
                          size: context.fontSize(10),
                          fontWeight: FontWeight.w600,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                );
        }).toList(),
      ),
    );
  }
}
