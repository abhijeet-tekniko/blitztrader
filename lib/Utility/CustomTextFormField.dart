import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomTextFormField extends StatelessWidget {
  final String headingText; // New: Heading text above the field
  final String hintText;
  final IconData? prefixIcon;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final RxBool? isPasswordHidden; // For password visibility toggle
  final RxString errorText; // New: Error label

  const CustomTextFormField({
    Key? key,
    required this.headingText,
    required this.hintText,
    this.prefixIcon,
    required this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.isPasswordHidden,
    required this.errorText, // New: Pass error text state
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Heading Text
        Text(
          headingText,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),

        // Input Field
        Obx(() => TextFormField(
              controller: controller,
              obscureText: obscureText ? isPasswordHidden!.value : false,
              keyboardType: keyboardType,
              validator: (value) {
                String? validationResult = validator?.call(value);
                errorText.value = validationResult ?? ''; // Update error text
                return validationResult;
              },
              onChanged: (value) {
                errorText.value = ''; // Clear error on user input
                onChanged?.call(value);
              },
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.blue) : null,
                suffixIcon: obscureText
                    ? IconButton(
                        icon: Icon(
                          isPasswordHidden!.value ? Icons.visibility_off : Icons.visibility,
                          color: Colors.blue,
                        ),
                        onPressed: () {
                          isPasswordHidden!.value = !isPasswordHidden!.value;
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                ),
              ),
            )),

        // Error Label
        Obx(() => errorText.value.isNotEmpty
            ? Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  errorText.value,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              )
            : const SizedBox.shrink()),
      ],
    );
  }
}
