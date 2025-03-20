import 'package:get/get.dart';

import '../controllers/text_field_test_controller.dart';

class TextFieldTestBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TextFieldTestController>(
      () => TextFieldTestController(),
    );
  }
}
