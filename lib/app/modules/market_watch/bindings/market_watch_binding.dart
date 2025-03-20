import 'package:get/get.dart';

import '../controllers/market_watch_controller.dart';

class MarketWatchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MarketWatchController>(
      () => MarketWatchController(),
    );
  }
}
