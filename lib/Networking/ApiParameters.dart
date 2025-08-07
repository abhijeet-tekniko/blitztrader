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
  static const userId = "userId";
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
  /// ===============================
  /// 🚀 BASEURL LIVE 🚀
  /// ===============================
  static const baseUrlForImage = "http://49.248.217.138:44346/uploads/";
  static const baseUrl = "http://49.248.217.138:44346/";
  static const marketApiBaseUrl = "http://49.248.217.138:11022/";
  static const webSocketUrl = "ws://49.248.217.138:11022/md-streaming/ws";
  static const transactionalWebSocketUrl = "ws://49.248.217.138:44346/ws";
  /// ===============================
  /// 🚀 BASEURL LOCAL 🚀
  /// ===============================
  // static const baseUrl = "http://182.70.127.254:44346/";
  // static const marketApiBaseUrl = "http://182.70.127.254:11022/";
  // static const webSocketUrl = "ws://182.70.127.254:11022/streaming/ws";
  // static const baseUrlForImage = "http://182.70.127.254:44346/uploads/";
  // static const transactionalWebSocketUrl = "ws://182.70.127.254:44346/ws";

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
  static const getTopStrategies = "api/strategies/marketPlace/topStrategies";
  static const getAllStrategies = "api/strategies/marketPlace";
  static const getStrategiesDetails = "api/strategies/marketPlace";
  static const getDashboard = "api/entity/dashboard";
  static const getBanner = "api/entity/banners";
  static const getEntity = "api/entity";
  static const getStatistics = "api/instrument/statistics/client";
  static const getUserLiveStrategy = "api/strategies/signalStrategy/instances";
  static const getFavouriteStrategies = "api/strategies/marketPlace/favorites";
  static const getStrategiesPosition = "api/strategies/signalStrategy/instances/position";
  static const placeOrder = "api/order/placeOrder";
  static const getStrategiesStatistics = "api/strategies/statistics";
  static const getTrades = "api/order/trades";
  static const getOpenOrders = "api/order/openOrders";

  /// ===============================
  /// 🚀 Market Feed 🚀
  /// ===============================
  static const getMarketFeedQuote = "md-api/marketfeed/quote";
  static const getMarketFeedHistorical = "md-api/marketfeed/historical";
}

// if netPosition is positive than multiply netPosition * avgBuy  --> Show in Investment
//  netPosition * lastTradedPrice From Socket  --> Show in Current Value
// Current Value - Investment  --> Show in Profit (P&L)
