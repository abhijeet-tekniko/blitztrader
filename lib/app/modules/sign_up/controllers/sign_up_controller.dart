import 'package:blitz_trader/Networking/APIService.dart';
import 'package:blitz_trader/Utility/Validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../Networking/ApiParameters.dart';
import '../../../routes/app_pages.dart';

class SignUpController extends GetxController {
  //TODO: Implement SignUpController
  final addMessage = false.obs;

  final submitButtonValue = false.obs;

  final userNameController = TextEditingController();
  final userNameFocusNode = FocusNode();
  var userNameError = "".obs;

  final userMobileController = TextEditingController();
  final userMobileFocusNode = FocusNode();
  var userMobileError = "".obs;


  final userEmailController = TextEditingController();
  final userEmailFocusNode = FocusNode();
  var userEmailError = "".obs;


  final userAddressController = TextEditingController();
  final userAddressFocusNode = FocusNode();
  var userAddressError = "".obs;

  final userMessageController = TextEditingController();

  void clickOnAddMessage() {
    addMessage.value = true;
  }

  Future<void> clickOnSubmit() async {


    if(validation()){
      registrationApiTask();
    }

  }

  bool validation() {

      if (Validator.isEmpty(value: userNameController.text.trim()) != null) {
        userNameError.value = Validator.isEmpty(value: userNameController.text.trim())!;
        userNameFocusNode.requestFocus();
        return false;  // Exit the function early
      }else{
        userNameError.value = "";
      }

      if (Validator.isNumberValid(value: userMobileController.text.trim()) != null) {
        userMobileError.value = Validator.isNumberValid(value: userMobileController.text.trim())!;
        userMobileFocusNode.requestFocus();
        return false;  // Exit the function early
      }else{
        userMobileError.value = "";
      }

      if (Validator.isEmpty(value: userEmailController.text.trim()) != null) {
        userEmailError.value = Validator.isEmailValid(value: userEmailController.text.trim())!;
        userEmailFocusNode.requestFocus();
        return false;  // Exit the function early
      }else{
        userEmailError.value = "";
      }

      if (Validator.isEmpty(value: userAddressController.text.trim()) != null) {
        userAddressError.value = Validator.isEmpty(value: userAddressController.text.trim())!;
        userAddressFocusNode.requestFocus();
        return false;  // Exit the function early
      }else{
        userAddressError.value = "";
      }

    return true;  // Return true if validation is successful
  }



  Future<void> registrationApiTask() async {
    try {
      submitButtonValue.value = true;

      await ApiService.registrationApi(
        bodyParams: {
          ApiParameters.name: userNameController.text.trim().toString(),
          ApiParameters.phoneNumber: userMobileController.text.trim().toString(),
          ApiParameters.email: userEmailController.text.trim().toString(),
          ApiParameters.address: userAddressController.text.trim().toString(),
          ApiParameters.message: userMessageController.text.trim().toString(),

        },
      );

      submitButtonValue.value = false;
      Get.offAllNamed(Routes.REGISTRATION_SUCCESSFUL);
    }  catch (e) {
      submitButtonValue.value = false;
    }
  }













}
