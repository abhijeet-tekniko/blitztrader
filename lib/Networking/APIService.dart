import 'dart:async';
import 'dart:convert';

import 'package:blitz_trader/Networking/Models/DashboardDataModel.dart';
import 'package:blitz_trader/Networking/Models/LoginModel.dart';
import 'package:blitz_trader/Networking/Models/StrategiesModel.dart';
import 'package:blitz_trader/Networking/Models/UserEntityModel.dart';
import 'package:blitz_trader/Networking/Models/UserLiveStrategy.dart';
import 'package:dio/dio.dart';

import '../Utility/Constants.dart';
import '../Utility/DataBase/SavedData.dart';
import '../Utility/Utils.dart';
import 'APIClient.dart';
import 'ApiParameters.dart';
import 'Models/AddInstrumentsModel.dart';
import 'Models/BannerDataModel.dart';
import 'Models/BaseResponseModel.dart';
import 'Models/GetFavouriteStrategies.dart';
import 'Models/GetStatisticsModel.dart';
import 'Models/GetStrategiesStatisticsModel.dart';
import 'Models/GetTradesModel.dart';
import 'Models/MarketWatchModel.dart';
import 'Models/RegistrationModel.dart';
import 'Models/StrategyDetailModal.dart';

class ApiService {
  /// Handles user registration
  static Future<RegistrationModel?> registrationApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient(isAuthCall: true);
      Response response =
      await dio.post(UriConstant.register, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return RegistrationModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

  /// Handles user login
  static Future<LoginModel?> loginApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient(isAuthCall: true);
      Response response = await dio.post(UriConstant.login, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return LoginModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

  /// Handles user forgot password
  static Future<BaseResponseModel?> forgotPasswordApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient(isAuthCall: true);
      Response response =
      await dio.post(UriConstant.forgotPassword, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return BaseResponseModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

  /// Handles user reset password
  static Future<BaseResponseModel?> resetPasswordApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient(isAuthCall: true);
      Response response =
      await dio.post(UriConstant.resetPassword, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return BaseResponseModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

  /// Handles user change Password
  static Future<AddInstrumentsModel?> changePasswordApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio = await APIClient.getClient(isAuthCall: true);
      Response response =
      await dio.post(UriConstant.changePassword, data: bodyParams);

      if (await Utils.checkResponses(response: response)) {
        return AddInstrumentsModel.fromJson(response.data);
      } else {
        Utils.showToast("Something Went Wrong!");
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

  /// Handles get Instruments
  static Future<bool?> getInstrumentsApi() async {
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
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
        Utils.log(msg: "No valid instrument IDs provided.");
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
    } catch (e) {
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

  /// Handles get User Entity
  static Future<UserEntityModel?> getEntity() async {
    try {
      Dio dio = await APIClient.getClient();

      Response response = await dio.get(UriConstant.getEntity);

      if (await Utils.checkResponses(response: response)) {
        var data = UserEntityModel.fromJson(response.data);
        await SavedData.saveString(
            key: Constants.clientId, value: data.data!.clientId ?? "");
        return data;
      } else {
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

  /// Handles Get User Live Strategy
  static Future<UserLiveStrategyModel?> getUserLiveStrategy() async {
    try {
      Dio dio = await APIClient.getClient();

      final url = UriConstant.getUserLiveStrategy;

      Response response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        return UserLiveStrategyModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }


  /// Handles Toggle Favorite Strategy
  static Future<bool?> toggleFavorite({required String strategies}) async {
    try {
      Dio dio = await APIClient.getClient();

      final url = 'api/strategies/marketPlace/$strategies/toggleFavorite';

      Response response = await dio.get(url);

      return await Utils.checkResponses(response: response);
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

  /// Handles Get Favorite Strategy
  static Future<GetFavouriteStrategies?> getFavouriteStrategies() async {
    try {
      Dio dio = await APIClient.getClient();

      final url = UriConstant.getFavouriteStrategies;

      Response response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        return GetFavouriteStrategies.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

/*
  /// Handles Get Strategy Position
  static Future<Map<String, dynamic>?> getStrategiesPosition() async {
    try {
      Dio dio = await APIClient.getClient();

      final url = UriConstant.getStrategiesPosition;

      Response response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        return response.data;
      } else {
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

*/


  /// Subscribes to a strategy with a given name and multiplier.
  static Future<String> subscribeToStrategy({
    required String strategyName,
    required int multiplier,
  }) async {
    try {
      Dio dio = await APIClient.getClient();

      // Replace the :strategyName with the actual strategy name and encode it
      final encodedName = Uri.encodeComponent(strategyName);
      final url = '/api/strategies/marketPlace/$encodedName/subscribe';

      Response response = await dio.get(
        url,
        queryParameters: {'multipler': multiplier},
      );

      if (await Utils.checkResponses(response: response)) {
        Utils.showToast(response.data["data"]);
        return response.data["data"];
      } else {
        return response.data["error"];
      }
    } catch (e) {
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
      return "Something went wrong";
    }
  }

  /// Starts or stops a strategy based on the [action] ("start" or "stop").
  static Future<String> toggleStrategy({
    required String strategyName,
    required String action, // either 'start' or 'stop'
  }) async {
    assert(action == 'start' ||
        action == 'stop', 'Action must be "start" or "stop"');

    try {
      Dio dio = await APIClient.getClient();

      final encodedName = Uri.encodeComponent(strategyName);
      final url = 'api/strategies/signalStrategy/instance/$encodedName/$action';

      final response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        final message = response.data["data"];
        Utils.showToast(message);
        return message;
      } else {
        return response.data["error"] ?? "Failed to $action strategy";
      }
    } catch (e) {
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
      return "Something went wrong while trying to $action the strategy.";
    }
  }

  /// Handles placing Buy/Sell order
  static Future<dynamic> placeOrderApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {

      Utils.log(msg: "bodyParams::::   $bodyParams");
      // Dio dio = await APIClient.getClient();
      // Response response = await dio.post(
      //   UriConstant.placeOrder, // 🔁 Replace with your actual endpoint
      //   data: bodyParams,
      // );

      // if (await Utils.checkResponses(response: response)) {
      //   // Optionally map to a model
      //   return response.data;
      // } else {
      //   Utils.showToast("Something Went Wrong!");
      //   return null;
      // }
    } catch (e) {
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
      return null;
    }
  }


  /// Handles Get Strategies Statistics
  static Future<GetStrategiesStatisticsModel?> getStrategiesStatistics() async {
    try {
      Dio dio = await APIClient.getClient();

      final url = UriConstant.getStrategiesStatistics;

      Response response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        return GetStrategiesStatisticsModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

  /// Handles Get Trades
  static Future<GetTradesModel?> getTrades() async {
    try {
      Dio dio = await APIClient.getClient();

      final url = UriConstant.getTrades;

      Response response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        return GetTradesModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }

  /// Handles Get Open Orders
  static Future<GetTradesModel?> getOpenOrders() async {
    try {
      Dio dio = await APIClient.getClient();

      final url = UriConstant.getOpenOrders;

      Response response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        return GetTradesModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
    }
  }


  /// Handles Go Flat Order Command
  static Future<GetTradesModel?> goFlatOrderCommand({
    required String strategyName,
  }) async {
    try {
      Dio dio = await APIClient.getClient();

      final encodedName = Uri.encodeComponent(strategyName);
      final url = 'api/strategies/signalStrategy/instance/$encodedName/executeCommand/GoFlatOrderCommand';
      Response response = await dio.get(url);

      if (await Utils.checkResponses(response: response)) {
        return GetTradesModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      // Only rethrow if it's Unauthorized
      if (await Utils.handleApiError(e) is UnauthorizedException) {
        throw UnauthorizedException();
      }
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
class UnauthorizedException implements Exception {
  @override
  String toString() => "Unauthorized Exception";
}
