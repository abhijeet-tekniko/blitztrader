import 'package:blitz_trader/Utility/Constants.dart';
import 'package:blitz_trader/Utility/DataBase/SavedData.dart';
import 'package:blitz_trader/Utility/ImageConstants.dart';
import 'package:blitz_trader/Utility/WebSocketService.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/CustomLineIndicatorBottomNavbar.dart';
import '../../../../Utility/DataBase/DataBaseConstant.dart';
import '../../../../Utility/DataBase/DataBaseHelper.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../main.dart';
import '../../../routes/app_pages.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      controller.count.value;
      return Scaffold(
        extendBody: true,
        body:
            // Inside the Stack of Scaffold
            Stack(
          children: [
            // 📌 Main Content (Your App UI)
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 50),
              child: controller.navigationBarBody(),
            ),

            // 📌 Dim Background Overlay (Appears when Bottom Sheet is Open)
            if (controller.showBottomSheet.value)
              GestureDetector(
                onTap: () => controller.showBottomSheet.value = false,
                // Dismiss when tapping outside
                child: Container(
                  color: Colors.black.withOpacity(0.5),
                  // Full-screen dim effect
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),

            // 📌 Animated Bottom Sheet
            AnimatedPositioned(
              duration: Duration(milliseconds: 300),
              // Animation Speed
              curve: Curves.easeInOut,
              // Smooth Animation
              bottom: controller.showBottomSheet.value ? 0 : -400.px,
              // Slide Up or Down
              left: 0,
              right: 0,
              child: _bottomSheetOverlay(Get.context),
            ),
          ],
        ),
        bottomNavigationBar: Obx(() => CustomLineIndicatorBottomNavbar(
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
                CustomBottomBarItems(
                    label: Constants.dashboard, icon: ImageConstants.dashboard),
                CustomBottomBarItems(
                    label: Constants.marketWatch,
                    icon: ImageConstants.marketWatch),
                CustomBottomBarItems(
                    label: Constants.strategies,
                    icon: ImageConstants.strategies),
                CustomBottomBarItems(
                  label: Constants.viewMore,
                  icon: controller.showBottomSheet.value
                      ? ImageConstants
                          .viewMoreSelected // 🔴 Change icon dynamically
                      : ImageConstants.viewMore,
                ),
              ],
            )),
      );
    });
  }

  // 🔥 Custom Bottom Sheet UI (Now Works Correctly)
  Widget _bottomSheetOverlay(BuildContext? context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.px),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 70.px,
            height: 4.px,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(2.px)),
              color: CupertinoColors.inactiveGray,
            ),
          ),
          SizedBox(height: 20),
          Text(
            "View More Options",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Divider(color: Colors.grey[300]),
          SizedBox(height: 10),

          // 📌 Change Password Option
          InkWell(
            onTap: () {
              Get.toNamed(Routes.CHANGE_PASSWORD);
              controller.showBottomSheet.value = false;
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Change Password",
                  style: Theme.of(context!).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 16.px,
                        color: ColorConstants.text,
                        letterSpacing: 1.px,
                      ),
                ),
                Icon(Icons.arrow_forward_ios_rounded,
                    size: 16.0, color: Colors.black),
              ],
            ),
          ),

          SizedBox(height: 10),
          Divider(color: Colors.grey[300]),

          // 📌 Logout Button
          Padding(
            padding: EdgeInsets.all(16.px),
            child: UIKit.commonEB(
              context,
              onPressed: () async {
                UIKit.logoutDialog(clickOnLeftBtn: () {
                  Get.back();
                }, clickOnRight: () async {
                  await DataBaseHelper().deleteDataBase(
                      tableName: DataBaseConstant.loginDataTable);
                  await DataBaseHelper().deleteDataBase(
                      tableName: DataBaseConstant.instrumentsTable);
                  await DataBaseHelper().deleteDataBase(
                      tableName: DataBaseConstant.userDetailTable);
                  await SavedData.clearAll();
                  WebSocketService().disconnect();
                  Get.back();
                  Get.offAllNamed(Routes.LOGIN);
                  controller.showBottomSheet.value = false;
                });
              },
              text: "Logout",
              buttonFontSize: 16.px,
            ),
          ),

          SizedBox(height: 100),
        ],
      ),
    );
  }
}
