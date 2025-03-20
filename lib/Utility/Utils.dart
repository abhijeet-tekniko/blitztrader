// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';
import 'dart:io';
import 'dart:math';

 import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart' hide Response;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';
 import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Networking/ApiParameters.dart';
import 'ColorConstants.dart';
import 'DataBase/DataBaseConstant.dart';
import 'DataBase/DataBaseHelper.dart';


class Utils {
/*  static Widget cacheImage({required String url}){
    return CachedNetworkImage(
      imageUrl: imageUrl(url: url),
      fit: BoxFit.cover,
      memCacheHeight: 138,
      memCacheWidth: 138,
      placeholderFadeInDuration: const Duration(milliseconds: 100),
      placeholder: (context, url) => CW.commonShimmerViewForImage(context: context, width: 80.px, height: 75.px, radius: 8.px),
      errorWidget: (context, url, error) => Image.asset(C.defaultImage, fit: BoxFit.fill,),
    );
  }*/

  static String extractOtpFromSms({required String message}) {
    final otpRegex = RegExp(r'\b\d{6}\b');
    final match = otpRegex.firstMatch(message);

    if (match != null) {
      String otpLocal = match.group(0) ?? '';
      if (kDebugMode) {
        print('Extracted OTP: $otpLocal');
      }
      return otpLocal;
    } else {
      if (kDebugMode) {
        print('No OTP found in the message');
      }
      return '';
    }
  }

  static List<String> addAlphabetSeries({required List<String> options}) {
    List<String> alphabet = [
      'A',
      'B',
      'C',
      'D',
      'E',
      'F',
      'G',
      'H',
      'I',
      'J',
      'K',
      'L',
      'M',
      'N',
      'O',
      'P',
      'Q',
      'R',
      'S',
      'T',
      'U',
      'V',
      'W',
      'X',
      'Y',
      'Z'
    ];

    List<String> result = [];

    for (int i = 0; i < options.length; i++) {
      result.add('${alphabet[i]}. ${options[i].capitalizeFirst}');
    }

    return result;
  }

  ///For Get Six Digit Random Number
  static String getRandomNumber() {
    var random = Random();
    int min = 100000;
    int max = 999999;
    var number = min + random.nextInt(max - min);
    return number.toString();
  }

  static commonCircularProgressBar() {
    return Center(
        child: CircularProgressIndicator(
      color: ColorConstants.primary,
      strokeWidth: 3,
    ));
  }

  /// Method for checking image type to append http or baseurl
  static String imageUrl({required String url}) {
    Uri convertUrl = Uri.parse(url);
    String convertMainUrl = convertUrl.toString();
    if (convertMainUrl.contains('https://')) {
      return convertMainUrl;
    } else {
      return UriConstant.baseUrlForImage + convertMainUrl;
    }
  }

  static apiColorConverterMethod(
      {required String colorString, colorCodeWithHundredPerValue = true}) {
    String formattedColor =
        colorString.startsWith('#') ? colorString.substring(1) : colorString;

    // Parse the hexadecimal value and create a Color object
    if (colorCodeWithHundredPerValue) {
      return Color(int.parse('0xFF$formattedColor'));
    } else {
      return Color(int.parse('0x14$formattedColor'));
    }
  }

  ///  flutter pub add internet_connection_checker -- For Check Internet
  static Future<bool> internetConnectionCheckerMethod() async {
    bool result = await InternetConnectionChecker().hasConnection;
    return result;
  }

  ///  flutter pub add fluttertoast --For Show Toast
  static void showToast(
    String msg, {
    ToastGravity? gravity,
    Color? color,
  }) {
    Fluttertoast.showToast(
      msg: msg,
      gravity: gravity ?? ToastGravity.TOP,
      backgroundColor: color ?? ColorConstants.primary,
    );
  }

  /// FOR UNFOCUS KEYBOARD
  static void unFocsKeyBoard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  /// FOR GET DEVICE TYPE
  static String getDeviceType() {
    if (Platform.isAndroid) {
      return "Android";
    } else if (Platform.isIOS) {
      return "IOS";
    } else {
      return "";
    }
  }

