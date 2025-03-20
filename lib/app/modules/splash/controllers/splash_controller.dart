import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  //TODO: Implement SplashController



  @override
  void dispose() {
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge); // Restore status bar when leaving
    super.dispose();
  }

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive); // Hides status bar

    Future.delayed(Duration(seconds: 3), () {
      Get.offAllNamed(Routes.LOGIN);
    });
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
