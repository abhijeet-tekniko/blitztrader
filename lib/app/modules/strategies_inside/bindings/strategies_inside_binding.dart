import 'package:get/get.dart';

import '../controllers/strategies_inside_controller.dart';

class StrategiesInsideBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StrategiesInsideController>(
      () => StrategiesInsideController(),
    );
  }
}
