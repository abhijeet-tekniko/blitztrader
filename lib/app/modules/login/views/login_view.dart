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
                      Center(
                        child: Image.asset(
                          ImageConstants.appIcon,
                          fit: BoxFit.fill,
                          height: 110.px,
                          width: 110.px,
                        ),
                      ),

                      Text(
                        "Login",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 30.px,
                            color: ColorConstants.text),
                      ),
                      SizedBox(height: 40.px),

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
                      SizedBox(height: 20.px),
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
                       SizedBox(height: 25.px),
                      UIKit.commonEB(
                        context,
                        text: "LOGIN",
                        showProgressBar: controller.submitButtonValue.value,
                        onPressed: controller.submitButtonValue.value
                            ? () {}
                            : () => controller.clickOnSubmit(),
                      ),
                      SizedBox(height: 20.px),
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
                            SizedBox(height: 20.px),
                            Text(
                              "Don’t have an account?",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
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
                              fit: BoxFit.fill,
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
