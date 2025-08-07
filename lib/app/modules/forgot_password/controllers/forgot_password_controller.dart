import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/ApiParameters.dart';
import '../../../../Networking/Models/BaseResponseModel.dart';
import '../../../../Utility/Utils.dart';
import '../../../../Utility/Validator.dart';
import '../../../routes/app_pages.dart';

class ForgotPasswordController extends GetxController {
  //TODO: Implement ForgotPasswordController
   final submitButtonValue = false.obs;
  final count = 0.obs;


   final emailController = TextEditingController();
   final emailFocusNode = FocusNode();
   var emailError = "".obs;


   final userIdController = TextEditingController();
   final userIdFocusNode = FocusNode();
   var userIdError = "".obs;


   bool validation() {


     if (Validator.isEmpty(value: userIdController.text.trim()) != null) {
       userIdError.value =
       Validator.isEmpty(value: userIdController.text.trim())!;
       userIdFocusNode.requestFocus();
       return false; // Exit the function early
     } else {
       userIdError.value = "";
     }

     if (Validator.isEmailValid(value: emailController.text.trim()) != null) {
       emailError.value = Validator.isEmpty(value: emailController.text.trim())!;
       emailFocusNode.requestFocus();
       return false;  // Exit the function early
     }else{
       emailError.value = "";
     }

     return true;  // Return true if validation is successful
   }


   void clickOnSubmit() {

     if (validation()) {
       forgotPasswordTask();
     }
/*
     if (emailController.text.isEmpty){
       emailController.text = "labhansh.dollop@gmail.com";
      }*/

     // try {
     //   if (formKey.currentState!.validate()) {
     //
     //     Get.toNamed(Routes.VERIFICATION);
     //     formKey.currentState?.reset();
     //   }
     // }  catch (e) {
     //   submitButtonValue.value = false;
     // }


   }

   final forgotPassModal = Rxn<BaseResponseModel>();

   Future<void> forgotPasswordTask() async {
     try {
       submitButtonValue.value = true;
       forgotPassModal.value = await ApiService.forgotPasswordApi(
         bodyParams: {
           ApiParameters.email: emailController.text.trim().toString(),
           ApiParameters.userId: userIdController.text.trim().toString(),
         },
       );

       if (forgotPassModal.value != null) {
         Utils.showToast(forgotPassModal.value?.data ?? "Reset password code sent to your email.");
         Get.toNamed(Routes.VERIFICATION,arguments: [emailController.text.trim().toString()]);
       }
       submitButtonValue.value = false;
     } catch (e) {
       submitButtonValue.value = false;
     }
   }



   @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
