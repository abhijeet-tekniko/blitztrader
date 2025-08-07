import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/ModalProgress.dart';
import '../../../../Utility/UIKit.dart';
import '../../../routes/app_pages.dart';
import '../controllers/market_watch_controller.dart';

class MarketWatchView extends GetView<MarketWatchController> {
  const MarketWatchView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.lazyPut<MarketWatchController>(() => MarketWatchController());

    return Obx((){

      return WillPopScope(
        onWillPop: () => controller.onWillPop(),
        child: Scaffold(
          appBar: UIKit.commonAppBarView(title: "Market watch" ,backgroundColor: ColorConstants.background,isSearch: true,isSearchReadOnly : true, onSearchTap: () async {
            await Get.toNamed(Routes.ADD_MARKET_WATCH, arguments: [controller.instrumentsIds?.toList()]);
            controller.onInit();
        },
        onFilterTap: (){controller.onFilterTap();}
          ),
          backgroundColor: ColorConstants.background,
          body: ModalProgress(
            isLoader: false,
            inAsyncCall: true,
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child:
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: controller.isLoading.value ? 10 :controller.dataList.length,
                  itemBuilder: (context, index) {
                    if (controller.isLoading.value) {
                      return shimmerMarketWatchItem(); // Show shimmer
                    }

                    final instrument = controller.dataList[index];

                    double lastPrice = instrument.lastPrice ?? 0;
                    double closePrice = instrument.closePrice ?? 0;
                    double change = lastPrice - closePrice;
                    double changePercent = (closePrice != 0) ? (change / closePrice) * 100 : 0;

                    bool isPositive = change >= 0;


                    return  InkWell(
                      onTap: () { controller.onViewTapped(index);},
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding:EdgeInsets.only(left:   25.px,right:   25.px,top: index == 0 ? 0 : 12.px,bottom: 12.px),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,  // Keep column size minimal
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Column(
                                  spacing: 5.px,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      controller.dataList[index].instrumentName.toString(),
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.px,
                                        color: ColorConstants.primaryText,
                                      ),
                                    ),
                                    Text(
                                    controller.dataList[index].exchange.toString(),
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.px,
                                        color: ColorConstants.subText,
                                      ),
                                    )
                                    ,
                                  ],
                                ),
                                Column(crossAxisAlignment: CrossAxisAlignment.end,
                                  spacing: 5.px,
                                  children: [
                                    Text(
                                      lastPrice.toStringAsFixed(2),
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14.px,
                                        color: isPositive ? Colors.green : Colors.red,
                                      ),
                                    ),
                                    Text(
                                      "${change >= 0 ? "+" : ""}${change.toStringAsFixed(2)} (${changePercent.toStringAsFixed(2)}%)",
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.px,
                                        color: ColorConstants.subText,
                                      ),
                                    ),
                                  ],
                                )



                              ],
                            ),
                          ),
                          UIKit.commonDivider(thickness: 1.px,endIndent: 0,indent: 0)

                        ],
                      ),
                    );
                  },
                ),

              ),
            ],)
            , ),
        ),
      );
    });

}


  Widget shimmerMarketWatchItem() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25.px, vertical: 12.px),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left Column (Instrument & Exchange)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 14.px,
                      width: 100.px,
                      color: Colors.white,
                    ),
                    SizedBox(height: 5.px),
                    Container(
                      height: 14.px,
                      width: 60.px,
                      color: Colors.white,
                    ),
                  ],
                ),

                // Right Column (Price & Change)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      height: 14.px,
                      width: 50.px,
                      color: Colors.white,
                    ),
                    SizedBox(height: 5.px),
                    Container(
                      height: 14.px,
                      width: 70.px,
                      color: Colors.white,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 12.px),
            Divider(thickness: 1.px),
          ],
        ),
      ),
    );
  }
}
