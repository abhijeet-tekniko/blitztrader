import 'package:blitz_trader/Utility/Utils.dart';
import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class VerificationController extends GetxController {
  //TODO: Implement VerificationController
  final otpTF = TextEditingController();
  final count = 0.obs;

  final submitButtonValue = false.obs;

  Future<void> clickOnSubmit() async {
    if (otpTF.text.length == 4){
      Get.toNamed(Routes.SET_PASSWORD);

    }else{
      Utils.showToast("Please Enter Otp.");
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
