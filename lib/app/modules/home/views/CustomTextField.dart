/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CustomTextField extends StatelessWidget {
  final String heading;
  final String hintText;
  final TextEditingController controller;
  final RxString errorText;
  final bool obscureText;
  final String? suffixValue;
  final VoidCallback? suffixOnTap;
  final Function(String)? onChanged;

  const CustomTextField({
    super.key,
    required this.heading,
    required this.hintText,
    required this.controller,
    required this.errorText,
    this.obscureText = false,
    this.suffixValue,
    this.suffixOnTap,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 14.px,
          ),
        ),
        SizedBox(height: 8.px),
        TextField(
          controller: controller,
          obscureText: obscureText,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.px),
              borderSide: BorderSide(
                color: errorText.value.isEmpty ? Colors.grey : Colors.red,
              ),
            ),
            suffixIcon: suffixValue != null
                ? GestureDetector(
              onTap: suffixOnTap,
              child: Padding(
                padding: EdgeInsets.all(10.px),
                child: Image.asset(
                  suffixValue!,
                  height: 20.px,
                  width: 20.px,
                ),
              ),
            )
                : null,
          ),
        ),
        if (errorText.value.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: 4.px),
            child: Text(
              errorText.value,
              style: TextStyle(color: Colors.red, fontSize: 12.px),
            ),
          ),
      ],
    ));
  }
}
*/

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';

class CustomTextField extends StatelessWidget {
  final String? heading;
  final TextStyle? headingStyle;
  final bool? readOnly;
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final bool obscureText;
  final String? suffixValue;
  final VoidCallback? suffixOnTap;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final FocusNode? focusNode;
  final RxString errorText;  // ✅ Non-nullable

  CustomTextField({
    super.key,
    this.heading,
    this.headingStyle,
    this.readOnly = false,
    required this.hintText,
    required this.controller,
    required this.validator,
    this.obscureText = false,
    this.suffixValue,
    this.suffixOnTap,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.none,
    this.focusNode,
    RxString? errorText,  // ✅ Optional parameter
  }) : errorText = errorText ?? "".obs;  // ✅ Assign default value if null


  @override
  Widget build(BuildContext context) {

    return Obx(() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(heading!=null)
        Padding(
          padding: EdgeInsets.only(bottom: 8.px),
          child: Text(
            heading ?? "",
            style:headingStyle ?? Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 16.px,
              color: ColorConstants.text,
            ),
          ),
        ),
        Stack(
          children: [
            Container(
              constraints: BoxConstraints(maxHeight: 40.px),
              child: TextFormField(
                readOnly: readOnly! ,
                controller: controller,
                focusNode: focusNode,
                keyboardType: keyboardType,
                obscureText: obscureText,
                textCapitalization: textCapitalization,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w600),
                onChanged: (value) {

                  errorText.value = validator(value) ?? "";
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: readOnly! ?ColorConstants.subText.withAlpha((0.1 * 255).toInt()): ColorConstants.tfFillColor,
                  hintText: hintText,
                  hintStyle: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontSize: 15.px, color: ColorConstants.subText),
                  suffixIcon: suffixValue != null
                      ? Padding(
                    padding: EdgeInsets.all(12.px),
                    child: InkWell(
                      onTap: suffixOnTap,
                      highlightColor: Colors.transparent,
                      splashColor: Colors.transparent,
                      child: Image.asset(
                        suffixValue!,
                        width: 10.px,
                        height: 10.px,
                        color: ColorConstants.subText,
                      ),
                    ),
                  )
                      : null,
                  contentPadding: EdgeInsets.symmetric(vertical: 10.px, horizontal: 10.px),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.px),
                    borderSide: BorderSide(color:(errorText?.value != null && errorText!.value.isNotEmpty) ? ColorConstants.error : ColorConstants.primary.withOpacity(0.6), width: 1.px),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.px),
                    borderSide: BorderSide(color: ColorConstants.bolder, width: 1.px),
                  ),

                ),
              ),
            ),
            if (readOnly!)
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(12.px)),
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: DiagonalStripesPainter(),
                  ),
                ),
              ),
            )
          ],
        ),
        if (errorText?.value != null && errorText!.value.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: 4.px),
            child: Text(
              errorText!.value,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: ColorConstants.error,
                  fontSize: 12.px),
            ),
          ),
      ],
    ));
  }
}

class DiagonalStripesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.withOpacity(0.2)
      ..strokeWidth = .7;

    const double gap = 7;
    for (double i = -size.height; i < size.width; i += gap) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i + size.height, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


