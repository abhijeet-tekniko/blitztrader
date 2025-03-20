import 'package:blitz_trader/Utility/ColorConstants.dart';
import 'package:blitz_trader/Utility/UIKit.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../../../Utility/ImageConstants.dart';
import '../controllers/inside_stock_controller.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_core/src/theme/range_slider_theme.dart' ;
import 'package:syncfusion_flutter_core/src/theme/slider_theme.dart' ;
class ChartData {
  ChartData(this.x, this.y);
  final int x;
  final double y;
}

class InsideStockView extends GetView<InsideStockController> {
  const InsideStockView({super.key});
  @override
  Widget build(BuildContext context) {


      // final List<ChartData> chartData = [
      //   ChartData(1924, 400),
      //   ChartData(1925, 410),
      //   ChartData(1926, 405),
      //   ChartData(1927, 410),
      //   ChartData(1928, 350),
      //   ChartData(1929, 370),
      //   ChartData(1930, 500),
      //   ChartData(1931, 390),
      //   ChartData(1932, 450),
      //   ChartData(1933, 440),
      //   ChartData(1934, 350),
      //   ChartData(1935, 370),
      //   ChartData(1936, 480),
      //   ChartData(1937, 410),
      //   ChartData(1938, 530),
      //   ChartData(1939, 520),
      //   ChartData(1940, 390),
      //   ChartData(1941, 360),
      //   ChartData(1942, 405),
      //   ChartData(1943, 400),
      // ];

    List<ChartData> chartData = [
      ChartData(1, 27),
      ChartData(2, 21),
      ChartData(3, 032),
      ChartData(4, 045),
      ChartData(5, 60),
      ChartData(6, 57),
      ChartData(7, 84),
      ChartData(8, 42),
      ChartData(9, 50),
      ChartData(10, 97),
      ChartData(11, 104),
      ChartData(12, 93),
      ChartData(13, 97),
      ChartData(14, 104),
      ChartData(15, 94),
      ChartData(16, 89),
      ChartData(17, 83),
      ChartData(18, 91),
      ChartData(19, 77),
      ChartData(20, 90),
      ChartData(21, 109),
      ChartData(22, 125),
      ChartData(23, 114),
      ChartData(24, 106),
      ChartData(25, 122),
      ChartData(26, 115),
      ChartData(27, 130),
      ChartData(28, 118),
      ChartData(29, 109),
      ChartData(30, 97),
      ChartData(31, 101),
      ChartData(32, 110),
      ChartData(33, 123),
      ChartData(34, 134),
      ChartData(35, 143),
      ChartData(36, 151),
      ChartData(37, 170),
      ChartData(38, 157),
      ChartData(39, 152),
      ChartData(40, 150),
      ChartData(41, 167),
      ChartData(42, 162),
      ChartData(43, 147),
      ChartData(44, 137),
      ChartData(45, 123),
      ChartData(46, 135),
      ChartData(47, 152),
      ChartData(48, 154),
      ChartData(49, 146),
      ChartData(50, 133),
    ];

    final List<Color> color = <Color>[];
      // color.add(Colors.green[50]!);
      color.add(ColorConstants.background);
      color.add(Colors.green[50]!);
      color.add(Colors.green[200]!);

      final List<double> stops = <double>[];
      stops.add(0.0);
      stops.add(0.5);
      stops.add(1.0);

      final LinearGradient gradientColors =
      LinearGradient(colors: color, stops: stops,begin: Alignment.bottomCenter,  // Start from bottom
        end: Alignment.topCenter,       // End at top
      );
    return Obx(() => Scaffold(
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
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "ALOK Industries",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14.px,
                                  color: ColorConstants.primaryText,
                                ),
                              ),
                              Text(
                                "ALOK India Industries pvt. LTD.",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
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
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "RS. 23.45",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20.px,
                                  color: ColorConstants.green,
                                ),
                              ),
                              SizedBox(width: 5.px),
                              Text(
                                "-2.40 (0.01%)",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(4.px)),
                              color: ColorConstants.primary.withAlpha((0.10 * 255).toInt()),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                            child: Text(
                              "BSE",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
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
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.px),
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: ColorConstants.primary.withAlpha((0.10 * 255).toInt()),
                    blurRadius: 20,
                    spreadRadius: 1,
                    offset: Offset(0, 2),
                  ),
                ],
                color: ColorConstants.background,
                borderRadius: BorderRadius.all(Radius.circular(4.px)),
              ),
              height: 250,
              child: SfCartesianChart(
                plotAreaBorderWidth: 0,
                zoomPanBehavior: ZoomPanBehavior(
                  maximumZoomLevel: 0.3,
                  enablePinching: true,
                  zoomMode: ZoomMode.x,
                  enablePanning: true,
                ),
                primaryYAxis: NumericAxis(
                  labelFormat: '{value}mm',
                  isVisible: false,
                ),
                series: <CartesianSeries>[
                  AreaSeries<ChartData, int>(
                    dataSource: chartData,
                    borderColor: Colors.green[700]!,
                    borderWidth: 2,
                    xValueMapper: (ChartData data, _) => data.x,
                    yValueMapper: (ChartData data, _) => data.y,
                    gradient: gradientColors,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16.px),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Portfolio Holdings",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 16.px,
                    color: ColorConstants.primaryText,
                  ),
                ),
                SizedBox(height: 12.px,),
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

                    padding:  EdgeInsets.all( 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Profit",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 10.px,
                                color: ColorConstants.subText,
                              ),
                            ),
                            Text(
                              "RS. 343.53",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 12.px,
                                color: ColorConstants.green,
                              ),
                            ),
                          ],
                        ), Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Investment",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 10.px,
                                color: ColorConstants.subText,
                              ),
                            ),
                            Text(
                              "RS. 5,03,489",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 12.px,
                                color: ColorConstants.primaryText,
                              ),
                            ),
                          ],
                        ), Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Current Value",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 10.px,
                                color: ColorConstants.subText,
                              ),
                            ),
                            Text(
                              "RS. 5,03,489",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 12.px,
                                color: ColorConstants.primaryText,
                              ),
                            ),
                          ],
                        ),

                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20.px,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Market Depth",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.px,
                        color: ColorConstants.primaryText,
                      ),
                    ),
                    Text(
                      "Option Chain",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 10.px,
                        color: ColorConstants.primary,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.px,),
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

                    padding:  EdgeInsets.symmetric( vertical:  12.px),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "Order",
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                "Qty.",
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                "Bid",
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                "Ask",
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                "Qty.",
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                "Order",
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.px,),
                        UIKit.commonDivider(thickness: 1.px,endIndent: 0,indent: 0),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: 6,
                          itemBuilder: (context, index) {
                            return    Padding(
                                padding: EdgeInsets.symmetric(vertical: 10.px),
                                child:Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "5",
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.px,
                                          color: ColorConstants.primary,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        "7000",
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.px,
                                          color: ColorConstants.primary,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        "1289.45",
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.px,
                                          color: ColorConstants.primary,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        "1289.90",
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.px,
                                          color: ColorConstants.orange,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        "1500",
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.px,
                                          color: ColorConstants.orange,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        "2",
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.px,
                                          color: ColorConstants.orange,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                            );
                          },
                        ),
                        SizedBox(height: 12.px,),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                color: Color(0xff9AD9CD).withAlpha((0.65 * 255).toInt()),
                                child: Padding(
                                  padding:  EdgeInsets.symmetric(horizontal: 8.px),
                                  child: Text(
                                    "5",
                                    textAlign: TextAlign.end,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12.px,
                                      color: ColorConstants.green,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              color: Color(0xffDFEFFF),
                              width: 100.px,
                              child: Text(
                                "Total Qty",
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                color: Color(0xffF2A7A7).withAlpha((0.65 * 255).toInt()),
                                child: Padding(
                                  padding:  EdgeInsets.symmetric(horizontal: 8.px),
                                  child: Text(
                                    "1289.45",
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12.px,
                                      color: Color(0xff730A02),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          ],
                        )

                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24.px,),
                Text(
                  "Markets Today",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 16.px,
                    color: ColorConstants.primaryText,
                  ),
                ),
                SizedBox(height: 12.px,),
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
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Open",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    "1,254.90",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12.px,
                                      color: ColorConstants.primaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Prev. Close",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    "1,254.90",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12.px,
                                      color: ColorConstants.primaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "High",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    "1,254.90",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12.px,
                                      color: ColorConstants.primaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Low",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    "1,254.90",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12.px,
                                      color: ColorConstants.primaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          ],
                        ),

                        SfRangeSliderTheme(
                          data: SfRangeSliderThemeData(
                            trackCornerRadius: 12.px,
                            disabledActiveTrackColor: ColorConstants.green,
                            disabledInactiveTrackColor: ColorConstants.green.withAlpha((0.25 * 255).toInt()),
                            disabledActiveTickColor: Colors.orange,
                            disabledInactiveTickColor: Colors.orange[200],
                            disabledActiveMinorTickColor: Colors.orange,
                            disabledInactiveMinorTickColor: Colors.orange[200],
                            disabledActiveDividerColor: Colors.purple,
                            disabledInactiveDividerColor: Colors.purple[200],
                            disabledThumbColor:ColorConstants.green,
                          ),
                          child:  SfRangeSlider(
                            min: 0.0,
                            max: 100.0,
                            thumbShape: _SfThumbShape(),
                            values: controller.values.value,
                            // onChanged: null, // Disabled State
                            onChanged: (SfRangeValues newValues){
                              controller.values.value = newValues;
                            },
                            inactiveColor: ColorConstants.subText.withAlpha((0.25 * 255).toInt()),
                            activeColor: ColorConstants.green,
                            interval: 20,
                            showTicks: false,
                            showLabels: false,
                            enableTooltip: true,
                            minorTicksPerInterval: 1,

                          ),
                        ),

                        Column(
                          spacing: 8.px,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "LTQ",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "500",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Average Traded Price",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "1,275.26",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Total Traded Value",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "307.18 crs",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Volume",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "2,40,93,000",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Open Interest",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "0.00",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Day’s Range",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "1,253.20 - 1,290.80",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "OI",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "144027000",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Lower Circuit",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "500",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Upper Circuit",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "500",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Instrument ID",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "500",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Lot Size",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "500",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Tick Size",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "500",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                              ],
                            ),
                            UIKit.commonDivider(thickness: 1.2.px,endIndent: 0,indent: 0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Freeze Quantity",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
                                  ),
                                ),
                                Text(
                                  "500",
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.px,
                                    color: ColorConstants.subText,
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
          padding: EdgeInsets.symmetric(horizontal: 16.px, vertical: 10.px),
          child: Row(

            children: [
              Expanded(child: UIKit.commonEB(context, onPressed: () {}, text: "BUY")),
              SizedBox(width: 32.px),
              Expanded(child: UIKit.commonEB(context, onPressed: () {}, text: "SELL", buttonColor: Color(0xffFF3030))),
            ],
          ),
        ),
      ),
    )
    );
  }
}


class _SfThumbShape extends SfThumbShape {
  @override
  void paint(PaintingContext context, Offset center,
      {required RenderBox parentBox,
        required RenderBox? child,
        required SfSliderThemeData themeData,
        SfRangeValues? currentValues,
        dynamic currentValue,
        required Paint? paint,
        required Animation<double> enableAnimation,
        required TextDirection textDirection,
        required SfThumb? thumb}) {
    final Path path = Path();

    path.moveTo(center.dx, center.dy);
    path.lineTo(center.dx + 5, center.dy + 8);
    path.lineTo(center.dx - 5, center.dy + 8);
    path.close();
    context.canvas.drawPath(
        path,
        Paint()
          ..color =  Colors.black
          ..style = PaintingStyle.fill
          ..strokeWidth = 2);
  }
}