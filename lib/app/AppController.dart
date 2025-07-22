import 'dart:async';
import 'dart:convert';
import 'package:blitz_trader/Utility/DataBase/InstrumentsDatabaseHelper.dart';
import 'package:blitz_trader/Utility/Utils.dart';
import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
 import 'package:blitz_trader/Networking/KNPMethods.dart';
import 'package:sqflite/sqflite.dart';
import '../Networking/Models/LoginModel.dart';
import '../Utility/DataBase/DataBaseConstant.dart';
import '../Utility/DataBase/DataBaseHelper.dart';
import '../Utility/DataBase/SavedData.dart';

/// TODO => flutter pub add connectivity_plus => For Check Internet on real time
/// TODO => ^3.0.0  ^1.0.0+1

class AppController extends GetxController {

  static final isConnect = false.obs;
  static int isDialogShow = 0;

   static final loginDataFromLocalDataBase = ''.obs;


  final Connectivity connectivity = Connectivity();
  Database? database;
  static LoginModel? loginData;


  @override
  Future<void> onInit() async {
    super.onInit();
    await SavedData.init();  // Initialize SharedPreferences

    await dataBaseCalling();

    getNetworkConnectionType();
    checkNetworkConnection();

  }


  Future<void> getNetworkConnectionType() async {

    try {
     ConnectivityResult connectivityResult;
      connectivityResult = await connectivity.checkConnectivity();
      return updateConnectionState(connectivityResult);
    } on PlatformException catch (e) {
      KNPMethods.error();
    }
  }

  Future<void> dataBaseCalling() async {
    database = await DataBaseHelper().openDataBase();
    if (database != null) {
      await DataBaseHelper().createDataBaseTable(db: database!);
      await InstrumentsDatabaseHelper().openDataBase();

      await InstrumentsDatabaseHelper().createOrUpdateTable();
      // await DataBaseHelper().deleteDataBase(tableName: DataBaseConstant.loginDataTable);

      loginData = await getLoginData();
      // if (loginData != null){
      //   Get.offAllNamed(Routes.DASHBOARD);
      //   Utils.log(msg: "loginData.data.accessToken:::::    ${loginData?.data?.accessToken}");
      // }


    }
  }

  StreamSubscription checkNetworkConnection() {
    final networkConnection = false.obs;
    return connectivity.onConnectivityChanged.listen((event) async {
      networkConnection.value = await KNPMethods.internetConnectionCheckerMethod();
      if (networkConnection.value) {
        isConnect.value = true;
        if(isDialogShow == 1){
          // selectedBottomNavigationIndex.value = 0;
          // await Get.offAllNamed(Routes.BOTTOM_BAR);
        }
      }
      else {
        isConnect.value = false;
        isDialogShow = 1;
        // CD.commonAndroidNoInternetDialog();
        KNPMethods.noInternet();
      }
      //print('isConnect::::  $isConnect');
      return updateConnectionState(event);
    });
  }

  void updateConnectionState(ConnectivityResult result) {
    switch (result) {
      case ConnectivityResult.wifi:
        update();
        break;
      case ConnectivityResult.mobile:
        update();
        break;
      case ConnectivityResult.none:
        update();
        break;
      default:
        Get.snackbar('Network Error', 'Failed to get Network Status');
        break;
    }
  }

  static Future<LoginModel?> getLoginData() async {
    try {
      loginDataFromLocalDataBase.value = await DataBaseHelper()
          .getParticularData(
          key: DataBaseConstant.loginData,
          tableName: DataBaseConstant.loginDataTable);
      return LoginModel.fromJson(
          jsonDecode(loginDataFromLocalDataBase.value));

    } catch (e) {
      return null;
    }
  }
}
