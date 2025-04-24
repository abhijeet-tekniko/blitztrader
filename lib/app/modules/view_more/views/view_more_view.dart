import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../Utility/DataBase/DataBaseConstant.dart';
import '../../../../Utility/DataBase/DataBaseHelper.dart';
import '../../../../Utility/DataBase/SavedData.dart';
import '../../../../Utility/UIKit.dart';
import '../controllers/view_more_controller.dart';

class ViewMoreView extends GetView<ViewMoreController> {
  const ViewMoreView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ViewMoreView'),
        centerTitle: true,
      ),
      body:  Center(
        child: UIKit.commonEB(context, onPressed: () async {
          await DataBaseHelper().deleteDataBase(tableName: DataBaseConstant.loginDataTable);
          await DataBaseHelper().deleteDataBase(tableName: DataBaseConstant.instrumentsTable);
          await DataBaseHelper().deleteDataBase(tableName: DataBaseConstant.userDetailTable);
          await SavedData.clearAll();
          await SavedData.clearAll();
          Get.offAllNamed(Routes.LOGIN);
        }, text: "Logout"),
      ),
    );
  }
}
