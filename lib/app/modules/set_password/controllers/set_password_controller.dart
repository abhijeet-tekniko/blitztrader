import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class SetPasswordController extends GetxController {
  //TODO: Implement SetPasswordController
  final hideNewPassword = true.obs;
  final hideConfirmPassword = true.obs;
  final formKey = GlobalKey<FormState>();
  final submitButtonValue = false.obs;
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();


  void clickOnEye() => hideNewPassword.value = !hideNewPassword.value;
  void clickOnConfirmEye() => hideConfirmPassword.value = !hideConfirmPassword.value;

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
