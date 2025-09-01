/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../controllers/home_controller.dart';
import 'CustomTextField.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.px, vertical: 60.px),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Login",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 30.px,
                ),
              ),
              SizedBox(height: 40.px),

              // User ID TextField
              CustomTextField(
                heading: "User ID",
                hintText: "Enter user ID",
                controller: controller.userIdController,
                errorText: controller.userIdError,
                onChanged: controller.validateUserId,
              ),
              SizedBox(height: 20.px),

              // Password TextField
              CustomTextField(
                heading: "Password",
                hintText: "Enter password",
                controller: controller.passwordController,
                errorText: controller.passwordError,
                obscureText: true,
                onChanged: controller.validatePassword,
              ),
              SizedBox(height: 30.px),

              // Login Button
              ElevatedButton(
                onPressed: controller.onLogin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize: Size(double.infinity, 45.px),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.px),
                  ),
                ),
                child: Text(
                  "LOGIN",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.px,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/

import 'package:blitz_trader/Utility/ImageConstants.dart';
import 'package:blitz_trader/Utility/ModalProgress.dart';
import 'package:blitz_trader/Utility/UIKit.dart';
import 'package:blitz_trader/Utility/Utils.dart';
 import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
 import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../Utility/ColorConstants.dart';
import '../../../../main.dart';
import '../../strategies/controllers/strategies_controller.dart';
import '../controllers/home_controller.dart';


class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut<HomeController>(() => HomeController());

    return Obx((){
      controller.count.value;
       return WillPopScope(
        onWillPop: () => controller.onWillPop(),
        child: Scaffold(
          appBar: UIKit.commonAppBarView(title: "Dashboard",backgroundColor: ColorConstants.background),
          backgroundColor: ColorConstants.background,
           body: ModalProgress(
             isLoader: false,
             inAsyncCall: true,
             child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
              Expanded(
                child: ListView(
                  children: [
                    Padding(
                     padding:  EdgeInsets.symmetric(horizontal: 16.px),
                     child: Text(
                       "Markets Today",
                       style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                         fontWeight: FontWeight.w700,
                         fontSize: 16.px,
                         color: ColorConstants.primaryText,
                       ),
                     ),
                   ),
                    SizedBox(height: 10.px,),
                    SizedBox(
                     height: 90.px,
                     child: ListView.builder(
                       itemCount: controller.isLoading.value ? 5 : controller.dataList.length,
                       scrollDirection: Axis.horizontal,
                       itemBuilder: (context, index) {
                         return GestureDetector(
                           onTap:() => {},
                           child: controller.isLoading.value
                               ? shimmerCardView(index: index)
                               : cardView(index: index, context: context),
                         );
                       },
                     ),
                   ),
                    if (controller.dataList.isNotEmpty)
                      SizedBox(height: 10.px,),
                      Padding(
                       padding:  EdgeInsets.symmetric(horizontal: 16.px,vertical: 10.px),
                       child: Text(
                         "Summary",
                         style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                           fontWeight: FontWeight.w700,
                           fontSize: 16.px,
                           color: ColorConstants.primaryText,
                         ),
                       ),
                     ),
                     Padding(
                       padding:  EdgeInsets.symmetric(horizontal: 16.px),
                       child: Container(
                         decoration: BoxDecoration(
                           color: ColorConstants.background,
                             borderRadius: BorderRadius.all(Radius.circular(4.px)),

                             boxShadow: [
                               BoxShadow(
                                 color: Colors.black.withAlpha((0.05 * 255).toInt()), // Shadow color with opacity
                                 blurRadius: 20, // Softness of the shadow
                                 spreadRadius: 1, // How much the shadow spreads
                                 offset: Offset(3, 3), // Position of the shadow (X, Y)
                               )
                             ]
                         ),
                         child: Container(
                           width: double.infinity,
                           decoration: BoxDecoration(
                             gradient: LinearGradient(
                               colors: [
                                 ColorConstants.background.withAlpha((0.15 * 255).toInt()), // 15% opacity
                                 Color(0xff9AD9CD).withAlpha((0.15 * 255).toInt()), // 15% opacity
                               ],
                               begin: Alignment.bottomCenter,  // Start point
                               end: Alignment.topRight, // End point
                             ),
                             borderRadius: BorderRadius.all(Radius.circular(4.px)),

                           ),

                           child: Padding(

                             padding:  EdgeInsets.all( 20),
                             child: Column(
                                mainAxisSize: MainAxisSize.max,  // Keep column size minimal
                               mainAxisAlignment: MainAxisAlignment.center,
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                  Text(
                                   "Today’s Profit",
                                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                     fontWeight: FontWeight.w500,
                                     fontSize: 13.px,
                                     color: ColorConstants.subText,
                                   ),
                                 ),
                                 Text(
                                   'RS. ${controller.isSummary.value ?controller.dashboardData.value?.data?.totalProfitAndLoss ?? 0 : "****"}',
                                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                     fontWeight: FontWeight.w700,
                                     fontSize: 16.px,
                                     color: ((double.tryParse(controller.dashboardData.value?.data?.totalProfitAndLoss ?? "0") ?? 0) >= 0)
                                         ? Colors.green
                                         : Colors.red,
                                   ),
                                 ),
                                 SizedBox(height: 15.px,),
                                 Row(spacing: 12.px,
                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                   children: [
                                     Expanded(
                                       child: SingleChildScrollView(
                                         scrollDirection: Axis.horizontal,
                                         child: Row(spacing: 16.px,
                                           children: [
                                             Column(crossAxisAlignment: CrossAxisAlignment.start,
                                               children: [
                                                 Text(
                                                   "Opening Balance",
                                                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                     fontWeight: FontWeight.w500,
                                                     fontSize: 13.px,
                                                     color: ColorConstants.subText,
                                                   ),
                                                 ),
                                                 Text(
                                                   'RS. ${controller.isSummary.value ?controller.dashboardData.value?.data?.openingBalance ?? 0 : "****"}',
                                                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                     fontWeight: FontWeight.w700,
                                                     fontSize: 12.px,
                                                     color: ColorConstants.primaryText,
                                                   ),
                                                 ),
                                               ],
                                             ), Column(crossAxisAlignment: CrossAxisAlignment.start,
                                               children: [
                                                 Text(
                                                   "Used margin",
                                                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                     fontWeight: FontWeight.w500,
                                                     fontSize: 13.px,
                                                     color: ColorConstants.subText,
                                                   ),
                                                 ),
                                                 Text(
                                                   'RS. ${controller.isSummary.value ? controller.dashboardData.value?.data?.usedMargin ?? 0 : "****"}',
                                                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                     fontWeight: FontWeight.w700,
                                                     fontSize: 12.px,
                                                     color: ColorConstants.primaryText,
                                                   ),
                                                 ),
                                               ],
                                             ),
                                             Column(crossAxisAlignment: CrossAxisAlignment.start,
                                               children: [
                                                 Text(
                                                   "Available Margin",
                                                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                     fontWeight: FontWeight.w500,
                                                     fontSize: 13.px,
                                                     color: ColorConstants.subText,
                                                   ),
                                                 ),
                                                 Text(
                                                   'RS. ${controller.isSummary.value ?controller.dashboardData.value?.data?.availableMargin ?? 0 : "****"}',
                                                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                     fontWeight: FontWeight.w700,
                                                     fontSize: 12.px,
                                                     color: ColorConstants.primaryText,
                                                   ),
                                                 ),


                                               ],
                                             ),
                                           ],
                                         ),
                                       ),
                                     ),
                                     GestureDetector(
                                       onTap: (){controller.isSummary.value = !controller.isSummary.value;},
                                       child: Image.asset(
                                       !controller.isSummary.value ? ImageConstants.openEye:"assets/icons/eye.png",
                                         height: 20.px,
                                         color: Colors.grey.shade600,
                                         width: 20.px,
                                       ),
                                     ),
                                   ],
                                 ),
                               ],
                             ),
                           ),
                         ),
                       ),
                     ),
                     /// Banner View
                     Padding(
                       padding: EdgeInsets.all( 16.px),
                       child: bannerView(),
                     ),
                   Column(
                     spacing: 10.px,
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Padding(
                         padding:  EdgeInsets.symmetric(horizontal: 16.px),

                         child: Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Text(
                               "Live Strategies",
                               style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                                 fontWeight: FontWeight.w700,
                                 fontSize: 16.px,
                                 color: ColorConstants.primaryText,
                               ),
                             ),
                             GestureDetector(
                               onTap: (){
                                 selectedStrategyTab = 0;
                                 selectedPage.value = 2;},
                               child: Text(
                                 "View all",
                                 style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                   fontWeight: FontWeight.w700,
                                   fontSize: 12.px,
                                   color: ColorConstants.subText,
                                 ),
                               ),
                             ),
                           ],
                         ),
                       ),
                       if (!controller.isTopStrategiesLoading.value && controller.userLiveStrategy.isEmpty)
                       Padding(
                         padding:  EdgeInsets.symmetric(horizontal: 16.px),
                         child: Row(
                           spacing: 10.px,
                           crossAxisAlignment: CrossAxisAlignment.center,
                           children: [
                             Image.asset(
                               fit: BoxFit.cover,
                               ImageConstants.noDataFound,
                               height: 65.px,
                               width: 65.px,
                             ),
                             Column(
                               spacing: 10.px,
                               children: [
                                 Text(
                                   "No any live strategies",
                                   style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                                     fontWeight: FontWeight.w600,
                                     fontSize: 15.px,
                                     color: ColorConstants.subText,
                                   ),
                                 ),
                                 GestureDetector(
                                   onTap: (){
                                     selectedStrategyTab = 0;
                                     selectedPage.value = 2;},
                                   child: DottedBorder(
                                     color: ColorConstants.primary,
                                     strokeWidth: 1.5,
                                     dashPattern: [4, 3], // 6px dash, 3px gap
                                     borderType: BorderType.RRect, // Rounded rectangle
                                     radius: Radius.circular(4),
                                     child: Padding(
                                       padding:  EdgeInsets.only(left: 50.px,right: 50.px,top: 2.px,bottom: 2.px),
                                       child: Row(
                                         spacing: 6.px,
                                         children: [
                                           Image.asset(
                                             colorBlendMode: BlendMode.srcIn, // Blend mode for tinting
                                             color: ColorConstants.primary,
                                             ImageConstants.plusCircle,
                                             height: 14.px,
                                             width: 14.px,
                                           ),
                                           Text(
                                             "Add",
                                             style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                                               fontWeight: FontWeight.w500,
                                               fontSize: 12.px,
                                               color: ColorConstants.primary,
                                             ),
                                           ),

                                         ],
                                       ),
                                     ),
                                   ),
                                 ),
                               ],
                             ),
                           ],
                         ),
                       ),
                        if(controller.isUserStrategiesLoading.value)
                        SizedBox(
                         height: 80.px,
                         child: ListView.builder(
                           itemCount: controller.isUserStrategiesLoading.value ?5:controller.userLiveStrategy.length,
                           scrollDirection: Axis.horizontal,
                           itemBuilder: (context, index) {
                             return GestureDetector(
                               onTap:() => {},
                               child:
                               liveStrategiesCardShimmer(index: index, length: controller.userLiveStrategy.length)
                             );
                           },
                         ),
                       ),

                       if(!controller.isUserStrategiesLoading.value &&  controller.userLiveStrategy.isNotEmpty)
                       SizedBox(
                         height: 80.px,
                         child: ListView.builder(
                           itemCount: controller.isUserStrategiesLoading.value ?5:controller.userLiveStrategy.length,
                           scrollDirection: Axis.horizontal,
                           itemBuilder: (context, index) {
                             return GestureDetector(
                               onTap:() => {},
                               child:
                                liveStrategiesCard(index: index, context: context,length : controller.userLiveStrategy.length),
                             );
                           },
                         ),
                       ),

                     ],
                   ),
                   Container(
                     color: Color(0xfff6f6f7),
                     child:
                     Padding(
                       padding:  EdgeInsets.symmetric(vertical: 25.px,horizontal: 25.px),
                       child: Column(
                         spacing: 10.px,
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                           Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               Text(
                                 "Top Master Strategies",
                                 style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                                   fontWeight: FontWeight.w700,
                                   fontSize: 16.px,
                                   color: ColorConstants.primaryText,
                                 ),
                               ),
                               GestureDetector(
                                 onTap: (){
                                   selectedStrategyTab = 1;
                                   selectedPage.value = 2;},

                                 child: Text(
                                   "Show all",
                                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                     fontWeight: FontWeight.w700,
                                     fontSize: 12.px,
                                     color: ColorConstants.subText,
                                   ),
                                 ),
                               ),
                             ],
                           ),

                           ListView.builder(
                             shrinkWrap: true,
                             physics: NeverScrollableScrollPhysics(),
                             itemCount:controller.isTopStrategiesLoading.value ?5: controller.topStrategies.length,
                             itemBuilder: (context, index) {
                               if (controller.isTopStrategiesLoading.value) {
                                 return shimmerTopMasterStrategiesCard(); // Show shimmer
                               }
                               final data = controller.topStrategies[index]; // Only access when data is ready
                               return GestureDetector(
                                 onTap: (){
                                      controller.onStrategyTapped(data.strategyName);
                                    },
                                 child: Padding(
                                   padding:  EdgeInsets.only(bottom: 16.px),
                                   child: Container(
                                     decoration: BoxDecoration(
                                         color: ColorConstants.background,
                                         borderRadius: BorderRadius.all(Radius.circular(4.px)),

                                         boxShadow: [
                                           BoxShadow(
                                             color: Colors.black.withAlpha((0.05 * 255).toInt()), // Shadow color with opacity
                                             blurRadius: 20, // Softness of the shadow
                                             spreadRadius: 1, // How much the shadow spreads
                                             offset: Offset(3, 3), // Position of the shadow (X, Y)
                                           )
                                         ]
                                     ),
                                     child: Container(
                                       width: double.infinity,
                                       decoration: BoxDecoration(
                                         gradient: LinearGradient(
                                           colors: [
                                             ColorConstants.background.withAlpha((0.15 * 255).toInt()), // 15% opacity
                                             Color(0xff9AD9CD).withAlpha((0.15 * 255).toInt()), // 15% opacity
                                           ],
                                           begin: Alignment.bottomCenter,  // Start point
                                           end: Alignment.topRight, // End point
                                         ),
                                         borderRadius: BorderRadius.all(Radius.circular(4.px)),

                                       ),

                                       child: Padding(

                                         padding:  EdgeInsets.all( 20),
                                         child: Column(
                                           mainAxisSize: MainAxisSize.max,  // Keep column size minimal
                                           mainAxisAlignment: MainAxisAlignment.center,
                                           crossAxisAlignment: CrossAxisAlignment.start,
                                           children: [
                                             Row(
                                               spacing: 10.px,
                                               children: [
                                                 Container(
                                                   height: 40.px,
                                                   width: 40.px,
                                                   decoration: BoxDecoration(
                                                     shape: BoxShape.circle,
                                                     color: ColorConstants.primary.withAlpha((0.15 * 255).toInt()),
                                                   ),
                                                   child: Center(
                                                     child: Text(
                                                       controller.getFirstCharacters(data.strategyName!),
                                                       style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                                                         fontWeight: FontWeight.w600,
                                                         fontSize: 14.px,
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

                                             SizedBox(height: 15.px,),
                                             SingleChildScrollView(
                                               scrollDirection: Axis.horizontal,
                                               child: Row(spacing: 16.px,
                                                 crossAxisAlignment: CrossAxisAlignment.start,
                                                 children: [

                                                   Column(crossAxisAlignment: CrossAxisAlignment.start,
                                                     spacing: 4.px,
                                                     children: [
                                                       Text(
                                                         "Strategy type",
                                                         style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                           fontWeight: FontWeight.w500,
                                                           fontSize: 13.px,
                                                           color: ColorConstants.subText,
                                                         ),
                                                       ),
                                                       Text(
                                                         data.strategyType!,
                                                         style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                           fontWeight: FontWeight.w700,
                                                           fontSize: 12.px,
                                                           color: ColorConstants.primaryText,
                                                         ),
                                                       ),
                                                     ],
                                                   ), Column(crossAxisAlignment: CrossAxisAlignment.start,
                                                     spacing: 4.px,
                                                     children: [
                                                       Text(
                                                         "Minimum capital",
                                                         style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                           fontWeight: FontWeight.w500,
                                                           fontSize: 13.px,
                                                           color: ColorConstants.subText,
                                                         ),
                                                       ),
                                                       Text(
                                                         data.minimumAmount!.toString(),
                                                         style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                           fontWeight: FontWeight.w700,
                                                           fontSize: 12.px,
                                                           color: ColorConstants.primaryText,
                                                         ),
                                                       ),
                                                     ],
                                                   ),
                                                   Column(crossAxisAlignment: CrossAxisAlignment.start,
                                                     spacing: 4.px,
                                                     children: [
                                                       Text(
                                                         "Asset class",
                                                         style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                           fontWeight: FontWeight.w500,
                                                           fontSize: 13.px,
                                                           color: ColorConstants.subText,
                                                         ),
                                                       ),
                                                       Text(
                                                         data.assetClass!,
                                                         style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                           fontWeight: FontWeight.w700,
                                                           fontSize: 12.px,
                                                           color: ColorConstants.primaryText,
                                                         ),
                                                       ),
                                                     ],
                                                   ),
                                                   Column(crossAxisAlignment: CrossAxisAlignment.start,
                                                     spacing: 4.px,
                                                     children: [
                                                       Text(
                                                         "Risk level",
                                                         style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                           fontWeight: FontWeight.w500,
                                                           fontSize: 13.px,
                                                           color: ColorConstants.subText,
                                                         ),
                                                       ),
                                                       Container(
                                                         decoration: BoxDecoration(
                                                             borderRadius: BorderRadius.all(Radius.circular(20.px)),

                                                             color:controller.getRiskColor(data.riskLevel).withAlpha((0.10 * 255).toInt())
                                                         ),
                                                         child: Padding(
                                                           padding:  EdgeInsets.symmetric(horizontal: 8.px,vertical: 4.px),
                                                           child: Text(
                                                             data.riskLevel!,
                                                             style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                               fontWeight: FontWeight.w700,
                                                               fontSize: 12.px,
                                                               color: controller.getRiskColor(data.riskLevel),
                                                             ),
                                                           ),
                                                         ),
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
                                   ),
                                 ),
                               );
                             },
                           ),
                         ],
                       ),
                     ),
                   )
                  ],
                ),
              ),
           ],), ),
        ),
      );
    });
  }

  Widget cardView({required int index, required BuildContext context}) {
    final instrument = controller.dataList[index];

    double lastPrice = instrument.lastPrice ?? 0;
    double closePrice = instrument.closePrice ?? 0;

    double change = lastPrice - closePrice;
    double changePercent = (closePrice != 0) ? (change / closePrice) * 100 : 0;

    bool isPositive = change >= 0;


    return Row(
      children: [
        if(index == 0)
          SizedBox(width: 20.px,),
        SizedBox(
          width: 190.px,
          child: Padding(
            padding: EdgeInsets.only(
              right: 12.px,
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    ColorConstants.bGF.withAlpha((0.15 * 255).toInt()), // 15% opacity
                    Color(0xff9AD9CD).withAlpha((0.15 * 255).toInt()), // 15% opacity
                  ],
                  begin: Alignment.bottomCenter,  // Start point
                  end: Alignment.topRight, // End point
                ),
                border: Border.all(
                  color: ColorConstants.bolder,  // Border color
                  width: 1.0,          // Border width
                ),
                borderRadius: BorderRadius.all(Radius.circular(8.px)),
              ),
              child: Padding(
                padding:  EdgeInsets.only(left: 20),
                child: Column(
                  spacing: 5.px,
                  mainAxisSize: MainAxisSize.max,  // Keep column size minimal
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.dataList[index].instrumentName ?? "",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.px,
                        color: ColorConstants.primaryText,
                      ),
                    ),
                    Text(
                      lastPrice.toStringAsFixed(2),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 17.px,
                        color: isPositive ? Colors.green : Colors.red,
                      ),
                    ),
                    Text(
                      "${change >= 0 ? "+" : ""}${change.toStringAsFixed(2)} (${changePercent.toStringAsFixed(2)}%)",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 14.px,
                        color: ColorConstants.text,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ),
        ),
        if(index == controller.dataList.length - 1)
          SizedBox(width: 20.px,)
      ],
    );

  }

  Widget shimmerCardView({required int index}) {
    return SizedBox(
      width: 190.px,
      child: Padding(
        padding: EdgeInsets.only(left: index == 0 ? 16 : 8),
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: ColorConstants.bolder,
                width: 1.0,
              ),
              borderRadius: BorderRadius.all(Radius.circular(8.px)),
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 20, top: 12, bottom: 12),
              child: Column(
                spacing: 10.px,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 12.px,
                    width: 100.px,
                    color: Colors.white,
                  ),
                  Container(
                    height: 16.px,
                    width: 60.px,
                    color: Colors.white,
                  ),
                  Container(
                    height: 14.px,
                    width: 90.px,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget liveStrategiesCard({required int index, required BuildContext context , required int length}) {
    var data = controller.userLiveStrategy[index];
    return Padding(
      padding: EdgeInsets.only(
        left: index == 0 ? 16 : 8,
        right: index == (length - 1) ? 16 : 0,
        bottom: 16.px,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: ColorConstants.background,
          borderRadius: BorderRadius.all(Radius.circular(8.px)),
          border: Border.all(
            color: ColorConstants.bolder,
            width: 1.px,
          ),
        ),
        padding: EdgeInsets.all(8.px),
        child: Row(
          mainAxisSize: MainAxisSize.min, // 👈 important for wrapping
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 35.px,
              width: 35.px,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorConstants.primary.withAlpha((0.15 * 255).toInt()),
              ),
              child: Center(
                child: Text(
                  controller.getFirstCharacters(data.name!),
                  style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14.px,
                    color: ColorConstants.primaryText,
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.px),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text(
                  data.name!,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 12.px,
                    color: ColorConstants.primaryText,
                  ),
                ),
                SizedBox(height: 2.px),
                Row(
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(minWidth: 55.px),
                      child: Text(
                        ((double.tryParse(data.realizedMTM ?? "0") ?? 0) +
                            (double.tryParse(data.unRealizedMTM ?? "0") ?? 0))
                            .toString(),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 12.px,
                          color: double.tryParse(
                              ((double.tryParse(data.realizedMTM ?? "0") ?? 0) +
                                  (double.tryParse(data.unRealizedMTM ?? "0") ?? 0))
                                  .toString())! >=
                              0
                              ? ColorConstants.green
                              : ColorConstants.error,
                        ),
                      ),
                    ),

                    SizedBox(width: 8.px),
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
          ],
        ),
      ),
    );

  }

  Widget liveStrategiesCardShimmer({required int index, required int length}) {

    return Padding(
      padding: EdgeInsets.only(
        left: index == 0 ? 16 : 8,
        right: index == (length - 1) ? 16 : 0,
        bottom: 16.px,
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          decoration: BoxDecoration(
             borderRadius: BorderRadius.circular(8.px),
            border: Border.all(color: ColorConstants.bolder, width: 1.px),
          ),
          padding: EdgeInsets.all(8.px),
          child: Row(
             children: [
              Container(
                height: 35.px,
                width: 35.px,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade400,
                ),
              ),
              SizedBox(width: 8.px),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 12.px,
                    width: 80.px,
                    color: Colors.grey.shade400,
                  ),
                  SizedBox(height: 6.px),
                  Row(
                    children: [
                      Container(
                        height: 12.px,
                        width: 40.px,
                        color: Colors.grey.shade400,
                      ),
                      SizedBox(width: 8.px),
                      Row(
                        children: List.generate(5, (i) {
                          return Container(
                            margin: EdgeInsets.only(left: i == 0 ? 0 : 2.px),
                            width: 14.px,
                            height: 8.px,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(1.px),
                              color: Colors.grey.shade400,
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget shimmerTopMasterStrategiesCard() {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.px),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(width: 1,color:
            ColorConstants.bolder,
            ),
            borderRadius: BorderRadius.all(Radius.circular(8.px)),
          ),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      height: 40.px,
                      width: 40.px,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(width: 10.px),
                    Container(
                      width: 100.px,
                      height: 16.px,
                      color: Colors.grey,
                    ),
                  ],
                ),
                SizedBox(height: 15.px),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(4, (_) {
                      return Padding(
                        padding: EdgeInsets.only(right: 16.px),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 80.px,
                              height: 12.px,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 4.px),
                            Container(
                              width: 60.px,
                              height: 14.px,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget bannerView() => Obx(() {
    controller.count.value;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: .01.px, vertical: .01.px),
      child: GestureDetector(
        onTap: () => {},
        child: UIKit.commonBannerView(
          onTap: (){},
          controller: controller.pageController,
          imageList: controller.bannerDataModel.value?.data ?? [],
          // onPageChanged: (index, reason) {
          //   /* controller.pageController.animateToPage(index,
          //   duration: const Duration(milliseconds: 200),
          //   curve: Curves.linear);*/
          // },
          autoPlay: true,
          isIndicator: true,
          indicatorHeight: 3.px,
          indicatorInactiveColor: ColorConstants.subText.withOpacity(0.4),
          padding: EdgeInsets.symmetric(horizontal: 2.px),
          borderRadius: 4.px,
          height: 100.px,
          errorImage: "assets/banners/banner1_img.png"
        ),
      ),
    );
  });

}
