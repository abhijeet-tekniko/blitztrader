import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/Constants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Validator.dart';
import '../controllers/verification_controller.dart';

class VerificationView extends GetView<VerificationController> {
  const VerificationView({super.key});
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      resizeToAvoidBottomInset: false, // Prevents UI from shifting

      backgroundColor: ColorConstants.background,
      body:  SafeArea(
          child:  Padding(
            padding:  EdgeInsets.only(top: 60.px,left: 25.px,right: 25.px,bottom: 16.px),
            child:

            Obx(()
            {
              controller.count.value;

              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distributes space
                children: [
                  Expanded(  // Prevents ListView from expanding infinitely
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        Text(
                          "Verification",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 30.px,
                              color: ColorConstants.text),
                        ),
                        SizedBox(height: 25.px,),
                        Text(
                          "Enter the 4 digit code that you received on your register email address. ",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.px,
                              color: ColorConstants.subText),
                        ),
                        SizedBox(height: 40.px),
                        UIKit.otpView(length: 4,
                            controller: controller.otpTF,
                            enablePinAutofill: true,
                            autoFocus: true,
                        borderRadius: 4.px,
                        mainAxisAlignment: MainAxisAlignment.start),

                        SizedBox(height: 25.px),

                        UIKit.commonEB(
                          context,
                          text: "VERIFIED",
                          showProgressBar: controller.submitButtonValue.value,
                          onPressed: controller.submitButtonValue.value
                              ? () {}
                              : () => controller.clickOnSubmit(),
                        ),

                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 16.px),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Column(
                        spacing: 12.px,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min, // Avoid unnecessary height
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                ImageConstants.appIcon,
                                fit: BoxFit.contain,
                                height: 25.px,
                                width: 25.px,
                              ),
                              SizedBox(width: 4.px),
                              Text(
                                Constants.appName,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.px,
                                    color: ColorConstants.text),
                              )
                            ],
                          ),
                          Text(
                            "NSE & BSE - SEBI Registration no.: INZ000074933 |\n"
                                "MCX - SEBI Registration no.: INZ000075493 |\n"
                                "CDSL - SEBI Registration no. : IN-DP-5464-2018 ",
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 10.px,
                                color: ColorConstants.subText),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );


            }),
          )
      ),
    );

  }
}
