import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/Constants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../controllers/registration_successful_controller.dart';

class RegistrationSuccessfulView
    extends GetView<RegistrationSuccessfulController> {
  const RegistrationSuccessfulView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.background,
      body:  SafeArea(
          child:  Obx(()
          {
            controller.count.value;
          
            return Padding(
              padding:  EdgeInsets.all(16.px),
              child: Column(

                children: [
                  Expanded(
                    child: Center( // This will center the Column
                      child: Column(
                        spacing: 25.px,
                        mainAxisSize: MainAxisSize.min,
                        // Ensures Column only takes necessary space
                        children: [
                          Image.asset(
                            ImageConstants.requestSubmitted,
                            fit: BoxFit.fill,
                            height: 110.px,
                            width: 110.px,
                          ),

                          Text(
                            "Request submitted..!",
                            style: Theme
                                .of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700,
                                fontSize: 24.px,
                                color: ColorConstants.text),
                          ),

                        ],
                      ),
                    ),
                  ),

                  Padding(
                      padding: EdgeInsets.only(bottom: 16.px),
                      child: Column(
                        spacing: 12.px,
                        children: [
                      Container(
                        decoration: BoxDecoration(color:  ColorConstants.cardBack,borderRadius: BorderRadius.circular(4)),
                        width: double.infinity,

                        child: Padding(
                          padding:  EdgeInsets.all(8.px),
                          child: Text(
                          "Your request has been successfully submitted!\nOur team is reviewing it and will contact you shortly.\nThank you for reaching out!",
                          style: Theme
                              .of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w500,
                              fontSize: 12.px,
                              color: ColorConstants.subText),
                                            ),
                        ),
                      ),
                          UIKit.commonEB(context, text: "LOGIN",
                             onPressed: () => Get.offAllNamed(Routes.LOGIN)


                          ),
                        ],
                      ))
                ],
              ),
            ); })
      ),
    );
  }
}
