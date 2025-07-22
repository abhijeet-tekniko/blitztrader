import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/ApiParameters.dart';
import '../../../../Networking/Models/BaseResponseModel.dart';
import '../../../../Utility/Utils.dart';
import '../../../../Utility/Validator.dart';
import '../../../routes/app_pages.dart';

class SetPasswordController extends GetxController {
  //TODO: Implement SetPasswordController
  final hideNewPassword = true.obs;
  final hideConfirmPassword = true.obs;
   final submitButtonValue = false.obs;

  void clickOnEye() => hideNewPassword.value = !hideNewPassword.value;
  void clickOnConfirmEye() => hideConfirmPassword.value = !hideConfirmPassword.value;


  final passwordController = TextEditingController();
  final passwordFocusNode = FocusNode();
  var passwordError = "".obs;


  final confirmPasswordController = TextEditingController();
  final confirmPasswordFocusNode = FocusNode();
  var confirmPasswordError = "".obs;

  final resetPasswordModal = Rxn<BaseResponseModel>();


  void clickOnSignUp() {
    Get.toNamed(Routes.SIGN_UP);
   }


  void clickOnForgotPassword() {
    Get.toNamed(Routes.FORGOT_PASSWORD);
   }


  bool validation() {
    if (Validator.isPasswordValid(value: passwordController.text.trim()) != null) {
      passwordError.value = Validator.isPasswordValid(value: passwordController.text.trim())!;
      passwordFocusNode.requestFocus();
      return false;  // Exit the function early
    }else{
      passwordError.value = "";
    }


    if (Validator.isConfirmPasswordValid(password: passwordController.text.trim(),confirmPassword:confirmPasswordController.text.trim()) != null) {
      confirmPasswordError.value = Validator.isEmpty(value: confirmPasswordController.text.trim())!;
      confirmPasswordFocusNode.requestFocus();
      return false;  // Exit the function early
    }else{
      confirmPasswordError.value = "";
    }



    return true;  // Return true if validation is successful
  }

  Future<void> clickOnSubmit() async {

    if(validation()){
      resetPasswordTask();
    }

   /* if (passwordController.text.isEmpty){
      confirmPasswordController.text = "Dollop@123";
      passwordController.text = "Dollop@123";
    }*/

  }



  Future<void> resetPasswordTask() async {
    try {
      submitButtonValue.value = true;

      // Ensure Get.arguments contains expected values
      if (Get.arguments == null || Get.arguments is! List || Get.arguments.length < 2) {
        Utils.showToast("Invalid request. Please try again.");
        submitButtonValue.value = false;
        return;
      }

      // Correct way to retrieve arguments
      var email = Get.arguments[0];
      var otp = Get.arguments[1];

      // Ensure email & OTP are valid
      if (email == null || otp == null) {
        Utils.showToast("Invalid email or OTP.");
        submitButtonValue.value = false;
        return;
      }

      resetPasswordModal.value = await ApiService.resetPasswordApi(
        bodyParams: {
          ApiParameters.email: email,
          ApiParameters.verificationCode: otp,
          ApiParameters.newPassword: passwordController.text.trim(),
          ApiParameters.confirmPassword: confirmPasswordController.text.trim(),
        },
      );

      // Check if the response is successful
      if (resetPasswordModal.value != null) {
        Utils.showToast(resetPasswordModal.value?.data ?? "Password Changed Successfully.");
        Get.offAllNamed(Routes.LOGIN); // Navigate to login page after reset
      }

    } catch (e) {
      Utils.showToast("Something went wrong. Please try again.");
    } finally {
      submitButtonValue.value = false;
    }
  }


}
