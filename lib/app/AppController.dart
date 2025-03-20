import 'dart:async';
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:blitz_trader/Networking/Models/user_data_modal.dart';
import 'package:blitz_trader/Networking/KNPMethods.dart';

import '../Utility/DataBase/DataBaseConstant.dart';
import '../Utility/DataBase/DataBaseHelper.dart';

/// TODO => flutter pub add connectivity_plus => For Check Internet on real time
/// TODO => ^3.0.0  ^1.0.0+1

class AppController extends GetxController {

  static final isConnect = false.obs;
  static int isDialogShow = 0;

  static UserDataModal? userData;
  static final userDataFromLocalDataBaseValue = false.obs;
  static final userDataFromLocalDataBase = ''.obs;

  static final cartCountFromLocalDataBaseValue = false.obs;

  final Connectivity connectivity = Connectivity();

  Future<void> getNetworkConnectionType() async {
    try {
     ConnectivityResult connectivityResult;
      connectivityResult = await connectivity.checkConnectivity();
      return updateConnectionState(connectivityResult);
    } on PlatformException catch (e) {
      KNPMethods.error();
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

  static Future<UserDataModal?> getUserDataDataBaseCalling() async {
    try {
      userDataFromLocalDataBaseValue.value = await DataBaseHelper().isDatabaseHaveData(db: DataBaseHelper.dataBaseHelper, tableName: DataBaseConstant.tableNameForUserDetail);
      if (!userDataFromLocalDataBaseValue.value) {
        userDataFromLocalDataBase.value = await DataBaseHelper().getParticularData(key: DataBaseConstant.userDetail, tableName: DataBaseConstant.tableNameForUserDetail);
        userData = UserDataModal.fromJson(jsonDecode(userDataFromLocalDataBase.value));
        return userData;
      }
    } catch (e) {
      //print('dataBaseCalling:::: ERROR::::::  $e');
    }
    return userData;
  }

  static Future<String?> getCartCountDataBaseCalling() async {
    String count = '';
    try {
      cartCountFromLocalDataBaseValue.value = await DataBaseHelper().isDatabaseHaveData(db: DataBaseHelper.dataBaseHelper, tableName: DataBaseConstant.tableNameForCartCount);
      if (!cartCountFromLocalDataBaseValue.value) {
        String count = await DataBaseHelper().getParticularData(key: DataBaseConstant.cartCount, tableName: DataBaseConstant.tableNameForCartCount);
        return count;
      }
    } catch (e) {
      //print('dataBaseCalling:::: ERROR::::::  $e');
    }
    return count;
  }

  static setCartCountDataInDataBase({required String count}) async {
    try{
      userDataFromLocalDataBaseValue.value = await DataBaseHelper().isDatabaseHaveData(db: DataBaseHelper.dataBaseHelper, tableName: DataBaseConstant.tableNameForCartCount);
      if (userDataFromLocalDataBaseValue.value) {
        await DataBaseHelper().insertInDataBase(
          data: {DataBaseConstant.cartCount: count},
          tableName: DataBaseConstant.tableNameForCartCount,
        );
      }
      else{
        await DataBaseHelper().upDateDataBase(
          data: {DataBaseConstant.cartCount: count},
          tableName: DataBaseConstant.tableNameForCartCount,
        );
      }
    }catch (e) {
      //print('dataBaseCalling:::: ERROR::::::  $e');
    }
  }

}
