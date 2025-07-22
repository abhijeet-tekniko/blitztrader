import 'dart:convert';

import 'package:get/get.dart';

import '../../../../Networking/Models/LoginModel.dart';
import '../../../../Utility/DataBase/DataBaseConstant.dart';
import '../../../../Utility/DataBase/DataBaseHelper.dart';
import '../../../../Utility/Utils.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  //TODO: Implement SplashController

  @override
  void dispose() {
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge); // Restore status bar when leaving
    super.dispose();
  }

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

  final count = 0.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive); // Hides status bar
    var loginData = await getLoginData();

    Future.delayed(Duration(seconds: 3), () async {
      Utils.log(msg: "loginData::::    ${loginData?.data?.accessToken}");
      Get.offAllNamed(loginData == null ? Routes.LOGIN : Routes.DASHBOARD);
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
