import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:blitz_trader/Networking/ApiParameters.dart';
import 'package:blitz_trader/Networking/Models/StrategiesModel.dart';
import 'package:blitz_trader/main.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/Models/BannerDataModel.dart';
import '../../../../Networking/Models/DashboardDataModel.dart';
import '../../../../Networking/Models/Instrument.dart';
import '../../../../Networking/Models/MarketWatchModel.dart';
import '../../../../Utility/Constants.dart';
import '../../../../Utility/DataBase/DataBaseConstant.dart';
import '../../../../Utility/DataBase/InstrumentsDatabaseHelper.dart';
import '../../../../Utility/DataBase/SavedData.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Utils.dart';
import '../../../../Utility/WebSocketService.dart';
import '../../../../protos/protos/message.pb.dart';
import '../../../routes/app_pages.dart';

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

  final isLoading = false.obs;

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
    Get.toNamed(Routes.STRATEGIES_DETAIL, arguments: [strategyName]);
  }

  @override
  Future<void> onInit() async {
    super.onInit();

    ApiService.getEntity();
    getBanner();
    getTopStrategies();
    getDashboard();

    WebSocketService().onConnect = () {
      if (selectedPage.value == 0) {
        WebSocketService().manageInstrumentSubscription(
          subscribe: true,
          instrumentIds: instrumentsIds,
        );
      }
    };

    WebSocketService().onDisconnect = () {
      if (selectedPage.value == 0) {
        WebSocketService().manageInstrumentSubscription(
          subscribe: false,
          instrumentIds: instrumentsIds,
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
              Utils.log(msg: "📊 MarketDepth → LTP: ${md.lTP}, OI: ${md.oI}");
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

    await getCheckSum();

    await getFavouriteApi();

    // getInstrumentsApiTask();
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

      /*  if (await ApiService.getCheckSum()) {
        await downloadAndExtractJson();
      } else {
        dataList.value = await InstrumentsDatabaseHelper().getAllInstruments();
      }
*/
      isLoading.value = false;
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      isLoading.value = false;
    }
  }

  Future<void> getBanner() async {
    try {
      bannerDataModel.value = await ApiService.getBanner();
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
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
      isLoading.value = true;

      final result =
          await ApiService.getMarketFeedQuote(instrumentIds: instrumentsIds);

      final Map<String, dynamic> dataMap =
          Map<String, dynamic>.from(result?.data['data']);

      updateInstrumentsFromApiData(dataMap);

      isLoading.value = false;
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      isLoading.value = false;
    }
  }

  Future<void> getTopStrategies() async {
    try {

      final result = await ApiService.getTopStrategies();

      topStrategies.value = result!.data!;


    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
    }
  }

  Future<void> getFavouriteApi() async {
    try {
      isLoading.value = true;
      marketWatchModal.value = await ApiService.getFavouriteApi();
      instrumentsIds = marketWatchModal.value?.data ?? [];

      dataList.value = await getInstrumentsByIds(instrumentsIds!);
      Utils.log(msg: "✅ Filtered Data Count: ${dataList.length}");
      isLoading.value = false;
      await getMarketFeedQuote();
      WebSocketService().disconnect();
      WebSocketService().connect(
        key: SavedData.getString(key: ApiParameters.token)!,
      );
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      isLoading.value = false;
    }
  }

  Future<void> getDashboard() async {
    try {
      dashboardData.value = await ApiService.getDashboard();
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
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

  Future<void> downloadAndExtractJson() async {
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
// Utils.log(msg: "dataList.value:::::::      ${dataList.value}");
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
    }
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
