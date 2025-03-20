import 'package:blitz_trader/Utility/UIKit.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ColorConstants.dart';
import '../../../../Utility/ImageConstants.dart';
import '../controllers/subscription_setup_controller.dart';

class SubscriptionSetupView extends GetView<SubscriptionSetupController> {
  const SubscriptionSetupView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      controller.count.value;
      return Scaffold(

        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding:  EdgeInsets.all(25.px),
                child: Row(
                  children: [
                    InkWell(
                      onTap: ()=> Get.back(),
                      child: Icon(
                        Icons.arrow_back_ios_outlined,
                        size: 20.px,
                        color: ColorConstants.primaryText,
                      ),
                    ),

                    SizedBox(width: 12.px,),
                    Text(
                      "Subscription Setup",
                      style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.px,
                        color: ColorConstants.primaryText,
                      ),
                    )
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  children: [
                    Container(
                       color: ColorConstants.primary.withAlpha((0.05 * 255).toInt()),
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                        SizedBox(height: 40.px,),
                        Container(
                          height: 45.px,
                          width: 45.px,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xff9AD9CD).withAlpha((0.65 * 255).toInt()),
                          ),
                          child: Center(
                            child: Text(
                              "BR",
                              style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14.px,
                                color: ColorConstants.primaryText,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10.px,),
                        Text(
                          "BankNifty Tiger",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 16.px,
                            color: ColorConstants.primaryText,
                          ),
                        ),
                        Text(
                          "by Om Sharma",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 10.px,
                            color: ColorConstants.subText,
                          ),
                        ),
                        Padding(
                          padding:  EdgeInsets.all(30.px),
                          child: Text(
                            textAlign: TextAlign.center,
                            "Lorem ipsum dolor sit amet, qui copiosae scaevola efficiantur ea. Nullam latine urbanitas mei ei, duo te choro saperet erroribus, evertitur adipiscing ei eos.",
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.px,
                              color: ColorConstants.subText,
                            ),
                          ),
                        ),
                        Padding(
                        padding:  EdgeInsets.only(bottom: 10.px,left: 15.px,right: 15.px),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(4.px)),
                            color: ColorConstants.background
                          ),
                          child: Padding(
                            padding:  EdgeInsets.all(15.px),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                              Row(
                                spacing: 10.px,
                                children: [
                                  Image.asset(
                                    ImageConstants.appIcon,
                                    fit: BoxFit.fill,
                                    height: 25.px,
                                    width: 25.px,
                                  ),
                                  Text(
                                    textAlign: TextAlign.center,
                                    "Capital in Wallet",
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                ],
                              ),
                                Text(
                                  textAlign: TextAlign.center,
                                  "8,000 INR",
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.px,
                                    color: ColorConstants.primaryText,
                                  ),
                                ),
                            ],
                            ),
                          ),

                        ),

                      ),
                        Padding(
                          padding:  EdgeInsets.only(left: 15.px,right: 15.px,bottom: 10.px),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 7.px,
                                color: ColorConstants.primaryText, // Default text color
                              ),
                              children: [
                                const TextSpan(text: "Lorem ipsum dolor sit amet, qui copiosae scaevola efficiantur ea. Nullam latine urbanitas mei ei, duo te choro saperet erroribus, "),
                                TextSpan(
                                  text: "evertitur adipiscing ei eos.",
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 7.px,
                                    color: ColorConstants.primary, // Default text color
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      // Perform action on click
                                      print("Clicked on 'evertitur adipiscing ei eos.'");
                                    },
                                ),
                              ],
                            ),
                          ),

                        ),

                        Padding(
                          padding:  EdgeInsets.all(30.px),
                          child: Text(
                            textAlign: TextAlign.center,
                            "Pick a Subscription That Fits You",
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 16.px,
                              color: ColorConstants.primaryText,
                            ),
                          ),
                        ),

                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 30.px),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                color: ColorConstants.background
                            ),
                            child: Padding(
                              padding:  EdgeInsets.all(15.px),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    spacing: 8.px,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                     children: [
                                      Text(
                                        textAlign: TextAlign.center,
                                        "1 x",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 20.px,
                                          color: ColorConstants.primaryText,
                                        ),
                                      ),
                                      Text(
                                        textAlign: TextAlign.center,
                                        "Equal",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14.px,
                                          color: ColorConstants.primaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 12.px,),
                                  UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                                  SizedBox(height: 12.px,),
                                  Text(
                                    textAlign: TextAlign.center,
                                    "Monthly Minimum Capital Required ",
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    textAlign: TextAlign.center,
                                    "15000 INR / month",
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.px,
                                      color: ColorConstants.primaryText,
                                    ),
                                  ),
                                  SizedBox(height: 12.px,),

                                  UIKit.commonEB(context, onPressed: (){},
                                      text: "Subscribe for 500 INR per month",
                                      borderRadius:20.px,
                                      height: 35.px,
                                      buttonFontSize: 14.px)

                                ],
                              ),
                            ),

                          ),
                        ),
                        SizedBox(height: 10.px,),

                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 30.px),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                color: ColorConstants.background
                            ),
                            child: Padding(
                              padding:  EdgeInsets.all(15.px),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    spacing: 8.px,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                     children: [
                                      Text(
                                        textAlign: TextAlign.center,
                                        "2 x",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 20.px,
                                          color: ColorConstants.primaryText,
                                        ),
                                      ),
                                      Text(
                                        textAlign: TextAlign.center,
                                        "Equal",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14.px,
                                          color: ColorConstants.primaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 12.px,),
                                  UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                                  SizedBox(height: 12.px,),
                                  Text(
                                    textAlign: TextAlign.center,
                                    "Monthly Minimum Capital Required ",
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    textAlign: TextAlign.center,
                                    "15000 INR / month",
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.px,
                                      color: ColorConstants.primaryText,
                                    ),
                                  ),
                                  SizedBox(height: 12.px,),

                                  UIKit.commonEB(context, onPressed: (){},
                                      text: "Subscribe for 700 INR per month",
                                      borderRadius:20.px,
                                      height: 35.px,
                                      buttonFontSize: 14.px)

                                ],
                              ),
                            ),

                          ),
                        ), SizedBox(height: 10.px,),

                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 30.px),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                color: ColorConstants.background
                            ),
                            child: Padding(
                              padding:  EdgeInsets.all(15.px),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    spacing: 8.px,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                     children: [
                                      Text(
                                        textAlign: TextAlign.center,
                                        "3 x",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 20.px,
                                          color: ColorConstants.primaryText,
                                        ),
                                      ),
                                      Text(
                                        textAlign: TextAlign.center,
                                        "Equal",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14.px,
                                          color: ColorConstants.primaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 12.px,),
                                  UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                                  SizedBox(height: 12.px,),
                                  Text(
                                    textAlign: TextAlign.center,
                                    "Monthly Minimum Capital Required ",
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    textAlign: TextAlign.center,
                                    "15000 INR / month",
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.px,
                                      color: ColorConstants.primaryText,
                                    ),
                                  ),
                                  SizedBox(height: 12.px,),

                                  UIKit.commonEB(context, onPressed: (){},
                                      text: "Subscribe for 900 INR per month",
                                      borderRadius:20.px,
                                      height: 35.px,
                                      buttonFontSize: 14.px)

                                ],
                              ),
                            ),

                          ),
                        ),
                        SizedBox(height: 40.px,),
                        Column(
                          spacing: 15.px,
                          children: [
                            Text(
                              textAlign: TextAlign.center,
                              "Risk Warning",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 16.px,
                                color: ColorConstants.primaryText,
                              ),
                            ),
                            Image.asset(
                              ImageConstants.warning,
                              fit: BoxFit.fill,
                              height: 80.px,
                             ),
                            Padding(
                              padding:  EdgeInsets.symmetric(horizontal: 25.px),
                              child: Text(
                                textAlign: TextAlign.center,
                                "Trading foreign exchange on margin carries a high level of risk, and may not be suitable for all investors. The high degree of leverage can work against you as well as for you. Before deciding to trade foreign exchange you should carefully consider your investment objectives, level of experience, and risk appetite. The possibility exists that you could sustain a loss of some or all of your initial investment and therefore you should not invest money that you cannot afford to lose. You should be aware of all the risks associated with foreign exchange trading, and seek advice from an independent financial advisor if you have any doubts.",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30.px,),
                        Container(
                          padding: EdgeInsets.all(25.px),
                          width: double.infinity,
                          decoration: BoxDecoration(color: Color(0xffABABAB).withAlpha((0.15 * 255).toInt()),
                            borderRadius: BorderRadius.only(topRight: Radius.circular(25.px) , topLeft: Radius.circular(25.px)),

                          ),
                          child:
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 30.px,
                          children: [
                            Text(
                              textAlign: TextAlign.center,
                              "Your questions, answered",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 20.px,
                                color: ColorConstants.primaryText,
                              ),
                            ),

                            commonCardForDropDownView(
                              title: 'How does Quantxpress BlizTrader work?',
                              subtitle: '''Blitz Trader offers advanced trade execution capabilities that can be easily customized and integrated into trading strategies, allowing for efficient order routing and execution. Our execution framework empowers your strategy to quote the market like HFT player ''',
                              dropDownValue: controller.dropDownValue1.value,
                              onTap: () {
                                controller.dropDownValue1.value = !controller.dropDownValue1.value;
                                controller.count.value++;
                              },
                            ),

                            commonCardForDropDownView(
                              title: 'How does Quantxpress BlizTrader work?',
                              subtitle: '''Blitz Trader offers advanced trade execution capabilities that can be easily customized and integrated into trading strategies, allowing for efficient order routing and execution. Our execution framework empowers your strategy to quote the market like HFT player ''',
                              dropDownValue: controller.dropDownValue2.value,
                              onTap: () {
                                controller.dropDownValue2.value = !controller.dropDownValue2.value;
                                controller.count.value++;
                              },
                            ),

                            commonCardForDropDownView(
                              title: 'How does Quantxpress BlizTrader work?',
                              subtitle: '''Blitz Trader offers advanced trade execution capabilities that can be easily customized and integrated into trading strategies, allowing for efficient order routing and execution. Our execution framework empowers your strategy to quote the market like HFT player ''',
                              dropDownValue: controller.dropDownValue3.value,
                              onTap: () {
                                controller.dropDownValue3.value = !controller.dropDownValue3.value;
                                controller.count.value++;
                              },
                            ),

                            commonCardForDropDownView(
                              title: 'How does Quantxpress BlizTrader work?',
                              subtitle: '''Blitz Trader offers advanced trade execution capabilities that can be easily customized and integrated into trading strategies, allowing for efficient order routing and execution. Our execution framework empowers your strategy to quote the market like HFT player ''',
                              dropDownValue: controller.dropDownValue4.value,
                              onTap: () {
                                controller.dropDownValue4.value = !controller.dropDownValue4.value;
                                controller.count.value++;
                              },
                            )
                          ],
                        ),
                          )

                      ],
                      )


                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      );
    });
  }
  Widget commonCardForDropDownView({
    required String title,
    required String subtitle,
    required bool dropDownValue,
    GestureTapCallback? onTap,
   }) => GestureDetector(
    onTap: onTap,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: titleTextView(text: title, fontSize: 16.px),
            ),
            if(!dropDownValue)
            Icon(
              Icons.add,
              color: ColorConstants.primaryText,
              size: 24.px,
            )
          ],
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          constraints: BoxConstraints(maxHeight: dropDownValue ? 150 : 0),
          curve: Curves.fastOutSlowIn,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.px),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 10.px),
            child: subTitleTextView(text: subtitle),
          ),
        ),
        SizedBox(height: 12.px),
        UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0,color: Color(0xffABABAB).withAlpha((0.15 * 255).toInt())),
      ],
    ),
  );
  Widget titleTextView({required String text, Color? color, double? fontSize, FontWeight? fontWeight}) => Text(
    text,
    style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
      color: ColorConstants.primaryText,
      fontSize: fontSize ?? 20.px,
      fontWeight: fontWeight ?? FontWeight.w700,
    ),
    maxLines: 3,
    overflow: TextOverflow.ellipsis,
  );

  Widget subTitleTextView({required String text, double? fontSize, Color? color}) => Text(
    text,
    style: Theme.of(Get.context!).textTheme.titleSmall?.copyWith(fontSize: 15.px, color: ColorConstants.text),
    softWrap: true, // Ensures text wraps naturally

  );

}
