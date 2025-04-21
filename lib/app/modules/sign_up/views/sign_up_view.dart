import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/Constants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Validator.dart';
import '../../home/views/CustomTextField.dart';
import '../controllers/sign_up_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.background,
      body:  SafeArea(
          child:  Padding(
            padding:  EdgeInsets.only( top : 24.px ,left: 25.px,right: 25.px,bottom: 16.px),
            child:

            Obx(()
            {

              return Stack(

                children: [
                  Padding(
                    padding:  EdgeInsets.only(bottom: 70.px),
                    child: ListView(
                      physics: ClampingScrollPhysics(),

                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,

                          children: [

                            InkWell(
                              onTap: () => Get.back(),
                              child: Image.asset(
                                ImageConstants.back,
                                fit: BoxFit.contain,
                                height: 14.px,
                                color: ColorConstants.text,

                              ),
                            ),
                            SizedBox(height: 24.px,),
                            Text(
                              "Register For Account",
                              style: Theme
                                  .of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w700,
                                  fontSize: 30.px,
                                  color: ColorConstants.text),
                            ),
                            SizedBox(height: 40.px),


                            CustomTextField(
                              heading: "Name",
                              hintText: "Enter name",
                              controller: controller.userNameController,
                              validator: (value) {
                                if (value == null || value.isEmpty) return "User ID cannot be empty";
                                return null;
                              },
                              keyboardType: TextInputType.emailAddress,
                              focusNode: controller.userNameFocusNode,
                              errorText: controller.userNameError,
                            ),

                            SizedBox(
                              height: 25.px,
                            ),

                            CustomTextField(
                              heading: "Mobile Number",
                              hintText: "Enter mobile number",
                              controller: controller.userMobileController,
                              validator: (value) {
                                return Validator.isNumberValid(value: value);
                              },
                              keyboardType: TextInputType.number,
                              focusNode: controller.userMobileFocusNode,
                              errorText: controller.userMobileError,
                            ),


                            SizedBox(
                              height: 25.px,
                            ),

                            CustomTextField(
                              heading: "Email",
                              hintText: "Enter email address",
                              controller: controller.userEmailController,
                              validator: (value) {
                                return Validator.isEmailValid(value: value);
                              },
                              keyboardType: TextInputType.emailAddress,
                              focusNode: controller.userEmailFocusNode,
                              errorText: controller.userEmailError,
                            ),

                            SizedBox(
                              height: 25.px,
                            ),

                            CustomTextField(
                              heading: "Address",
                              hintText: "Enter home address",
                              controller: controller.userAddressController,
                              validator: (value) {
                                return Validator.isEmpty(value: value);
                              },
                              keyboardType: TextInputType.text,
                              focusNode: controller.userAddressFocusNode,
                              errorText: controller.userAddressError,
                            ),


                            SizedBox(height: 20.px,),


                            if(controller.addMessage.value)
                              CustomTextField(
                                heading: "Add Message",
                                hintText: "Enter your message",
                                controller: controller.userMessageController,
                                validator: (value) {
                                  return Validator.isEmpty(value: value);
                                },
                                keyboardType: TextInputType.text,

                              ),


                            if(!controller.addMessage.value)
                              SizedBox(
                              width: double.infinity, // Full width
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  UIKit.textButton(context, onPressed: (){
                                    controller.clickOnAddMessage();}, text: "Add message"),


                                ],),
                            )



                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                      padding: EdgeInsets.only(bottom: 16.px),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: UIKit.commonEB(context, text: "SUBMIT",
                          showProgressBar: controller.submitButtonValue.value,
                          onPressed: controller.submitButtonValue.value
                              ? () {}
                              : () => controller.clickOnSubmit(),
                        ),

                      ))
                ],
              ); }),
          )
      ),
    );
  }
}
