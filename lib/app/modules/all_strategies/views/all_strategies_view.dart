import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/ModalProgress.dart';
import '../../../../Utility/UIKit.dart';
import '../controllers/all_strategies_controller.dart';

class AllStrategiesView extends GetView<AllStrategiesController> {
  const AllStrategiesView({super.key});
  @override
  Widget build(BuildContext context) {


    return Obx(() {
      controller.count.value;

      return Scaffold(
        backgroundColor: ColorConstants.background,
        body:
          ModalProgress(
          isLoader: controller.isLoading.value,
          inAsyncCall: true,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 12.px , horizontal: 8.px),
            child: ListView(
              children: [
               /* Padding(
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
                  itemCount: controller.isLoading.value ? 5 : controller.dataList.length,
                  itemBuilder: (context, index) {
                    if (controller.isLoading.value) {
                      return allStrategiesCardShimmerPlaceholder();
                    }
                    final data  =  controller.dataList[index];
                    return Padding(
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

                                    Row(
                                      spacing: 10.px,
                                      children: [
                                        Container(
                                          height: 30.px,
                                          width: 30.px,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: ColorConstants.green.withAlpha((0.15 * 255).toInt()),
                                          ),
                                          child: Center(
                                            child: Text(
                                              controller.getFirstCharacters(data.strategyName!),
                                              style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12.px,
                                                color: ColorConstants.primaryText,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          data.strategyName!,
                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14.px,
                                            color: ColorConstants.primaryText,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        IconButton(
                                          onPressed: () {controller.toggleFavorite(strategy: data.strategyName ?? "");},
                                          icon: Icon(
                                            data.isFavourite ? Icons.favorite : Icons.favorite_border,
                                            color: data.isFavourite ? ColorConstants.error : ColorConstants.primaryText,
                                            size: 20,
                                          ),
                                        ),

                                        Icon(
                                          Icons.more_vert,
                                          size: 20.px,
                                          color: ColorConstants.primaryText,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 15.px,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                   children: [
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Strategy type",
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
                                          data.strategyType!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14.px,
                                            color: ColorConstants
                                                .primaryText,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Minimum Capital",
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
                                          data.minimumAmount!.toString(),
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14.px,
                                            color: ColorConstants
                                                .primaryText,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Asset Class",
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
                                          data.assetClass!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14.px,
                                            color: ColorConstants
                                                .primaryText,
                                          ),
                                        ),
                                      ],
                                    ),

                                  ],
                                ),
                                SizedBox(
                                  height: 12.px,
                                ),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment:CrossAxisAlignment.center,
                                  children: [

                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Risk Level",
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
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                            color: controller.getRiskColor(data.riskLevel).withAlpha((0.10 * 255).toInt()),
                                          ),
                                          padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                          child: Text(
                                            data.riskLevel!,
                                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12.px,
                                              color: controller.getRiskColor(data.riskLevel),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    UIKit.textButton(
                                      fontSize: 12.px,
                                      context,
                                      onPressed: () =>(controller.onStrategyTapped(data.strategyName,data.isFavourite)),
                                      text: "View details",
                                    ),
                                  ],)
                              ],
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
        ),
      );
    });
  }

  Widget allStrategiesCardShimmerPlaceholder() {
    return Padding(
      padding: EdgeInsets.all(8.px),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(4.px)),
            border: Border.all(color: ColorConstants.bolder, width: 1.px),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha((0.05 * 255).toInt()),
                blurRadius: 20,
                spreadRadius: 1,
                offset: Offset(3, 3),
              )
            ],
          ),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.grey.shade200,
                  Colors.grey.shade300,
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topRight,
              ),
              borderRadius: BorderRadius.all(Radius.circular(4.px)),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 30.px,
                            width: 30.px,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade400,
                            ),
                          ),
                          SizedBox(width: 10.px),
                          Container(height: 14.px, width: 100.px, color: Colors.grey.shade400),
                        ],
                      ),
                      Row(
                        children: [
                          Container(height: 20.px, width: 20.px, color: Colors.grey.shade400),
                          SizedBox(width: 8.px),
                          Container(height: 20.px, width: 20.px, color: Colors.grey.shade400),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 15.px),
                  // 3 Columns of text placeholders
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      3,
                          (index) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(height: 12.px, width: 80.px, color: Colors.grey.shade400),
                          SizedBox(height: 6.px),
                          Container(height: 14.px, width: 60.px, color: Colors.grey.shade400),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 12.px),
                  // Bottom Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(height: 20.px, width: 80.px, color: Colors.grey.shade400),
                      Container(height: 24.px, width: 60.px, color: Colors.grey.shade400),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}
