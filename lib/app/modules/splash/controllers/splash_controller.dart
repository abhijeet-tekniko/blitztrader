import 'dart:convert';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../Networking/Models/LoginModel.dart';
import '../../../../Utility/DataBase/DataBaseConstant.dart';
import '../../../../Utility/DataBase/DataBaseHelper.dart';
import '../../../../Utility/Utils.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  // Holds version text like: "Version 1.0.3+7"
  RxString version = "".obs;

  @override
  void dispose() {
    super.dispose();
  }

  /// ----------- NEW: Load Version Info ----------------
  Future<void> loadVersionInfo() async {
    final info = await PackageInfo.fromPlatform();
    version.value = "Version ${info.version}+${info.buildNumber}";
    // If you want: version.value = "v${info.version} (${info.buildNumber})";
  }
  /// ----------------------------------------------------

  Future<LoginModel?> getLoginData() async {
    try {
      final db = await DataBaseHelper().openDataBase();

      await DataBaseHelper().createDataBaseTable(db: db!);

      String? loginJson = await DataBaseHelper().getParticularData(
        key: DataBaseConstant.loginData,
        tableName: DataBaseConstant.loginDataTable,
      );

      Utils.log(msg: "isLoginAvailable:::::    ${loginJson.isEmpty}");
      if (loginJson.isEmpty) return null;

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

    // NEW: Load version at startup
    await loadVersionInfo();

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
