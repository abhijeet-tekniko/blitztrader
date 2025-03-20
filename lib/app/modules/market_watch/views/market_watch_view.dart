import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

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
      controller.count.value;

      return WillPopScope(
        onWillPop: () => controller.onWillPop(),
        child: Scaffold(
          appBar: UIKit.commonAppBarView(title: "Market watch" ,backgroundColor: ColorConstants.background,isSearch: true, onChanged:  controller.handleTextChange),
          backgroundColor: ColorConstants.background,
          body: ModalProgress(inAsyncCall: true, child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child:
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: 20,
                  itemBuilder: (context, index) {

                    return  InkWell(
                      onTap: () { Get.toNamed(Routes.INSIDE_STOCK);},
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding:   EdgeInsets.only(left:   25.px,right:   25.px,top: index == 0 ? 0 : 12.px,bottom: 12.px),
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
                                      "NIFTY 30JAN25 FUT ",
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.px,
                                        color: ColorConstants.primaryText,
                                      ),
                                    ),
                                    Text(
                                      "NSE",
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
                                      "2381.40",
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14.px,
                                        color: ColorConstants.error,
                                      ),
                                    ),
                                    Text(
                                      "+1.56 ( -12.46%)",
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

}}
