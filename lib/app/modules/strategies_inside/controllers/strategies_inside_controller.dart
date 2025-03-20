import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StrategiesInsideController extends GetxController with GetSingleTickerProviderStateMixin {
  //TODO: Implement StrategiesInsideController
  late TabController tabController;
  RxInt selectedTabIndex = 0.obs;


  final count = 0.obs;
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

  }
  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
