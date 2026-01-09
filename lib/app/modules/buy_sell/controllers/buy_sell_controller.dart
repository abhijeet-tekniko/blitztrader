import 'dart:convert';

import 'package:blitz_trader/Networking/APIService.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../Networking/Models/GetStatisticsModel.dart';
import '../../../../Networking/Models/InsideStocksDataModel.dart';
import '../../../../Utility/Constants.dart';
import '../../../../Utility/DataBase/SavedData.dart';
import '../../../../Utility/Utils.dart';
import '../../../../protos/protos/message.pb.dart';
import '../../inside_stock/controllers/inside_stock_controller.dart';

class BuySellController extends GetxController {
  //TODO: Implement BuySellController
  final isLoading = false.obs;
  final isLongTerm = false.obs;
  final isShowAdvance = true.obs;
  final instrumentId = "".obs;
  final instrumentName = "".obs;
  final exchange = "".obs;
  final instrumentType = "".obs;
  final exchangeSegment = "".obs;
  final lotSize = "".obs;
  final priceBandHigh = "".obs;
  final priceBandLow = "".obs;
  final tickSize = "".obs;
  final freezeQty = "".obs;
  final availableMargin = "".obs;

  final orderType = ["Market" , "Limit" , "StopLoss" , "SL-M"];
  final orderTypeApiValue = ["Market" , "Limit" , "StopLoss" , "Stop"];

  final advanceType = ["GFD" , "GTC", "IOC" ,"FOK" , "GTD"];
  final advanceTypeToolTip = ["Good For Day" , "Good Till Cancel", "Immediate Or Cancel" ,"Fill Or Kill" , "Good Till Date"];

  final selectedOrderTypeIndex = 1.obs;
  final selectedAdvanceTypeIndex = 0.obs;
  final isBuy = true.obs;


  final Rxn<InsideStocksDataModel> stockData = Rxn<InsideStocksDataModel>();


  final quantityController = TextEditingController();
  final quantityFocusNode = FocusNode();
  var quantityError = "".obs;

  final startPriceController = TextEditingController();
  final startPriceFocusNode = FocusNode();
  var startPriceError = "".obs;

  final stopPriceController = TextEditingController();
  final stopPriceFocusNode = FocusNode();
  var stopPriceError = "".obs;

  final discloseQtyController = TextEditingController();
  final discloseQtyFocusNode = FocusNode();
  var discloseQtyError = "".obs;

  final count = 0.obs;
  OverlayEntry? _currentTooltipEntry;
  String? _lastTooltipMessage;

  void showCustomTooltip(BuildContext context, String message, Offset offset) {
    final overlay = Overlay.of(context);

    // If the tooltip is already showing the same message, do nothing
    if (_lastTooltipMessage == message && _currentTooltipEntry != null) {
      return;
    }

    // Remove any existing tooltip
    _currentTooltipEntry?.remove();

    _lastTooltipMessage = message;

    final entry = OverlayEntry(
      builder: (context) => Positioned(
        left: offset.dx,
        top: offset.dy + 10,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey.withAlpha((0.9 * 255).toInt()),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              message,
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ),
      ),
    );

    _currentTooltipEntry = entry;
    overlay.insert(entry);

