import 'package:get/get.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/Models/DashboardDataModel.dart';
import '../../../../Networking/Models/StrategyDetailModal.dart';
import '../../../../Utility/Utils.dart';

class SubscriptionSetupController extends GetxController {
  //TODO: Implement SubscriptionSetupController
  final checkBoxValue = false.obs;
  final dropDownValue1 = false.obs;
  final dropDownValue2 = false.obs;
  final dropDownValue3 = false.obs;
  final dropDownValue4 = false.obs;

  var strategyDetailData = Rx<StrategyDetail>(StrategyDetail());

  final dashboardData = Rxn<DashboardDataModel>();
  RxList<Map<String, dynamic>> subscriptionPlans = <Map<String, dynamic>>[].obs;

  String getFirstCharacters(String input) {
    List<String> words = input.trim().split(' ');
    if (words.length >= 2) {
      return (words[0][0] + words[1][0]).replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '').toUpperCase();
    } else if (words.isNotEmpty) {
      return words[0][0].replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '').toUpperCase();
    }
    return '';
  }



  Future<void> getDashboard() async {
    try {
      dashboardData.value = await ApiService.getDashboard();
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      // Only rethrow if it's Unauthorized
      if (e is UnauthorizedException) {
        rethrow;
      }
    }
  }


  Future<void> subscribeToStrategy({required int index}) async {
    try {
        await ApiService.subscribeToStrategy( strategyName: strategyDetailData.value.strategyName ?? "",multiplier: index+1);
        Future.delayed(Duration(seconds: 2), () {
            Get.close(2);
        });
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      // Only rethrow if it's Unauthorized
      if (e is UnauthorizedException) {
        rethrow;
      }
    }
  }

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();

    strategyDetailData = Get.arguments[0];

    subscriptionPlans.addAll( [
      {
        "multiplier": "1 x",
        "priceText": 'Subscribe for ${(strategyDetailData.value.fees ?? 0) * 1} INR per month',
        "monthlyCost": '${(strategyDetailData.value.minimumAmount ?? 0) * 1} INR / month',
      },
      {
        "multiplier": "2 x",
        "priceText": 'Subscribe for ${(strategyDetailData.value.fees ?? 0) * 2} INR per month',
        "monthlyCost": '${(strategyDetailData.value.minimumAmount ?? 0) * 2} INR / month',
      },
      {
        "multiplier": "3 x",
        "priceText": 'Subscribe for ${(strategyDetailData.value.fees ?? 0) * 3} INR per month',
        "monthlyCost": '${(strategyDetailData.value.minimumAmount ?? 0) * 3} INR / month',
      },
      {
        "multiplier": "4 x",
        "priceText": 'Subscribe for ${(strategyDetailData.value.fees ?? 0) * 4} INR per month',
        "monthlyCost": '${(strategyDetailData.value.minimumAmount ?? 0) * 4} INR / month',
      },
      {
        "multiplier": "5 x",
        "priceText": 'Subscribe for ${(strategyDetailData.value.fees ?? 0) * 5} INR per month',
        "monthlyCost": '${(strategyDetailData.value.minimumAmount ?? 0) * 5} INR / month',
      },
    ]);
    getDashboard();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;

}
