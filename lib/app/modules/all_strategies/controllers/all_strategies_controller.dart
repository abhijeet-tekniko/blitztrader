import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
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

  Widget buildSvgOrInitials({
    required String? base64Icon,
    required String name,
    required Color bgColor,
    required TextStyle textStyle,
    double size = 40,
    double iconSize = 22,
  }) {
    try {
      if (base64Icon != null && base64Icon.trim().isNotEmpty) {
        final decodedSvg = utf8.decode(base64.decode(base64Icon));

        return Container(
          height: size,
          width: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: bgColor,
          ),
          child: Center(
            child: SvgPicture.string(
              decodedSvg,
            ),
          ),
        );
      }
    } catch (_) {
      // ignore and fallback to initials
    }

    // fallback to initials
    final initials = name.isNotEmpty ? name[0].toUpperCase() : "?";

    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bgColor,
      ),
      child: Center(
        child: Text(
          initials,
          style: textStyle,
        ),
      ),
    );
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
    refreshData();
  }

  Future<void> refreshData() async {
    await getAllStrategies();
    getFavouriteStrategies();
  }

  void increment() => count.value++;

  Future<void> getAllStrategies() async {
    try {
      if(dataList.value.isEmpty) {
        isLoading.value = true;
      }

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

  Future<void> toggleFavorite({required String strategy}) async {
    try {

      final result = await ApiService.toggleFavorite(strategies: strategy);

      dataList.value.where((element) => element.strategyName == strategy).forEach((element) {
        element.isFavourite = !element.isFavourite;
      });
      dataList.refresh(); // Refresh the list to update UI if it's an observable


    } catch (e) {
      Utils.log(msg: "❌ Error: $e");

    }
  }

  Future<void> getFavouriteStrategies() async {
    try {

      final result = await ApiService.getFavouriteStrategies();

      List<String> favStrategyNames = result!.data!;

      for (var element in dataList) {
        element.isFavourite = favStrategyNames.contains(element.strategyName);
      }
      dataList.refresh();

    } catch (e) {
      Utils.log(msg: "❌ Error: $e");

    }
  }

  void onStrategyTapped(String? strategyName, bool isFavourite) {
    Get.toNamed(Routes.STRATEGIES_DETAIL, arguments: [strategyName,isFavourite]);
  }

  var isFilter = true;
// Sort A–Z
  void sortByNameAscending() {
    dataList
        .sort((a, b) => a.strategyName!.compareTo(b.strategyName ?? ""));
    dataList.refresh(); // Required to update UI
  }

// Sort Z–A
  void sortByNameDescending() {
    dataList
        .sort((a, b) => b.strategyName!.compareTo(a.strategyName ?? ""));
    dataList.refresh();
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
