import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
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
             // Container(color:Color(0xFFF9E5B2),),
             // Container(color:Color(0xFFfff9e4),),
              Center( // This will center the Column
                child: Column(
                  spacing: 25.px,
                  mainAxisSize: MainAxisSize.min,
                  // Ensures Column only takes necessary space
                  children: [
                    Image.asset(
                      ImageConstants.appIcon,
                      fit: BoxFit.contain,
                      height: 350.px,
                      width: 350.px,
                    ),
                    //
                    // Text(
                    //   Constants.appName,
                    //   style: Theme
                    //       .of(context)
                    //       .textTheme
                    //       .titleLarge
                    //       ?.copyWith(fontWeight: FontWeight.w700,
                    //       fontSize: 32.px,
                    //       color: ColorConstants.background),
                    // )
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 16.px),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Text(
                    controller.version.value,
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w600,
                        fontSize: 14.px,
                        color: Colors.black),
                  ),
                ),
              )

            ],
          )
      );
    });
  }
}
/*==============================
TS
  // Convert ArrayBuffer to Buffer
  const buf = Buffer.from(arrayBuffer)

  const messageCode = buf.readInt32LE(0)
  const userId = buf.slice(4, 40).toString('utf-8').replace(/\0/g, '')

  // first 40 bytes are header, rest is the message
  const temp = new ByteBuffer(new Uint8Array(buf.subarray(40).buffer));

  console.log('MessageCode:', messageCode, 'UserId:', userId)
=============================*/