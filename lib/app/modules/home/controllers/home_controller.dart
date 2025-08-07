import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:blitz_trader/FlatBuffer/ContainerMTM_strategy_fbs_generated.dart';
import 'package:blitz_trader/FlatBuffer/StrategyStatisticLog_strategy_fbs_generated.dart';
import 'package:blitz_trader/Networking/ApiParameters.dart';
import 'package:blitz_trader/Networking/Models/StrategiesModel.dart';
import 'package:blitz_trader/main.dart';
import 'package:dio/dio.dart' as dio;
 import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../../../FlatBuffer/StrategyInstanceAction_strategy_fbs_generated.dart';
import '../../../../Networking/APIService.dart';
import '../../../../Networking/Models/BannerDataModel.dart';
import '../../../../Networking/Models/DashboardDataModel.dart';
import '../../../../Networking/Models/GetStrategiesStatisticsModel.dart';
import '../../../../Networking/Models/Instrument.dart';
import '../../../../Networking/Models/MarketWatchModel.dart';
import '../../../../Networking/Models/Strategy.dart';
import '../../../../Networking/Models/UserLiveStrategy.dart';
import '../../../../Utility/Constants.dart';
import '../../../../Utility/DataBase/DataBaseConstant.dart';
import '../../../../Utility/DataBase/InstrumentsDatabaseHelper.dart';
import '../../../../Utility/DataBase/SavedData.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Utils.dart';
import '../../../../Utility/WebSocketService.dart';
import '../../../../protos/protos/message.pb.dart';
import '../../../routes/app_pages.dart';

final CopyTradeID = "38480F83-84B4-477C-BB2F-9A505C91A035";

class HomeController extends GetxController {
  final count = 0.obs;
  final isSummary = false.obs;
  PageController pageController = PageController();
  List<String> bannersList = [
    'assets/banners/banner1_img.png',
    'assets/banners/banner2_img.png',
    'assets/banners/banner3_img.png',
  ];

  final marketWatchModal = Rxn<MarketWatchModel>();
  final bannerDataModel = Rxn<BannerDataModel>();
  final dashboardData = Rxn<DashboardDataModel>();
  List<String> instrumentsIds = [];

  // var dataList = <Instrument>[].obs; // RxList to store data
  RxList<Instrument> dataList = <Instrument>[].obs;
  RxList<Strategies> topStrategies = <Strategies>[].obs;
  RxList<UserLiveStrategy> userLiveStrategy = <UserLiveStrategy>[].obs;

  final isLoading = true.obs;
  final isUserStrategiesLoading = true.obs;
  final isTopStrategiesLoading = true.obs;

  onWillPop() {
    UIKit.commonIosExitAppDialog(
      clickOnCancel: () => Get.back(),
      clickOnExit: () {
        Fluttertoast.cancel();
        exit(0); /*SystemNavigator.pop()*/
      },
    );
  }

  void onStrategyTapped(String? strategyName) {
    Get.toNamed(Routes.STRATEGIES_DETAIL, arguments: [strategyName,false]);
  }

  @override
  Future<void> onInit() async {
    super.onInit();

    setUpWebSocket();
    setUpTransactionalWebSocket();

    await loadDashboardData();


    // getInstrumentsApiTask();
  }
  @override
  void onClose() {
    super.onClose();

    WebSocketService().disconnect();
    TransactionalWebSocketService().disconnect();

  }


