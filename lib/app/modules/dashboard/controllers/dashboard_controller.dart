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

        return const HomeView();
      case 1:



        return const MarketWatchView();

      case 2:


        return const StrategiesView();

      default:
        return const SizedBox();
    }
  }
  RxBool showBottomSheet = false.obs;

  void onItemTapped(int index) {
    if (index == 3) {
      // Toggle bottom sheet and change selected index only for View More
      showBottomSheet.value = !showBottomSheet.value;
      // Force UI update
      // update();
    } else {
      // Normal navigation
      showBottomSheet.value = false;
      selectedPage.value = index;

      if (selectedPage.value == index) {
        switch (index) {
          case 0:
            Get.lazyPut<HomeController>(
                  () => HomeController()
            );
            Get.find<HomeController>().onInit();
            break;
          case 1:
            Get.lazyPut<MarketWatchController>(
                    () => MarketWatchController()
            );
            Get.find<MarketWatchController>().onInit();
            break;
          case 2:
            Get.lazyPut<StrategiesController>(
                  () => StrategiesController(),
            );
            Get.find<StrategiesController>().onInit();
            break;
        }
      }
    }


  }


//   void onItemTapped(int index) {
//     if (index == 3) {
//       // Toggle bottom sheet and change selected index only for View More
//       showBottomSheet.value = !showBottomSheet.value;
//       // Force UI update
//       // update();
//     } else {
//       showBottomSheet.value = false;
//     selectedPage.value = index;
//     if (index == 0) {
//       final controller = Get.find<HomeController>();
//       controller.onInit();
//     }else if (index == 1) {
//       final controller = Get.find<MarketWatchController>();
//       controller.onInit();
//     }else if (index == 2) {
//       final controller = Get.find<StrategiesController>();
//       controller.onInit();
//     }
//     }
// /*
//
//     if(index == 1){
//       // Get.lazyPut<PackageController>(() => PackageController());
//       // PackageController packageController = Get.find();
//       // if(!packageController.isResLoadValue.value) {
//       //   packageController.onInit();
//       // }
//       final controller = Get.find<PackageController>();
//       controller.onInit();
//     }
//     if(index == 2){
//       // Get.lazyPut<MyMockTestController>(() => MyMockTestController());
//       // MyMockTestController myMockTestController = Get.find();
//       // myMockTestController.onInit();
//       final controller = Get.find<MyMockTestController>();
//       controller.onInit();
//     }
//     if(index == 3){
//       // Get.lazyPut<AccountController>(() => AccountController());
//       // AccountController ccountController = Get.find();
//       // ccountController.onInit();
//       final controller = Get.find<AccountController>();
//       controller.onInit();
//     }*/
//   }

}



/*import 'dart:async';

import 'package:blitz_trader/Utility/Utils.dart';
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

    Utils.log(msg: "selectedPage.value:::::   ${selectedPage.value}");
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
  RxBool showBottomSheet = false.obs;

  void onItemTapped(int index) {
    if (index == 3) {
      // Toggle bottom sheet and change selected index only for View More
      showBottomSheet.value = !showBottomSheet.value;
      // Force UI update
      update();
    } else {
      // Normal navigation
      showBottomSheet.value = false;
      selectedPage.value = index;

      if (selectedPage.value == index) {
        switch (index) {
          case 0:
            Get.find<HomeController>().onInit();
            break;
          case 1:
            Get.find<MarketWatchController>().onInit();
            break;
          case 2:
            Get.find<StrategiesController>().onInit();
            break;
        }
      }
    }


  }


//   void onItemTapped(int index) {
//     if (selectedPage.value == index) {
//       // 🔄 Call onInit() for the respective controller
//       switch (index) {
//         case 0:
//           Get.find<HomeController>().onInit();
//           break;
//         case 1:
//           Get.find<MarketWatchController>().onInit();
//           break;
//         case 2:
//           Get.find<StrategiesController>().onInit();
//           break;
//         case 3:
//           Get.find<ViewMoreController>().onInit();
//           break;
//       }
//     }
//
//
//     selectedPage.value = index;
//
//
// /*
//
//     if(index == 1){
//       // Get.lazyPut<PackageController>(() => PackageController());
//       // PackageController packageController = Get.find();
//       // if(!packageController.isResLoadValue.value) {
//       //   packageController.onInit();
//       // }
//       final controller = Get.find<PackageController>();
//       controller.onInit();
//     }
//     if(index == 2){
//       // Get.lazyPut<MyMockTestController>(() => MyMockTestController());
//       // MyMockTestController myMockTestController = Get.find();
//       // myMockTestController.onInit();
//       final controller = Get.find<MyMockTestController>();
//       controller.onInit();
//     }
//     if(index == 3){
//       // Get.lazyPut<AccountController>(() => AccountController());
//       // AccountController ccountController = Get.find();
//       // ccountController.onInit();
//       final controller = Get.find<AccountController>();
//       controller.onInit();
//     }*/
//   }

}*/