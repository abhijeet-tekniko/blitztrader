import 'dart:ffi';
import 'dart:io';
import 'package:blitz_trader/Utility/DataBase/SavedData.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../Utility/ColorConstants.dart';
import '../Utility/DataBase/DataBaseConstant.dart';
import '../Utility/DataBase/DataBaseHelper.dart';
import '../Utility/Utils.dart';
import 'ApiParameters.dart';

import 'package:device_info_plus/device_info_plus.dart';

enum DioMethod { post, get, delete }

class APIClient {
  APIClient._singleton();

  static final APIClient instance = APIClient._singleton();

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

  static Future<Dio> getClient({bool isMarketCall = false,bool isAuthCall = false}) async {
    var token = SavedData.getString(key: 'token');
    String userAgent =
        await APIClient.instance.getUserAgent(); // Get User-Agent

    var dio = Dio(
      BaseOptions(
        baseUrl:
            isMarketCall ? UriConstant.marketApiBaseUrl : isAuthCall ? UriConstant.authBaseUrl : UriConstant.baseUrl,
        connectTimeout: const Duration(milliseconds: 60000 * 5),
        receiveTimeout: const Duration(milliseconds: 60000 * 5),
        contentType: Headers.jsonContentType,
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
          HttpHeaders.userAgentHeader: userAgent,
          // Set User-Agent here
        },
      ),
    );

    // Add PrettyDioLogger in debug mode
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          compact: false,
          error: true,
        ),
      );
    }

    return dio;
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
      var token = SavedData.getString(key: 'token');

      // Set up Dio with base options
      final dio = Dio(
        BaseOptions(
          baseUrl: UriConstant.baseUrl,
          contentType: contentType ?? Headers.jsonContentType,
          headers: headers ??
              {
                HttpHeaders.authorizationHeader: 'Bearer $token',
                // Bearer token header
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
      if (method == DioMethod.post) {
        if (e is DioError && e.response?.statusCode == 400) {
          Utils.showToast("${e.response?.data['error']}",
              color: ColorConstants.error);
        }
        if (e is DioError) {
          // print('e:::::  ${e.type}');
          if (e.type == DioExceptionType.connectionTimeout) {
            Utils.showToast("Connection time out", color: ColorConstants.error);
          }
          if (e.type == DioExceptionType.connectionError) {
            Utils.showToast("Connection error", color: ColorConstants.error);
          }
          if (e.type == DioExceptionType.sendTimeout) {
            Utils.showToast("Send time out", color: ColorConstants.error);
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
        await DataBaseHelper()
            .deleteDataBase(tableName: DataBaseConstant.userDetailTable);
        await DataBaseHelper()
            .deleteDataBase(tableName: DataBaseConstant.loginDataTable);
        await DataBaseHelper()
            .deleteDataBase(tableName: DataBaseConstant.instrumentsTable);
        await SavedData.clearAll();
        await SavedData.clearAll();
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
      await Utils.checkResponses(
          statusCode: exception.response?.statusCode,
          errorMsg: errorMap["error"]);
      rethrow;
    }
  }
}
