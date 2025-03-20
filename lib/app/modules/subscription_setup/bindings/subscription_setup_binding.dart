import 'package:get/get.dart';

import '../controllers/subscription_setup_controller.dart';

class SubscriptionSetupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubscriptionSetupController>(
      () => SubscriptionSetupController(),
    );
  }
}
