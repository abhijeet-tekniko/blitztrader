import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/Models/StrategiesModel.dart';
import '../../../../Utility/Utils.dart';
import '../../../routes/app_pages.dart';
import '../../market_watch/controllers/market_watch_controller.dart';

class AllStrategiesController extends GetxController {
  //TODO: Implement AllStrategiesController

  final count = 0.obs;
  final isLoading = false.obs;
  final Debouncer deBouncer = Debouncer(milliseconds: 500);

  RxList<Strategies> dataList = <Strategies>[].obs;
  List<Strategies> allDataList = []; // Stores full data

  void handleTextChange(String value) {
    deBouncer.run(() async {
      if (value.isEmpty) {
        dataList.value = List.from(allDataList); // Reset to full data
      } else {
        final query = value.toLowerCase(); // make search case insensitive
        dataList.value = allDataList.where((item) {
          final name = item.strategyName?.toLowerCase() ?? '';
          return name.contains(query);
        }).toList();
      }
    });
  }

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

  @override
  void onInit() {
    super.onInit();
    Utils.log(msg: "Implement AllStrategiesController ::::   onInit Called");
  }

  void refreshData() {
    getAllStrategies();
  }

  void increment() => count.value++;

  Future<void> getAllStrategies() async {
    try {
      isLoading.value = true;

      final result = await ApiService.getAllStrategies();

      dataList.value = result!.data!;
      allDataList = dataList.toList(); // ✅ Copy, don't assign

      Utils.log(msg: "allStrategies:::::::    ${dataList.length}");

      isLoading.value = false;
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      isLoading.value = false;
    }
  }

  void onStrategyTapped(String? strategyName) {
    Get.toNamed(Routes.STRATEGIES_DETAIL, arguments: [strategyName]);
  }
}
