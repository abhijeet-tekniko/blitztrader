import 'dart:async';
import 'dart:convert';

import 'package:blitz_trader/Networking/Models/DashboardDataModel.dart';
import 'package:blitz_trader/Networking/Models/LoginModel.dart';
import 'package:blitz_trader/Networking/Models/StrategiesModel.dart';
import 'package:blitz_trader/Networking/Models/UserEntityModel.dart';
import 'package:dio/dio.dart';

import '../Utility/Constants.dart';
import '../Utility/DataBase/SavedData.dart';
import '../Utility/Utils.dart';
import 'APIClient.dart';
import 'ApiParameters.dart';
import 'Models/AddInstrumentsModel.dart';
import 'Models/BannerDataModel.dart';
import 'Models/BaseResponseModel.dart';
import 'Models/GetStatisticsModel.dart';
import 'Models/MarketWatchModel.dart';
import 'Models/RegistrationModel.dart';
import 'Models/StrategyDetailModal.dart';

class ApiService {
  /// Handles user registration
  static Future<RegistrationModel?> registrationApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient();
      Response response =
          await dio.post(UriConstant.register, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return RegistrationModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e); // Custom error handling method
      return null;
    }
  }

  /// Handles user login
  static Future<LoginModel?> loginApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient();
      Response response = await dio.post(UriConstant.login, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return LoginModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles user forgot password
  static Future<BaseResponseModel?> forgotPasswordApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient();
      Response response =
          await dio.post(UriConstant.forgotPassword, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return BaseResponseModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles user reset password
  static Future<BaseResponseModel?> resetPasswordApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient();
      Response response =
          await dio.post(UriConstant.resetPassword, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return BaseResponseModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles user change Password
  static Future<AddInstrumentsModel?> changePasswordApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient();
      Response response =
          await dio.post(UriConstant.changePassword, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return AddInstrumentsModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles add market place
  static Future<AddInstrumentsModel?> addMarketPlaceApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient();
      Response response =
          await dio.post(UriConstant.addMarketPlace, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return AddInstrumentsModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles get Market Watch
  static Future<MarketWatchModel?> getMarketWatchApi() async {
    try {
      Dio dio = await APIClient.getClient();

      Response response = await dio.get(
        UriConstant.getMarketWatch,
      );

      if (await Utils.checkResponses(response: response)) {
        return MarketWatchModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles get Favourite Api
  static Future<MarketWatchModel?> getFavouriteApi() async {
    try {
      Dio dio = await APIClient.getClient();

      Response response = await dio.get(
        UriConstant.getFavourite,
      );

      if (await Utils.checkResponses(response: response)) {
        return MarketWatchModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles get Instruments
  static Future<bool> getInstrumentsApi() async {
    try {
      Dio dio = await APIClient.getClient();

      Response response = await dio.get(
        UriConstant.getInstruments,
      );

      String jsonString =
          jsonEncode(response.data); // Convert Map to JSON string

      return await Utils.saveJsonToFile(jsonString); // Save to file

      // if (await Utils.checkResponses(response: response)) {
      //   return InstrumentsModel.fromJson(response.data);
      // } else {
      //   Utils.showToast("Something went wrong!");
      //   return null;
      // }
    } catch (e, stackTrace) {
      Utils.handleApiError(e);
      return false;
    }
  }

  /// Handles get Check Sum
  static Future<Map<String, dynamic>> getCheckSum() async {
    try {
      Dio dio = await APIClient.getClient();

      Response response = await dio.get(UriConstant.getCheckSum);

      String newCheckSum = response.data['data']?.toString() ?? "";

      // Get the previously saved checksum
      String? oldCheckSum = SavedData.getString(key: Constants.checkSum);

      bool isChanged = newCheckSum != oldCheckSum;

      if (isChanged) {
        // await SavedData.saveString(key: Constants.checkSum, value: newCheckSum);
        Utils.log(msg: "🔁 Checksum updated.");
      } else {
        Utils.log(msg: "✅ Checksum not changed.");
      }

      return {
        'isChanged': isChanged,
        'newCheckSum': newCheckSum,
      };
    } catch (e, stackTrace) {
      Utils.handleApiError(e);
      return {
        'isChanged': false,
        'newCheckSum': '',
      };
    }
  }

  /// Handles get Top Strategies
  static Future<StrategiesModel?> getTopStrategies() async {
    try {
      Dio dio = await APIClient.getClient();

      Response response = await dio.get(
        UriConstant.getTopStrategies,
      );

      if (await Utils.checkResponses(response: response)) {
        return StrategiesModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles get All Strategies
  static Future<StrategiesModel?> getAllStrategies() async {
    try {
      Dio dio = await APIClient.getClient();

      Response response = await dio.get(
        UriConstant.getAllStrategies,
      );

      if (await Utils.checkResponses(response: response)) {
        return StrategiesModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles get Strategies Details
  static Future<StrategyDetailModal?> getStrategiesDetails(
      String strategyName) async {
    try {
      Dio dio = await APIClient.getClient();

      // Construct the dynamic URL
      String url = '${UriConstant.getStrategiesDetails}/$strategyName';

      Response response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        return StrategyDetailModal.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Fetches market feed quote data
  static Future<Response?> getMarketFeedQuote({
    required List<String> instrumentIds,
  }) async {
    try {
      Dio dio = await APIClient.getClient(isMarketCall: true);
      final String url = UriConstant.getMarketFeedQuote;

      // Safely convert to List<int> (skip invalid entries)
      final List<int> parsedIds =
          instrumentIds.map((id) => int.tryParse(id)).whereType<int>().toList();

      if (parsedIds.isEmpty) {
        Utils.showToast("No valid instrument IDs provided.");
        return null;
      }

      final Map<String, dynamic> payload = {
        "InstrumentIds": parsedIds,
      };

      final Response response = await dio.post(url, data: payload);

      if (await Utils.checkResponses(response: response)) {
        return response;
      } else {
        Utils.showToast(
            "Something went wrong while fetching market feed data.");
        return null;
      }
    } catch (e, stack) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Fetches market feed Historical
  static Future<Response?> getMarketFeedHistorical({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient(isMarketCall: true);
      final String url = UriConstant.getMarketFeedHistorical;

      final Response response = await dio.post(url, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return response;
      } else {
        Utils.showToast(
            "Something went wrong while fetching market feed Historical.");
        return null;
      }
    } catch (e, stack) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles get Dashboard Details
  static Future<DashboardDataModel?> getDashboard() async {
    try {
      Dio dio = await APIClient.getClient();

      // Construct the dynamic URL
      String url = UriConstant.getDashboard;

      Response response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        return DashboardDataModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles get Market Watch
  static Future<BannerDataModel?> getBanner() async {
    try {
      Dio dio = await APIClient.getClient();

      Response response = await dio.get(
        UriConstant.getBanner,
      );

      if (await Utils.checkResponses(response: response)) {
        return BannerDataModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }

  /// Handles get User Entity
  static Future<UserEntityModel?> getEntity() async {
    try {
      Dio dio = await APIClient.getClient();

      Response response = await dio.get(
        UriConstant.getEntity,
      );

      if (await Utils.checkResponses(response: response)) {
        var data = UserEntityModel.fromJson(response.data);
        await SavedData.saveString(key: Constants.clientId, value: data.data!.clientId ?? "");

        return data;
      } else {
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }
  /// Handles get User Statistics
  static Future<GetStatisticsModel?> getStatistics() async {
    try {
      Dio dio = await APIClient.getClient();
      var clientId = SavedData.getString(key: Constants.clientId);

      final url = '${UriConstant.getStatistics}/$clientId';

      Response response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        var data = GetStatisticsModel.fromJson(response.data);

        return data;
      } else {
        return null;
      }
    } catch (e) {
      Utils.handleApiError(e);
      return null;
    }
  }
}

/*
// ignore_for_file: depend_on_referenced_packages
import 'dart:async';
import '../Utility/Utils.dart';
import 'ApiParameters.dart';
import 'APIClient.dart';
import 'Models/RegistrationModel.dart';

class ApiService {
  // static Future<String> userToken() async {
  //   final userDataFromLocalDataBase = ''.obs;
  //   UserDataModal? userData;
  //   final token = ''.obs;
  //
  //   userDataFromLocalDataBase.value = await DataBaseHelper().getParticularData(
  //       key: DataBaseConstant.userDetail,
  //       tableName: DataBaseConstant.userDetailTable);
  //
  //   userData =
  //       UserDataModal.fromJson(jsonDecode(userDataFromLocalDataBase.value));
  //
  //   token.value = '${ApiParameters.bearer} ${userData.token}';
  //
  //   //
  //   return token.value;
  // }



  static Future<RegistrationModel?> registrationApi(
      {required Map<String, dynamic> bodyParams}) async {
    RegistrationModel? registrationModal;
     return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.register,
          DioMethod.post,
          formData: bodyParams,
        );

        registrationModal = RegistrationModel.fromJson(response.data);
        if (await Utils.checkResponses(response: response)) {
          return registrationModal;
        } else {
          Utils.showToast("Something Went Wrong!");
        }
        return null;
      },
    );
  }

  static Future<RegistrationModel?> loginApi(
      {required Map<String, dynamic> bodyParams}) async {
    RegistrationModel? userDataModal;
     return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.login,
          DioMethod.post,
          formData: bodyParams,
        );

        userDataModal = RegistrationModel.fromJson(response.data);
        if (await Utils.checkResponses(response: response)) {
          return userDataModal;
        } else {
          Utils.showToast("Something Went Wrong!");
        }
        return null;
      },
    );
  }

}
*/
