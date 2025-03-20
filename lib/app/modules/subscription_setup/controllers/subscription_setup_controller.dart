import 'package:get/get.dart';

class SubscriptionSetupController extends GetxController {
  //TODO: Implement SubscriptionSetupController
  final checkBoxValue = false.obs;
  final dropDownValue1 = false.obs;
  final dropDownValue2 = false.obs;
  final dropDownValue3 = false.obs;
  final dropDownValue4 = false.obs;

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
