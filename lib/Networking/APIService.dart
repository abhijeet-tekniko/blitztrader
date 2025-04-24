import 'dart:async';
import 'dart:convert';
import 'package:blitz_trader/Networking/Models/LoginModel.dart';
import '../Utility/Constants.dart';
import '../Utility/DataBase/SavedData.dart';
import '../Utility/Utils.dart';
import 'ApiParameters.dart';
import 'APIClient.dart';
import 'Models/AddInstrumentsModel.dart';
import 'Models/BaseResponseModel.dart';
import 'Models/MarketWatchModel.dart';
import 'Models/RegistrationModel.dart';

import 'package:dio/dio.dart';




class ApiService {


  /// Handles user registration
  static Future<RegistrationModel?> registrationApi({
    required Map<String, dynamic> bodyParams,
  }) async {
    try {
      Dio dio =  await APIClient.getClient();
      Response response = await dio.post(UriConstant.register, data: bodyParams);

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
      Response response = await dio.post(UriConstant.forgotPassword, data: bodyParams);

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
      Response response = await dio.post(UriConstant.resetPassword, data: bodyParams);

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
      Response response = await dio.post(UriConstant.changePassword, data: bodyParams);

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
      Response response = await dio.post(UriConstant.addMarketPlace, data: bodyParams);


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

       String jsonString = jsonEncode(response.data); // Convert Map to JSON string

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
