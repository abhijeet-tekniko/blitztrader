
import 'package:blitz_trader/Utility/DataBase/SavedData.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/ApiParameters.dart';
import '../../../../Networking/Models/AddInstrumentsModel.dart';
import '../../../../Utility/Utils.dart';
import '../../../../Utility/Validator.dart';
import '../../../routes/app_pages.dart';

class ChangePasswordController extends GetxController {
  //TODO: Implement ChangePasswordController
  final hideCurrentPassword = true.obs;
  final hideNewPassword = true.obs;
  final hideConfirmPassword = true.obs;
  final submitButtonValue = false.obs;
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();


  void clickOnEye() => hideNewPassword.value = !hideNewPassword.value;
  void clickOnCurrentEye() => hideCurrentPassword.value = !hideCurrentPassword.value;
  void clickOnConfirmEye() => hideConfirmPassword.value = !hideConfirmPassword.value;


  final newPasswordController = TextEditingController();
  final newPasswordFocusNode = FocusNode();
  var newPasswordError = "".obs;


  final currentPasswordController = TextEditingController();
  final currentPasswordFocusNode = FocusNode();
  var currentPasswordError = "".obs;


  final confirmPasswordController = TextEditingController();
  final confirmPasswordFocusNode = FocusNode();
  var confirmPasswordError = "".obs;


  final changePasswordModal = Rxn<AddInstrumentsModel>();

  void clickOnSignUp() {
    Get.toNamed(Routes.SIGN_UP);
  }


  void clickOnForgotPassword() {
    Get.toNamed(Routes.FORGOT_PASSWORD);
  }

  bool validation() {



    if (Validator.isPasswordValid(value: currentPasswordController.text.trim()) != null) {
      currentPasswordError.value = Validator.isPasswordValid(value: currentPasswordController.text.trim())!;
      currentPasswordFocusNode.requestFocus();
      return false;  // Exit the function early
    }else{
      currentPasswordError.value = "";
    }


    if (Validator.isPasswordValid(value: newPasswordController.text.trim()) != null) {
      newPasswordError.value = Validator.isPasswordValid(value: newPasswordController.text.trim())!;
      newPasswordFocusNode.requestFocus();
      return false;  // Exit the function early
    }else{
      newPasswordError.value = "";
    }


    if (Validator.isConfirmPasswordValid(password: newPasswordController.text.trim(),confirmPassword:confirmPasswordController.text.trim()) != null) {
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
      changePasswordTask();
    }

    if (currentPasswordController.text.isEmpty){
      currentPasswordController.text = "Dollop@123";
      confirmPasswordController.text = "Dollop@123";
      newPasswordController.text = "Dollop@123";
    }

  }



  Future<void> changePasswordTask() async {
    try {
      submitButtonValue.value = true;



      changePasswordModal.value = await ApiService.changePasswordApi(
        bodyParams: {
          ApiParameters.userName: SavedData.getString(key: ApiParameters.userName),
          ApiParameters.currentPassword: currentPasswordController.text.trim(),
          ApiParameters.newPassword: newPasswordController.text.trim(),
          ApiParameters.confirmNewPassword: confirmPasswordController.text.trim(),
        },
      );

      // Check if the response is successful
      if (changePasswordModal.value != null) {
        Utils.showToast(changePasswordModal.value?.data?.message ?? "Password Changed Successfully.");
        Get.back();
      }

    } catch (e) {
      Utils.showToast("Something went wrong. Please try again.");
    } finally {
      submitButtonValue.value = false;
    }
  }


  final count = 0.obs;



  void increment() => count.value++;
}
