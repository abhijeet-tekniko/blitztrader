import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../../all_strategies/controllers/all_strategies_controller.dart';
import '../../all_strategies/views/all_strategies_view.dart';
import '../../live_strategies/views/live_strategies_view.dart';
import '../controllers/strategies_controller.dart';

class StrategiesView extends GetView<StrategiesController> {
  const StrategiesView({super.key});



  @override
  Widget build(BuildContext context) {
    Get.lazyPut<StrategiesController>(() => StrategiesController());

    return GetBuilder<StrategiesController>(
      builder: (controller) {
        // Listen to tab changes and update state
        controller.tabController.addListener(() {
          controller.updateSelectedTabIndex(controller.tabController.index);
        });

        return WillPopScope(
          onWillPop: () => controller.onWillPop(),
          child: Scaffold(
            appBar: PreferredSize(
              preferredSize: Size(double.infinity, controller.selectedTabIndex.value == 1 ? 161.px : 110.px), // Adjust height dynamically
              child: Container(
                decoration: BoxDecoration(
                  color: ColorConstants.background,
                  boxShadow: [
                    BoxShadow(
                      color: ColorConstants.primary.withAlpha((0.05 * 255).toInt()),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    UIKit.commonAppBarView(
                      title: "Strategies",
                      backgroundColor: ColorConstants.background,
                      isShadow: false,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child:  SizedBox(
                        height: 30.px,  // Reduce tab bar height
                        child: UIKit.commonTabBar(
                          tabController: controller.tabController,
                          tabs: const [
                            Tab(text: "Live"),
                            Tab(text: "All"),
                          ],
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          indicatorColor: ColorConstants.primary,
                          indicatorWeight: 3.px,  // Reduce indicator thickness
                          indicatorPadding: EdgeInsets.symmetric(horizontal: 4.px),
                          selectedLabelColor: ColorConstants.primary,
                          unselectedLabelColor: Colors.grey,
                          selectedLabelStyle: TextStyle(fontSize: 16.px, fontWeight: FontWeight.bold),
                          unselectedLabelStyle: TextStyle(fontSize: 16.px, fontWeight: FontWeight.bold),
                          tabPadding: EdgeInsets.symmetric(horizontal: 8.px),
                        ),
                      ),
                    ),
                    if(controller.selectedTabIndex.value == 1 )
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.px, vertical: 10.px),
                      child: Column(
                        children: [
                          Row(
                            spacing: 12.px,
                            children: [
                              Expanded(
                                child:SizedBox(
                                  height: 35.px,
                                  child: TextField(
                                    onChanged: Get.find<AllStrategiesController>().handleTextChange,
                                    cursorHeight: 16.px,
                                     style: Theme.of(Get.context!)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: ColorConstants.tfFillColor,
                                      hintText: "Search, add Instruments",
                                      hintStyle: Theme.of(Get.context!)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(fontSize: 15.px, color: ColorConstants.subText),
                                      prefixIcon: Icon(
                                        Icons.search,
                                        size: 24.px,
                                        color: ColorConstants.subText,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(vertical: 10.px, horizontal: 10.px),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4.px),
                                        borderSide: BorderSide(color: ColorConstants.primary.withOpacity(0.6), width: 1.px),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4.px),
                                        borderSide: BorderSide(color: ColorConstants.bolder, width: 1.px),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: (){Get.find<AllStrategiesController>().onFilterTap();},
                                child: Container(
                                    height: 35.px,
                                    width: 35.px,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: ColorConstants.bolder,  // Border color
                                        width: 1.0,          // Border width
                                      ),
                                    ),
                                    child: Icon(Icons.filter_list, color: ColorConstants.subText, size: 24.px)),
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
            backgroundColor: ColorConstants.background,
            body: TabBarView(
              controller: controller.tabController,
              children: [
                LiveStrategiesView(),
                AllStrategiesView(),
              ],
            ),
          ),
        );
      },
    );
  }
}
