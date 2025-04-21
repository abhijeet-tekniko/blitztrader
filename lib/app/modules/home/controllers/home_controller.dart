import 'dart:convert';
import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'package:archive/archive.dart';
import 'package:blitz_trader/Networking/ApiParameters.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/Models/Instrument.dart';
import '../../../../Networking/Models/MarketWatchModel.dart';
import '../../../../Utility/Constants.dart';
import '../../../../Utility/DataBase/DataBaseConstant.dart';
import '../../../../Utility/DataBase/InstrumentsDatabaseHelper.dart';
import '../../../../Utility/DataBase/SavedData.dart';
import '../../../../Utility/UIKit.dart';
import '../../../../Utility/Utils.dart';
import '../../../../Utility/WebSocketService.dart';

class HomeController extends GetxController {
  final count = 0.obs;
  PageController pageController = PageController();
  List<String> bannersList = [
    'assets/banners/banner1_img.png',
    'assets/banners/banner2_img.png',
    'assets/banners/banner3_img.png',
  ];

  final marketWatchModal = Rxn<MarketWatchModel>();
  List<String> instrumentsIds = [];

  // var dataList = <Instrument>[].obs; // RxList to store data
  RxList<Instrument> dataList = <Instrument>[].obs;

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

  @override
  Future<void> onInit() async {
    super.onInit();

    await getCheckSum();
    await getFavouriteApi();

    // WebSocketService().onMessageReceived = (message) {
    //   Utils.log(msg: "WEB_SOCKET  ::  📥 Message: $message");
    // };




    WebSocketService().onMessageReceived = (message) {
      Utils.log(msg: "WEB_SOCKET  ::  📥 Message (raw): $message");

      try {
        // Split to extract Base64 part if it has a format like `...=={...}`
        final base64Part = message.split('{').first.trim();

        // Decode base64
        Uint8List decodedBytes = base64Decode(base64Part);

        // Try to decode as UTF-8 text
        String decodedMessage;
        try {
          decodedMessage = utf8.decode(decodedBytes);
        } catch (_) {
          // Fallback to show raw bytes if it's not UTF-8
          decodedMessage = decodedBytes.toString();
        }

        Utils.log(msg: "WEB_SOCKET  ::  🔓 Decoded Message: $decodedMessage");
      } catch (e) {
        Utils.log(msg: "WEB_SOCKET  ::  ❌ Failed to decode message: $e");
      }
    };


    // getInstrumentsApiTask();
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

  Future<void> getFavouriteApi() async {
    try {
      isLoading.value = true;
      marketWatchModal.value = await ApiService.getFavouriteApi();
      instrumentsIds = marketWatchModal.value?.data ??
          ["1010010002000001", "1010010002000002", "1010010002000003"];
      dataList.value = await getInstrumentsByIds(instrumentsIds!);
      Utils.log(msg: "✅ Filtered Data Count: ${dataList.length}");
      isLoading.value = false;

      WebSocketService().subscribeToInstruments(instrumentsIds!);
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
