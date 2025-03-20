import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../controllers/orders_controller.dart';

class OrdersView extends GetView<OrdersController> {
  const OrdersView({super.key});


  static TabBar commonTabBar({
    required TabController tabController,
    required List<Widget> tabs,
    ValueChanged<int>? onTap,
    ScrollPhysics? physics,
    Decoration? indicatorDecoration,
    TabBarIndicatorSize tabBarIndicatorSize = TabBarIndicatorSize.tab,
    TabAlignment tabAlignment = TabAlignment.fill,
    EdgeInsetsGeometry? indicatorPadding,
    EdgeInsetsGeometry? tabPadding,
    double? indicatorWeight,
    Color? indicatorColor,
    Color? selectedLabelColor,
    Color? unselectedLabelColor,
    TextStyle? selectedLabelStyle,
    TextStyle? unselectedLabelStyle,
    bool isScrollable = false,
  }) =>
      TabBar(
        physics: physics ?? const ScrollPhysics(),
        onTap: onTap,
        isScrollable: isScrollable,
        automaticIndicatorColorAdjustment: true,
        indicatorPadding: indicatorPadding ?? EdgeInsets.zero,
        padding: tabPadding ?? EdgeInsets.zero,
        indicatorWeight: indicatorWeight ?? 4.px,
        indicatorColor: indicatorColor  ,
        labelColor: selectedLabelColor  ,
        unselectedLabelColor: selectedLabelColor  ,
        labelStyle:
        selectedLabelStyle ?? Theme.of(Get.context!).textTheme.bodySmall,
        unselectedLabelStyle:
        unselectedLabelStyle ?? Theme.of(Get.context!).textTheme.bodySmall,
        tabAlignment: tabAlignment,
        indicatorSize: tabBarIndicatorSize,
        indicator: indicatorDecoration,
        tabs: tabs,
        controller: tabController,
      );


  @override
  Widget build(BuildContext context) {
    Get.lazyPut<OrdersController>(() => OrdersController());

    return Obx((){
      controller.count.value;

      return WillPopScope(
        onWillPop: null,
        child: Scaffold(
          appBar: PreferredSize(
              preferredSize: Size(double.infinity, 110.px),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  UIKit.commonAppBarView(title: "Dashboard",backgroundColor: ColorConstants.background,isShadow: false),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: commonTabBar(
                      tabController: controller.tabController,
                      tabs: const [
                        Tab(text: "All"),
                        Tab(text: "Live"),
                      ],
                      isScrollable: true, // Ensures left alignment
                      tabAlignment: TabAlignment.start, // Align tabs to the start
                      indicatorColor: Colors.blue,
                      selectedLabelColor: Colors.black,
                      unselectedLabelColor: Colors.grey,
                    ),
                  ),
                ],
              )),
          backgroundColor: ColorConstants.background,

        ),
      );
    });
  }
}
