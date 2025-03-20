import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response;
import 'package:blitz_trader/app/routes/app_pages.dart';
 import 'package:pretty_dio_logger/pretty_dio_logger.dart';
 import '../Utility/ColorConstants.dart';
import '../Utility/DataBase/DataBaseConstant.dart';
import '../Utility/DataBase/DataBaseHelper.dart';
import '../Utility/Utils.dart';
 import 'ApiParameters.dart';

import 'package:device_info_plus/device_info_plus.dart';

enum DioMethod {post, get ,delete}

class APIClient {
  APIClient._singleton();

  static final APIClient instance = APIClient._singleton();

  // Future<Response> request(
  //   String endpoint,
  //   DioMethod method, {
  //   Object? queryParameters,
  //   String? contentType,
  //   Map<String, dynamic>? param,
  //   formData,
  //   headers,
  // }) async {
  //  //Response response;
  //   try {
  //     var token = await Utils.getString(key: 'token');
  //
  //     final dio = Dio(
  //       BaseOptions(
  //         baseUrl: UriConstant.baseUrl,
  //         contentType: contentType ?? Headers.jsonContentType,
  //         headers: headers ?? {
  //            HttpHeaders.authorizationHeader: '$token',
  //          },
  //       ),
  //     );
  //
  //     dio.options.connectTimeout = const Duration(milliseconds: 60000);
  //     dio.options.receiveTimeout = const Duration(milliseconds: 60000);
  //
  //     if (kDebugMode) {
  //       dio.interceptors.add(PrettyDioLogger(
  //         requestHeader: true,
  //         requestBody: true,
  //         responseBody: true,
  //         responseHeader: false,
  //         compact: false,
  //         error: true,
  //       ));
  //     }
  //
  //     switch (method) {
  //       case DioMethod.post:
  //         return dio.post(
  //           endpoint,
  //           data: queryParameters ?? formData,
  //         );
  //       case DioMethod.get:
  //         return dio.get(
  //           endpoint,
  //           queryParameters: param,
  //         );
  //       case DioMethod.delete:
  //         return dio.delete(
  //           endpoint,
  //           data: queryParameters ?? formData,
  //         );
  //       default:
  //         return dio.post(
  //           endpoint,
  //           data: param ?? formData,
  //         );
  //     }
  //
  //       // switch (method) {
  //       //   case DioMethod.post:
  //       //     response = await dio.post(
  //       //       endpoint,
  //       //       data: queryParameters ?? formData,
  //       //     );
  //       //     if (response.statusCode == 200) {
  //       //       Map<String, dynamic> msg = response.data;
  //       //       Utils.showToast(msg['message']);
  //       //     }
  //       //     break;
  //       //   case DioMethod.get:
  //       //     response = await dio.get(
  //       //       endpoint,
  //       //       queryParameters: param,
  //       //     );
  //       //     break;
  //       //   case DioMethod.delete:
  //       //     response = await dio.delete(
  //       //       endpoint,
  //       //       data: queryParameters ?? formData,
  //       //     );
  //       //     if (response.statusCode == 200) {
  //       //       Map<String, dynamic> msg = response.data;
  //       //       Utils.showToast(msg['message']);
  //       //     }
  //       //     break;
  //       //   default:
  //       //     response = await dio.post(
  //       //       endpoint,
  //       //       data: param ?? formData,
  //       //     );
  //       //     break;
  //       // }
  //       // return response;
  //     } catch (e) {
  //     String e1 =e.toString();
  //     if(e1.contains('status code of 401 ')){
  //
  //       Utils.showToast("UNAUTHORIZED");
  //       Get.offAllNamed(Routes.SIGN_IN);
  //       await DataBaseHelper().deleteDataBase(tableName: DataBaseConstant.tableNameForUserDetail);
  //       await DataBaseHelper().deleteDataBase(tableName: DataBaseConstant.tableNameForCartCount);
  //     }
  //     throw Exception('Network error $e');
  //   }
  // }


  // Future<void> getDeviceInfo() async {
  //   DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  //
  //   if (Platform.isAndroid) {
  //     AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
  //     print('Running on Android: ${androidInfo.model}, OS: ${androidInfo.version.release}');
  //   } else if (Platform.isIOS) {
  //     IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
  //     print('Running on iOS: ${iosInfo.utsname.machine}, OS: ${iosInfo.systemVersion}');
  //   }
  // }

