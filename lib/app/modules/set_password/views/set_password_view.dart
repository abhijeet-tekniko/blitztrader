import 'package:blitz_trader/Utility/ColorConstants.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/Constants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Validator.dart';
import '../../home/views/CustomTextField.dart';
import '../controllers/set_password_controller.dart';

class SetPasswordView extends GetView<SetPasswordController> {
  const SetPasswordView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // Prevents UI from shifting

      backgroundColor: ColorConstants.background,
      body:  SafeArea(
          child:  Padding(
            padding:  EdgeInsets.only(top: 60.px,left: 25.px,right: 25.px,bottom: 16.px),
            child:

            Obx(()
            {

              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distributes space
                children: [
                  Expanded(  // Prevents ListView from expanding infinitely
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        Text(
                          "Set Password",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 30.px,
                              color: ColorConstants.text),
                        ),
                        SizedBox(height: 40.px),

                        CustomTextField(
                          heading: "New Password",
                          hintText: "Enter new password",
                          controller: controller.passwordController,
                          validator: (value) {
                            return Validator.isPasswordValid(value: value);
                          },
                          obscureText: controller.hideNewPassword.value,
                          suffixValue: controller.hideNewPassword.value
                              ? "assets/icons/eye.png"
                              : "assets/icons/eye_open.png",
                          suffixOnTap: () => controller.clickOnEye(),
                          focusNode: controller.passwordFocusNode,
                          errorText: controller.passwordError,
                        ),

                        SizedBox(height: 25.px),
                         CustomTextField(
                          heading: "Confirm Password",
                          hintText: "Confirm new password",
                          controller: controller.confirmPasswordController,
                          validator: (value) {
                            return Validator.isConfirmPasswordValid(password: controller.passwordController.text.trim(),confirmPassword:value?.trim());
                            },
                          obscureText: controller.hideConfirmPassword.value,
                          suffixValue: controller.hideConfirmPassword.value
                              ? "assets/icons/eye.png"
                              : "assets/icons/eye_open.png",
                          suffixOnTap: () => controller.clickOnConfirmEye(),
                          focusNode: controller.confirmPasswordFocusNode,
                          errorText: controller.confirmPasswordError,
                        ),

                        SizedBox(height: 25.px),
                        UIKit.commonEB(
                          context,
                          text: "SET PASSWORD",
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
