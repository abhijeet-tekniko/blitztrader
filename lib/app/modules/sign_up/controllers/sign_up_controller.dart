import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class SignUpController extends GetxController {
  //TODO: Implement SignUpController
   final hidePassword = true.obs;
   final addMessage = false.obs;
  final formKey = GlobalKey<FormState>();
  final submitButtonValue = false.obs;

  void clickOnEye() => hidePassword.value = !hidePassword.value;




  void clickOnAddMessage() {
  addMessage.value = true;
  }

  Future<void> clickOnLogin() async {
    try {
      if (formKey.currentState!.validate()) {
Get.toNamed(Routes.REGISTRATION_SUCCESSFUL);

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