  Future<String> getUserAgent() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    String deviceName = 'Unknown';
    String osVersion = 'Unknown';
    String platform = Platform.operatingSystem;
    String browser = 'Chrome';

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceName = androidInfo.model;
      osVersion = androidInfo.version.release;
      browser = 'Chrome';

    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceName = iosInfo.utsname.machine;
      osVersion = iosInfo.systemVersion;
      browser = 'Chrome';
    }

    return 'Device: $deviceName | OS: $platform $osVersion | browser: $browser/0 Mobile }';
  }



  Future<Response> request(
   String endpoint,
   DioMethod method, {
     Object? queryParameters,
     String? contentType,
     Map<String, dynamic>? param,
     formData,
     headers,
   }) async {
    try {
       // Get the token
      var token = await Utils.getString(key: 'token');

      // Set up Dio with base options
      final dio = Dio(
        BaseOptions(
          baseUrl: UriConstant.baseUrl,
          contentType: contentType ?? Headers.jsonContentType,
          headers: headers ?? {
            HttpHeaders.authorizationHeader: 'Bearer $token', // Bearer token header
          },
        ),
      );


      String userAgent = await getUserAgent();
      dio.options.headers[HttpHeaders.userAgentHeader] = userAgent;


      // Set connection and receive timeouts
      dio.options.connectTimeout = const Duration(milliseconds: 60000);
      dio.options.receiveTimeout = const Duration(milliseconds: 60000);

      // Add PrettyDioLogger for debug mode

      if (kDebugMode) {
        dio.interceptors.add(PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          compact: false,
          error: true,
        ));
      }

      // Variable to store response

      Response response;

      // Handle different request methods
      switch (method) {
        case DioMethod.post:
          response = await dio.post(
            endpoint,
            data: queryParameters ?? formData,
          );
          break;
        case DioMethod.get:
          response = await dio.get(
            endpoint,
            queryParameters: param,
          );
          break;
        case DioMethod.delete:
          response = await dio.delete(
            endpoint,
            data: queryParameters ?? formData,
          );
          break;
        default:
          response = await dio.post(
            endpoint,
            data: param ?? formData,
          );
          break;
      }

      // Check response status code
      if (response.statusCode == 200) {
        Map<String, dynamic> msg = response.data;
        // Utils.showToast(msg['message'] ?? 'Request successful');
      }

      // Return the response
      return response;

    } catch (e) {
      // Check for 401 Unauthorized error
      if(method == DioMethod.post){
        if (e is DioError && e.response?.statusCode == 400) {
          Utils.showToast("${e.response?.data['error']}",color: ColorConstants.error);
        }
        if (e is DioError) {
          // print('e:::::  ${e.type}');
          if(e.type == DioExceptionType.connectionTimeout) {
            Utils.showToast("Connection time out",color: ColorConstants.error);
          }
          if(e.type == DioExceptionType.connectionError) {
            Utils.showToast("Connection error",color: ColorConstants.error);
          }
          if(e.type == DioExceptionType.sendTimeout) {
            Utils.showToast("Send time out",color: ColorConstants.error);
          }
          // if(e.type == DioExceptionType.badResponse) {
          //   Utils.showToast("Bad response",color: ColorConstants.error);
          // }
        }
      }
      if (e is DioError && e.response?.statusCode == 401) {
        Utils.showToast("UNAUTHORIZED");
        // Get.offAllNamed(Routes.SIGN_IN);

        // Clear local database data
        await DataBaseHelper().deleteDataBase(tableName: DataBaseConstant.tableNameForUserDetail);
        await DataBaseHelper().deleteDataBase(tableName: DataBaseConstant.tableNameForCartCount);
      }
      // Print and rethrow the error
      // Utils.cmPrint(printMsg: 'Network error: $e');
      throw Exception('Network error $e');
    }
  }


  static Future<T> executeApi<T>(Future<T> Function() apiCall) async {
    try {
      return await apiCall();
    } on DioException catch (exception) {
      Map<String, dynamic> errorMap = exception.response?.data;
      //print('errorMap["error"]:::::: ${errorMap["error"]}');
      await Utils.checkResponses(statusCode: exception.response?.statusCode,errorMsg: errorMap["error"]);
      rethrow;
    }
  }
}
