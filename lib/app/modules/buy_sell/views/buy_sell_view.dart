import 'dart:async';
import 'dart:math';

import 'package:blitz_trader/Utility/Utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/ModalProgress.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Validator.dart';
import '../../home/views/CustomTextField.dart';
import '../controllers/buy_sell_controller.dart';

class BuySellView extends GetView<BuySellController> {
  const BuySellView({super.key});
  @override
  Widget build(BuildContext context) {
    Timer? _holdTimer;
    void _stopHold() {
      if (_holdTimer != null) {
        _holdTimer!.cancel();
        _holdTimer = null;
      }
    }
    return Obx(() {
      if(controller.orderType[controller.selectedOrderTypeIndex.value] == "Market" || controller.orderType[controller.selectedOrderTypeIndex.value] == "SL-M") {
        controller.startPriceController.text = double.tryParse(controller.stockData.value?.lTP ?? '')?.toStringAsFixed(2) ?? '';
      }
      return Scaffold(
            backgroundColor: ColorConstants.background,
            appBar: PreferredSize(
              preferredSize: Size(double.infinity, 82.px),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: ColorConstants.background,
                        boxShadow: [
                          BoxShadow(
                            color: ColorConstants.primary
                                .withAlpha((0.05 * 255).toInt()),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.px, vertical: 10.px),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      controller.instrumentName.value,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.px,
                                            color: ColorConstants.primaryText,
                                          ),
                                    ),
                                    Text(
                                      controller.exchangeSegment.value,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 10.px,
                                            color: ColorConstants.subText,
                                          ),
                                    ),
                                  ],
                                ),
                                InkWell(
                                  onTap: () {
                                    Get.back();
                                  },
                                  child: Transform.rotate(
                                    angle: 45 * (3.141592653589793 / 180),
                                    // Convert degrees to radians
                                    child: Image.asset(
                                      ImageConstants.plusCircle,
                                      height: 18.px,
                                      width: 18.px,
                                      colorBlendMode: BlendMode.srcIn,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "RS. ${double.tryParse(controller.stockData.value?.lTP ?? '')?.toStringAsFixed(2) ?? ''}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 20.px,
                                            color: ColorConstants.green,
                                          ),
                                    ),
                                    SizedBox(width: 5.px),
                                    Builder(
                                      builder: (context) {
                                        double ltp = double.tryParse(controller
                                                    .stockData.value?.lTP ??
                                                '') ??
                                            0.0;
                                        double close = double.tryParse(
                                                controller.stockData.value
                                                        ?.close ??
                                                    '') ??
                                            0.0;

                                        double change = ltp - close;
                                        double changePercent = close == 0
                                            ? 0.0
                                            : (change / close) * 100;

                                        Color textColor = change < 0
                                            ? Colors.red
                                            : Colors.green;

                                        String displayText =
                                            "${change >= 0 ? '+' : ''}${change.toStringAsFixed(2)} "
                                            "(${changePercent.toStringAsFixed(2)}%)";

                                        return Text(
                                          displayText,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12.px,
                                                color: textColor,
                                              ),
                                        );
                                      },
                                    )
                                  ],
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(4.px)),
                                    color: ColorConstants.primary
                                        .withAlpha((0.10 * 255).toInt()),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 8.px, vertical: 4.px),
                                  child: Text(
                                    controller.exchange.value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.px,
                                          color: ColorConstants.primary,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            body: ModalProgress(
              isLoader: controller.isLoading.value,
              inAsyncCall: true,
              child: Padding(
                padding: EdgeInsets.all(12.px),
                child: ListView(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: ColorConstants.background,
                          borderRadius: BorderRadius.all(Radius.circular(4.px)),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withAlpha((0.07 * 255).toInt()),
                              // Shadow color with opacity
                              blurRadius: 20,
                              // Softness of the shadow
                              spreadRadius: 1,
                              // How much the shadow spreads
                              offset:
                                  Offset(3, 3), // Position of the shadow (X, Y)
                            )
                          ]),
                      child: Padding(
                          padding: EdgeInsets.all(6.px),
                          child: Row(
                            spacing: 12.px,
                            children: [
                              Expanded(
                                  child: GestureDetector(
                                onTap: () {
                                  controller.isLongTerm.value = true;
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: controller.isLongTerm.value
                                        ? ColorConstants.primary
                                            .withAlpha((0.12 * 255).toInt())
                                        : null,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(4.px)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(12.px),
                                    child: Center(
                                      child: Text(
                                        "LONGTERM",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.px,
                                              color: ColorConstants.primary,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              )),
                              Expanded(
                                  child: GestureDetector(
                                onTap: () {
                                  controller.isLongTerm.value = false;
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: !controller.isLongTerm.value
                                        ? ColorConstants.primary
                                            .withAlpha((0.12 * 255).toInt())
                                        : null,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(4.px)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(12.px),
                                    child: Center(
                                      child: Text(
                                        "INTRADAY",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.px,
                                              color: ColorConstants.primary,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              )),
                            ],
                          )),
                    ),
                    SizedBox(
                      height: 12.px,
                    ),
                    Container(
                        decoration: BoxDecoration(
                            color: ColorConstants.background,
                            borderRadius:
                                BorderRadius.all(Radius.circular(4.px)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withAlpha((0.07 * 255).toInt()),
                                // Shadow color with opacity
                                blurRadius: 20,
                                // Softness of the shadow
                                spreadRadius: 1,
                                // How much the shadow spreads
                                offset: Offset(
                                    3, 3), // Position of the shadow (X, Y)
                              )
                            ]),
                        child: Padding(
                            padding: EdgeInsets.all(12.px),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Quantity",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.px,
                                            color: ColorConstants.text,
                                          )),
                                  SizedBox(
                                    height: 12.px,
                                  ),
                                  Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      spacing: 12.px, children: [
                                    Listener(
                                      onPointerDown: (_) {
                                        controller.updateQuantity(isAdd: false); // Call once

                                        _holdTimer?.cancel(); // Just in case
                                        _holdTimer = Timer.periodic(Duration(milliseconds: 150), (timer) {
                                          controller.updateQuantity(isAdd: false);
                                        });
                                      },
                                      onPointerUp: (_) {
                                        _stopHold();
                                      },
                                      child: Container(
                                        height: 40.px,
                                        width: 40.px,
                                        decoration: BoxDecoration(
                                          color: ColorConstants.background,
                                          borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                          border: Border.all(color: ColorConstants.bolder, width: 1.px),
                                        ),
                                        child: Center(child: Text("-")),
                                      ),
                                    ),
                                    Expanded(
                                        child: CustomTextField(
                                      hintText: "Enter Quantity",
                                      controller: controller.quantityController,
                                      validator: (value) {
                                        if (value != null && value.isEmpty) {
                                          controller.quantityController.text = "0";
                                        }
                                        // return Validator.isEmpty(value: value);
                                      },
                                      keyboardType: TextInputType.number,
                                      focusNode: controller.quantityFocusNode,
                                      errorText: controller.quantityError,
                                    )),

                                    Listener(
                                      onPointerDown: (_) {
                                        controller.updateQuantity(isAdd: true); // Call once

                                        _holdTimer?.cancel(); // Just in case
                                        _holdTimer = Timer.periodic(Duration(milliseconds: 150), (timer) {
                                          controller.updateQuantity(isAdd: true);
                                        });
                                      },
                                      onPointerUp: (_) {
                                        Utils.log(msg: "_stopHold();");
                                        _stopHold();
                                      },
                                      child: Container(
                                        height: 40.px,
                                        width: 40.px,
                                        decoration: BoxDecoration(
                                          color: ColorConstants.background,
                                          borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                          border: Border.all(color: ColorConstants.bolder, width: 1.px),
                                        ),
                                        child: Center(child: Text("+")),
                                      ),
                                    )
                                  ]),
                                  SizedBox(
                                    height: 12.px,
                                  ),
                                  Row(
                                      spacing: 12.px,
                                      children: List.generate(4, (i) {
                                        return Expanded(
                                            child: GestureDetector(
                                          onTap: () {
                                            controller.selectedOrderTypeIndex
                                                .value = i;
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: controller
                                                            .selectedOrderTypeIndex
                                                            .value ==
                                                        i
                                                    ? ColorConstants.primary
                                                        .withAlpha((0.12 * 255)
                                                            .toInt())
                                                    : null,
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(4.px)),
                                                border: Border.all(
                                                    color:
                                                        ColorConstants.bolder)),
                                            child: Padding(
                                              padding: EdgeInsets.all(8.px),
                                              child: Center(
                                                child: Text(
                                                  controller.orderType[i],
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .titleLarge
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 12.px,
                                                        color: ColorConstants
                                                            .primary,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ));
                                      })),
                                  SizedBox(
                                    height: 12.px,
                                  ),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    spacing: 12.px,
                                    children: [
                                      Expanded(
                                          child: CustomTextField(
                                        heading: controller.orderType[controller.selectedOrderTypeIndex.value] == "Market" ? "Market Price" :"Price",
                                        readOnly: controller.orderType[controller.selectedOrderTypeIndex.value] == "Market" || controller.orderType[controller.selectedOrderTypeIndex.value] == "SL-M",
                                        headingStyle: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14.px,
                                                color: ColorConstants.text),
                                        hintText: "Enter Price",
                                        controller:
                                            controller.startPriceController,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            controller.startPriceController
                                                .text = "0";
                                          }
                                          // return Validator.isEmpty(value: value);
                                        },
                                        keyboardType: TextInputType.number,
                                        focusNode:
                                            controller.startPriceFocusNode,
                                        errorText: controller.startPriceError,
                                      )),
                                      Expanded(
                                          child: CustomTextField(
                                        heading: "Stop Price",
                                        readOnly: controller.orderType[controller.selectedOrderTypeIndex.value] == "Market" || controller.orderType[controller.selectedOrderTypeIndex.value] == "Limit",
                                        headingStyle: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14.px,
                                                color: ColorConstants.text),
                                        hintText: "Enter Stop Price",
                                        controller:
                                            controller.stopPriceController,
                                        validator: (value) {
                                          if (value != null && value.isEmpty) {
                                            controller
                                                .stopPriceController.text = "0";
                                          }
                                          // return Validator.isEmpty(value: value);
                                        },
                                        keyboardType: TextInputType.number,
                                        focusNode:
                                            controller.stopPriceFocusNode,
                                        errorText: controller.stopPriceError,
                                      ))
                                    ],
                                  )
                                ]))),
                    GestureDetector(
                      onTap: () {
                        controller.isShowAdvance.value =
                            !controller.isShowAdvance.value;
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.px),
                        child: Row(
                          children: [
                            Text(
                              controller.isShowAdvance.value
                                  ? "Show Advanced"
                                  : "Hide Advanced",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.primary,
                                  ),
                            ),
                            Transform.rotate(
                                angle: controller.isShowAdvance.value
                                    ? pi / 2
                                    : -pi /
                                        2, // ±90° // Convert degrees to radians
                                child: Icon(
                                  Icons.chevron_right_rounded,
                                  size: 20.px,
                                  color: ColorConstants.primary,
                                ))
                          ],
                        ),
                      ),
                    ),
                    if (!controller.isShowAdvance.value)
                      Container(
                          decoration: BoxDecoration(
                              color: ColorConstants.background,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(4.px)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black
                                      .withAlpha((0.07 * 255).toInt()),
                                  // Shadow color with opacity
                                  blurRadius: 20,
                                  // Softness of the shadow
                                  spreadRadius: 1,
                                  // How much the shadow spreads
                                  offset: Offset(
                                      3, 3), // Position of the shadow (X, Y)
                                )
                              ]),
                          child: Padding(
                              padding: EdgeInsets.all(12.px),
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Validity",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.px,
                                              color: ColorConstants.text,
                                            )),
                                    SizedBox(
                                      height: 12.px,
                                    ),
                                    Row(
                                        spacing: 12.px,
                                        children: List.generate(controller.advanceType.length, (i) {
                                          return Expanded(
                                              child: GestureDetector(
                                                onTapDown: (TapDownDetails details) {
                                                  // Show tooltip when tapped
                                                  final tapPosition = details.globalPosition;
                                                  controller.showCustomTooltip(context, controller.advanceTypeToolTip[i], tapPosition);

                                                  // Your original logic
                                                  controller.selectedAdvanceTypeIndex.value = i;
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      color: controller.selectedAdvanceTypeIndex.value == i ?
                                                      ColorConstants.primary.withAlpha((0.12 * 255).toInt()) :
                                                      null,
                                                      borderRadius: BorderRadius.all(
                                                          Radius.circular(4.px)),
                                                      border: Border.all(
                                                          color: ColorConstants
                                                              .bolder)),
                                                  child: Padding(
                                                    padding: EdgeInsets.all(8.px),
                                                    child: Center(
                                                      child: Text(
                                                        controller.advanceType[i],
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .titleLarge
                                                            ?.copyWith(
                                                          fontWeight:
                                                          FontWeight.w500,
                                                          fontSize: 12.px,
                                                          color: ColorConstants
                                                              .primary,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ));
                                        })),
                                    SizedBox(
                                      height: 12.px,
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: CustomTextField(
                                            heading: "Disclose Qty.",
                                            headingStyle: Theme.of(context)
                                                .textTheme
                                                .titleLarge
                                                ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14.px,
                                                    color: ColorConstants.text),
                                            hintText: "Enter Price",
                                            controller: controller
                                                .discloseQtyController,
                                            validator: (value) {
                                              if (value != null &&
                                                  value.isEmpty) {
                                                controller.discloseQtyController
                                                    .text = "0";
                                              }

                                              // // return Validator.isEmpty(value: value);
                                            },
                                            keyboardType: TextInputType.number,
                                            focusNode:
                                                controller.discloseQtyFocusNode,
                                            errorText:
                                                controller.discloseQtyError,
                                          ),
                                        ),
                                        Expanded(child: SizedBox())
                                      ],
                                    )
                                  ])))
                  ],
                ),
              ),
            ),
            bottomNavigationBar: SafeArea(
              child: Container(
                decoration: BoxDecoration(
                  color: ColorConstants.background,
                  boxShadow: [
                    BoxShadow(
                      color: ColorConstants.primary
                          .withAlpha((0.10 * 255).toInt()),
                      blurRadius: 20,
                      spreadRadius: 2,
                      offset: Offset(0, -8),
                    ),
                  ],
                ),
                padding:
                    EdgeInsets.symmetric(horizontal: 16.px, vertical: 10.px),
                child: Column(
                  spacing: 12.px,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Margin Required (Approx)",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                            ),
                            Text(
                              "RS. _",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.px,
                                    color: ColorConstants.primaryText,
                                  ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Available Margin",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                            ),
                            Text(
                              "RS. ${controller.availableMargin.value}",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.px,
                                    color: ColorConstants.primaryText,
                                  ),
                            ),
                          ],
                        )
                      ],
                    ),
                    SwipeButton(
                      width: 250.px,
                      height: 60.px,
                      activeTrackColor: controller.isBuy.value
                          ? ColorConstants.primary
                              .withAlpha((0.85 * 255).toInt())
                          : ColorConstants.error
                              .withAlpha((0.85 * 255).toInt()),
                      activeThumbColor: ColorConstants.background,
                      thumbPadding: EdgeInsets.all(4.px),
                      thumb: Icon(
                        Icons.chevron_right_rounded,
                        color: controller.isBuy.value
                            ? ColorConstants.primary
                                .withAlpha((0.85 * 255).toInt())
                            : ColorConstants.error
                                .withAlpha((0.85 * 255).toInt()),
                        size: 50
                            .px, // ✅ Correct if you're using a screen utility like flutter_screenutil
                      ),
                      elevationThumb: 2,
                      child: Text(
                        controller.isBuy.value
                            ? "SWIPE TO BUY".toUpperCase()
                            : "SWIPE TO Sell".toUpperCase(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.px,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onSwipe: () {
                        controller.onBuySellClicked();
                      },
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }
}
