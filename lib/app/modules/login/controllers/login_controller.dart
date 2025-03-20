import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  //TODO: Implement LoginController
  final hidePassword = true.obs;
  final formKey = GlobalKey<FormState>();
  final submitButtonValue = false.obs;


  void clickOnEye() => hidePassword.value = !hidePassword.value;

  void clickOnSignUp() {
    Get.toNamed(Routes.SIGN_UP);
    formKey.currentState?.reset();
  }


  void clickOnForgotPassword() {
    Get.toNamed(Routes.FORGOT_PASSWORD);
    formKey.currentState?.reset();
  }

  Future<void> clickOnLogin() async {
    try {
      if (formKey.currentState!.validate()) {
        Get.toNamed(Routes.DASHBOARD);
        formKey.currentState?.reset();
      }
    }  catch (e) {
      submitButtonValue.value = false;
    }
  }

  final count = 0.obs;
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