  ///FOR SHOW SNACK BAR required flutter pub add responsive_sizer
  static void showSnackBar({required String message, Duration? duration}) {
    var snackBar = SnackBar(
      elevation: .4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.px)),
      content: Text(message, style: Theme.of(Get.context!).textTheme.bodySmall),
      margin: EdgeInsets.symmetric(horizontal: 24.px, vertical: 24.px),
      behavior: SnackBarBehavior.floating,
      duration: duration ?? const Duration(seconds: 2),
      backgroundColor: ColorConstants.primary,
    );
    ScaffoldMessenger.of(Get.context!).showSnackBar(snackBar);
  }

  ///flutter pub add shared_preferences --For Local DataBase
  static Future<String?> getString({required String key}) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(key);
  }

  ///flutter pub add shared_preferences --For Local DataBase
  static Future<bool?> getBool({required String key}) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getBool(key);
  }

  ///flutter pub add shared_preferences --For Local DataBase
  static Future<bool> setString(
      {required String key, required String value}) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setString(key, value);
  }

  ///flutter pub add shared_preferences --For Local DataBase
  static Future<bool> setBool(
      {required String key, required bool value}) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.setBool(key, value);
  }

  ///for clearing shared preference data
  static void clearSharedPreference() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.clear();
  }

  ///flutter pub add intl --FOR DateFormat
  static String dateTimeToAgo(String dateTime) {
    try {
      DateTime input = DateTime.parse(dateTime);
      Duration diff = DateTime.now().difference(input);

      if (diff.inDays >= 1) {
        return diff.inDays < 7
            ? '${diff.inDays} day${diff.inDays == 1 ? '' : 's'} ago'
            : DateFormat('MMM d').format(input);
      } else if (diff.inHours >= 1) {
        return '${diff.inHours} hour${diff.inHours == 1 ? '' : 's'} ago';
      } else if (diff.inMinutes >= 1) {
        return '${diff.inMinutes} minute${diff.inMinutes == 1 ? '' : 's'} ago';
      } else if (diff.inSeconds >= 1) {
        return '${diff.inSeconds} second${diff.inSeconds == 1 ? '' : 's'} ago';
      } else {
        return 'just now';
      }
    } catch (e) {
      if (kDebugMode) {
        //print("Exception caught $e");
      }
      return '0 00 00';
    }
  }

  static void noInternet() {
    /*showToast(
      "Please check your internet connection!",
    );*/
  }

  static void error() {
    showToast("Something went wrong!", color: ColorConstants.error);
  }

  ///For Get Device Size Except Tool Bar And System Navigation
  static double getDeviceSize() {
    double availableHeight = MediaQuery.of(Get.context!).size.height -
        MediaQuery.of(Get.context!).padding.top -
        MediaQuery.of(Get.context!).padding.bottom;
    return availableHeight;
  }

  ///For Get App Bar Size
  static double getAppBarSize() {
    return AppBar().preferredSize.height;
  }

  ///For Get Tool Bar Size
  static double getToolBarSize() {
    return MediaQuery.of(Get.context!).padding.top;
  }

  static Future<bool> checkResponses({
    Response? response,
    int? statusCode,
    String? errorMsg,
  }) async {
    if (await Utils.internetConnectionCheckerMethod()) {
      if (response != null) {
        // Map<String, dynamic> responseMap = jsonDecode(response?.data);
        if (response.statusCode == StatusCodeConstant.OK) {
          // if (kDebugMode) Utils.showToast(responseMap['message']);
          return true;
        } else if (response.statusCode == StatusCodeConstant.BAD_REQUEST) {
          Utils.showToast(jsonDecode(response.data));
          Utils.showToast("Something went wrong!");
          return false;
        } else if (response.statusCode == StatusCodeConstant.BAD_GATEWAY) {
          Utils.showToast("Server Down");
          return false;
        } else if (response.statusCode == StatusCodeConstant.REQUEST_TIMEOUT) {
          Utils.showToast("Server Down");
          return false;
        } else if (response.statusCode == StatusCodeConstant.CREATED) {
          return false;
        }
         else {
          Utils.showToast("Server Down");
          return false;
        }
      } else {
        //print('statusCode::::: $statusCode');
        if (statusCode == StatusCodeConstant.OK) {
          // if (kDebugMode) Utils.showToast(responseMap[ApiParametersConstant.message]);
          return true;
        } else if (statusCode == StatusCodeConstant.BAD_REQUEST) {
          Utils.showToast(errorMsg ?? "Something went wrong!", color: ColorConstants.error);
          // Utils.showToast("Something went wrong!");
          return false;
        } else if (statusCode == StatusCodeConstant.BAD_GATEWAY) {
          Utils.showToast("Server Down");
          return false;
        } else if (statusCode == StatusCodeConstant.REQUEST_TIMEOUT) {
          Utils.showToast("Server Down");
          return false;
        } else if (statusCode == StatusCodeConstant.UNAUTHORIZED) {
          Utils.showToast("Unauthorised User.");
          // Get.offAllNamed(Routes.SIGN_IN);
          await DataBaseHelper().deleteDataBase(
              tableName: DataBaseConstant.tableNameForUserDetail);
          await DataBaseHelper().deleteDataBase(
              tableName: DataBaseConstant.tableNameForCartCount);
          return false;
        } else {
          Utils.showToast("Server Down");
          return false;
        }
      }
    } else {
      // CM.showToast("Check Your Internet Connection");
      return false;
    }
  }

  static void cmPrint({required String msg}) {
    if (kDebugMode) {
      // print(msg);
      debugPrint(msg, wrapWidth: 1024); // Adjust wrapWidth as needed

    }
  }
}
