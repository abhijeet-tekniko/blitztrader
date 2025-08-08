import 'dart:io';

import 'package:blitz_trader/app/modules/live_strategies/controllers/live_strategies_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Utils.dart';
import '../../all_strategies/controllers/all_strategies_controller.dart';
int selectedStrategyTab = 0;

class StrategiesController extends GetxController with GetTickerProviderStateMixin {
  late TabController tabController;
  RxInt selectedTabIndex = 0.obs;
  onWillPop() {
    UIKit.commonIosExitAppDialog(
      clickOnCancel: () => Get.back(),
      clickOnExit: () {
        Fluttertoast.cancel();
        exit(0); /*SystemNavigator.pop()*/
      },
    );
  }
  @override
  void onInit() {
    super.onInit();

    tabController = TabController(length: 2, vsync: this);

    Get.lazyPut(() => AllStrategiesController()); // 👈 here you put it once!
    Get.lazyPut(() => LiveStrategiesController()); // 👈 here you put it once!

    tabController.addListener(() {
      // 1 because 0 = LiveStrategiesView, 1 = AllStrategiesView

      if (tabController.index == 1) {
        Get.find<AllStrategiesController>().refreshData();
      } else if (tabController.index == 0) {
        // 1 because 0 = LiveStrategiesView, 1 = AllStrategiesView
        Get.find<LiveStrategiesController>().refreshData();
      }

      updateSelectedTabIndex(tabController.index);
    });
  }

  void updateSelectedTabIndex(int index) {
    selectedTabIndex.value = index;
    update();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
