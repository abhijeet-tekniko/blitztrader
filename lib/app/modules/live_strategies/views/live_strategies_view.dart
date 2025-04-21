import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../controllers/live_strategies_controller.dart';

class LiveStrategiesView extends GetView<LiveStrategiesController> {
  const LiveStrategiesView({super.key});
  @override
  Widget build(BuildContext context) {

    Get.delete<LiveStrategiesController>();

    Get.lazyPut(() => LiveStrategiesController());


    return Obx(() {
      controller.count.value;

      return Scaffold(
        backgroundColor: ColorConstants.background,
            body: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.px , horizontal: 8.px),
              child: ListView(

                children: [
                  Padding(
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
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () => Get.toNamed(Routes.STRATEGIES_INSIDE),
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
                                          "NIFTY 50 Riders",
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 16.px,
                                                color: ColorConstants.primaryText,
                                              ),
                                        ),
                                        Icon(
                                          Icons.more_vert,
                                          size: 20.px,
                                          color: ColorConstants.primaryText,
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
                                                "2,453.53",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleLarge
                                                    ?.copyWith(
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14.px,
                                                      color: ColorConstants
                                                          .green,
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
                                                "25000",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleLarge
                                                    ?.copyWith(
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14.px,
                                                      color: ColorConstants
                                                          .error,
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
                                                spacing: 2.px,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.all(Radius.circular(1.px)),
                                                      color: ColorConstants.error.withAlpha((0.10 * 255).toInt()),
                                                    ),
                                                    padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                        
                                                  ),    Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.all(Radius.circular(1.px)),
                                                      color: ColorConstants.green.withAlpha((0.10 * 255).toInt()),
                                                    ),
                                                    padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                        
                                                  ),    Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.all(Radius.circular(1.px)),
                                                      color: ColorConstants.green.withAlpha((0.10 * 255).toInt()),
                                                    ),
                                                    padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                        
                                                  ),    Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.all(Radius.circular(1.px)),
                                                      color: ColorConstants.error.withAlpha((0.10 * 255).toInt()),
                                                    ),
                                                    padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                        
                                                  ),    Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.all(Radius.circular(1.px)),
                                                      color: ColorConstants.error.withAlpha((0.10 * 255).toInt()),
                                                    ),
                                                    padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                        
                                                  ),
                                                ],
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
                                            Container(
                                              height: 40.px,
                                              width: 130.px,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                                color: ColorConstants.primary,
                                              ),
                                              padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                              child: Center(
                                                child: Text(
                                                  "START",
                                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 14.px,
                                                    color: Colors.white,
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
}