    // Remove after 2 seconds
    Future.delayed(Duration(seconds: 2), () {
      _currentTooltipEntry?.remove();
      _currentTooltipEntry = null;
      _lastTooltipMessage = null;
    });
  }



  @override
  Future<void> onInit() async {
    super.onInit();
    final List args = Get.arguments;
    availableMargin.value = (SavedData.getString(key: Constants.availableMargin)) ?? "";
    quantityController.text = "1";
    stopPriceController.text = "0";
    startPriceController.text = "0";
    discloseQtyController.text = "0";
    instrumentId.value = args[0];
    instrumentName.value = args[1];
    exchange.value = args[2];
    instrumentType.value = args[3];
    exchangeSegment.value = args[4];
    lotSize.value = args[5];
    priceBandHigh.value = args[6];
    priceBandLow.value = args[7];
    tickSize.value = args[8];
    freezeQty.value = args[9];
    stockData.value = args[10];
    isBuy.value = args[11];
    WebSocketService().onMessageReceivedBuySell = (message) {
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
            // Utils.log(msg: "📊 MarketDepth → ${md}");
            // Utils.log(msg: "📊 MarketDepth → LTP: ${md.lTP}, OI: ${md.oI}");
            onMarketDepthDataReceived(md); // 👈 Add this line to update UI
            break;

          default:
            Utils.log(msg: "📬 Unknown MessageCode: ${protoMsg.messageCode}");
        }
      } catch (e) {
        Utils.log(msg: "🛑 Encoded Message : $message");
        Utils.log(msg: "🛑 Decoding error: $e");
      }
    };

  }

  void onMarketDepthDataReceived(MarketDepthMessage md) {
    final updatedModel = InsideStocksDataModel(
      instrumentID: md.instrumentID.toString(),
      exchangeSegment: md.exchangeSegment.toString(),
      exchangeInstrumentID: md.exchangeInstrumentID.toString(),
      lTP: md.lTP.toString(),
      lTQ: md.lTQ.toString(),
      lTT: md.lTT.toString(),
      aTP: md.aTP.toString(),
      vTT: md.vTT.toString(),
      oI: md.oI.toString(),
      open: md.open.toString(),
      high: md.high.toString(),
      low: md.low.toString(),
      close: md.close.toString(),
      bidLevel: md.bestBidLevel
          .map((e) => BidLevel(
        qty: e.qty.toString(),
        price: e.price.toString(),
        orders: e.orders.toString(),
      ))
          .toList(),
      askLevel: md.bestAskLevel
          .map((e) => AskLevel(
        qty: e.qty.toString(),
        price: e.price.toString(),
        orders: e.orders.toString(),
      ))
          .toList(),
    );

    stockData.value = updatedModel;

  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    WebSocketService().onMessageReceivedBuySell = null;
  }

  void increment() => count.value++;


  void updateQuantity({required bool isAdd, int updateAmount = 1}) {
    int current = int.tryParse(quantityController.text) ?? 0;

    if (isAdd) {
      current += updateAmount;
    } else {
      current = (current - updateAmount).clamp(0, double.infinity.toInt());
    }

    quantityController.text = current.toString(); // no decimals
  }


  Future<void> onBuySellClicked() async {
    await placeOrderApiTask();
  }


  Future<void> placeOrderApiTask() async {
    try {
      isLoading.value = true;


       var clientId = SavedData.getString(key: Constants.clientId);
      if (double.tryParse(quantityController.text)! <= 0){
        isLoading.value = false;
        quantityError.value = "Quantity can't be 0";
        quantityFocusNode.requestFocus();
        return;
      }

      if ((double.tryParse(startPriceController.text) ?? 0.0) <= 0){
        isLoading.value = false;
        startPriceError.value = "Price can't be 0";
        startPriceFocusNode.requestFocus();

        return;
      }

      if ((orderType[selectedOrderTypeIndex.value] == "StopLoss" || orderType[selectedOrderTypeIndex.value] == "SL-M") && (double.tryParse(stopPriceController.text) ?? 0.0) <= 0){
        isLoading.value = false;
        stopPriceError.value = "Price can't be 0";
        stopPriceFocusNode.requestFocus();

        return;
      }

      await ApiService.placeOrderApi(
        bodyParams: {
          "quantity": int.tryParse(quantityController.text),
          "product": isLongTerm.value ? "CNC" : "MIS",
          "tif": advanceType[selectedAdvanceTypeIndex.value],
          "price": double.tryParse(startPriceController.text),
          "instrumentId": int.tryParse(stockData.value!.instrumentID!),
          "OrderType": orderTypeApiValue[selectedOrderTypeIndex.value],
          "OrderSide": isBuy.value ? "Buy" :"Sell",
          "disclosedQuantity": int.tryParse(discloseQtyController.text),
          "stopPrice": double.tryParse(stopPriceController.text),
          "clientId": clientId,
          "tiF_GTD_Date": "",
          "positionEffectOrderFlag": true,
          "exchangeTradingSessionOrderFlag": true,
          "isFictive": false,
        },
      );

      Get.back();
      ScaffoldMessenger.of(Get.context!).showSnackBar(
        SnackBar(
          content: Text("${quantityController.text} Quantity ${isBuy.value ? "BOUGHT": " SOLD"}".toUpperCase(),style: TextStyle(fontSize: 16.px,fontWeight: FontWeight.w600),),
          backgroundColor: isBuy.value ? Colors.green:Colors.red[700],
        ),
      );


      isLoading.value = false;
     }  catch (e) {
      isLoading.value = false;
    }
  }

}
