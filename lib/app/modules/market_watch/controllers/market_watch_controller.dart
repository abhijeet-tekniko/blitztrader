import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:blitz_trader/Utility/WebSocketService.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/ApiParameters.dart';
import '../../../../Networking/Models/Instrument.dart';
import '../../../../Networking/Models/MarketWatchModel.dart';
import '../../../../Utility/DataBase/DataBaseConstant.dart';
import '../../../../Utility/DataBase/InstrumentsDatabaseHelper.dart';
import '../../../../Utility/DataBase/SavedData.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Utils.dart';
import '../../../../main.dart';
import '../../../../protos/protos/message.pb.dart';
import '../../../routes/app_pages.dart';
import '../../home/controllers/home_controller.dart';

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
  final marketWatchModal = Rxn<MarketWatchModel>();

  RxList<Instrument> dataList = <Instrument>[].obs;
  var isFilter = true;

// Sort A–Z
  void sortByNameAscending() {
    dataList
        .sort((a, b) => a.instrumentName!.compareTo(b.instrumentName ?? ""));
    dataList.refresh(); // Required to update UI
  }

// Sort Z–A
  void sortByNameDescending() {
    dataList
        .sort((a, b) => b.instrumentName!.compareTo(a.instrumentName ?? ""));
    dataList.refresh();
  }

  final isLoading = false.obs;
  List<String> instrumentsIds = [];

  Future<void> getMarketFeedQuote() async {
    try {
      final result =
          await ApiService.getMarketFeedQuote(instrumentIds: instrumentsIds);

      final Map<String, dynamic> dataMap =
          Map<String, dynamic>.from(result?.data['data']);

      updateInstrumentsFromApiData(dataMap);
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
    }
  }

  Future<void> getMarketWatchApi() async {
    try {
      if(dataList.isEmpty) {
        isLoading.value = true;
      }
      marketWatchModal.value = await ApiService.getMarketWatchApi();

      instrumentsIds = marketWatchModal.value?.data ?? [];

      if(ALL_DATA.isEmpty) {
        ALL_DATA.value = await InstrumentsDatabaseHelper().getAllInstruments();
        dataList.value = await getInstrumentsByIds(instrumentsIds);
      }else{
        dataList.value = ALL_DATA.where((e) => instrumentsIds.contains(e.instrumentId)).toList();

      }

      getMarketFeedQuote();


      WebSocketService().disconnect();
      WebSocketService().connect(
        key: SavedData.getString(key: ApiParameters.token)!,
      );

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

      final stopwatch = Stopwatch()..start();

      final db = await InstrumentsDatabaseHelper().openDataBase();
      if (instrumentIds.isEmpty) return [];

      // Generate placeholders for the `IN (?, ?, ?...)` query
      String placeholders = List.filled(instrumentIds.length, '?').join(',');

      final List<Map<String, dynamic>> result = await db.query(
        DataBaseConstant.instrumentsTable,
        where: 'instrumentId IN ($placeholders)',
        whereArgs: instrumentIds,
      );


      stopwatch.stop();
      print('Query took: ${stopwatch.elapsedMilliseconds}ms');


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

    WebSocketService().onConnect = () {
      if (selectedPage.value == 1) {
        WebSocketService().manageInstrumentSubscription(
          subscribe: true,
          instrumentIds: instrumentsIds,
        );
      }
    };

    WebSocketService().onDisconnect = () {
      if (selectedPage.value == 1) {
        WebSocketService().manageInstrumentSubscription(
          subscribe: false,
          instrumentIds: instrumentsIds,
        );
      }
    };

    WebSocketService().onMessageReceived = (message) {
      // Utils.log(msg: "WEB_SOCKET  ::  📥 Message : Market Watch Controller $message");
      if (selectedPage.value == 1) {
        try {
          // 1. Clean the message if it has invalid characters
          String cleaned = message;
          final index = message.indexOf('{');
          if (index != -1) {
            cleaned = message.substring(0, index);
          }
          // 2. Decode base64
          final bytes = base64Decode(cleaned);

          // 3. Parse with protobuf
          final protoMsg = MarketDataMessageBase.fromBuffer(bytes);
          // Utils.log(msg: "📊 Message Code → : ${protoMsg.messageCode}");

          switch (protoMsg.messageCode) {
            case 1502:
              final md = protoMsg.marketDepthMessage;
              // Utils.log(msg: "📊 MarketDepth → ${md.bestAskLevel}");
              // Utils.log(msg: "📊 MarketDepth → LTP: ${md.lTP}, OI: ${md.oI}");
              onMarketDepthDataReceived(md); // 👈 Add this line to update UI
              break;

            case 1505:
              final indexList = protoMsg.indexDataListMessage.indexDataList;
              // Utils.log(msg: "📈 Index Size → ${indexList.length}");
              for (var index in indexList) {
                // Utils.log(msg: "Index Message : $message");
                // Utils.log(msg: "📈 Index → $index");
                onWebSocketDataReceived(index);
              }
              break;

            default:
              Utils.log(msg: "📬 Unknown MessageCode: ${protoMsg.messageCode}");
          }
        } catch (e) {
          Utils.log(msg: "🛑 Encoded Message : $message");
          Utils.log(msg: "🛑 Decoding error: $e");
        }
      }
    };
  }

  void onWebSocketDataReceived(IndexData marketData) {
    int index = dataList.indexWhere((instrument) =>
        instrument.instrumentId == marketData.instrumentID.toString());

    if (index != -1) {
      Instrument updatedInstrument = dataList[index];

      updatedInstrument.lastPrice = marketData.last;
      updatedInstrument.openPrice = marketData.open;
      updatedInstrument.highPrice = marketData.high;
      updatedInstrument.lowPrice = marketData.low;
      updatedInstrument.closePrice = marketData.close;
      updatedInstrument.yearlyHigh = marketData.yearlyHigh;
      updatedInstrument.yearlyLow = marketData.yearlyLow;
      dataList[index] = updatedInstrument;
      dataList.refresh(); // important to update UI
    }
  }

  void updateInstrumentsFromApiData(Map<String, dynamic> instrumentsMap) {
    instrumentsMap.forEach((key, value) {
      final instrumentId = value['InstrumentID']?.toString();
      if (instrumentId == null) return;

      final index = dataList.indexWhere((i) => i.instrumentId == instrumentId);
      if (index != -1) {
        final instrument = dataList[index];
        instrument.lastPrice = (value['LTP'] ?? 0).toDouble();
        instrument.openPrice = (value['Open'] ?? 0).toDouble();
        instrument.highPrice = (value['High'] ?? 0).toDouble();
        instrument.lowPrice = (value['Low'] ?? 0).toDouble();
        instrument.closePrice = (value['Close'] ?? 0).toDouble();
        instrument.yearlyHigh = value['High']?.toDouble(); // Optional
        instrument.yearlyLow = value['Low']?.toDouble(); // Optional
        instrument.timeStamp = value['Timestamp'] ?? 0;

        dataList[index] = instrument;
      }
    });

    dataList.refresh(); // 🔄 UI update after all
  }

  void onMarketDepthDataReceived(MarketDepthMessage md) {
    int index = dataList.indexWhere(
      (instrument) => instrument.instrumentId == md.instrumentID.toString(),
    );

    if (index != -1) {
      Instrument updatedInstrument = dataList[index];

      updatedInstrument.lastPrice = md.lTP;
      updatedInstrument.openPrice = md.open;
      updatedInstrument.highPrice = md.high;
      updatedInstrument.lowPrice = md.low;
      updatedInstrument.closePrice = md.close;
      updatedInstrument.yearlyHigh = md.high;
      updatedInstrument.yearlyLow = md.low;

      dataList[index] = updatedInstrument;
      dataList.refresh();
    }
  }

  void onViewTapped(int index) {
    if (dataList.value[index].instrumentType != "INDEX") {
      Get.toNamed(Routes.INSIDE_STOCK, arguments: [
        dataList.value[index].instrumentId,
        dataList.value[index].instrumentName,
        dataList.value[index].exchange,
        dataList.value[index].instrumentType,
        dataList.value[index].exchangeSegment,
        dataList.value[index].lotSize,
        dataList.value[index].priceBandHigh,
        dataList.value[index].priceBandLow,
        dataList.value[index].tickSize,
        dataList.value[index].freezeQty,
      ]);
    }
  }

  void onFilterTap() {
    if (isFilter) {
      sortByNameAscending();
    } else {
      sortByNameDescending();
    }
    isFilter = !isFilter;
  }
}
