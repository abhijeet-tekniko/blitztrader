import 'package:blitz_trader/app/modules/home/controllers/home_controller.dart';
import 'package:get/get.dart';
import '../../../../Networking/APIService.dart';
import '../../../../Networking/ApiParameters.dart';
import '../../../../Networking/Models/AddInstrumentsModel.dart';
import '../../../../Networking/Models/Instrument.dart';
import '../../../../Utility/DataBase/InstrumentsDatabaseHelper.dart';
import '../../../../Utility/Utils.dart';
import '../../../../main.dart';
import '../../../routes/app_pages.dart';
import '../../market_watch/controllers/market_watch_controller.dart';

class AddMarketWatchController extends GetxController {
  final Debouncer deBouncer = Debouncer(milliseconds: 500);
  final submitButtonValue = false.obs;
  final isLoading = true.obs;
  final addMarketPlaceModel = Rxn<AddInstrumentsModel>();

  RxList<Instrument> dataList = <Instrument>[].obs;
  List<Instrument> allDataList = []; // Stores full data

  RxSet<String> selectedIds =
      <String>{}.obs; // 🔥 Store selected `InstrumentId`

  @override
  Future<void> onInit() async {
    super.onInit();
    isLoading.value = true;
    if (Get.arguments != null && Get.arguments[0] is List<String>) {
      selectedIds.clear();
      selectedIds.addAll((Get.arguments[0] as List<String>).toSet());
    }
    dataList.value = ALL_DATA;
    if(ALL_DATA.isEmpty) {
      ALL_DATA.value = await InstrumentsDatabaseHelper().getAllInstruments();
      dataList.value = ALL_DATA;
    }
    allDataList = dataList.toList(); // ✅ Copy, don't assign

    dataList.sort((a, b) {
      bool aSelected = selectedIds.contains(a.instrumentId);
      bool bSelected = selectedIds.contains(b.instrumentId);

      if (aSelected && !bSelected) return -1;
      if (!aSelected && bSelected) return 1;
      return 0; // keep original order if both same
    });

    // Utils.showSnackBar(message: dataList.length.toString());
    isLoading.value = false;
  }

  void handleTextChange(String value) {
    deBouncer.run(() async {
      if (value.isEmpty) {
        dataList.value = List.from(allDataList); // Reset to full data
      } else {
        dataList.value =
            await InstrumentsDatabaseHelper().searchInstrumentsByName(value);

        dataList.sort((a, b) {
          bool aSelected = selectedIds.contains(a.instrumentId);
          bool bSelected = selectedIds.contains(b.instrumentId);

          if (aSelected && !bSelected) return -1;
          if (!aSelected && bSelected) return 1;
          return 0; // keep original order if both same
        });

      }
    });
  }

  Future<void> clickOnSubmit() async {
    if (selectedIds.isEmpty) {
      Utils.log(msg: "❌ No instruments selected!");
      Utils.showToast("No instruments selected!");
      return;
    }

    List<String> instrumentIdsList =
        selectedIds.toList(); // ✅ Convert RxSet to List

    Utils.log(msg: "⏳ Submitting selected instruments: $instrumentIdsList");
    submitButtonValue.value = true;

    addMarketPlaceModel.value = await ApiService.addMarketPlaceApi(
      bodyParams: {
        ApiParameters.subscriptionType: "MarketWatch",
        ApiParameters.instrumentIds: instrumentIdsList,
        // ✅ Pass as a normal List
      },
    );

    if (addMarketPlaceModel.value != null) {
      Get.back();
      Utils.log(msg: "✅ API Response: $addMarketPlaceModel");
    }
    submitButtonValue.value = false;
  }

  void onSelect(int index) {
    final instrumentId = dataList[index].instrumentId;
    selectedIds.contains(instrumentId)
        ? selectedIds.remove(instrumentId)
        : selectedIds.add(instrumentId!);
  }

  onWillPop() {
    Get.back();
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
}
