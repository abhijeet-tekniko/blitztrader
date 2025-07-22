import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/Models/StrategyDetailModal.dart';
import '../../../../Utility/Utils.dart';

class StrategiesDetailController extends GetxController {
  //TODO: Implement StrategiesDetailController
  final isLoading = true.obs;

  var strategyDetailData = Rx<StrategyDetail>(StrategyDetail());

  var strategyName = "";
  @override
  Future<void> onInit() async {
    super.onInit();

    strategyName = Get.arguments[0];

    getStrategiesDetails();
  }

  String getFirstCharacters(String input) {
    List<String> words = input.trim().split(' ').where((word) => word.isNotEmpty).toList();

    if (words.length >= 2) {
      return words[0][0] + words[1][0];
    } else if (words.length == 1) {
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

  Future<void> getStrategiesDetails() async {
    try {
      isLoading.value = true;

      final result = await ApiService.getStrategiesDetails(strategyName);
      strategyDetailData.value = result!.data!;

      isLoading.value = false;
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      isLoading.value = false;
    }
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

 }
