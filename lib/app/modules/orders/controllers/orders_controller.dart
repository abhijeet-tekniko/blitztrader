import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrdersController extends GetxController with GetSingleTickerProviderStateMixin {
  //TODO: Implement OrdersController
  late TabController tabController;
  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
