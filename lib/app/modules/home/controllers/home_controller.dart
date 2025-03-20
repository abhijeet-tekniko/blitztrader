/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final TextEditingController userIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final RxString userIdError = ''.obs;
  final RxString passwordError = ''.obs;

  void validateUserId(String value) {
    if (value.isEmpty) {
      userIdError.value = "User ID cannot be empty";
    } else if (value.length < 5) {
      userIdError.value = "User ID must be at least 5 characters";
    } else {
      userIdError.value = "";
    }
  }

  void validatePassword(String value) {
    if (value.isEmpty) {
      passwordError.value = "Password cannot be empty";
    } else if (value.length < 6) {
      passwordError.value = "Password must be at least 6 characters";
    } else {
      passwordError.value = "";
    }
  }

  void validateAll() {
    validateUserId(userIdController.text);
    validatePassword(passwordController.text);
  }

  void onLogin() {
    validateAll();

    if (userIdError.value.isEmpty && passwordError.value.isEmpty) {
      Get.snackbar("Success", "Logged in successfully!",
          snackPosition: SnackPosition.BOTTOM);
    }
  }
}
*/


import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../../../Utility/UIKit.dart';

class HomeController extends GetxController {
  final count = 0.obs;
  PageController pageController = PageController();
  List<String> bannersList = [
    'assets/banners/banner1_img.png',
    'assets/banners/banner2_img.png',
    'assets/banners/banner3_img.png',
  ];

  onWillPop() {
    UIKit.commonIosExitAppDialog(
      clickOnCancel: () => Get.back(),
      clickOnExit: () {
        Fluttertoast.cancel();
        exit(0); /*SystemNavigator.pop()*/
      },
    );
  }
 @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();


  }
}
