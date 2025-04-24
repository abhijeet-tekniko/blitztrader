import 'package:get/get.dart';

import '../controllers/add_market_watch_controller.dart';

class AddMarketWatchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddMarketWatchController>(
      () => AddMarketWatchController(),
    );
  }
}
