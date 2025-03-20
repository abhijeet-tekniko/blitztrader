import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StrategiesController extends GetxController with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  RxInt selectedTabIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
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
