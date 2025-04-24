import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/ModalProgress.dart';
import '../../../../Utility/UIKit.dart';
import '../../../routes/app_pages.dart';
import '../controllers/add_market_watch_controller.dart';

class AddMarketWatchView extends GetView<AddMarketWatchController> {
  const AddMarketWatchView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.lazyPut<AddMarketWatchController>(() => AddMarketWatchController());

    return Obx((){

      return WillPopScope(
        onWillPop: () => controller.onWillPop(),
        child: Scaffold(
          resizeToAvoidBottomInset: false, // Prevents UI from shifting

          appBar:PreferredSize(
            preferredSize: Size(double.infinity, 70.px),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: ColorConstants.tfFillColor,
                      boxShadow: [
                        BoxShadow(
                          color: ColorConstants.primary.withAlpha((0.05 * 255).toInt()),
                          blurRadius: 10,
                          spreadRadius: 2,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.px, vertical: 10.px),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () => Get.back(),
                                child: Icon(
                                  Icons.arrow_back_ios,
                                  size: 16.0,
                                  color: Colors.black, // Adjust color if needed
                                ),
                              ),
                              Expanded(
                                child: TextField(
                                  onChanged: controller.handleTextChange,
                                  style: Theme.of(Get.context!)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: ColorConstants.tfFillColor,
                                    hintText: "Search instruments...",
                                    hintStyle: Theme.of(Get.context!)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(fontSize: 15.px, color: ColorConstants.subText),
                                    contentPadding: EdgeInsets.symmetric(vertical: 10.px, horizontal: 10.px),
                                    border: InputBorder.none, // Removes underline
                                    enabledBorder: InputBorder.none, // Removes underline when not focused
                                    focusedBorder: InputBorder.none, // Removes underline when focused
                                  ),
                                ),
                              ),
                              UIKit.textButton(
                                context,
                                onPressed: () => controller.selectedIds.clear(),
                                text: "clear",
                              )
                            ],
                          ),

                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),



          backgroundColor: ColorConstants.background,
          body: ModalProgress(inAsyncCall: true ,isLoader: controller.isLoading.value, child: Padding(
            padding: EdgeInsets.only(top: 12.px),
            child: Stack(
               alignment: Alignment.bottomCenter,
              children: [
                ListView.builder(
                  itemCount: controller.dataList.length,
                  itemBuilder: (context, index) {

                    return  InkWell(
                      onTap: () { Get.toNamed(Routes.INSIDE_STOCK);},
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding:   EdgeInsets.only(left:25.px,right:   25.px,top: index == 0 ? 0 : 12.px,bottom: 12.px),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,  // Keep column size minimal
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  spacing: 12.px,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                        color: ColorConstants.primary.withAlpha((0.10 * 255).toInt()),
                                      ),
                                      padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                      child: Text(
                                        controller.dataList[index].exchange ?? "",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.px,
                                          color: ColorConstants.primary,
                                        ),
                                      ),
                                    ),
                                    Column(
                                      spacing: 5.px,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.dataList[index].instrumentName ?? "",
                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.px,
                                            color: ColorConstants.primaryText,
                                          ),
                                        ),
                                        Text(
                                          controller.dataList[index].exchangeSegment ?? "",
                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.px,
                                            color: ColorConstants.subText,
                                          ),
                                        )
                                        ,
                                      ],
                                    ),
                                  ],
                                ),
                                InkWell(
                                  onTap: (){controller.onSelect(index);},
                                  child: Container(
                                    height: 24.px,
                                    width: 24.px,
                                    decoration: BoxDecoration(
                                      border: Border.all(width: 2.px,color: ColorConstants.primary),
                                      borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                    ),

                                    child: Center(
                                      child: Icon(
                                        controller.selectedIds.contains(controller.dataList[index].instrumentId)
                                            ? Icons.check // Change icon when selected
                                            : Icons.add,
                                        size: 18.0,
                                        color: ColorConstants.primary, // Adjust color if needed
                                      )
                                    ),
                                  ),
                                ),



                              ],
                            ),
                          ),
                          UIKit.commonDivider(thickness: 1.px,endIndent: 0,indent: 0)

                        ],
                      ),
                    );
                  },
                ),
                Padding(
                  padding:  EdgeInsets.all(18.px),
                  child: UIKit.commonEB(
                    context,
                    buttonFontSize: 18.px,
                    text: "Add",
                    showProgressBar: controller.submitButtonValue.value,
                    onPressed: controller.submitButtonValue.value
                        ? () {}
                        : () => controller.clickOnSubmit(),
                  ),
                )
              ],),
          )
            , ),
        ),
      );
    });

  }
}
