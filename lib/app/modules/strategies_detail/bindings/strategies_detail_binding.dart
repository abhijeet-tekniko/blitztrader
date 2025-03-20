import 'package:get/get.dart';

import '../controllers/strategies_detail_controller.dart';

class StrategiesDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StrategiesDetailController>(
      () => StrategiesDetailController(),
    );
  }
}
