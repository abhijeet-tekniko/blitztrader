import 'package:blitz_trader/Utility/ColorConstants.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/Constants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Validator.dart';
import '../../home/views/CustomTextField.dart';
import '../controllers/login_controller.dart';


class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // Prevents UI from shifting

      backgroundColor: ColorConstants.background,
      body:  SafeArea(
          child:  Padding(
            padding:  EdgeInsets.only(top: 20,left: 25,right: 25,bottom: 16),
            child:

            Obx(()
            {
              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distributes space
                children: [
                  Expanded(  // Prevents ListView from expanding infinitely
                    child: Column(
                      children: [
                        Expanded(
                          flex:4,
                          child: Padding(
                            padding:  EdgeInsets.only(top: 12.px),
                            child: Image.asset(
                              ImageConstants.appIcon,
                              fit: BoxFit.contain,
                              height: double.infinity,
                              width: double.infinity,
                            ),
                          ),
                        ),


                        Expanded(
                          flex:6,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                SizedBox(height: 20),
                                CustomTextField(
                                  heading: "User ID",
                                  hintText: "Enter user ID",
                                  controller: controller.userIdController,
                                  validator: (value) {
                                    return Validator.isEmpty(value: value);
                                  },
                                  keyboardType: TextInputType.emailAddress,
                                  focusNode: controller.userIdFocusNode,
                                  errorText: controller.userIdError,
                                ),
                                SizedBox(height: 20),
                                CustomTextField(
                                  heading: "Password",
                                  hintText: "Enter password",
                                  controller: controller.passwordController,
                                  validator: (value) {
                                    return Validator.isEmpty(value: value);
                                  },
                                  obscureText: controller.hidePassword.value,
                                  suffixValue: controller.hidePassword.value
                                      ? "assets/icons/eye.png"
                                      : "assets/icons/eye_open.png",
                                  suffixOnTap: () => controller.togglePasswordVisibility(),
                                  focusNode: controller.passwordFocusNode,
                                  errorText: controller.passwordError,
                                ),
                                SizedBox(height: 25),
                                UIKit.commonEB(
                                  context,
                                  text: "LOGIN",
                                  showProgressBar: controller.submitButtonValue.value,
                                  onPressed: controller.submitButtonValue.value
                                      ? () {}
                                      : () => controller.clickOnSubmit(),
                                ),
                                SizedBox(height: 20),
                                SizedBox(
                                  width: double.infinity,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      UIKit.textButton(
                                        context,
                                        onPressed: () => controller.clickOnForgotPassword(),
                                        text: "Forgot Password?",
                                      ),
                                      SizedBox(height: 20),
                                      Text(
                                        "Don’t have an account?",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12,
                                            color: ColorConstants.text),
                                      ),
                                      UIKit.textButton(
                                        context,
                                        onPressed: () => controller.clickOnSignUp(),
                                        text: "Register for account",
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Column(
                        spacing: 12,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min, // Avoid unnecessary height
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                ImageConstants.appIcon,
                                fit: BoxFit.contain,
                                height: 25,
                                width: 25,
                              ),
                              SizedBox(width: 4),
                              Text(
                                Constants.appName,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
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
                                fontSize: 10,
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
