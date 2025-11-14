import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/Models/StrategyDetailModal.dart';
import '../../../../Utility/Utils.dart';
import '../../../routes/app_pages.dart';

class StrategiesDetailController extends GetxController {
  //TODO: Implement StrategiesDetailController
  final isLoading = true.obs;

  var strategyDetailData = Rx<StrategyDetail>(StrategyDetail());

  var strategyName = "";
  var isFavourite = false.obs;
  @override
  Future<void> onInit() async {
    super.onInit();

    strategyName = Get.arguments[0];
    isFavourite.value = Get.arguments[1];

    getStrategiesDetails();
  }

  String getFirstCharacters(String? input) {
    if (input == null || input.trim().isEmpty) return '';
    List<String> words = input.trim().split(RegExp(r'\s+'));
    if (words.length >= 2) {
      return (words[0][0] + words[1][0])
          .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')
          .toUpperCase();
    }
    return words[0][0]
        .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')
        .toUpperCase();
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

  Future<void> toggleFavorite({required String strategy}) async {
    try {

      final result = await ApiService.toggleFavorite(strategies: strategy);
      strategyDetailData.value.isFavourite = !strategyDetailData.value.isFavourite;
       isFavourite.value = !isFavourite.value;


    } catch (e) {
      Utils.log(msg: "❌ Error: $e");

    }
  }

  void onSubscribeClick() {

    Get.toNamed(Routes.SUBSCRIPTION_SETUP,arguments: [strategyDetailData]);
  }

 }
