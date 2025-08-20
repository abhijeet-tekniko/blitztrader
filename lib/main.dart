

import 'dart:async';
import 'dart:convert';
import 'package:blitz_trader/app/AppController.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Networking/Models/Instrument.dart';
import 'Networking/Models/LoginModel.dart';
import 'Utility/AppThemes.dart';
import 'Utility/DataBase/DataBaseConstant.dart';
import 'Utility/DataBase/DataBaseHelper.dart';
import 'Utility/Utils.dart';
import 'app/routes/app_pages.dart';

final selectedPage = 0.obs;
RxList<Instrument> ALL_DATA = <Instrument>[].obs;


void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize AppController
  Get.put(AppController());

  // final webSocket = WebSocketService();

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

      // webSocket.connect( key: SavedData.getString(key: ApiParameters.token)!,);
      return LoginModel.fromJson(jsonDecode(loginJson));
    } catch (e) {
      Utils.log(msg: "Error fetching login data: $e");
      return null;
    }
  }

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((_) async {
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
              builder: (buildContext, orientation, screenType) => MediaQuery(
                data:
                    MediaQuery.of(buildContext).copyWith(textScaleFactor: 1.0),
                child: GetMaterialApp(
                  title: "BlitzTrader",
                  // initialRoute:
                  //     loginData == null ? AppPages.INITIAL : Routes.DASHBOARD,

                  initialRoute: AppPages.INITIAL,
                  getPages: AppPages.routes,
                  theme: AppThemes.lightTheme(fontFamily: 'Outfit'),
                  // Updated call
                  debugShowCheckedModeBanner: false,
                  defaultTransition: Transition.rightToLeftWithFade,
                  transitionDuration: const Duration(milliseconds: 200),
                ),
              ),
            );
          },
        ),
      ),
    );
  });
}
