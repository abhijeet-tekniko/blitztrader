// ignore_for_file: depend_on_referenced_packages

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:blitz_trader/app/routes/app_pages.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart' hide Response;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../Networking/ApiParameters.dart';
import '../Networking/APIService.dart';
import '../Networking/StatusCodeConstant.dart';
import 'ColorConstants.dart';
import 'DataBase/DataBaseConstant.dart';
import 'DataBase/DataBaseHelper.dart';
import 'DataBase/SavedData.dart'; // For logging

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

  // keep at the top of your file
  static bool _isSessionDialogShowing = false;

  static Future<void> showSessionExpiredDialog() async {
    int countdown = 5;
    Timer? countdownTimer;

    // 🚫 Don't show if already on Login page
    if (Get.currentRoute == Routes.LOGIN) return;

    // 🚫 Prevent duplicate dialogs
    if (_isSessionDialogShowing) return;

    _isSessionDialogShowing = true;

    await showDialog(
      context: Get.context!,
      barrierDismissible: false,
      useSafeArea: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            countdownTimer ??= Timer.periodic(const Duration(seconds: 1), (timer) {
              if (countdown == 1) {
                timer.cancel();
                countdownTimer = null;
                _isSessionDialogShowing = false; // reset flag
                if (Get.isDialogOpen == true) {
                  Get.back(); // Close dialog
                }
                if (Get.currentRoute != Routes.LOGIN) {
                  Get.offAllNamed(Routes.LOGIN);
                }
              } else {
                countdown--;
                setState(() {});
              }
            });

            return WillPopScope(
              onWillPop: () async => false,
              child: CupertinoAlertDialog(
                title: Text(
                  "Session Expired",
                  style: Theme.of(Get.context!)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 18.px, fontWeight: FontWeight.bold),
                ),
                content: Text(
                  "User is logged in to different device\nLogging out here in $countdown seconds..",
                  style: Theme.of(Get.context!)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 14.px, fontWeight: FontWeight.bold),
                ),
                actions: [
                  CupertinoDialogAction(
                    isDefaultAction: true,
                    onPressed: () {
                      countdownTimer?.cancel();
                      countdownTimer = null;
                      _isSessionDialogShowing = false; // reset flag
                      if (Get.isDialogOpen == true) {
                        Get.back();
                      }
                      if (Get.currentRoute != Routes.LOGIN) {
                        Get.offAllNamed(Routes.LOGIN);
                      }
                    },
                    child: Text(
                      "Ok",
                      style: Theme.of(Get.context!).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorConstants.primary,
                        fontSize: 14.px,
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    ).then((_) {
      // Reset flag if dialog closed unexpectedly
      _isSessionDialogShowing = false;
    });
  }

  static Future<Exception> handleApiError(dynamic error) async {
    Utils.log(msg: 'An unexpected error occurred: ${error.toString()} ');

    if (error is DioException) {
      if (error.type == DioExceptionType.connectionTimeout) {
        showToast("Connection timeout. Please try again.");
      } else if (error.type == DioExceptionType.sendTimeout) {
        showToast("Request timed out. Please try again.");
      } else if (error.type == DioExceptionType.receiveTimeout) {
        showToast("Server took too long to respond.");
      } else if (error.type == DioExceptionType.badResponse) {
        int statusCode = error.response?.statusCode ?? 0;

        String? errorMessage;
        try {
          Map<String, dynamic>? errorData = error.response?.data;

          errorMessage = errorData?['error'];
        } catch (e) {
          errorMessage = "An unexpected error occurred";
          Utils.log(msg: "Error: $e");
        }

        if (statusCode == StatusCodeConstant.BAD_REQUEST) {
          showToast(errorMessage ?? "Something went wrong.");
        } else if (statusCode == StatusCodeConstant.UNAUTHORIZED) {
          await DataBaseHelper()
              .deleteDataBase(tableName: DataBaseConstant.loginDataTable);
          await DataBaseHelper()
              .deleteDataBase(tableName: DataBaseConstant.instrumentsTable);
          await DataBaseHelper()
              .deleteDataBase(tableName: DataBaseConstant.userDetailTable);
          await SavedData.clearAll();
          // ✅ only show if not already on login & no dialog
          if (Get.currentRoute != Routes.LOGIN && !_isSessionDialogShowing) {
            await showSessionExpiredDialog();
          }

          // Throw the exception to stop other API calls
          throw UnauthorizedException();
        } else if (statusCode == StatusCodeConstant.FORBIDDEN) {
          showToast("You don’t have permission to access this resource.");
        } else if (statusCode == StatusCodeConstant.NOT_FOUND) {
          showToast("Requested resource not found.");
        } else if (statusCode == StatusCodeConstant.REQUEST_TIMEOUT) {
          showToast("Request timeout. Please try again.");
        } else if (statusCode == StatusCodeConstant.CONFLICT) {
          showToast("There was a conflict in the request.");
        } else if (statusCode == StatusCodeConstant.UNPROCESSABLE_ENTITY) {
          showToast("Validation error. Please check the input.");
        } else if (statusCode == StatusCodeConstant.INTERNAL_SERVER_ERROR) {
          showToast("Internal server error. Please try again later.");
        } else if (statusCode == StatusCodeConstant.SERVICE_UNAVAILABLE) {
          showToast("Server is currently unavailable. Please try again later.");
        } else if (statusCode == StatusCodeConstant.GATEWAY_TIMEOUT) {
          showToast("Server did not respond in time. Please try again.");
        } else {
          showToast("Unexpected error: $errorMessage");
        }
      } else if (error.type == DioExceptionType.cancel) {
        showToast("Request was cancelled.");
      } else if (error.type == DioExceptionType.connectionError) {
        showToast("No internet connection. Please check your network.");
      } else {
        showToast("Something went wrong. Please try again.");
      }
    } else {
      Utils.log(msg: "An unexpected error occurred: ${error.toString()}");
      showToast("An unexpected error occurred: ${error.toString()}");
    }
    return Exception();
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
        } else {
          Utils.showToast("Server Down");
          return false;
        }
      } else {
        //print('statusCode::::: $statusCode');
        if (statusCode == StatusCodeConstant.OK) {
          // if (kDebugMode) Utils.showToast(responseMap[ApiParametersConstant.message]);
          return true;
        } else if (statusCode == StatusCodeConstant.BAD_REQUEST) {
          Utils.showToast(errorMsg ?? "Something went wrong!",
              color: ColorConstants.error);
          // Utils.showToast("Something went wrong!");
          return false;
        } else if (statusCode == StatusCodeConstant.BAD_GATEWAY) {
          Utils.showToast("Server Down");
          return false;
        } else if (statusCode == StatusCodeConstant.REQUEST_TIMEOUT) {
          Utils.showToast("Server Down");
          return false;
        } else if (statusCode == StatusCodeConstant.UNAUTHORIZED) {
          Utils.showToast(errorMsg ?? "Unauthorised User.");
          Get.offAllNamed(Routes.LOGIN);
          await DataBaseHelper()
              .deleteDataBase(tableName: DataBaseConstant.loginDataTable);
          await DataBaseHelper()
              .deleteDataBase(tableName: DataBaseConstant.instrumentsTable);
          await DataBaseHelper()
              .deleteDataBase(tableName: DataBaseConstant.userDetailTable);
          await SavedData.clearAll();
          await SavedData.clearAll();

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

  static void log({required String msg}) {
    // debugPrint(msg, wrapWidth: 1024); // Adjust wrapWidth as needed
    //
    if (kDebugMode) {
      // print(msg);
      debugPrint(msg, wrapWidth: 1024); // Adjust wrapWidth as needed
    }
  }

  /// Retrieves the local file reference where JSON data will be stored.
  ///
  /// This function fetches the application document directory and returns
  /// a file object pointing to `data.json` stored in that directory.
  ///
  /// @return A `Future<File>` pointing to the JSON file.
  static Future<File> _getLocalFile() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/data.json');

    debugPrint("Local file path: ${file.path}"); // ✅ Log file path
    return file;
  }

  /// Saves the provided JSON string into the local file.
  ///
  /// @param jsonString A string representation of JSON data.
  /// @throws If an error occurs while writing to the file.
  static Future<bool> saveJsonToFile(String jsonString) async {
    try {
      final file = await _getLocalFile();
      await file.writeAsString(jsonString);

      debugPrint("JSON data saved successfully."); // ✅ Log success
      return true;
    } catch (e, stackTrace) {
      debugPrint("Error saving JSON to file: $e \n $stackTrace"); // ✅ Log error
      return false;
    }
  }

  /// Reads the JSON data from the local file.
  ///
  /// @return A `Future<String>` containing the JSON content.
  /// @throws If an error occurs while reading the file.
  static Future<String> readJsonFromFile() async {
    try {
      final file = await _getLocalFile();

      if (await file.exists()) {
        final jsonString = await file.readAsString();
        debugPrint("JSON data read successfully."); // ✅ Log success
        return jsonString;
      } else {
        debugPrint("JSON file does not exist."); // ✅ Log missing file
        return "{}"; // Return empty JSON object as a fallback
      }
    } catch (e, stackTrace) {
      debugPrint(
          "Error reading JSON from file: $e \n $stackTrace"); // ✅ Log error
      return "{}"; // Return empty JSON on failure
    }
  }
}
