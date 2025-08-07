import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/ModalProgress.dart';
import '../../../../Utility/UIKit.dart';
import '../controllers/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx((){
      controller.count.value;

      return Scaffold(
        appBar: UIKit.commonAppBarView(title: "Notification",backgroundColor: ColorConstants.background,isBack: true,bellColor: Colors.blue[900],isNotificationDot: false ,isNotificationHigh : true ),
        backgroundColor: ColorConstants.background,
        body: ModalProgress(
          isLoader: false,
          inAsyncCall: true, child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return  Padding(
                    padding:  EdgeInsets.only(bottom: 16.px),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.px),
                          child: Text(
                            "Toady, 21 May 2025",
                            style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.px,
                              color: ColorConstants.primaryText,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all( 16.px),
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
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 40.px,
                                          width: 40.px,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Color(0xffABABAB).withAlpha((0.15 * 255).toInt()),
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              ImageConstants.icNotificationHigh,
                                              width: 20.px,
                                              height: 20.px,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10.px), // Spacing between icon and text
                                        Expanded( // Wrap Column inside Expanded to allow text to wrap
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Special Offer:",
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 11.px,
                                                  color: ColorConstants.primary,
                                                ),
                                              ),
                                              Text(
                                                "Limited-Time Deal! Get exclusive discounts on trading fees. Grab it before it’s gone!",
                                                maxLines: 2,
                                                softWrap: true,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 13.px,
                                                  color: ColorConstants.text,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text(
                                          "10:29 am",
                                          maxLines: 2,
                                          softWrap: true,
                                          overflow: TextOverflow.ellipsis,
                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 10.px,
                                            color: ColorConstants.text,
                                          ),
                                        )
                                      ],
                                    )



                                  ],
                                ),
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
          ],)
          , ),
      );
    });

  }
  Widget cardView({required int index, required BuildContext context}) =>
      SizedBox(
        width: 170.px,
        child: Padding(
          padding: EdgeInsets.only(left: index == 0 ? 16 : 8),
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
                    "Nifty 50",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.px,
                      color: ColorConstants.primaryText,
                    ),
                  ),
                  Text(
                    "18,854.45",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 16.px,
                      color: Colors.red,
                    ),
                  ),
                  Text(
                    "-2.40 (0.01%)",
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
      );


}