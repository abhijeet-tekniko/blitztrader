import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/Models/Instrument.dart';
import '../../../../Networking/Models/MarketWatchModel.dart';
import '../../../../Utility/DataBase/DataBaseConstant.dart';
import '../../../../Utility/DataBase/InstrumentsDatabaseHelper.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Utils.dart';

class Debouncer {
  final int milliseconds;
  Timer? _timer;

  Debouncer({required this.milliseconds});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}

class MarketWatchController extends GetxController {
  final Debouncer deBouncer = Debouncer(milliseconds: 500);
  final marketWatchModal = Rxn<MarketWatchModel>();

  RxList<Instrument> dataList = <Instrument>[].obs;

  final isLoading = false.obs;
  List<String>? instrumentsIds;

  Future<void> getMarketWatchApi() async {
    try {
      isLoading.value = true;
      marketWatchModal.value = await ApiService.getMarketWatchApi();

      instrumentsIds = marketWatchModal.value?.data;

      dataList.value = await InstrumentsDatabaseHelper().getAllInstruments();

      dataList.value = await getInstrumentsByIds(instrumentsIds!);

      Utils.log(msg: "✅ Filtered Data Count: ${dataList.length}");

      isLoading.value = false;
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      isLoading.value = false;
    }
  }

  Future<List<Instrument>> getInstrumentsByIds(
      List<String> instrumentIds) async {
    try {
      final db = await InstrumentsDatabaseHelper().openDataBase();
      if (instrumentIds.isEmpty) return [];

      // Generate placeholders for the `IN (?, ?, ?...)` query
      String placeholders = List.filled(instrumentIds.length, '?').join(',');

      final List<Map<String, dynamic>> result = await db.query(
        DataBaseConstant.instrumentsTable,
        where: 'instrumentId IN ($placeholders)',
        whereArgs: instrumentIds,
      );

      return result.map((e) => Instrument.fromJson(e)).toList();
    } catch (e) {
      Utils.log(msg: "❌ Error fetching instruments by IDs: $e");
      return [];
    }
  }

  onWillPop() {
    UIKit.commonIosExitAppDialog(
      clickOnCancel: () => Get.back(),
      clickOnExit: () {
        Fluttertoast.cancel();
        exit(0); /*SystemNavigator.pop()*/
      },
    );
  }

  @override
  void onInit() {
    super.onInit();
    getMarketWatchApi();
  }
}
