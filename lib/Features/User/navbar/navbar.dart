import 'package:division_head_application/Core/constant/colors_constant.dart';
import 'package:division_head_application/Core/constant/image_constant.dart';
import 'package:division_head_application/Core/extension/navigation_service.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/Widgets/custom_text.dart';
import 'package:division_head_application/Features/Widgets/navbar/custom_navbar_elemnts.dart';
import 'package:division_head_application/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Navbar extends StatelessWidget {
  final Widget child;
  final String imageUserUrl;
  final String governmentEntityUser;
  final String nameUser;
  const Navbar({
    super.key,
    required this.child,
    required this.imageUserUrl,
    required this.governmentEntityUser,
    required this.nameUser,
  });
  int _getIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    if (location.startsWith(AppRoutes.transactions)) return 1;
    if (location.startsWith(AppRoutes.employees)) return 2;
    if (location.startsWith(AppRoutes.complaints)) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final index = _getIndex(context);
    return Scaffold(
      backgroundColor: ColorConstant.deepGreen,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: context.width(300),
            height: double.infinity,
            child: ColoredBox(
              color: ColorConstant.deepGreen,
              child: Column(
                children: [
                  Container(
                    width: context.width(130),
                    height: context.height(120),
                    margin: EdgeInsets.only(
                      top: context.height(42),
                      bottom: context.height(48),
                    ),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(ImageConstant.logo),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  CustomNavbarElemnts(
                    text: "لوحة التحكم",
                    onTap: () => context.goTo(AppRoutes.controlPanel),
                    value: 0,
                    index: index,
                  ),
                  CustomNavbarElemnts(
                    text: 'المعاملات',
                    onTap: () => context.goTo(AppRoutes.transactions),
                    value: 1,
                    index: index,
                  ),
                  CustomNavbarElemnts(
                    text: "الموظفيين",
                    onTap: () => context.goTo(AppRoutes.employees),
                    value: 2,
                    index: index,
                  ),
                  CustomNavbarElemnts(
                    text: "الشكاوى",
                    onTap: () => context.goTo(AppRoutes.complaints),
                    value: 3,
                    index: index,
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: context.height(24),
                      horizontal: context.width(24),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: context.width(56),
                          height: context.width(56),
                          decoration: BoxDecoration(
                            color: ColorConstant.greyLight,
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: NetworkImage(imageUserUrl),
                            ),
                            borderRadius: BorderRadius.circular(90),
                            border: Border.all(
                              color: ColorConstant.greyLight,
                              width: context.width(1),
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: nameUser,
                              color: ColorConstant.white,
                              size: context.fontSize(15),
                              fontWeight: FontWeight.bold,
                              paddingRight: context.width(12),
                            ),
                            CustomText(
                              text: "رئيس شعبة $governmentEntityUser",
                              color: ColorConstant.white,
                              size: context.fontSize(11),
                              fontWeight: FontWeight.bold,
                              paddingRight: context.width(12),
                              paddingTop: context.height(8),
                              paddingBottom: context.height(8),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(
                bottom: context.height(14),
                top: context.height(14),
                left: context.width(14),
              ),
              decoration: BoxDecoration(
                color: ColorConstant.white,
                borderRadius: BorderRadius.circular(context.width(24)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(context.width(24)),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
