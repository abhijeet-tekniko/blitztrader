import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../Utils.dart';
import 'DataBaseConstant.dart';

class DataBaseHelper {
  static Database? dataBaseHelper;

  static final DataBaseHelper _dataBaseHelper = DataBaseHelper._privetConstructor();

  DataBaseHelper._privetConstructor();

  factory DataBaseHelper() {
    return _dataBaseHelper;
  }

  Future<Database?> openDataBase() async {
    dataBaseHelper = await openDatabase(
      join(await getDatabasesPath(), DataBaseConstant.dataBaseName),
    );
    return dataBaseHelper;
  }

  closeDataBase() async {
    Database? database = await openDataBase();
    database?.close();
  }

  // createDataBaseTable({required Database db}) async {
  //   await db.execute('''CREATE TABLE IF NOT EXISTS ${DataBaseConstant.userDetailTable}
  //       (${DataBaseConstant.columnId} ${DataBaseType.autoIncrementUserId},
  //        ${DataBaseConstant.userData} ${DataBaseType.textType})''');
  //   Utils.log(msg:"SUCCESS: Table '${DataBaseConstant.userDetailTable}' created successfully.");
  // }
  Future<void> createDataBaseTable({required Database db}) async {
    try {
      // Create User Detail Table
      await db.execute('''CREATE TABLE IF NOT EXISTS ${DataBaseConstant.userDetailTable}  
      (${DataBaseConstant.columnId} ${DataBaseType.autoIncrementUserId},
       ${DataBaseConstant.userData} ${DataBaseType.textType})''');
      Utils.log(msg: "SUCCESS: Table '${DataBaseConstant.userDetailTable}' created successfully.");
    } catch (e) {
      Utils.log(msg: "ERROR: Failed to create '${DataBaseConstant.userDetailTable}' table. Error: $e");
    }

    try {
      // Create Login Data Table
      await db.execute('''CREATE TABLE IF NOT EXISTS ${DataBaseConstant.loginDataTable}  
      (${DataBaseConstant.columnId} ${DataBaseType.autoIncrementUserId},
       ${DataBaseConstant.loginData} ${DataBaseType.textType})''');
      Utils.log(msg: "SUCCESS: Table '${DataBaseConstant.loginDataTable}' created successfully.");
    } catch (e) {
      Utils.log(msg: "ERROR: Failed to create '${DataBaseConstant.loginDataTable}' table. Error: $e");
    }
  }




  insert({required Map<String, dynamic> data, required String tableName}) async {
    int id = await dataBaseHelper?.insert(tableName, data) ?? -1;
    if (id != -1) {
      Utils.log(msg:"SUCCESS: Data inserted successfully into table '$tableName'.");
      return true;
    } else {
      Utils.log(msg:"ERROR: Data insertion failed in table '$tableName'.");
      return false;
    }
  }

  update({required Map<String, dynamic> data, required String tableName}) async {
    int id = await dataBaseHelper?.update(tableName, data, where: DataBaseConstant.columnId) ?? -1;
    if (id != -1) {
      Utils.log(msg:"SUCCESS: Data updated successfully in table '$tableName'.");
      return true;
    } else {
      Utils.log(msg:"ERROR: Data update failed in table '$tableName'.");
      return false;
    }
  }

  Future<int?> deleteDataBase({required String tableName}) async {
    return await dataBaseHelper?.delete(tableName);
  }

  Future<String> getParticularData({required String key, required String tableName}) async {
    dataBaseHelper = await openDataBase();
    if (!await isDatabaseHaveData(db: dataBaseHelper, tableName: tableName)) {
      List<Map<String, Object?>> listOfData = await dataBaseHelper?.rawQuery('SELECT * FROM $tableName') ?? [];
      return listOfData.first[key].toString();
    } else {
      return "";
    }
  }

  Future<bool> isDatabaseHaveData({required Database? db, required String tableName}) async {
    List<Map<String, Object?>> listOfData = await db?.rawQuery('SELECT * FROM $tableName') ?? [];
    if (listOfData.isEmpty) {
      return true;
    } else {
      return false;
    }
  }
}
