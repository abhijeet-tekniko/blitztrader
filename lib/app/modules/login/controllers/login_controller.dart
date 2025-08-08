import 'dart:convert';

import 'package:blitz_trader/Networking/Models/LoginModel.dart';
import 'package:blitz_trader/Utility/Utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../../Networking/APIService.dart';
import '../../../../Networking/ApiParameters.dart';
import '../../../../Utility/DataBase/DataBaseConstant.dart';
import '../../../../Utility/DataBase/DataBaseHelper.dart';
import '../../../../Utility/DataBase/SavedData.dart';
import '../../../../Utility/Validator.dart';
import '../../../../main.dart';
import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  //TODO: Implement LoginController
  final hidePassword = true.obs;
  final submitButtonValue = false.obs;

  final userIdController = TextEditingController();
  final userIdFocusNode = FocusNode();
  var userIdError = "".obs;

  final passwordController = TextEditingController();
  final passwordFocusNode = FocusNode();
  var passwordError = "".obs;

  final userDataModal = Rxn<LoginModel>();
  void clickOnEye() => hidePassword.value = !hidePassword.value;

  void togglePasswordVisibility() {
    hidePassword.value = !hidePassword.value;
  }

  void clickOnSignUp() {
    Get.toNamed(Routes.SIGN_UP);
  }

  void clickOnForgotPassword() {
    Get.toNamed(Routes.FORGOT_PASSWORD);
  }

  bool validation() {
    if (Validator.isEmpty(value: userIdController.text.trim()) != null) {
      userIdError.value =
          Validator.isEmpty(value: userIdController.text.trim())!;
      userIdFocusNode.requestFocus();
      return false; // Exit the function early
    } else {
      userIdError.value = "";
    }

    if (Validator.isEmpty(value: passwordController.text.trim()) != null) {
      passwordError.value =
          Validator.isEmpty(value: passwordController.text.trim())!;
      passwordFocusNode.requestFocus();
      return false; // Exit the function early
    } else {
      passwordError.value = "";
    }
    return true; // Return true if validation is successful
  }

  Future<void> clickOnSubmit() async {
    if (kDebugMode && userIdController.text.isEmpty){
        // userIdController.text = "jhondoe";
        // passwordController.text = "Jhon@123";
      userIdController.text = "nehav";
      passwordController.text = "Neha@1997";
    }

    if (validation()) {
      loginApiTask();
    }


  }

  Future<void> loginApiTask() async {
    try {
      submitButtonValue.value = true;
      userDataModal.value = await ApiService.loginApi(
        bodyParams: {
          ApiParameters.userName: userIdController.text.trim().toString(),
          ApiParameters.password: passwordController.text.trim().toString(),
        },
      );

      if (userDataModal.value != null) {
        await DataBaseHelper().insert(data: {
          DataBaseConstant.loginData: json.encode(userDataModal.value)
        }, tableName: DataBaseConstant.loginDataTable);

        SavedData.saveString(
            key: 'token', value: userDataModal.value!.data!.accessToken!);
        Utils.log(msg: "token::::::    ${userDataModal.value!.data!.accessToken!}");
        // SavedData.saveString(
        //     key: ApiParameters.marketDataApiKey,
        //     value: userDataModal.value!.data!.marketDataApiKey!);
        SavedData.saveString(
            key: ApiParameters.userName,
            value: userIdController.text.trim().toString());

        // Utils.showToast('Login successfully');
        selectedPage.value = 0;
        Get.offAllNamed(Routes.DASHBOARD);
      }
      submitButtonValue.value = false;
    } catch (e) {
      submitButtonValue.value = false;
    }
  }
}
