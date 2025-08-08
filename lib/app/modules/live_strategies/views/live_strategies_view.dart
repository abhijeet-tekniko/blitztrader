import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../controllers/live_strategies_controller.dart';

class LiveStrategiesView extends GetView<LiveStrategiesController> {
  const LiveStrategiesView({super.key});
  @override
  Widget build(BuildContext context) {

    return Obx(() {
      controller.count.value;

      return Scaffold(
        backgroundColor: ColorConstants.background,
            body: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.px , horizontal: 8.px),
              child: ListView(

                children: [
               /*   Padding(
                    padding:  EdgeInsets.all(8.px),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Status",
                          style: Theme.of(Get.context!)
                              .textTheme
                              .titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 12.px,
                                color: ColorConstants.text,
                              ),
                        ),
                        Row(
                          children: [
                            Text(
                              "Show all",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.primary,
                                  ),
                            ),
                            Icon(
                              Icons.keyboard_double_arrow_right,
                              size: 20.px,
                              color: ColorConstants.primary,
                            )
                          ],
                        ),
                      ],
                    ),
                  ),*/
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: controller.isLoading.value ? 5 : controller.userLiveStrategy.length,
                    itemBuilder: (context, index) {
                      if (controller.isLoading.value) {
                        return shimmerStrategyCard();
                      }

                      var data = controller.userLiveStrategy.value[index];
                      return InkWell(
                        onTap: () => Get.toNamed(Routes.STRATEGIES_INSIDE,arguments: [data.name,data.multipler]),
                        child: Padding(
                          padding: EdgeInsets.all( 8.px),
                          child: Container(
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
                                  mainAxisSize: MainAxisSize.max,
                                  // Keep column size minimal
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      spacing: 16.px,
                                      children: [

                                        Text(
                                          data.name ?? "",
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 16.px,
                                                color: ColorConstants.primaryText,
                                              ),
                                        ),
                                        SizedBox(
                                          height: 24.px,
                                          width: 24.px,
                                          child: PopupMenuButton<String>(
                                            onSelected: (value) {
                                              if (value == 'GO Flat') {
                                                controller.goFlatOrderCommand(data.name);
                                              }
                                            },
                                            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                                              PopupMenuItem<String>(
                                                value: 'GO Flat',
                                                child: Row(
                                                  spacing: 6.px,
                                                  children: [
                                                    Icon(
                                                      Icons.login,
                                                      size: 20.px,
                                                      color: ColorConstants.primaryText,
                                                    ),
                                                    Text(
                                                       "GO Flat",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .titleLarge
                                                          ?.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 14.px,
                                                        color: ColorConstants.primaryText,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                            icon: Icon(
                                              Icons.more_vert,
                                              size: 20.px,
                                              color: ColorConstants.primaryText,
                                            ),
                                          ),
                                        )

                                      ],
                                    ),
                                    SizedBox(
                                      height: 15.px,
                                    ),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        spacing: 24.px,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Realized MTM",
                                                style: Theme.of(context)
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
                                                data.realizedMTM ?? "0",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleLarge
                                                    ?.copyWith(
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14.px,
                                                      color: double.tryParse(data.realizedMTM ?? "0.0")! >= 0 ?ColorConstants
                                                          .green :ColorConstants.error,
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
                                                style: Theme.of(context)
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
                                                data.unRealizedMTM ?? "0",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleLarge
                                                    ?.copyWith(
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14.px,
                                                      color: double.tryParse(data.unRealizedMTM ?? "0.0")! >= 0 ?ColorConstants
                                                          .green :ColorConstants.error,
                                                    ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            spacing: 4.px,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Last 5 day",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleLarge
                                                    ?.copyWith(
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12.px,
                                                      color:
                                                          ColorConstants.subText,
                                                    ),
                                              ),
                                              Row(
                                                children: List.generate(5, (i) {
                                                  final pnlValue = data.pnl?[i] ?? 0;
                                                  final color = pnlValue == 0
                                                      ? ColorConstants.text.withAlpha((0.10 * 255).toInt())
                                                      : pnlValue > 0
                                                      ? ColorConstants.green.withAlpha((0.10 * 255).toInt())
                                                      : ColorConstants.error.withAlpha((0.10 * 255).toInt());

                                                  return Container(
                                                    margin: EdgeInsets.only(left: i == 0 ? 0 : 2.px),
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(1.px),
                                                      color: color,
                                                    ),
                                                    padding: EdgeInsets.symmetric(horizontal: 7.px, vertical: 4.px),
                                                  );
                                                }),
                                              ),
                                            ],
                                          ),

                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 12.px,
                                    ),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:CrossAxisAlignment.center,
                                      children: [
                                        Row(
                                          spacing: 12.px,
                                          children: [
                                            GestureDetector(
                                              onTap: (){
                                                controller.toggleStrategy(strategyName: data.name ?? "", action: data.isRunning != 0 ? "start" :"stop");
                                              },
                                              child: Container(
                                                height: 40.px,
                                                width: 130.px,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                                  color: ColorConstants.primary,
                                                ),
                                                padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                                child: Center(
                                                  child: Text(
                                                  data.isRunning != 0 ? "START" :"STOP",
                                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                      fontWeight: FontWeight.w700,
                                                      fontSize: 14.px,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            UIKit.textButton(
                                              fontSize: 12.px,
                                              context,
                                              onPressed: () =>(),
                                              text: "Change parameters",
                                            ),
                                          ],
                                        ),
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                          color: ColorConstants.green.withAlpha((0.10 * 255).toInt()),
                                        ),
                                        padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                        child: Text(
                                          "Live",
                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12.px,
                                            color: ColorConstants.green,
                                          ),
                                        ),
                                      ),
                                    ],)
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        });
  }

  Widget shimmerStrategyCard() {
    return Padding(
      padding: EdgeInsets.all(8.px),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          decoration: BoxDecoration(
             borderRadius: BorderRadius.all(Radius.circular(4.px)),
            border: Border.all(color: ColorConstants.bolder, width: 1.px),
          ),
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title row with menu icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 16.px,
                    width: 120.px,
                    color: Colors.grey.shade400,
                  ),
                  Container(
                    height: 24.px,
                    width: 24.px,
                    color: Colors.grey.shade400,
                  ),
                ],
              ),
              SizedBox(height: 15.px),

              // Realized / Unrealized / Last 5 days row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Realized MTM
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 12.px,
                          width: 80.px,
                          color: Colors.grey.shade400,
                        ),
                        SizedBox(height: 6.px),
                        Container(
                          height: 14.px,
                          width: 50.px,
                          color: Colors.grey.shade400,
                        ),
                      ],
                    ),
                    SizedBox(width: 24.px),

                    // Unrealized MTM
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 12.px,
                          width: 80.px,
                          color: Colors.grey.shade400,
                        ),
                        SizedBox(height: 6.px),
                        Container(
                          height: 14.px,
                          width: 50.px,
                          color: Colors.grey.shade400,
                        ),
                      ],
                    ),
                    SizedBox(width: 24.px),

                    // Last 5 day blocks
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 12.px,
                          width: 60.px,
                          color: Colors.grey.shade400,
                        ),
                        SizedBox(height: 4.px),
                        Row(
                          children: List.generate(5, (i) {
                            return Container(
                              margin: EdgeInsets.only(left: i == 0 ? 0 : 2.px),
                              width: 14.px,
                              height: 8.px,
                              color: Colors.grey.shade400,
                            );
                          }),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.px),

              // Buttons row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 40.px,
                        width: 130.px,
                        color: Colors.grey.shade400,
                      ),
                      SizedBox(width: 12.px),
                      Container(
                        height: 20.px,
                        width: 100.px,
                        color: Colors.grey.shade400,
                      ),
                    ],
                  ),
                  Container(
                    height: 20.px,
                    width: 40.px,
                    color: Colors.grey.shade400,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

}
