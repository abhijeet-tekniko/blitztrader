import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../home/views/CustomTextField.dart';
import '../controllers/text_field_test_controller.dart';

class TextFieldTestView extends GetView<TextFieldTestController> {
  const TextFieldTestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx((){
      return Scaffold(
        backgroundColor: ColorConstants.background,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.px),
            child: Column(
              children: [
                CustomTextField(
                  heading: "User ID",
                  hintText: "Enter user ID",
                  controller: controller.userIdController,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "User ID cannot be empty";
                    return null;
                  },
                  keyboardType: TextInputType.emailAddress,
                  focusNode: controller.userIdFocusNode,
                  errorText: controller.userIdError,
                ),
                SizedBox(height: 20.px),
                CustomTextField(
                  heading: "Password",
                  hintText: "Enter password",
                  controller: controller.passwordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Password cannot be empty";
                    if (value.length < 6) return "Password must be at least 6 characters";
                    return null;
                  },
                  obscureText: controller.hidePassword.value,
                  suffixValue: controller.hidePassword.value
                      ? "assets/icons/eye.png"
                      : "assets/icons/eye_open.png",
                  suffixOnTap: () => controller.togglePasswordVisibility(),
                  focusNode: controller.passwordFocusNode,
                  errorText: controller.passwordError,
                ),
                SizedBox(height: 20.px),
                ElevatedButton(
                  onPressed: () => controller.validateAndLogin(),
                  child: Text("Login"),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
