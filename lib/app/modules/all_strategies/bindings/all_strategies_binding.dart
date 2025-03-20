import 'package:get/get.dart';

import '../controllers/all_strategies_controller.dart';

class AllStrategiesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllStrategiesController>(
      () => AllStrategiesController(),
    );
  }
}
