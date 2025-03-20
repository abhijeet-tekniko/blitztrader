import 'package:get/get.dart';

import '../controllers/live_strategies_controller.dart';

class LiveStrategiesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LiveStrategiesController>(
      () => LiveStrategiesController(),
    );
  }
}
