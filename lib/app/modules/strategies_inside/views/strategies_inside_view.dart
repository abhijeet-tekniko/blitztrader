import 'package:blitz_trader/Utility/ModalProgress.dart';
import 'package:blitz_trader/Utility/Utils.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../controllers/strategies_inside_controller.dart';

class StrategiesInsideView extends GetView<StrategiesInsideController> {
  const StrategiesInsideView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      controller.count.value;
      return Scaffold(
        backgroundColor: ColorConstants.background,
        appBar: PreferredSize(
          preferredSize: Size(double.infinity, 120.px),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: ColorConstants.background,
                    boxShadow: [
                      BoxShadow(
                        color: ColorConstants.primary.withAlpha(
                            (0.05 * 255).toInt()),
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.px),
                    child: Column(
                      spacing: 16.px,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.px),

                          child: Column(
                            spacing: 12.px,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                   controller.strategyName.value,
                                    style: Theme
                                        .of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
                                      color: ColorConstants.primaryText,
                                    ),
                                  ),

                                  InkWell(
                                    onTap: () {
                                      Get.back();
                                    },
                                    child: Transform.rotate(
                                      angle: 45 * (3.141592653589793 / 180),
                                      // Convert degrees to radians
                                      child: Image.asset(
                                        ImageConstants.plusCircle,
                                        height: 18.px,
                                        width: 18.px,
                                        colorBlendMode: BlendMode.srcIn,
                                        color: ColorConstants.subText,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    spacing: 24.px,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Realized MTM",
                                            style: Theme
                                                .of(context)
                                                .textTheme
                                                .titleLarge
                                                ?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12.px,
                                              color:
                                              ColorConstants.subText,
                                            ),
                                          ),
                                          Text(
                                              controller.userLiveStrategyStatistics
                                                  .map((e) => double.tryParse(e.realized ?? "0.0") ?? 0.0)
                                                  .fold(0.0, (a, b) => a + b).toStringAsFixed(2),
                                            style: Theme
                                                .of(context)
                                                .textTheme
                                                .titleLarge
                                                ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.px,
                                              color: controller.userLiveStrategyStatistics
                                                  .map((e) => double.tryParse(e.realized ?? "0.0") ?? 0.0)
                                                  .fold(0.0, (a, b) => a + b) >= 0 ?ColorConstants
                                                  .green : ColorConstants.error,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Unrealized MTM",
                                            style: Theme
                                                .of(context)
                                                .textTheme
                                                .titleLarge
                                                ?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12.px,
                                              color:
                                              ColorConstants.subText,
                                            ),
                                          ),
                                          Text(
                                              controller.userLiveStrategyStatistics
                                                  .map((e) => double.tryParse(e.unRealized ?? "0.0") ?? 0.0)
                                                  .fold(0.0, (a, b) => a + b).toStringAsFixed(2),
                                            style: Theme
                                                .of(context)
                                                .textTheme
                                                .titleLarge
                                                ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.px,
                                                color: controller.userLiveStrategyStatistics
                                                    .map((e) => double.tryParse(e.unRealized ?? "0.0") ?? 0.0)
                                                    .fold(0.0, (a, b) => a + b) >= 0 ?ColorConstants
                                                    .green : ColorConstants.error,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(4.px)),
                                      color: ColorConstants.green.withAlpha(
                                          (0.10 * 255).toInt()),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8.px, vertical: 4.px),
                                    child: Text(
                                      "Live",
                                      style: Theme
                                          .of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12.px,
                                        color: ColorConstants.green,
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child:  SizedBox(
                            height: 30.px,  // Reduce tab bar height
                            child: UIKit.commonTabBar(
                              tabController: controller.tabController,
                              tabs: const [
                                Tab(text: "POSITION"),
                                Tab(text: "EXECUTED"),
                                Tab(text: "PENDING"),
                               ],
                              isScrollable: true,
                              tabAlignment: TabAlignment.start,
                              indicatorColor: ColorConstants.primary,
                              indicatorWeight: 3.px,  // Reduce indicator thickness
                              indicatorPadding: EdgeInsets.symmetric(horizontal: 4.px),
                              selectedLabelColor: ColorConstants.primary,
                              unselectedLabelColor: Colors.grey,
                              selectedLabelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                              unselectedLabelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                              tabPadding: EdgeInsets.symmetric(horizontal: 8.px),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        body:Padding(
          padding:  EdgeInsets.all(8.0.px),
          child: Stack(
            children: [
              Visibility(
                visible: controller.selectedTabIndex.value == 0,
                child: ModalProgress(
                  isLoader: controller.isPositionLoading.value,
                  inAsyncCall: true,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.userLiveStrategyStatistics.length,
                    itemBuilder: (context, index) {

                      final data = controller.userLiveStrategyStatistics[index];
                      return Padding(
                        padding: EdgeInsets.all( 8.px),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: ColorConstants.background,
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(4.px)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black
                                          .withAlpha((0.05 * 255).toInt()),
                                      // Shadow color with opacity
                                      blurRadius: 20,
                                      // Softness of the shadow
                                      spreadRadius: 1,
                                      // How much the shadow spreads
                                      offset: Offset(
                                          3, 3), // Position of the shadow (X, Y)
                                    )
                                  ]),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      ColorConstants.background
                                          .withAlpha((0.15 * 255).toInt()),
                                      // 15% opacity
                                      Color(0xff9AD9CD)
                                          .withAlpha((0.15 * 255).toInt()),
                                      // 15% opacity
                                    ],
                                    begin: Alignment.bottomCenter, // Start point
                                    end: Alignment.topRight, // End point
                                  ),
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(4.px)),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(20),
                                  child: Column(
                                    spacing: 5.px,
                                    mainAxisSize: MainAxisSize.min,
                                    // Keep column size minimal
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        spacing: 10.px,
                                        children: [
                                           Row(
                                             spacing: 16.px,
                                            children: [
                                              Expanded(
                                                flex: 7,
                                                child: Text(
                                                  data.instrumentName.toString(),
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 14.px,

                                                    color: ColorConstants.primaryText,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                data.MTM ?? "0",
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,
                                                  color: double.tryParse(data.MTM ?? "0.0")! > 0 ?Colors.green:ColorConstants.error,
                                                ),
                                              ),

                                            ],
                                          ),
                                        ],
                                      ),

                                      Row(
                                        spacing: 16.px,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "Position:",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.subText,
                                                ),
                                              ),
                                              SizedBox(width: 4.px,),
                                              Text(
                                                data.netPosition ?? "0",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.text,
                                                ),
                                              ),

                                            ],
                                          ),
                                          Text(
                                            double.tryParse(data.lastTradedPrice ?? "0")!.toStringAsFixed(2),
                                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.px,
                                              color: (double.tryParse(data.prevLTP ?? "0") ?? 0) > (double.tryParse(data.lastTradedPrice ?? "0") ?? 0)
                                                  ? Colors.red
                                                  : Colors.green,
                                            ),
                                          ),

                                        ],
                                      ),

                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              Visibility(
                visible: controller.selectedTabIndex.value == 1,
                child: ModalProgress(
                  isLoader: controller.isExecutedLoading.value,
                  inAsyncCall: true,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.tradesList.length,
                    itemBuilder: (context, index) {

                      final data = controller.tradesList[index];
                      return Padding(
                        padding: EdgeInsets.all( 8.px),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: ColorConstants.background,
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(4.px)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black
                                          .withAlpha((0.05 * 255).toInt()),
                                      // Shadow color with opacity
                                      blurRadius: 20,
                                      // Softness of the shadow
                                      spreadRadius: 1,
                                      // How much the shadow spreads
                                      offset: Offset(
                                          3, 3), // Position of the shadow (X, Y)
                                    )
                                  ]),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      ColorConstants.background
                                          .withAlpha((0.15 * 255).toInt()),
                                      // 15% opacity
                                      Color(0xff9AD9CD)
                                          .withAlpha((0.15 * 255).toInt()),
                                      // 15% opacity
                                    ],
                                    begin: Alignment.bottomCenter, // Start point
                                    end: Alignment.topRight, // End point
                                  ),
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(4.px)),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(20),
                                  child: Column(
                                    spacing: 5.px,
                                    mainAxisSize: MainAxisSize.min,
                                    // Keep column size minimal
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        spacing: 10.px,
                                        children: [
                                          Row(
                                            spacing: 6.px,
                                            children: [
                                              Container(
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                                  color: ColorConstants.green.withAlpha((0.10 * 255).toInt()),
                                                ),
                                                padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                                child: Text(
                                                  data.orderStatus!.toUpperCase(),
                                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12.px,
                                                    color: ColorConstants.green,
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                                  color: ColorConstants.error.withAlpha((0.10 * 255).toInt()),
                                                ),
                                                padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                                child: Text(
                                                  data.orderSide!.toUpperCase(),
                                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12.px,
                                                    color: ColorConstants.error,
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                                    border: Border.all(color: ColorConstants.orange , width: .8.px)
                                                ),
                                                padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                                child: Text(
                                                  data.exchangeSegment!.toUpperCase(),
                                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12.px,
                                                    color: ColorConstants.orange,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            spacing: 16.px,
                                            children: [
                                              Expanded(
                                                flex: 7,
                                                child: Text(
                                                  data.instrumentName.toString(),
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 14.px,

                                                    color: ColorConstants.primaryText,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                data.lastTradedPrice ?? "0",
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,
                                                  color: double.tryParse(data.lastTradedPrice ?? "0.0" )! >=0 ?ColorConstants.green:ColorConstants.error,
                                                ),
                                              ),

                                            ],
                                          ),
                                        ],
                                      ),
                                      Row(
                                        spacing: 16.px,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "Qty.",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.subText,
                                                ),
                                              ),
                                              SizedBox(width: 4.px,),
                                              Text(
                                                "${data.cumulativeQuantity}/${data.orderQuantity}",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.text,
                                                ),
                                              ),

                                              SizedBox(width: 10.px,),
                                              Container(
                                                height: 6.px,
                                                width: 6.px,
                                                decoration: BoxDecoration(
                                                    color: ColorConstants.subText,
                                                    shape: BoxShape.circle
                                                ),),
                                              SizedBox(width: 10.px,),

                                              Text(
                                                (data.tif ?? "").toUpperCase(),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.subText,
                                                ),
                                              ),
                                            ],
                                          ),
                                          if(controller.selectedTabIndex.value == 2)
                                          Text(
                                            "-3.44 ( -1.03%)",
                                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.px,
                                              color: ColorConstants.subText,
                                            ),
                                          ),

                                        ],
                                      ),
                                      Row(
                                        spacing: 16.px,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "Price",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.subText,
                                                ),
                                              ),
                                              SizedBox(width: 4.px,),
                                              Text(
                                                double.tryParse(data.averageTradedPrice ?? "0")!.toStringAsFixed(2),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.text,
                                                ),
                                              ),

                                            ],
                                          ),
                                          Text(
                                            DateFormat('hh:mm:ss').format(DateTime.fromMillisecondsSinceEpoch(int.parse(data.exchangeTransactTime ?? "12")).toLocal()),
                                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.px,
                                              color: ColorConstants.subText,
                                            ),
                                          ),

                                        ],
                                      ),

                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              Visibility(
                visible: controller.selectedTabIndex.value == 2,
                child: ModalProgress(
                  isLoader: controller.isPendingLoading.value,
                  inAsyncCall: true,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.openOrders.length,
                    itemBuilder: (context, index) {
                      final data = controller.openOrders[index];
                      return Padding(
                        padding: EdgeInsets.all( 8.px),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: ColorConstants.background,
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(4.px)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black
                                          .withAlpha((0.05 * 255).toInt()),
                                      // Shadow color with opacity
                                      blurRadius: 20,
                                      // Softness of the shadow
                                      spreadRadius: 1,
                                      // How much the shadow spreads
                                      offset: Offset(
                                          3, 3), // Position of the shadow (X, Y)
                                    )
                                  ]),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      ColorConstants.background
                                          .withAlpha((0.15 * 255).toInt()),
                                      // 15% opacity
                                      Color(0xff9AD9CD)
                                          .withAlpha((0.15 * 255).toInt()),
                                      // 15% opacity
                                    ],
                                    begin: Alignment.bottomCenter, // Start point
                                    end: Alignment.topRight, // End point
                                  ),
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(4.px)),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(20),
                                  child: Column(
                                    spacing: 5.px,
                                    mainAxisSize: MainAxisSize.min,
                                    // Keep column size minimal
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        spacing: 10.px,
                                        children: [
                                          Row(
                                            spacing: 6.px,
                                            children: [
                                              Container(
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                                  color: ColorConstants.green.withAlpha((0.10 * 255).toInt()),
                                                ),
                                                padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                                child: Text(
                                                  data.orderStatus!.toUpperCase(),
                                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12.px,
                                                    color: ColorConstants.green,
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                                  color: ColorConstants.error.withAlpha((0.10 * 255).toInt()),
                                                ),
                                                padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                                child: Text(
                                                  data.orderSide!.toUpperCase(),
                                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12.px,
                                                    color: ColorConstants.error,
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                                    border: Border.all(color: ColorConstants.orange , width: .8.px)
                                                ),
                                                padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                                child: Text(
                                                  data.exchangeSegment!.toUpperCase(),
                                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12.px,
                                                    color: ColorConstants.orange,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            spacing: 16.px,
                                            children: [
                                              Expanded(
                                                flex: 7,
                                                child: Text(
                                                  data.instrumentName.toString(),
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 14.px,

                                                    color: ColorConstants.primaryText,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                data.lastTradedPrice ?? "0",
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,
                                                  color: double.tryParse(data.lastTradedPrice ?? "0.0" )! >=0 ?ColorConstants.green:ColorConstants.error,
                                                ),
                                              ),

                                            ],
                                          ),
                                        ],
                                      ),
                                      Row(
                                        spacing: 16.px,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "Qty.",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.subText,
                                                ),
                                              ),
                                              SizedBox(width: 4.px,),
                                              Text(
                                                "${data.cumulativeQuantity}/${data.orderQuantity}",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.text,
                                                ),
                                              ),

                                              SizedBox(width: 10.px,),
                                              Container(
                                                height: 6.px,
                                                width: 6.px,
                                                decoration: BoxDecoration(
                                                    color: ColorConstants.subText,
                                                    shape: BoxShape.circle
                                                ),),
                                              SizedBox(width: 10.px,),

                                              Text(
                                                (data.tif ?? "").toUpperCase(),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.subText,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            "-3.44 ( -1.03%)",
                                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.px,
                                              color: ColorConstants.subText,
                                            ),
                                          ),

                                        ],
                                      ),
                                      Row(
                                        spacing: 16.px,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "Price",
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.subText,
                                                ),
                                              ),
                                              SizedBox(width: 4.px,),
                                              Text(
                                                double.tryParse(data.averageTradedPrice ?? "0")!.toStringAsFixed(2),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14.px,

                                                  color: ColorConstants.text,
                                                ),
                                              ),

                                            ],
                                          ),
                                          Text(
                                            DateFormat('hh:mm:ss').format(DateTime.fromMillisecondsSinceEpoch(int.parse(data.exchangeTransactTime ?? "12")).toLocal()),
                                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.px,
                                              color: ColorConstants.subText,
                                            ),
                                          ),

                                        ],
                                      ),

                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        )

      );
    });
  }
}