  Future<void> loadDashboardData() async {
    try {
      await getCheckSum(); // Stops here if fails

      await Future.wait([
        ApiService.getEntity(),
        getBanner(),
        getUserLiveStrategy(),
        getTopStrategies(),
        getDashboard(),
      ], eagerError: true);
    } catch (e) {
      Utils.log(msg: "❌ API failed: $e");
      // Do nothing more here; user is already logged out if needed
    }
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

  Future<void> getCheckSum() async {
    try {
      if (instrumentsIds.isEmpty) {
        isLoading.value = true;
      }
      final result = await ApiService.getCheckSum();


      if (result['isChanged']) {
        final newChecksum = result['newCheckSum'];
         downloadAndExtractJson(newChecksum);

        // Proceed to download
      } else {
        dataList.value = await InstrumentsDatabaseHelper().getAllInstruments();
        Utils.log(
            msg:
                "dataList.value:::::::      ${jsonEncode(dataList[0].toJson())}");
        await getFavouriteApi(); // Stops here if fails

        isLoading.value = false;

        // No need to update
      }

      /*  if (await ApiService.getCheckSum()) {
        await downloadAndExtractJson();
      } else {
        dataList.value = await InstrumentsDatabaseHelper().getAllInstruments();
      }
*/
     } catch (e) {
      isLoading.value = false;

      Utils.log(msg: "❌ Error: $e");
     }
  }

  Future<void> getBanner() async {
    try {
      bannerDataModel.value = await ApiService.getBanner();
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      // Only rethrow if it's Unauthorized
      if (e is UnauthorizedException) {
        rethrow;
      }
    }
  }

/*
  Future<void> getCheckSum() async {
    try {
      isLoading.value = true;

      final result = await ApiService.getCheckSum();

      if (result['isChanged']) {
        final newChecksum = result['newCheckSum'];
        await downloadAndExtractJson();
        await SavedData.saveString(key: Constants.checkSum, value: newChecksum);

        // Proceed to download
      } else {
        dataList.value = await InstrumentsDatabaseHelper().getAllInstruments();
        Utils.log(
            msg:
                "dataList.value:::::::      ${jsonEncode(dataList[0].toJson())}");

        // No need to update
      }

      */
/*  if (await ApiService.getCheckSum()) {
        await downloadAndExtractJson();
      } else {
        dataList.value = await InstrumentsDatabaseHelper().getAllInstruments();
      }
*/ /*

      isLoading.value = false;
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      isLoading.value = false;
    }
  }
*/

  String getFirstCharacters(String input) {
    List<String> words = input.trim().split(' ');
    if (words.length >= 2) {
      return words[0][0] + words[1][0];
    } else if (words.isNotEmpty) {
      return words[0][0];
    }
    return '';
  }

  Color getRiskColor(String? riskLevel) {
    switch (riskLevel?.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'moderate':
        return Colors.orange;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey; // default color if riskLevel is unknown
    }
  }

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

  Future<void> getTopStrategies() async {
    try {
      isTopStrategiesLoading.value = true;
      final result = await ApiService.getTopStrategies();
      topStrategies.value = result!.data!;
      isTopStrategiesLoading.value = false;

    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      // Only rethrow if it's Unauthorized
      isTopStrategiesLoading.value = false;
      if (e is UnauthorizedException) {
        rethrow;
      }
    }
  }
  Future<void> getUserLiveStrategy() async {
    try {
      isUserStrategiesLoading.value = true;
      final result = await ApiService.getUserLiveStrategy();
      userLiveStrategy.value = result!.data!;

      // getStrategiesPosition();
      getStrategiesStatistics();

      isUserStrategiesLoading.value = false;

    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      // Only rethrow if it's Unauthorized
      isUserStrategiesLoading.value = false;
      if (e is UnauthorizedException) {
        rethrow;
      }
    }
  }

  Future<void> getFavouriteApi() async {
    try {
      if(instrumentsIds.isEmpty) {
        marketWatchModal.value = await ApiService.getFavouriteApi();
      }
      instrumentsIds = marketWatchModal.value?.data ?? [];

      dataList.value = await getInstrumentsByIds(instrumentsIds);
      Utils.log(msg: "✅ Filtered Data Count: ${dataList.length}");
      getMarketFeedQuote();

       WebSocketService().disconnect();
      WebSocketService().connect(
        key: SavedData.getString(key: ApiParameters.token)!,
      );
    } catch (e) {
      Utils.log(msg: "❌ Error in getFavouriteApi: $e");

      // Only rethrow if it's Unauthorized
      if (e is UnauthorizedException) {
        rethrow;
      }
    }
  }

  Future<void> getDashboard() async {
    try {
      dashboardData.value = await ApiService.getDashboard();

      SavedData.saveString(key: Constants.availableMargin, value: dashboardData.value?.data?.availableMargin ?? "" );

    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      // Only rethrow if it's Unauthorized
      if (e is UnauthorizedException) {
        rethrow;
      }
    }
  }
  Map<String, List<Strategy>> parseStrategies(Map<String, dynamic> json) {
    final Map<String, List<Strategy>> result = {};
    final data = json['data'] as Map<String, dynamic>;

    data.forEach((key, value) {
      List<Strategy> strategies = (value as List)
          .map((e) => Strategy.fromJson(e as Map<String, dynamic>))
          .toList();
      result[key] = strategies;
    });

    return result;
  }


/*
  Future<void> getStrategiesPosition() async {
    try {
      final strategyData = await ApiService.getStrategiesPosition();

      if (strategyData != null) {
        Map<String, List<Strategy>> strategies = parseStrategies(strategyData);

        // Loop through each strategy group
        strategies.forEach((strategyName, strategyList) {
          Utils.log(msg: '📊 Strategy Name: $strategyName');

          double value = 0.0;

          for (final s in strategyList) {
            value += (s.unRealized ?? 0) + (s.realized ?? 0);
          }

          Utils.log(msg: "💰 Total Value for $strategyName: $value");

          // Try to find a matching strategy in userLiveStrategy list
          final index = userLiveStrategy.value.indexWhere((e) => e.name == strategyName);

          if (index != -1) {
            // userLiveStrategy.value[index].price = value.toStringAsFixed(2);
          } else {
            Utils.log(msg: "⚠️ Strategy not found in userLiveStrategy: $strategyName");
          }
        });

        // Refresh observable list after updates
        userLiveStrategy.refresh();
      }
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      if (e is UnauthorizedException) rethrow;
    }
  }
*/

  Future<void> getStrategiesStatistics() async {
    try {
      final strategyData = await ApiService.getStrategiesStatistics();

      if (strategyData != null && strategyData.data != null) {
        // Grouping by strategy name
        Map<String, List<StrategiesStatistics>> groupedData = {};

        for (final item in strategyData.data!) {
          final key = item.strategyInstanceName ?? "Unnamed";

          if (!groupedData.containsKey(key)) {
            groupedData[key] = [];
          }

          if(item.strategyId?.toLowerCase() == CopyTradeID.toLowerCase()) {
            groupedData[key]!.add(item);
          }
        }

        // Processing each strategy group
        groupedData.forEach((strategyInstanceName, strategyList) {
          double totalValue = 0.0;

          for (final s in strategyList) {
            totalValue += (double.tryParse(s.unRealized ?? "0") ?? 0) + (double.tryParse(s.realized ?? "0") ?? 0);
          }

          Utils.log(msg: "💰 $strategyInstanceName ➤ ₹${totalValue.toStringAsFixed(2)}");


          // Update in userLiveStrategyStatistics
          final index = userLiveStrategy.indexWhere((e) => e.name == strategyInstanceName);


          if (index != -1) {
            userLiveStrategy[index].strategiesStatistics = strategyList;
            for (var data in userLiveStrategy[index].strategiesStatistics??[]) {
              final realised = getRealizedMTM(
                  buyPosition: double.tryParse(data.longPosition ?? "0") ?? 0.0,
                  sellPosition: double.tryParse(data.shortPosition ?? "0") ?? 0.0,
                  buyValue: double.tryParse(data.tradeBuyValue ?? "0") ?? 0.0,
                  sellValue: double.tryParse(data.tradeSellValue ?? "0") ?? 0.0,
                  multipler: userLiveStrategy[index].multipler);
              data.realized = realised.toStringAsFixed(2) ;
              data.MTM = (realised + (double.tryParse(data.unRealized ?? "0.0") ?? 0)).toStringAsFixed(2);
            }
            userLiveStrategy[index].realizedMTM = userLiveStrategy[index].strategiesStatistics
                ?.map((e) => double.tryParse(e.realized ?? "0.0") ?? 0.0)
                .fold(0.0, (a, b) => a + b).toStringAsFixed(2);




            userLiveStrategy[index].unRealizedMTM = userLiveStrategy[index].strategiesStatistics
                ?.map((e) => double.tryParse(e.unRealized ?? "0.0") ?? 0.0)
                .fold(0.0, (a, b) => a + b).toStringAsFixed(2);

          } else {
            Utils.log(msg: "⚠️ No matching strategy in userLiveStrategyStatistics for: $strategyInstanceName");
          }
        });


        final instrumentIds = userLiveStrategy
            .expand((a) => a.strategiesStatistics ?? []) // flatten all strategies from all strategies
            .map((e) => e.instrumentId)
            .whereType<String>() // remove nulls safely
            .toList();


        WebSocketService().connect(
          key:
          SavedData.getString(key: ApiParameters.token)!.trim(),
        );

        WebSocketService().manageInstrumentSubscription(
          subscribe: true,
          instrumentIds: instrumentIds,
        );



        userLiveStrategy.refresh();
      }
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      if (e is UnauthorizedException) rethrow;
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

  Future<void> downloadAndExtractJson(newChecksum) async {
    try {
      Utils.log(msg: "⏳ Starting download...");

      // 📌 Get storage paths
      Directory appDocDir = await getApplicationDocumentsDirectory();
      String gzFilePath =
          "${appDocDir.path}/instruments.gz"; // Ensure it's `.gz`

      // ✅ Step 1: Download the GZ file
      dio.Dio httpClient = dio.Dio();
      await httpClient.download(
        "${UriConstant.baseUrl}api/instruments/gz/download",
        gzFilePath,
        onReceiveProgress: (received, total) {
          Utils.log(
              msg:
                  "⬇️ Download Progress: ${(received / total * 100).toStringAsFixed(2)}%");
        },
      );

      // ✅ Step 2: Check if the file exists
      File gzFile = File(gzFilePath);
      if (!gzFile.existsSync()) {
        Utils.log(msg: "❌ GZ file not found at: $gzFilePath");
        return;
      }

      List<int> gzBytes = await gzFile.readAsBytes();
      Utils.log(msg: "✅ GZ file size: ${gzBytes.length} bytes");

      // ✅ Step 3: Decompress the GZ file
      Utils.log(msg: "⏳ Decompressing GZ file...");
      List<int> decompressedBytes = GZipDecoder().decodeBytes(gzBytes);
      Utils.log(
          msg:
              "✅ GZ decompressed successfully. Bytes: ${decompressedBytes.length}");

      // ✅ Step 4: Convert decompressed data into a string
      String jsonString = utf8.decode(decompressedBytes);
      Utils.log(msg: "📂 JSON extracted successfully!");

      // ✅ Step 5: Parse JSON (Ensure it’s a List!)
      List<dynamic> jsonData;
      try {
        jsonData = jsonDecode(jsonString);
      } catch (e) {
        Utils.log(msg: "❌ JSON format error: $e");
        return;
      }
      Utils.log(msg: "jsonData::::   ${jsonData[0]}");

      // // ✅ Step 6: Store JSON using `storeJsonData`
      // await storeJsonData(jsonData);  // 🔥 Store JSON using the proper method

      await InstrumentsDatabaseHelper().insertInstrumentsBulk(jsonData);
      dataList.value = await InstrumentsDatabaseHelper().getAllInstruments();

      await SavedData.saveString(key: Constants.checkSum, value: newChecksum);
      await getFavouriteApi(); // Stops here if fails
isLoading.value = false;
// Utils.log(msg: "dataList.value:::::::      ${dataList.value}");
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
    }
  }

  void setUpWebSocket() {
    WebSocketService().onConnect = () {
      if (selectedPage.value == 0) {
        WebSocketService().manageInstrumentSubscription(
          subscribe: true,
          instrumentIds: instrumentsIds,
        );
        final instrumentIds = userLiveStrategy
            .expand((a) => a.strategiesStatistics ?? []) // flatten all strategies from all strategies
            .map((e) => e.instrumentId)
            .whereType<String>() // remove nulls safely
            .toList();

        WebSocketService().manageInstrumentSubscription(
          subscribe: true,
          instrumentIds: instrumentIds,
        );

      }
    };

    WebSocketService().onDisconnect = () {
      if (selectedPage.value == 0) {
        WebSocketService().manageInstrumentSubscription(
          subscribe: false,
          instrumentIds: instrumentsIds,
        );
        final instrumentIds = userLiveStrategy
            .expand((a) => a.strategiesStatistics ?? []) // flatten all strategies from all strategies
            .map((e) => e.instrumentId)
            .whereType<String>() // remove nulls safely
            .toList();

        WebSocketService().manageInstrumentSubscription(
          subscribe: false,
          instrumentIds: instrumentIds,
        );

      }
    };

    WebSocketService().onMessageReceived = (message) {
      // Utils.log(msg: "WEB_SOCKET  ::  📥 Message : Home Controller $message");
      if (selectedPage.value == 0) {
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

  void onMarketDepthDataReceived(MarketDepthMessage md) {
    for (var strategy in userLiveStrategy) {
      final stats = strategy.strategiesStatistics;

      if (stats == null) continue;

      final index = stats.indexWhere(
            (s) => s.instrumentId == md.instrumentID.toString(),
      );

      if (index != -1) {
        final data = stats[index];

        // Update LTP
        data.prevLTP = data.lastTradedPrice;
        data.lastTradedPrice = md.lTP.toString();

        // Recalculate realized and unrealized MTM
        final realized = getRealizedMTM(
          buyPosition: double.tryParse(data.longPosition ?? "0") ?? 0.0,
          sellPosition: double.tryParse(data.shortPosition ?? "0") ?? 0.0,
          buyValue: double.tryParse(data.tradeBuyValue ?? "0") ?? 0.0,
          sellValue: double.tryParse(data.tradeSellValue ?? "0") ?? 0.0,
          multipler: strategy.multipler,

        );


        final unRealized = getUnrealizedMTM(
          netPosition: double.tryParse(data.netPosition ?? "0") ?? 0.0,
          buyValue: double.tryParse(data.tradeBuyValue ?? "0") ?? 0.0,
          longPosition: double.tryParse(data.longPosition ?? "0") ?? 0.0,
          sellValue: double.tryParse(data.tradeSellValue ?? "0") ?? 0.0,
          shortPosition: double.tryParse(data.shortPosition ?? "0") ?? 0.0,
          ltp: md.lTP,
          multipler: strategy.multipler,
        );



        data.realized = realized.toStringAsFixed(2);
        data.MTM = (realized + unRealized).toStringAsFixed(2);


        // Update strategy level MTMs
        strategy.realizedMTM = stats
            .map((e) => double.tryParse(e.realized ?? "0.0") ?? 0.0)
            .fold(0.0, (a, b) => a + b)
            .toStringAsFixed(2);

        strategy.unRealizedMTM = stats
            .map((e) => double.tryParse(e.unRealized ?? "0.0") ?? 0.0)
            .fold(0.0, (a, b) => a + b)
            .toStringAsFixed(2);

        break; // LTP updated, exit loop
      }
    }

    userLiveStrategy.refresh();
  }


  double getUnrealizedMTM({
    required double netPosition,
    required double buyValue,
    required double longPosition,
    required double sellValue,
    required double shortPosition,
    required double ltp,
    required int? multipler
  }) {
    final double squareOffPrice = ltp;

    if (squareOffPrice == 0 || squareOffPrice.isNaN) return 0;

    final num multiplier = multipler ?? 1;

    if (netPosition > 0) {
      double buyWeightedAvgPrice = longPosition == 0 ? 0 : buyValue / longPosition;
      if (buyWeightedAvgPrice.isNaN || !buyWeightedAvgPrice.isFinite) {
        buyWeightedAvgPrice = 0;
      }
      return (netPosition.abs() * (squareOffPrice - buyWeightedAvgPrice)) * multiplier;
    } else if (netPosition < 0) {
      double sellWeightedAvgPrice = shortPosition == 0 ? 0 : sellValue / shortPosition;
      if (sellWeightedAvgPrice.isNaN || !sellWeightedAvgPrice.isFinite) {
        sellWeightedAvgPrice = 0;
      }
      return (netPosition.abs() * (sellWeightedAvgPrice - squareOffPrice)) * multiplier;
    }

    return 0;
  }

  double getRealizedMTM({
    required double buyPosition,
    required double sellPosition,
    required double buyValue,
    required double sellValue,
    required int? multipler,
  }) {
    final double totalSquaredOffQuantity = buyPosition < sellPosition ? buyPosition : sellPosition;

    double buyWeightedAvgPrice = buyPosition == 0 ? 0 : buyValue / buyPosition;
    double sellWeightedAvgPrice = sellPosition == 0 ? 0 : sellValue / sellPosition;

    if (buyWeightedAvgPrice.isNaN || !buyWeightedAvgPrice.isFinite) {
      buyWeightedAvgPrice = 0;
    }

    if (sellWeightedAvgPrice.isNaN || !sellWeightedAvgPrice.isFinite) {
      sellWeightedAvgPrice = 0;
    }

    final num multiplier = multipler ?? 1;

    return (totalSquaredOffQuantity * (sellWeightedAvgPrice - buyWeightedAvgPrice)) * multiplier;
  }



  void setUpTransactionalWebSocket() {

    TransactionalWebSocketService().disconnect();
    TransactionalWebSocketService().connect(
      access_token:
      SavedData.getString(key: ApiParameters.token)!.trim(),
    );

    TransactionalWebSocketService().onConnect = () {};

    TransactionalWebSocketService().onDisconnect = () {};

    TransactionalWebSocketService().onMessageReceived = (message) {
      final buffer = message;
      // Utils.log(
      //     msg:
      //         "Transactional_WEB_SOCKET  ::  📥 Message : Home Controller $message");

      if (buffer.length < 40) {
        Utils.log(msg: "Invalid message length");
        return;
      }

      final byteData = ByteData.sublistView(buffer);
      final messageCode = byteData.getInt32(0, Endian.little);

      // final userIdBytes = buffer.sublist(4, 40);
      // final userId = utf8.decode(userIdBytes.where((b) => b != 0).toList());

      final payloadBytes = buffer.sublist(40);

      // ✅ CORRECT: Convert Uint8List to ByteData

      // Utils.log(msg: "📥 MessageCode: $messageCode | UserId: $userId");
      // Utils.log(msg: "📥 payloadBytes: $payloadBytes");

      switch (messageCode) {
        case 10000:
          final obj = StrategyInstanceAction(payloadBytes);
          Utils.log(msg:'✅ StrategyInstanceAction: $obj');
          break;

        case 10005:
          // final obj = OutputVariableResponse(payloadBytes);
          // Utils.log(msg:'✅ OutputVariableResponse: $obj');
          break;

        case 50000:
          // final obj = StrategyLogResponse(payloadBytes);
          // Utils.log(msg:'✅ StrategyLogResponse: $obj');
          break;

        case 70000:
          // final obj = OrderLogResponse(payloadBytes);
          // Utils.log(msg:'✅ OrderLogResponse: $obj');
          break;

        case 80000:
          final obj = StrategyStatisticLog(payloadBytes);
          Utils.log(msg: '✅ StrategyStatisticLog: $obj');

          final index = userLiveStrategy.indexWhere(
                (e) => e.strategyInstanceId == obj.strategyInstanceId,
          );

          if (index != -1) {
            final realized = obj.realized;
            final unRealized = obj.unRealized;
            final totalValue = realized + unRealized;

            userLiveStrategy[index].realizedMTM = realized.toStringAsFixed(2);
            userLiveStrategy[index].unRealizedMTM = unRealized.toStringAsFixed(2);
            // userLiveStrategy[index].price = totalValue.toStringAsFixed(2);

            Utils.log(msg: "📈 Updated strategy ${obj.strategyInstanceName} -> "
                "Realized: ${realized.toStringAsFixed(2)}, "
                "UnRealized: ${unRealized.toStringAsFixed(2)}, "
                "Total: ${totalValue.toStringAsFixed(2)}");
          } else {
            Utils.log(msg: "⚠️ StrategyInstanceId not found in userLiveStrategy: ${obj.strategyInstanceId}");
          }

          userLiveStrategy.refresh();
          break;

        case 10011:
          // final obj = StrategyInstanceStat(payloadBytes);
          // Utils.log(msg:'✅ StrategyInstanceStat: $obj');
          break;

        case 40010:
          final obj = ContainerMtmfbs(payloadBytes);
          Utils.log(msg:'✅ ContainerMTMFBS: $obj');
          if(obj.id == obj.exchangeClientId) {
            dashboardData.value?.data?.usedMargin = obj.usedMargin.toStringAsFixed(2)  ;
            dashboardData.value?.data?.availableMargin = obj.availableMargin.toStringAsFixed(2) ;
            dashboardData.value?.data?.totalProfitAndLoss = (obj.realized + obj.unrealized).toStringAsFixed(2);

            SavedData.saveString(key: Constants.availableMargin, value: dashboardData.value?.data?.availableMargin ?? "" );
          }
          break;

        case 90000:
          // final obj = InstrumentStatisticLog(payloadBytes);
          // Utils.log(msg:'✅ InstrumentStatisticLog: $obj');
          break;

        default:
          Utils.log(msg:"❓ Unknown messageCode: $messageCode");
          break;
      }
    };
  }

//
// void readMarketWatch() async {
//   String jsonString = await Utils.readJsonFromFile(); // Read from file
//   Map<String, dynamic> jsonData = jsonDecode(
//       jsonString); // Convert JSON string to Map
//
//   if (jsonData.containsKey("data") && jsonData["data"] is List) {
//     List<dynamic> dataList = jsonData["data"]; // Extract the array
//
//     if (dataList.isNotEmpty) {
//       this.dataList.value = dataList;
//       Utils.log(msg: "First Item: ${dataList[0]}"); // ✅ Print first item
//     } else {
//       Utils.log(msg: "Data list is empty.");
//     }
//   } else {
//     Utils.log(msg: "Key 'data' not found or not a list");
//   }
// }
//
//
//
// Future<void> getInstrumentsApiTask() async {
//   try {
//     isLoading.value = true;
//
//     // Retrieve last API call date from SavedData
//     String lastRunDate = SavedData.getString( key: 'last_api_call') ?? '';
//
//     // Get today's date as a string (YYYY-MM-DD)
//     String today = DateTime.now().toIso8601String().substring(0, 10);
//
//     if (lastRunDate == today) {
//       Utils.log(msg:"✅ API already called today. Skipping request.");
//       isLoading.value = false;
//       readMarketWatch();
//       return;
//     }
//
//     // Call API
//     bool isData = await ApiService.getInstrumentsApi();
//     if (isData) {
//       readMarketWatch();
//     }
//
//     // Save today's date in SavedData
//     await SavedData.saveString( key: 'last_api_call', value:  today);
//
//     isLoading.value = false;
//   } catch (e) {
//     Utils.log(msg:"❌ Error: $e");
//     isLoading.value = false;
//   }
// }
//

// Future<void> getInstrumentsApiTask() async {
//   try {
//     isLoading.value = true;
//
//     // Retrieve last API call date from SavedData
//     String lastRunDate = SavedData.getString(key: 'last_api_call') ?? '';
//
//     // Get today's date as a string (YYYY-MM-DD)
//     String today = DateTime.now().toIso8601String().substring(0, 10);
//
//     if (lastRunDate == today) {
//       Utils.log(msg: "✅ API already called today. Skipping request.");
//       //  readExtractedJson();
//       dataList.value = await InstrumentsDatabaseHelper().getAllInstruments();
//       isLoading.value = false;
//
//       // Utils.log(msg: "dataList.value:::::::      ${dataList.value}");
//
//       return;
//     }
//
//     downloadAndExtractJson();
//     // Save today's date in SavedData
//     await SavedData.saveString(key: 'last_api_call', value: today);
//
//     isLoading.value = false;
//   } catch (e) {
//     Utils.log(msg: "❌ Error: $e");
//     isLoading.value = false;
//   }
// }

// Future<void> storeJsonData(List<dynamic> jsonData) async {
//   try {
//     Utils.log(msg: "⏳ Storing JSON Data...");
//
//     Directory appDocDir = await getApplicationDocumentsDirectory();
//     String extractedFilePath = "${appDocDir.path}/extracted/instruments.json";
//
//     File jsonFile = File(extractedFilePath);
//     await jsonFile.create(recursive: true);
//     await jsonFile
//         .writeAsString(jsonEncode(jsonData)); // ✅ Ensure correct format
//
//     Utils.log(msg: "✅ JSON Stored Successfully: ${jsonFile.path}");
//
//     // 🔍 Verify if the file exists immediately
//     if (await jsonFile.exists()) {
//       Utils.log(msg: "✅ File exists after writing! Reading...");
//       await readExtractedJson(); // ✅ Now read the stored JSON
//     } else {
//       Utils.log(msg: "❌ File not found after writing!");
//     }
//   } catch (e) {
//     Utils.log(msg: "❌ Error Storing JSON: $e");
//   }
// }
//
// Future<void> readExtractedJson() async {
//   try {
//     // 📌 Get the correct storage path
//     Directory appDocDir = await getApplicationDocumentsDirectory();
//     String extractedFilePath = "${appDocDir.path}/extracted/instruments.json";
//
//     // ✅ Check if file exists before reading
//     File extractedFile = File(extractedFilePath);
//     if (!await extractedFile.exists()) {
//       Utils.log(msg: "❌ JSON file not found at: $extractedFilePath");
//       return;
//     }
//
//     // ✅ Read JSON file
//     Utils.log(msg: "⏳ Reading JSON file...");
//     String jsonString = await extractedFile.readAsString();
//
//     // ✅ Parse JSON data (as List)
//     List<dynamic> jsonData = jsonDecode(jsonString);
//     Utils.log(
//         msg: "🎉 JSON Loaded Successfully! Total Items: ${jsonData.length}");
//
//     // ✅ Access the first item if available
//     if (jsonData.isNotEmpty) {
//       // dataList.value = jsonData;
//       Utils.log(msg: "🔹 First Item: ${jsonData[0]}");
//     } else {
//       Utils.log(msg: "❌ JSON List is empty!");
//     }
//   } catch (e) {
//     Utils.log(msg: "❌ Error reading JSON: $e");
//   }
// }
}

class TransactionalWebSocketService {
  // Singleton pattern
  static final TransactionalWebSocketService _instance =
      TransactionalWebSocketService._internal();

  factory TransactionalWebSocketService() => _instance;

  TransactionalWebSocketService._internal();

  late WebSocketChannel _channel;
  String? _url;
  String? _lastUsedKey;
  bool _isConnected = false;
  Timer? _reconnectTimer;
  bool _manuallyDisconnected = false;
  int _reconnectAttempts = 0;
  final int _maxReconnectAttempts = 5;

  Function(Uint8List message)? onMessageReceived;
  Function()? onConnect;
  Function()? onDisconnect; // <-- ADD THIS

  void connect({required String access_token}) {
    if (_isConnected) return;
    // _url = 'ws://103.177.180.141:11022/ws?key=$key';
    _url =
        '${UriConstant.transactionalWebSocketUrl}?access_token=$access_token';
    _lastUsedKey = access_token;

    try {
      Utils.log(
          msg:
              "Transactional_WEB_SOCKET  ::  🌐 Trying to connect to WebSocket...");
      _channel = WebSocketChannel.connect(Uri.parse(_url!));


      _isConnected = true;
      _manuallyDisconnected = false;
      _reconnectAttempts = 0; // Reset on successful connection

      Utils.log(msg: "Transactional_WEB_SOCKET  ::  ✅ Connected to $_url");

      if (onConnect != null) {
        onConnect!();
      }

      _channel.stream.listen(
        (message) {
          if (message is Uint8List) {
            onMessageReceived!(message);
          } else if (message is String) {
            // Optional: for logging or fallback
            Utils.log(msg: "Received non-binary message: $message");
          }
        },
        onError: (error) {
          Utils.log(
              msg: "Transactional_WEB_SOCKET  ::  ❌ WebSocket Error: $error");
          _handleDisconnection(error: error);
        },
        onDone: () {
          Utils.log(
              msg:
                  "Transactional_WEB_SOCKET  ::  🔌 WebSocket Disconnected (done)");
          _handleDisconnection();
        },
        cancelOnError: true,
      );
    } catch (e) {
      Utils.log(
          msg: "Transactional_WEB_SOCKET  ::  🚫 Connection Exception: $e");
      _handleDisconnection(error: e);
    }
  }

  void _handleDisconnection({dynamic error}) {
    if (!_isConnected) return;
    _isConnected = false;

    if (_manuallyDisconnected) {
      Utils.log(
          msg: "Transactional_WEB_SOCKET  ::  🛑 Disconnection was manual.");
      if (onDisconnect != null) {
        onDisconnect!(); // <-- Call onDisconnect even if manual
      }
      return;
    }

    if (error != null) {
      Utils.log(
          msg:
              "Transactional_WEB_SOCKET  ::  📉 WebSocket closed due to error: $error");
    }

    if (onDisconnect != null) {
      onDisconnect!(); // <-- Call onDisconnect after disconnection
    }

    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_reconnectTimer?.isActive ?? false) return;

    if (_reconnectAttempts >= _maxReconnectAttempts) {
      Utils.log(
          msg:
              "Transactional_WEB_SOCKET  ::  ❗ Max reconnect attempts ($_maxReconnectAttempts) reached. No more retries.");
      return;
    }

    _reconnectAttempts = _reconnectAttempts + 1;

    Utils.log(
        msg:
            "Transactional_WEB_SOCKET  ::  🔁 Attempt $_reconnectAttempts of $_maxReconnectAttempts in 5 seconds...");

    _reconnectTimer = Timer(Duration(seconds: 5), () {
      if (_lastUsedKey != null && !_manuallyDisconnected) {
        connect(access_token: _lastUsedKey!);
      }
    });
  }

  void send(String message) {
    if (_isConnected) {
      try {
        _channel.sink.add(message);
        Utils.log(msg: "Transactional_WEB_SOCKET  ::  ➡️ Sending: $message");
      } catch (e) {
        Utils.log(msg: "Transactional_WEB_SOCKET  ::  ❌ Send failed: $e");
      }
    } else {
      Utils.log(
          msg:
              "Transactional_WEB_SOCKET  ::  ⚠️ Not connected. Message not sent.");
    }
  }

  void disconnect() {
    _manuallyDisconnected = true;
    _reconnectAttempts = 0; // Reset on manual disconnect

    if (_isConnected) {
      try {
        _channel.sink.close(status.goingAway);
        Utils.log(
            msg: "Transactional_WEB_SOCKET  ::  👋 Disconnected manually.");
      } catch (e) {
        Utils.log(
            msg: "Transactional_WEB_SOCKET  ::  ❌ Manual disconnect error: $e");
      } finally {
        _isConnected = false;
      }
    }

    _reconnectTimer?.cancel();
  }

  bool get isConnected => _isConnected;
}
