import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class ForgotPasswordController extends GetxController {
  //TODO: Implement ForgotPasswordController
  final formKey = GlobalKey<FormState>();
  final submitButtonValue = false.obs;
  final count = 0.obs;
  void clickOnSubmit() {

    try {
      if (formKey.currentState!.validate()) {

        Get.toNamed(Routes.VERIFICATION);
        formKey.currentState?.reset();
      }
    }  catch (e) {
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
