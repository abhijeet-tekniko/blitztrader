class DataBaseConstant {
  static String dataBaseName = 'BULL-8';

  static String columnId = 'COLUMN_ID';
  static String version = 'VERSION_CODE';

  /// Table Names
  static String userDetailTable = 'USER_DETAIL';
  static String instrumentsTable = 'INSTRUMENTS';
  static String loginDataTable = 'LOGIN_DATA'; // Added login data table

  /// Columns for User Detail Table
  static String userData = 'USER_DATA';

  /// Columns for Login Data Table
  static String loginData = 'LOGIN_DATA';


  /// Column Keys
  static const String instrumentId = "instrumentId";
  static const String instrumentName = "instrumentName";
  static const String exchangeSegment = "exchangeSegment";
  static const String exchange = "exchange";
  static const String expiryDate = "expiryDate";
  static const String instrumentType = "instrumentType";
  static const String lotSize = "lotSize";
  static const String optionType = "optionType";
  static const String priceBandHigh = "priceBandHigh";
  static const String priceBandLow = "priceBandLow";
  static const String strikePrice = "strikePrice";
  static const String symbol = "symbol";
  static const String tickSize = "tickSize";
  static const String freezeQty = "freezeQty";




}

class DataBaseType {
  static String autoIncrementUserId = 'INTEGER PRIMARY KEY AUTOINCREMENT';
  static String textType = 'TEXT';
}
