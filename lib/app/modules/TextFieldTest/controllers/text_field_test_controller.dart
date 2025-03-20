import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class TextFieldTestController extends GetxController {
  final userIdController = TextEditingController();
  final passwordController = TextEditingController();
  final userIdFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  var hidePassword = true.obs;
  var userIdError = "".obs;
  var passwordError = "".obs;

  void togglePasswordVisibility() {
    hidePassword.value = !hidePassword.value;
  }

  void validateAndLogin() {
    bool isValid = true;

    if (userIdController.text.isEmpty) {
      userIdError.value = "User ID cannot be empty";
      userIdFocusNode.requestFocus(); // Request focus on User ID field

      isValid = false;
      return;  // Exit the function early
    } else {
      userIdError.value = "";
    }

    if (passwordController.text.isEmpty) {
      passwordError.value = "Password cannot be empty";
      passwordFocusNode.requestFocus();
      isValid = false;
      return;  // Exit the function early
    } else if (passwordController.text.length < 6) {
      passwordError.value = "Password must be at least 6 characters";
      isValid = false;
    } else {
      passwordError.value = "";
    }

    if (isValid) {
      print("Login Successful!");
      // Proceed with login API call
    }
  }

  @override
  void onClose() {
    userIdController.dispose();
    passwordController.dispose();
    userIdFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }
}
