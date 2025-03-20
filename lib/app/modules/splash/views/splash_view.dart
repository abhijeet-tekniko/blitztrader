import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/Constants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});


  @override
  Widget build(BuildContext context) {

    return Obx(() {
      controller.count.value;
      return Scaffold(
          body: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                ImageConstants.splashBackground,
                fit: BoxFit.fill,
                width: double.infinity,
              ),
              Center( // This will center the Column
                child: Column(
                  spacing: 25.px,
                  mainAxisSize: MainAxisSize.min,
                  // Ensures Column only takes necessary space
                  children: [
                    Image.asset(
                      ImageConstants.appIcon,
                      fit: BoxFit.fill,
                      height: 110.px,
                      width: 110.px,
                    ),

                    Text(
                      Constants.appName,
                      style: Theme
                          .of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w700,
                          fontSize: 32.px,
                          color: ColorConstants.background),
                    )
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 16.px),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Text(
                    "Version 1.0.0",
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w600,
                        fontSize: 14.px,
                        color: ColorConstants.background.withAlpha(45)),
                  ),
                ),
              )

            ],
          )
      );
    });
  }
}
