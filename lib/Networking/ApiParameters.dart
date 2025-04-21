// ignore_for_file: non_constant_identifier_names

class ApiParameters {
  static const bearer = "Bearer";

  static const token = "token";
  static const marketDataApiKey = "MarketDataApiKey";

  /// ===============================
  /// 🚀 Registration Fields 🚀
  /// ===============================
  static const name = "name";
  static const phoneNumber = "phoneNumber";
  static const email = "email";
  static const address = "address";
  static const message = "message";


  /// ===============================
  /// 🚀 Login Fields 🚀
  /// ===============================
  static const userName = "userName";
  static const password = "password";


  /// ===============================
  /// 🚀 Reset Password Fields 🚀
  /// ===============================
  static var verificationCode = "verificationCode";
  static var currentPassword = "currentPassword";
  static var newPassword = "newPassword";
  static var confirmPassword = "confirmPassword";
  static var confirmNewPassword = "confirmNewPassword";


  /// ===============================
  /// 🚀 Add Market Place Fields 🚀
  /// ===============================
  static var subscriptionType = "subscriptionType";
  static var instrumentIds = "instrumentIds";





}

class UriConstant {

  // BASEURL
  static const baseUrlForImage = "http://103.177.180.141:44346/uploads/";
  static const baseUrl = "http://103.177.180.141:44346/";



  static const register = "api/authentication/register";
  static const login = "api/authentication/login";
  static const forgotPassword = "api/authentication/forgotPassword";
  static const resetPassword = "api/authentication/resetPassword";
  static const changePassword = "api/authentication/changePassword";
  static const getInstruments = "api/instruments";
  static const getCheckSum = "api/instruments/checkSum";
  static const addMarketPlace = "api/user/instruments/subscribe";
  static const getMarketWatch = "api/marketWatch";
  static const getFavourite = "api/favourite";


}

