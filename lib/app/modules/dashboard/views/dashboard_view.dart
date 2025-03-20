import 'package:blitz_trader/Utility/Constants.dart';
import 'package:blitz_trader/Utility/ImageConstants.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/CustomLineIndicatorBottomNavbar.dart';
import '../../../../main.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});
  @override
   Widget build(BuildContext context) {
    return Obx(() {
      controller.count.value;
      //print('bottom bar paidSyllabus:::::::   ${controller.userDataModal.value?.userData?.paidSyllabus}');
      return Scaffold(
        extendBody: true,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 50),
          child: controller.navigationBarBody(),
        ),
        bottomNavigationBar: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            CustomLineIndicatorBottomNavbar(

              selectedColor: ColorConstants.primary,
              unSelectedColor: ColorConstants.primaryText,
              backgroundColor: ColorConstants.background,
              currentIndex: selectedPage.value,
              unselectedIconSize: 24.px,
              selectedIconSize: 24.px,
              selectedFontSize: 12.px,
              unselectedFontSize: 12.px,
              onTap: (value) => controller.onItemTapped(value),
              enableLineIndicator: false,
              lineIndicatorWidth: 3,
              indicatorType: IndicatorType.Top,
              customBottomBarItems: [
                CustomBottomBarItems(label:Constants.dashboard, icon: ImageConstants.dashboard,),
                CustomBottomBarItems(label: Constants.marketWatch, icon: ImageConstants.marketWatch),
                 CustomBottomBarItems(label: Constants.strategies, icon: ImageConstants.strategies),
 /*
                CustomBottomBarItems(label:Constants.dashboard, icon: ImageConstants.dashboard,),
                CustomBottomBarItems(label: Constants.marketWatch, icon: ImageConstants.marketWatch),
                CustomBottomBarItems(label: Constants.orders, icon: ImageConstants.orders),
                CustomBottomBarItems(label: Constants.strategies, icon: ImageConstants.strategies),
                CustomBottomBarItems(label: Constants.viewMore, icon: ImageConstants.viewMore),*/
              ],
            ),

          ],
        ),
      );
    });
  }}