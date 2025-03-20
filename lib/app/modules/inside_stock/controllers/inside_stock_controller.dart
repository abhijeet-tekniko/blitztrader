import 'package:get/get.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

class InsideStockController extends GetxController {
  //TODO: Implement InsideStockController
  var values = SfRangeValues(40.0, 80.0).obs; // Make it observable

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
