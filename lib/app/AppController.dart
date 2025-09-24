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

class AppController extends GetxController {
  // Reactive variables
  final RxBool isConnect = false.obs;
  final RxString loginDataFromLocalDataBase = ''.obs;

  // Connectivity
  final Connectivity _connectivity = Connectivity();
  late final StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  // Local database
  Database? _database;
  static LoginModel? loginData;

  // Track if dialog has been shown
  int isDialogShow = 0;

  @override
  Future<void> onInit() async {
    super.onInit();

    await SavedData.init();

    await _initializeDatabase();

    await _checkInitialNetworkState();

    _connectivitySubscription = _listenToNetworkChanges();
  }

  @override
  void onClose() {
    _connectivitySubscription.cancel();
    super.onClose();
  }

  Future<void> _initializeDatabase() async {
    try {
      _database = await DataBaseHelper().openDataBase();
      if (_database != null) {
        await DataBaseHelper().createDataBaseTable(db: _database!);
        await InstrumentsDatabaseHelper().openDataBase();
        await InstrumentsDatabaseHelper().createOrUpdateTable();

        final data = await getLoginData();
        if (data != null) {
          loginData = data;
          // Possibly navigate based on login state
          // Get.offAllNamed(Routes.DASHBOARD);
        }
      }
    } catch (e) {
      Utils.log(msg: "Error initializing database: $e");
    }
  }

  Future<void> _checkInitialNetworkState() async {
    try {
      final List<ConnectivityResult> results = await _connectivity.checkConnectivity();
      _updateConnectionStateFromList(results);
    } on PlatformException catch (e) {
      Utils.log(msg: "PlatformException checking connectivity: $e");
      KNPMethods.error();
    }
  }

  StreamSubscription<List<ConnectivityResult>> _listenToNetworkChanges() {
    return _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) async {
      // Determine if any of the results indicate internet availability
      bool hasInternet = await KNPMethods.internetConnectionCheckerMethod();

      isConnect.value = hasInternet;

      if (!hasInternet) {
        isDialogShow = 1;
        KNPMethods.noInternet();
      } else {
        if (isDialogShow == 1) {
          // Optionally handle UI logic when reconnected
          // Get.offAllNamed(Routes.BOTTOM_BAR);
        }
      }

      _updateConnectionStateFromList(results);
    });
  }

  void _updateConnectionStateFromList(List<ConnectivityResult> results) {
    // Example logic: if ANY result except none is present, treat as connected type
    if (results.contains(ConnectivityResult.wifi)) {
      // WiFi available
    } else if (results.contains(ConnectivityResult.mobile)) {
      // Mobile data available
    } else if (results.contains(ConnectivityResult.ethernet)) {
      // Ethernet available
    } else if (results.contains(ConnectivityResult.vpn)) {
      // VPN, etc.
    } else if (results.contains(ConnectivityResult.none)) {
      // No connectivity
    } else {
      // Other or unhandled type
    }

    // Possibly update UI or state
    update(); // tells GetBuilder to rebuild if using one
  }

  static Future<LoginModel?> getLoginData() async {
    try {
      final jsonString = await DataBaseHelper()
          .getParticularData(
        key: DataBaseConstant.loginData,
        tableName: DataBaseConstant.loginDataTable,
      );

      if (jsonString.isEmpty) {
        return null;
      }
      return LoginModel.fromJson(jsonDecode(jsonString));
    } catch (e) {
      Utils.log(msg: "Error parsing login data: $e");
      return null;
    }
  }
}
