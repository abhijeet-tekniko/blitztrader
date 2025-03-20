import 'package:get/get.dart';

import '../controllers/inside_stock_controller.dart';

class InsideStockBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InsideStockController>(
      () => InsideStockController(),
    );
  }
}
