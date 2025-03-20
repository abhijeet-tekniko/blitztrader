import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/Constants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Validator.dart';
import '../controllers/sign_up_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.background,
      body:  SafeArea(
          child:  Padding(
            padding:  EdgeInsets.only(top: 60.px,left: 25.px,right: 25.px,bottom: 16.px),
            child:

            Obx(()
            {
              controller.count.value;

              return Stack(

                children: [
                  Padding(
                    padding:  EdgeInsets.only(bottom: 70.px),
                    child: Form(
                      key: controller.formKey,

                      child: ListView(
                        physics: ClampingScrollPhysics(),

                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,

                            children: [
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
                              UIKit.textField(
                                context,
                                hintText: "Enter name",
                                heading: "Name",
                                // controller: controller.email,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) => Validator.isEmpty(value: value),
                              ),
                              SizedBox(
                                height: 25.px,
                              ),
                              UIKit.textField(
                                context,
                                heading: "Mobile Number",
                                hintText: "Enter mobile number",
                                // prefixValue: controller.hidePassword.value
                                //     ? "assets/icons/eye.png"
                                //     : "assets/icons/eye_open.png",
                                // suffixOnTap: () => controller.clickOnEye(),
                                // controller: controller.email,
                                textCapitalization: TextCapitalization.sentences,
                                keyboardType: TextInputType.visiblePassword,
                                validator: (value) => Validator.isEmpty(value: value),
                              ),
                              SizedBox(
                                height: 25.px,
                              ),
                              UIKit.textField(
                                context,
                                heading: "Email",
                                hintText: "Enter email address",
                                // controller: controller.email,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) => Validator.isEmpty(value: value),
                              ), SizedBox(
                                height: 25.px,
                              ),
                              UIKit.textField(
                                context,
                                heading: "Address",
                                hintText: "Enter home address",
                                // controller: controller.email,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) => Validator.isEmpty(value: value),
                              ),

                              SizedBox(height: 20.px,),
                              if(controller.addMessage.value)
                              UIKit.textField(
                                context,
                                heading: "Add Message",
                                hintText: "Enter your message",
                                // controller: controller.email,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) => Validator.isEmpty(value: value),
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
                  ),
                  Padding(
                      padding: EdgeInsets.only(bottom: 16.px),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: UIKit.commonEB(context, text: "SUBMIT",
                          showProgressBar: controller.submitButtonValue.value,
                          onPressed: controller.submitButtonValue.value
                              ? () {}
                              : () => controller.clickOnLogin(),
                        ),

                      ))
                ],
              ); }),
          )
      ),
    );
  }
}
