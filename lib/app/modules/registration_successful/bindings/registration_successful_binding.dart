import 'package:get/get.dart';

import '../controllers/registration_successful_controller.dart';

class RegistrationSuccessfulBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegistrationSuccessfulController>(
      () => RegistrationSuccessfulController(),
    );
  }
}
