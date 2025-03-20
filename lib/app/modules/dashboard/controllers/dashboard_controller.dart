import 'dart:async';

import 'package:blitz_trader/app/modules/market_watch/controllers/market_watch_controller.dart';
import 'package:blitz_trader/app/modules/market_watch/views/market_watch_view.dart';
import 'package:blitz_trader/app/modules/orders/controllers/orders_controller.dart';
import 'package:blitz_trader/app/modules/orders/views/orders_view.dart';
import 'package:blitz_trader/app/modules/strategies/controllers/strategies_controller.dart';
import 'package:blitz_trader/app/modules/strategies/views/strategies_view.dart';
import 'package:blitz_trader/app/modules/view_more/controllers/view_more_controller.dart';
import 'package:blitz_trader/app/modules/view_more/views/view_more_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../main.dart';
import '../../home/controllers/home_controller.dart';
import '../../home/views/home_view.dart';

class DashboardController extends GetxController {
  //TODO: Implement DashboardController
  final count = 0.obs;

  /// for navigation on home page


  final inAsyncCall = true.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
  }

  void increment() => count.value++;

  /*Widget navigationBarBody() {
    switch (selectedPage.value) {
      case 0:
        Get.lazyPut<HomeController>(
              () => HomeController(),
        );
        return const HomeView();
      case 1:
      // Get.lazyPut<SubjectController>(
      //       () => SubjectController(),
      // );
      // return const SubjectView();
        Get.lazyPut<MarketWatchController>(
              () => MarketWatchController(),
        );
        return const MarketWatchView();
      case 2:
        Get.lazyPut<OrdersController>(
              () => OrdersController(),
        );
        return const OrdersView();
      case 3:
        Get.lazyPut<StrategiesController>(
              () => StrategiesController(),
        );
        return const StrategiesView();
        case 4:
        Get.lazyPut<ViewMoreController>(
              () => ViewMoreController(),
        );
        return const ViewMoreView();
      default:
        return const SizedBox();
    }
  }*/
  Widget navigationBarBody() {
    switch (selectedPage.value) {
      case 0:
        Get.lazyPut<HomeController>(
              () => HomeController(),
        );
        return const HomeView();
      case 1:

        Get.lazyPut<MarketWatchController>(
              () => MarketWatchController(),
        );
        return const MarketWatchView();

      case 2:
        Get.lazyPut<StrategiesController>(
              () => StrategiesController(),
        );
        return const StrategiesView();

      default:
        return const SizedBox();
    }
  }

  void onItemTapped(int index) {
    selectedPage.value = index;
    if (index == 0) {
      // Get.lazyPut<HomeController>(() => HomeController());
      // HomeController homeController = Get.find();
      // homeController.onInit();
      final controller = Get.find<HomeController>();
      controller.onInit();
    }
/*

    if(index == 1){
      // Get.lazyPut<PackageController>(() => PackageController());
      // PackageController packageController = Get.find();
      // if(!packageController.isResLoadValue.value) {
      //   packageController.onInit();
      // }
      final controller = Get.find<PackageController>();
      controller.onInit();
    }
    if(index == 2){
      // Get.lazyPut<MyMockTestController>(() => MyMockTestController());
      // MyMockTestController myMockTestController = Get.find();
      // myMockTestController.onInit();
      final controller = Get.find<MyMockTestController>();
      controller.onInit();
    }
    if(index == 3){
      // Get.lazyPut<AccountController>(() => AccountController());
      // AccountController ccountController = Get.find();
      // ccountController.onInit();
      final controller = Get.find<AccountController>();
      controller.onInit();
    }*/
  }

}