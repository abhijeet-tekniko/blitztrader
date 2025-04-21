import 'dart:async';
import 'dart:convert';
import 'package:blitz_trader/Networking/ApiParameters.dart';
import 'package:blitz_trader/Utility/DataBase/SavedData.dart';
import 'package:blitz_trader/app/AppController.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Networking/Models/LoginModel.dart';
import 'Utility/AppThemes.dart';
import 'Utility/DataBase/DataBaseConstant.dart';
import 'Utility/DataBase/DataBaseHelper.dart';
import 'Utility/Utils.dart';
import 'Utility/WebSocketService.dart';
import 'app/routes/app_pages.dart';
final selectedPage = 0.obs;

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize AppController
   Get.put(AppController());

  final webSocket = WebSocketService();

  Future<LoginModel?> getLoginData() async {
    try {
      final db = await DataBaseHelper().openDataBase();

      // Ensure tables are created (optional but useful safety)
      await DataBaseHelper().createDataBaseTable(db: db!);


      String? loginJson = await DataBaseHelper().getParticularData(
        key: DataBaseConstant.loginData,
        tableName: DataBaseConstant.loginDataTable,
      );

      Utils.log(msg: "isLoginAvailable:::::    ${loginJson.isEmpty}");
      if (loginJson.isEmpty) return null;

      webSocket.connect( key: SavedData.getString(key: ApiParameters.marketDataApiKey)!,);
      return LoginModel.fromJson(jsonDecode(loginJson));


    } catch (e) {
      Utils.log(msg: "Error fetching login data: $e");
      return null;
    }
  }




  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((_) async {
    var loginData = await getLoginData();
    Utils.log(msg: "loginData::::    ${loginData?.data?.accessToken}");
    runApp(
      GestureDetector(
        onTap: () {
          Fluttertoast.cancel();
          Utils.unFocsKeyBoard();
        },
        child: DevicePreview(
          enabled: false,
          builder: (context) {
            return ResponsiveSizer(
              builder: (buildContext, orientation, screenType) => GetMaterialApp(
                title: "BlitzTrader",
                initialRoute : loginData == null ? AppPages.INITIAL : Routes.DASHBOARD,
                getPages: AppPages.routes,
                theme: AppThemes.lightTheme(fontFamily: 'Outfit'),  // Updated call
                debugShowCheckedModeBanner: false,
                defaultTransition: Transition.rightToLeftWithFade,
                transitionDuration: const Duration(milliseconds: 200),
              ),
            );
          },
        ),
      ),
    );
  });
}





/*
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:syncfusion_flutter_charts/sparkcharts.dart';

void main() {
  return runApp(_ChartApp());
}
class ChartData {
  ChartData(this.x, this.y);
  final int x;
  final double y;
}
class _ChartApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
      home: _MyHomePage(),
    );
  }
}

class _MyHomePage extends StatefulWidget {
  // ignore: prefer_const_constructors_in_immutables
  _MyHomePage({Key? key}) : super(key: key);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<_MyHomePage> {

  @override
  Widget build(BuildContext context) {
    final List<ChartData> chartData = [
      ChartData(1924, 400),
      ChartData(1925, 410),
      ChartData(1926, 405),
      ChartData(1927, 410),
      ChartData(1928, 350),
      ChartData(1929, 370),
      ChartData(1930, 500),
      ChartData(1931, 390),
      ChartData(1932, 450),
      ChartData(1933, 440),
      ChartData(1934, 350),
      ChartData(1935, 370),
      ChartData(1936, 480),
      ChartData(1937, 410),
      ChartData(1938, 530),
      ChartData(1939, 520),
      ChartData(1940, 390),
      ChartData(1941, 360),
      ChartData(1942, 405),
      ChartData(1943, 400),
    ];
    final List<Color> color = <Color>[];
    color.add(Colors.green[50]!);
    color.add(Colors.green[200]!);
    color.add(Colors.green[300]!);

    final List<double> stops = <double>[];
    stops.add(0.0);
    stops.add(0.5);
    stops.add(1.0);

    final LinearGradient gradientColors =
    LinearGradient(colors: color, stops: stops,begin: Alignment.bottomCenter,  // Start from bottom
        end: Alignment.topCenter,       // End at top
        );

    return Scaffold(
        body: Center(
            child: Container(
              height: 500,
                child: SfCartesianChart(
                     plotAreaBorderWidth: 0,

                    zoomPanBehavior : ZoomPanBehavior(
                      maximumZoomLevel: 0.3,
                      enablePinching: true,
                      zoomMode: ZoomMode.x,
                      enablePanning: true,
                    ),
                    primaryYAxis: NumericAxis(labelFormat: '{value}mm',
                      // isVisible: false,
                    ),
                    series: <CartesianSeries>[
                      // Renders area chart
                      AreaSeries<ChartData, int>(
                          dataSource: chartData,
                          borderColor: Colors.green[700]!,

                          borderWidth: 2,
                          xValueMapper: (ChartData data, _) => data.x,
                          yValueMapper: (ChartData data, _) => data.y,
                          gradient: gradientColors
                      )
                    ]
                )
            )
        )
    );
  }
}

class _SalesData {
  _SalesData(this.year, this.sales);

  final String year;
  final double sales;
}
*/
