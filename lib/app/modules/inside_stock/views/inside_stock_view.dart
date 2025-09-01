import 'package:blitz_trader/Utility/ColorConstants.dart';
import 'package:blitz_trader/Utility/UIKit.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../../../Utility/ImageConstants.dart';
import '../../../../Utility/ModalProgress.dart';
import '../controllers/inside_stock_controller.dart';
 import 'package:syncfusion_flutter_core/src/theme/range_slider_theme.dart' ;
import 'package:syncfusion_flutter_charts/charts.dart' as charts;
import 'package:intl/intl.dart';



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

/*     [
            "2025-07-21T09:07:00",  Start time
            134.01, Open Price
            134.01, High Price
            134.01, Low Price
            134.01, Close Price (GOO)
            162     Volume
        ],*/


    // List<ChartData> chartData = [
    //   ChartData(1, 27),
    //   ChartData(2, 21),
    //   ChartData(3, 032),
    //   ChartData(4, 045),
    //   ChartData(5, 60),
    //   ChartData(6, 57),
    //   ChartData(7, 84),
    //   ChartData(8, 42),
    //   ChartData(9, 50),
    //   ChartData(10, 97),
    //   ChartData(11, 104),
    //   ChartData(12, 93),
    //   ChartData(13, 97),
    //   ChartData(14, 104),
    //   ChartData(15, 94),
    //   ChartData(16, 89),
    //   ChartData(17, 83),
    //   ChartData(18, 91),
    //   ChartData(19, 77),
    //   ChartData(20, 90),
    //   ChartData(21, 109),
    //   ChartData(22, 125),
    //   ChartData(23, 114),
    //   ChartData(24, 106),
    //   ChartData(25, 122),
    //   ChartData(26, 115),
    //   ChartData(27, 130),
    //   ChartData(28, 118),
    //   ChartData(29, 109),
    //   ChartData(30, 97),
    //   ChartData(31, 101),
    //   ChartData(32, 110),
    //   ChartData(33, 123),
    //   ChartData(34, 134),
    //   ChartData(35, 143),
    //   ChartData(36, 151),
    //   ChartData(37, 170),
    //   ChartData(38, 157),
    //   ChartData(39, 152),
    //   ChartData(40, 150),
    //   ChartData(41, 167),
    //   ChartData(42, 162),
    //   ChartData(43, 147),
    //   ChartData(44, 137),
    //   ChartData(45, 123),
    //   ChartData(46, 135),
    //   ChartData(47, 152),
    //   ChartData(48, 154),
    //   ChartData(49, 146),
    //   ChartData(50, 133),
    // ];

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

    DateFormat getDateFormatForDuration(String duration) {
      switch (duration) {
        case "1D":
          return DateFormat.Hm(); // HH:mm
        case "1W":
          return DateFormat('MMM d, HH:mm'); // e.g., Aug 11, 14:30
        case "1M":
          return DateFormat('MMM d'); // e.g., Aug 11
        case "6M":
        case "1Y":
          return DateFormat('d MMM yyyy'); // e.g., Aug 2025
        default:
          return DateFormat.Hm();
      }
    }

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
                                controller.instrumentName.value,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14.px,
                                  color: ColorConstants.primaryText,
                                ),
                              ),
                              Text(
                                controller.exchangeSegment.value,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.px,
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
                                "RS. ${double.tryParse(controller.stockData.value?.lTP ?? '')?.toStringAsFixed(2) ?? ''}",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20.px,
                                  color: ColorConstants.green,
                                ),
                              ),
                              SizedBox(width: 5.px),
                              Builder(
                                builder: (context) {
                                  double ltp = double.tryParse(controller.stockData.value?.lTP ?? '') ?? 0.0;
                                  double close = double.tryParse(controller.stockData.value?.close ?? '') ?? 0.0;

                                  double change = ltp - close;
                                  double changePercent = close == 0 ? 0.0 : (change / close) * 100;

                                  Color textColor = change < 0 ? Colors.red : Colors.green;

                                  String displayText = "${change >= 0 ? '+' : ''}${change.toStringAsFixed(2)} "
                                      "(${changePercent.toStringAsFixed(2)}%)";

                                  return Text(
                                    displayText,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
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
                              borderRadius: BorderRadius.all(Radius.circular(4.px)),
                              color: ColorConstants.primary.withAlpha((0.10 * 255).toInt()),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 8.px, vertical: 4.px),
                            child: Text(
                              controller.exchange.value,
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
      body:  ModalProgress(
        isLoader: controller.isLoading.value,
        inAsyncCall: true,
        child: ListView(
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
                 child:
                 Column(
                   children: [
                     SizedBox(
                       height: 250.px,
                       child: charts.SfCartesianChart(

                         backgroundColor: Colors.transparent,
                         plotAreaBorderWidth: 0,

                         zoomPanBehavior: charts.ZoomPanBehavior(
                           maximumZoomLevel: 0.1,
                           enablePinching: true,
                           zoomMode: charts.ZoomMode.x,
                           enablePanning: true,
                         ),
                         crosshairBehavior: charts.CrosshairBehavior(
                           enable: true,
                           activationMode: charts.ActivationMode.longPress,
                           lineType: charts.CrosshairLineType.both,
                           lineWidth: 1,
                           lineColor: Colors.grey,
                         ),

                         primaryXAxis: charts.DateTimeAxis(
                           edgeLabelPlacement: charts.EdgeLabelPlacement.shift,
                           dateFormat: getDateFormatForDuration(controller.selectedRange.value),
                           majorGridLines: const charts.MajorGridLines(width: 0),
                         ),

                         primaryYAxis: NumericAxis(
                           labelFormat: '{value}',
                           axisLine: const AxisLine(width: 0),
                           majorTickLines: const MajorTickLines(size: 0),
                           opposedPosition: true,
                           labelStyle: TextStyle(
                             color: ColorConstants.green,
                             fontSize: 12,
                             fontWeight: FontWeight.w600,
                           ),
                         ),

                         series: <CartesianSeries>[
                           AreaSeries<ChartData, DateTime>(
                             dataSource: controller.chartData.toList(),
                             xValueMapper: (ChartData data, _) => data.x,
                             yValueMapper: (ChartData data, _) => data.y,
                             color: Colors.green.withOpacity(0.5),
                             borderColor: Colors.green,
                             gradient: LinearGradient(
                               begin: Alignment.topCenter,
                               end: Alignment.bottomCenter,
                               colors: [
                                 Colors.green.withOpacity(0.5), // top
                                 Colors.green.withOpacity(0.2), // bottom
                               ],
                             ),
                             borderWidth: 2,
                           )
                         ],
                       ),
                     ),UIKit.commonDivider(thickness: .5),
                     Padding(
                       padding: EdgeInsets.all(16.px),
                       child: SingleChildScrollView(
                         scrollDirection: Axis.horizontal,
                         child: Row(
                           children: List.generate(controller.ranges.length, (index) {
                             bool isSelected = controller.selectedRange.value == controller.ranges[index];

                             return GestureDetector(
                               onTap: () {
                                 controller.selectedRange.value = controller.ranges[index];
                                 controller.getMarketFeedHistorical(duration: controller.selectedRange.value,);
                               },
                               child: Container(
                                 color: ColorConstants.background,
                                 padding: EdgeInsets.only(right: 50.px),
                                 child: Text(
                                   controller.ranges[index],
                                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                     fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                     fontSize: isSelected ? 14.px : 12.px,
                                     color: isSelected
                                         ? ColorConstants.primary
                                         : ColorConstants.primaryText,
                                   ),
                                 ),
                               ),
                             );
                           }),
                         ),
                       ),
                     )


                   ],
                 )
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
                                "Profit & Loss",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                              Text(
                               "RS. ${(((controller.statistics.value?.netPosition ?? 0) * (double.tryParse(controller.stockData.value?.lTP ?? "0") ?? 0))
                                    - ((controller.statistics.value?.netPosition ?? 0) * (double.tryParse(controller.statistics.value?.avgBuy ?? "0") ?? 0))).toStringAsFixed(2)}" ,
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
                                  fontSize: 14.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                              Text(
                                  "RS. ${((controller.statistics.value?.netPosition ?? 0) * (double.tryParse(controller.statistics.value?.avgBuy ?? "0") ?? 0)).toStringAsFixed(2)}",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.px,
                                  color: ((controller.statistics.value?.netPosition ?? 0) *
                                      (double.tryParse(controller.statistics.value?.avgBuy ?? "0") ?? 0)) >
                                      0
                                      ? Colors.green
                                      : ((controller.statistics.value?.netPosition ?? 0) *
                                      (double.tryParse(controller.statistics.value?.avgBuy ?? "0") ?? 0)) <
                                      0
                                      ? Colors.red
                                      : ColorConstants.primaryText,
                                ),
                              ),
                            ],
                          ), Column(crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Current Value",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14.px,
                                  color: ColorConstants.subText,
                                ),
                              ),
                              Text(
                                  "RS. ${((controller.statistics.value?.netPosition ?? 0) * (double.tryParse(controller.stockData.value?.lTP ?? "0") ?? 0)).toStringAsFixed(2)}",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.px,
                                  color: ((controller.statistics.value?.netPosition ?? 0) *
                                      (double.tryParse(controller.statistics.value?.avgBuy ?? "0") ?? 0)) >
                                      0
                                      ? Colors.green
                                      : ((controller.statistics.value?.netPosition ?? 0) *
                                      (double.tryParse(controller.statistics.value?.avgBuy ?? "0") ?? 0)) <
                                      0
                                      ? Colors.red
                                      : ColorConstants.primaryText,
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
                          fontSize: 12.px,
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
                                    fontSize: 13.px,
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
                                    fontSize: 13.px,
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
                                    fontSize: 13.px,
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
                                    fontSize: 13.px,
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
                            itemCount: controller.stockData.value?.bidLevel?.length ?? 0,
                            itemBuilder: (context, index) {
                              return    Padding(
                                  padding: EdgeInsets.symmetric(vertical: 10.px),
                                  child:Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          controller.stockData.value?.bidLevel?[index].orders ?? "",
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
                                          controller.stockData.value?.bidLevel?[index].qty ?? "",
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
                                          double.tryParse(controller.stockData.value?.bidLevel?[index].price ?? '')?.toStringAsFixed(2) ?? '',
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
                                          double.tryParse(controller.stockData.value?.askLevel?[index].price ?? '')?.toStringAsFixed(2) ?? '',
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
                                          controller.stockData.value?.askLevel?[index].qty ?? "",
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
                                          controller.stockData.value?.askLevel?[index].orders ?? "",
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
                                      (controller.stockData.value?.bidLevel != null)
                                          ? controller.stockData.value!.bidLevel!
                                          .map((value) => int.tryParse(value.qty ?? '') ?? 0)
                                          .fold(0, (a, b) => a + b) // Safe sum, even on empty list
                                          .toString()
                                          : '0', // Default if bidLevel is null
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
                                      (controller.stockData.value?.askLevel != null)
                                          ? controller.stockData.value!.askLevel!
                                          .map((value) => int.tryParse(value.qty ?? '') ?? 0)
                                          .fold(0, (a, b) => a + b) // Safe even if list is empty
                                          .toString()
                                          : '0', // Fallback if askLevel is null
                                      textAlign: TextAlign.start,
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12.px,
                                        color: const Color(0xff730A02),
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
                                        fontSize: 14.px,
                                        color: ColorConstants.subText,
                                      ),
                                    ),
                                    Text(
                                      double.tryParse(controller.stockData.value?.open ?? '')?.toStringAsFixed(2) ?? '',
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13.px,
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
                                        fontSize: 14.px,
                                        color: ColorConstants.subText,
                                      ),
                                    ),
                                    Text(

                                      double.tryParse(controller.stockData.value?.close ?? '')?.toStringAsFixed(2) ?? '',
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13.px,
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
                                        fontSize: 14.px,
                                        color: ColorConstants.subText,
                                      ),
                                    ),
                                    Text(
                                      double.tryParse(controller.stockData.value?.high ?? '')?.toStringAsFixed(2) ?? '',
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
                                        fontSize: 14.px,
                                        color: ColorConstants.subText,
                                      ),
                                    ),
                                    Text(
                                      double.tryParse(controller.stockData.value?.low ?? '')?.toStringAsFixed(2) ?? '',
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
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SfRangeSliderTheme(
                                data: SfRangeSliderThemeData(
                                  trackCornerRadius: 12,
                                  disabledActiveTrackColor: controller.differenceColor.value,
                                  disabledInactiveTrackColor: Colors.grey.withOpacity(0.3),
                                  disabledThumbColor: controller.differenceColor.value,
                                ),
                                child: SfRangeSlider(
                                  min: controller.minValue.value,
                                  max: controller.maxValue.value,
                                  thumbShape: CustomSfThumbShape(),
                                  values: controller.values.value,
                                  onChanged: null,      // ❌ disables interaction
                                   interval: (controller.maxValue.value - controller.minValue.value) / 5,
                                  showTicks: false,
                                  showLabels: false,
                                  enableTooltip: true,
                                  minorTicksPerInterval: 1,
                                ),
                              ),


                            ],
                          ),
                          SizedBox(height: 12.px,),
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    controller.stockData.value?.lTQ ?? "0",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    double.tryParse(controller.stockData.value?.aTP ?? '')?.toStringAsFixed(2) ?? '',
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    controller.stockData.value?.vTT ?? "0",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    "_",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    '${double.tryParse(controller.stockData.value?.low ?? '')?.toStringAsFixed(2) ?? '' ?? '-'} – '
                                        '${double.tryParse(controller.stockData.value?.high ?? '')?.toStringAsFixed(2) ?? ''}',
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    controller.stockData.value?.oI ?? "_",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    controller.priceBandLow.value ?? "_",

                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    controller.priceBandHigh.value ?? "_",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    controller.stockData.value?.instrumentID ?? "_",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    controller.lotSize.value ?? "_",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    controller.tickSize.value ?? "_",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                                      fontSize: 14.px,
                                      color: ColorConstants.subText,
                                    ),
                                  ),
                                  Text(
                                    controller.freezeQty.value ?? "_",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.px,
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
                  Text(
                    "Historical Performance",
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
                    child: Column(
                      children: List.generate(5, (index) {
                        return Padding(
                          padding: EdgeInsets.fromLTRB(16.px, 12.px, 16.px, 0.px),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${index + 1} Year",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.px,
                                  color: ColorConstants.primaryText,
                                ),
                              ),
                              SizedBox(height: 8.px),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    spacing: 4.px,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "High Price",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14.px,
                                          color: ColorConstants.subText,
                                        ),
                                      ),
                                      Text(
                                        "RS. ${(((controller.statistics.value?.netPosition ?? 0) * (double.tryParse(controller.stockData.value?.lTP ?? "0") ?? 0))
                                            - ((controller.statistics.value?.netPosition ?? 0) * (double.tryParse(controller.statistics.value?.avgBuy ?? "0") ?? 0))).toStringAsFixed(2)}",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12.px,
                                          color: ColorConstants.green,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 45.px),
                                  Column(
                                    spacing: 4.px,

                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Low Price",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14.px,
                                          color: ColorConstants.subText,
                                        ),
                                      ),
                                      Text(
                                        "RS. ${((controller.statistics.value?.netPosition ?? 0) * (double.tryParse(controller.statistics.value?.avgBuy ?? "0") ?? 0)).toStringAsFixed(2)}",
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12.px,
                                          color: ((controller.statistics.value?.netPosition ?? 0) *
                                              (double.tryParse(controller.statistics.value?.avgBuy ?? "0") ?? 0)) > 0
                                              ? Colors.green
                                              : ((controller.statistics.value?.netPosition ?? 0) *
                                              (double.tryParse(controller.statistics.value?.avgBuy ?? "0") ?? 0)) < 0
                                              ? Colors.red
                                              : ColorConstants.primaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 12.px,),
                              UIKit.commonDivider(color: ColorConstants.bolder,thickness: .7,indent: 0,endIndent: 0)
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(height: 40.px,),

                ],
              ),
            ),

          ],
        ),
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
              Expanded(child: UIKit.commonEB(context, onPressed: () {controller.onBuySellClick(isBuy:true);}, text: "BUY")),
              SizedBox(width: 32.px),
              Expanded(child: UIKit.commonEB(context, onPressed: () {controller.onBuySellClick(isBuy:false);}, text: "SELL", buttonColor: Color(0xffFF3030))),
            ],
          ),
        ),
      ),
    )
    );
  }
}

