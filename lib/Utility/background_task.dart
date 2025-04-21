import 'dart:convert';
import 'dart:io';
import 'package:archive/archive.dart';
import 'package:dio/dio.dart' as dio;
 import 'package:path_provider/path_provider.dart';
import 'package:workmanager/workmanager.dart';

import '../Networking/APIService.dart';
import '../Networking/ApiParameters.dart';
import 'DataBase/InstrumentsDatabaseHelper.dart';
import 'DataBase/SavedData.dart';
import 'Utils.dart';


/// This is the entry point for background tasks.
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    Utils.log(msg: "🛠️ Background task [$task] started...");

    await SavedData.init();  // Initialize SharedPreferences

    try {

      final result = await ApiService.getCheckSum();

      final bool shouldDownload = result['isChanged'];

      if (shouldDownload) {
        Utils.log(msg: "🔄 Checksum changed, proceeding to download...");
        await _downloadAndExtractJson();
      } else {
        Utils.log(msg: "✅ Checksum is the same. No update required.");
      }

      return Future.value(true);
    } catch (e, st) {
      Utils.log(msg: "❌ Background task error: $e\n$st");
      return Future.value(false);
    }
  });
}

/// Downloads, decompresses and saves the JSON data in the local database.
Future<void> _downloadAndExtractJson() async {
  try {
    Utils.log(msg: "⏬ Starting instrument file download...");

    final Directory appDocDir = await getApplicationDocumentsDirectory();
    final String gzFilePath = "${appDocDir.path}/instruments.gz";

    final dio.Dio httpClient = dio.Dio();
    final response = await httpClient.download(
      "${UriConstant.baseUrl}api/instruments/gz/download",
      gzFilePath,
    );

    if (response.statusCode != 200) {
      Utils.log(msg: "❌ Failed to download file. Status code: ${response.statusCode}");
      return;
    }

    final File gzFile = File(gzFilePath);
    if (!gzFile.existsSync()) {
      Utils.log(msg: "❌ GZ file not found at: $gzFilePath");
      return;
    }

    final List<int> gzBytes = await gzFile.readAsBytes();
    final List<int> decompressedBytes = GZipDecoder().decodeBytes(gzBytes);

    final String jsonString = utf8.decode(decompressedBytes);

    List<dynamic> jsonData;
    try {
      jsonData = jsonDecode(jsonString);
    } catch (e) {
      Utils.log(msg: "❌ Failed to decode JSON: $e");
      return;
    }

    await InstrumentsDatabaseHelper().insertInstrumentsBulk(jsonData);

    Utils.log(msg: "✅ Instruments inserted successfully via background task.");

  } catch (e, st) {
    Utils.log(msg: "❌ Error in background download/decompression: $e\n$st");
  }
}
