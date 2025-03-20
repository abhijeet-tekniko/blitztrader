

import 'package:blitz_trader/Utility/ColorConstants.dart';
import 'package:blitz_trader/Utility/UIKit.dart';
import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Utility/ImageConstants.dart';


import '../controllers/strategies_detail_controller.dart';



class ReadMoreText extends StatefulWidget {
  final String text;
  final int maxLines;
  final TextStyle? style;

  const ReadMoreText({
    required this.text,
    this.maxLines = 7,
    this.style,
    Key? key,
  }) : super(key: key);

  @override
  _ReadMoreTextState createState() => _ReadMoreTextState();
}

class _ReadMoreTextState extends State<ReadMoreText> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: _isExpanded ? null : widget.maxLines,
          overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: widget.style,
        ),
        InkWell(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: Text(
            _isExpanded ? "Read Less" : "Read More",
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 12.px,
              color: ColorConstants.primary,
            ),
          ),
        ),
      ],
    );
  }
}



class StrategiesDetailView extends GetView<StrategiesDetailController> {
  const StrategiesDetailView({super.key});
  @override
  Widget build(BuildContext context) {



    return Obx(() {


      controller.count.value;
      return Scaffold(
      backgroundColor: ColorConstants.background,
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 105.px),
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
                      color: ColorConstants.primary.withAlpha((0.05 * 255).toInt()),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.px, vertical: 10.px),
                  child: Column(
                    spacing: 16.px,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            spacing: 12.px,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: 30.px,
                                width: 30.px,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: ColorConstants.green.withAlpha((0.15 * 255).toInt()),
                                ),
                                child: Center(
                                  child: Text(
                                    "BR",
                                    style: Theme.of(Get.context!).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12.px,
                                      color: ColorConstants.primaryText,
                                    ),
                                  ),
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "BankNifty Rider",
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
                                      color: ColorConstants.primaryText,
                                    ),
                                  ),
                                  Text(
                                    "Om Sharma",
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () {
                              Get.back();
                            },
                            child: Transform.rotate(
                              angle: 45 * (3.141592653589793 / 180), // Convert degrees to radians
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
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Minimum Capital",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color:
                                  ColorConstants.subText,
                                ),
                              ),
                              Text(
                                "15000",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.px,
                                  color: ColorConstants
                                      .primaryText,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                "DD",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color:
                                  ColorConstants.subText,
                                ),
                              ),
                              Text(
                                "19.45%",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.px,
                                  color: ColorConstants
                                      .primaryText,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                "ROI",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color:
                                  ColorConstants.subText,
                                ),
                              ),
                              Text(
                                "149.45%",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.px,
                                  color: ColorConstants
                                      .green,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Risk Level",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color:
                                  ColorConstants.subText,
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(Radius.circular(4.px)),
                                  color: ColorConstants.green.withAlpha((0.10 * 255).toInt()),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                                child: Text(
                                  "Normal",
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.green,
                                  ),
                                ),
                              ),
                            ],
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
      body: ListView(
        children: [
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16.px),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: 12.px,),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: ColorConstants.background,
                      borderRadius: BorderRadius.all(Radius.circular(4.px)),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha((0.07 * 255).toInt()), // Shadow color with opacity
                          blurRadius: 20, // Softness of the shadow
                          spreadRadius: 1, // How much the shadow spreads
                          offset: Offset(3, 3), // Position of the shadow (X, Y)
                        )
                      ]
                  ),
                  child: Padding(

                    padding:  EdgeInsets.all( 20),
                    child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Description",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 12.px,
                            color: ColorConstants.primaryText,
                          ),
                        ),
                        SizedBox(height: 5), // Adjust space between title and text
                        ReadMoreText(
                          text: "The algorithm trades Bank Nifty options by leveraging time decay, particularly in at-the-money (ATM) options, which experience the fastest rate of decay. It can run throughout the day or be used selectively in a sideways market, with higher profitability near expiry due to increased Theta decay. A straddle strategy is deployed when the index nears a round figure, aiming to capitalize on minor reversals or pauses after sharp spikes, especially when premiums are inflated.",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 12.px,
                            color: ColorConstants.subText,
                          ),
                        ),

                      ],
                    ),

                  ),
                ),
                SizedBox(height: 20.px,),


                 Container(
                  decoration: BoxDecoration(
                      color: ColorConstants.background,
                      borderRadius: BorderRadius.all(Radius.circular(4.px)),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha((0.07 * 255).toInt()), // Shadow color with opacity
                          blurRadius: 20, // Softness of the shadow
                          spreadRadius: 1, // How much the shadow spreads
                          offset: Offset(3, 3), // Position of the shadow (X, Y)
                        )
                      ]
                  ),
                  child: Padding(

                    padding:  EdgeInsets.all(   12.px),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 12.px,
                      children: [
                        Text(
                          "General Parameter",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 12.px,
                            color: ColorConstants.primaryText,
                          ),
                        ),




                        Column(
                          spacing: 8.px,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Underlying",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "Nifty & Banknifty weekly options",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Trading pattern",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "Intraday trade only",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Participation",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "Daily",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Ticket Size",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "Rs. 9 lakh",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "AMC / Profit Sharing",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "Nil",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Historic Return",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "18-20% p.a",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Historic Draw Down",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "12% p.a",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Start Time",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "10:15 am",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "End Time",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "02:45 pm",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "AMC / Profit Sharing",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "Nil",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Risk Management",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "Strategy trades are fully hedge,\nwhich helps in limiting draw down\nand enhance safety of capital.   ",
                                  textAlign: TextAlign.start,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(

                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.px,
                                    color: ColorConstants.text,
                                  ),
                                ),
                              ],
                            ),


                          ],
                        ),

                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24.px,),

              ],
            ),
          ),

        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: ColorConstants.background,
            boxShadow: [
              BoxShadow(
                color: ColorConstants.primary.withAlpha((0.10 * 255).toInt()),
                blurRadius: 20,
                spreadRadius: 2,
                offset: Offset(0, -8),
              ),
            ],
          ),
          padding: EdgeInsets.symmetric(horizontal: 25.px, vertical: 10.px),
          child: Row(

            children: [
              Container(

                  height: 35.px,
                  width: 35.px,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorConstants.bolder,  // Border color
                      width: 1.0,          // Border width
                    ),
                  ),
                  child: Icon(Icons.favorite_border, color: ColorConstants.subText, size: 20.px)),
              SizedBox(width: 12.px),
              Expanded(child: UIKit.commonEB(context, onPressed: () { Get.toNamed(Routes.SUBSCRIPTION_SETUP);}, text: "SUBSCRIBE", buttonColor: Color(0xffFF3030))),
            ],
          ),
        ),
      ),
    );
    }
    );
  }
}

