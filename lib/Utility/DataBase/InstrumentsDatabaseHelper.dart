import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../Networking/Models/Instrument.dart';
import '../Utils.dart';
import 'DataBaseConstant.dart';

class InstrumentsDatabaseHelper {
  static Database? _database;
  static final InstrumentsDatabaseHelper _instance = InstrumentsDatabaseHelper._privateConstructor();

  InstrumentsDatabaseHelper._privateConstructor();

  factory InstrumentsDatabaseHelper() {
    return _instance;
  }

  /// ✅ Open the database with error handling and ensure table creation
  Future<Database> openDataBase() async {
    try {
      _database ??= await openDatabase(
        join(await getDatabasesPath(), DataBaseConstant.dataBaseName),
        version: 2,
          onUpgrade: (db, oldVersion, newVersion) async {
            await createOrUpdateTable(); // dynamic column check & addition
          },
        onCreate: (db, version) async {
          try {
            await createOrUpdateTable(); // Ensure all tables are created
            Utils.log(msg: "✅ Database tables created successfully.");
          } catch (e) {
            Utils.log(msg: "❌ Error creating tables: $e");
          }
        },
      );



      Utils.log(msg: "✅ Database opened successfully.");
      return _database!;
    } catch (e) {
      Utils.log(msg: "❌ Error opening database: $e");
      rethrow; // Re-throw if needed
    }
  }

  Future<void> createOrUpdateTable() async {
    try {
      var table = DataBaseConstant.instrumentsTable;

      final Map<String, String> columns = {
        DataBaseConstant.instrumentId: 'TEXT PRIMARY KEY',
        DataBaseConstant.instrumentName: 'TEXT',
        DataBaseConstant.exchangeSegment: 'TEXT',
        DataBaseConstant.exchange: 'TEXT',
        DataBaseConstant.expiryDate: 'TEXT',
        DataBaseConstant.instrumentType: 'TEXT',
        DataBaseConstant.lotSize: 'TEXT',
        DataBaseConstant.optionType: 'TEXT',
        DataBaseConstant.priceBandHigh: 'TEXT',
        DataBaseConstant.priceBandLow: 'TEXT',
        DataBaseConstant.strikePrice: 'TEXT',
        DataBaseConstant.symbol: 'TEXT',
        DataBaseConstant.tickSize: 'TEXT',
        DataBaseConstant.freezeQty: 'TEXT',
      };

      // Create table if it doesn't exist
      final columnDefs = columns.entries.map((e) => '${e.key} ${e.value}').join(', ');
      await _database?.execute('''
      CREATE TABLE IF NOT EXISTS $table (
        $columnDefs
      )
    ''');

      // Check and add missing columns
      final existingCols = await _getExistingColumns(table);
      for (final entry in columns.entries) {
        if (!existingCols.contains(entry.key)) {
          await _database?.execute('ALTER TABLE $table ADD COLUMN ${entry.key} ${entry.value}');
          Utils.log(msg: "🆕 Column '${entry.key}' added to $table");
        }
      }

      Utils.log(msg: "✅ Table '$table' created/updated successfully.");
    } catch (e) {
      Utils.log(msg: "❌ Error in createOrUpdateTable: $e");
    }
  }
  Future<List<String>> _getExistingColumns(String tableName) async {
    final result = await _database?.rawQuery('PRAGMA table_info($tableName)');
    return result?.map((e) => e['name'] as String).toList() ?? [];
  }



  /// ✅ Create `instruments` table
  Future<void> createTable() async {
    try {
      await _database?.execute('''
         CREATE TABLE IF NOT EXISTS ${DataBaseConstant.instrumentsTable} (
    ${DataBaseConstant.instrumentId} TEXT PRIMARY KEY,
    ${DataBaseConstant.instrumentName} TEXT,
    ${DataBaseConstant.exchangeSegment} TEXT,
    ${DataBaseConstant.exchange} TEXT,
    ${DataBaseConstant.expiryDate} TEXT,
    ${DataBaseConstant.instrumentType} TEXT,
    ${DataBaseConstant.lotSize} TEXT,
    ${DataBaseConstant.optionType} TEXT,
    ${DataBaseConstant.priceBandHigh} TEXT,
    ${DataBaseConstant.priceBandLow} TEXT,
    ${DataBaseConstant.strikePrice} TEXT,
    ${DataBaseConstant.symbol} TEXT,
    ${DataBaseConstant.tickSize} TEXT
    ${DataBaseConstant.freezeQty} TEXT
  )
      ''');
      Utils.log(msg: "✅ Instruments table created successfully.");
    } catch (e) {
      Utils.log(msg: "❌ Error creating instruments table: $e");
    }
  }

  /// ✅ Insert a new instrument
  Future<void> insertInstrument(Map<String, dynamic> instrument) async {
    try {
      final db = await openDataBase();
      await db.insert(
        DataBaseConstant.instrumentsTable,
        {
          DataBaseConstant.instrumentId: instrument["InstrumentId"]?.toString() ?? "",
          DataBaseConstant.instrumentName: instrument["InstrumentName"] ?? "",
          DataBaseConstant.exchangeSegment: instrument["ExchangeSegment"] ?? "",
          DataBaseConstant.exchange: instrument["Exchange"] ?? "",
          DataBaseConstant.expiryDate: instrument["ExpiryDate"]?.toString() ?? "",
          DataBaseConstant.instrumentType: instrument["InstrumentType"] ?? "",
          DataBaseConstant.lotSize: instrument["LotSize"]?.toString() ?? "",
          DataBaseConstant.optionType: instrument["OptionType"] ?? "",
          DataBaseConstant.priceBandHigh: instrument["PriceBandHigh"]?.toString() ?? "",
          DataBaseConstant.priceBandLow: instrument["PriceBandLow"]?.toString() ?? "",
          DataBaseConstant.strikePrice: instrument["StrikePrice"]?.toString() ?? "",
          DataBaseConstant.symbol: instrument["Symbol"] ?? "",
          DataBaseConstant.tickSize: instrument["TickSize"]?.toString() ?? "",
          DataBaseConstant.freezeQty: instrument["FreezeQty"]?.toString() ?? "",
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      Utils.log(msg: "✅ Instrument inserted: ${instrument["InstrumentName"]}");
    } catch (e) {
      Utils.log(msg: "❌ Error inserting instrument: $e");
    }
  }
  /// ✅ Insert multiple instruments in bulk
  Future<void> insertInstrumentsBulk(List<dynamic> instruments) async {
    try {
      final db = await openDataBase();
      const batchSize = 1000;
      int totalCount = instruments.length;
      int insertedCount = 0;

      // 🔥 Start a big transaction for better speed
      await db.transaction((txn) async {
        for (int i = 0; i < totalCount; i += batchSize) {
          final batchList = instruments.skip(i).take(batchSize).toList();
          final batch = txn.batch(); // use txn.batch()

          for (var instrument in batchList) {
            final instrumentId = instrument["instrumentId"]?.toString() ?? "";

            if (instrumentId.isEmpty) {
              Utils.log(msg: "⚠️ Skipping instrument with empty instrumentId: $instrument");
              continue; // skip instruments without ID
            }

            batch.insert(
              DataBaseConstant.instrumentsTable,
              {
                DataBaseConstant.instrumentId: instrumentId,
                DataBaseConstant.instrumentName: instrument["instrumentName"] ?? "",
                DataBaseConstant.exchangeSegment: instrument["exchangeSegment"] ?? "",
                DataBaseConstant.exchange: instrument["exchange"] ?? "",
                DataBaseConstant.expiryDate: instrument["expiryDate"]?.toString() ?? "",
                DataBaseConstant.instrumentType: instrument["instrumentType"] ?? "",
                DataBaseConstant.lotSize: instrument["lotSize"]?.toString() ?? "",
                DataBaseConstant.optionType: instrument["optionType"] ?? "",
                DataBaseConstant.priceBandHigh: instrument["priceBandHigh"]?.toString() ?? "",
                DataBaseConstant.priceBandLow: instrument["priceBandLow"]?.toString() ?? "",
                DataBaseConstant.strikePrice: instrument["strikePrice"]?.toString() ?? "",
                DataBaseConstant.symbol: instrument["symbol"] ?? "",
                DataBaseConstant.tickSize: instrument["tickSize"]?.toString() ?? "",
                DataBaseConstant.freezeQty: instrument["freezeQty"]?.toString() ?? "",

              },
              conflictAlgorithm: ConflictAlgorithm.replace,
            );
          }

          await batch.commit(noResult: true);
          insertedCount += batchList.length;
          Utils.log(msg: "✅ Inserted $insertedCount / $totalCount records");
        }
      });

      // 🔥 Transaction complete

      final rowCount = Sqflite.firstIntValue(
        await db.rawQuery('SELECT COUNT(*) FROM ${DataBaseConstant.instrumentsTable}'),
      ) ?? 0;

      Utils.log(msg: "✅ Total instruments inserted: $insertedCount");
      Utils.log(msg: "📊 Total in DB after insert: $rowCount");

    } catch (e, st) {
      Utils.log(msg: "❌ Error inserting instruments: $e\n$st");
    }
  }

  /// ✅ Get all instruments as List<Instrument>
  Future<List<Instrument>> getAllInstruments() async {
    try {
      final db = await openDataBase();
      final List<Map<String, dynamic>> maps = await db.query(DataBaseConstant.instrumentsTable);

      return maps.map((map) => Instrument.fromJson(map)).toList();
    } catch (e) {
      Utils.log(msg: "❌ Error fetching instruments: $e");
      return [];
    }
  }

  Future<List<Instrument>> searchInstrumentsByName(String keyword) async {
    try {
      final db = await openDataBase();
      final List<Map<String, dynamic>> result = await db.query(
        DataBaseConstant.instrumentsTable,
        where: 'instrumentName LIKE ?',
        whereArgs: ['%$keyword%'],
      );

      return result.map((e) => Instrument.fromJson(e)).toList();
    } catch (e) {
      Utils.log(msg: "❌ Error searching instruments: $e");
      return [];
    }
  }



  // /// ✅ Get all instruments
  // Future<List<Map<String, dynamic>>> getAllInstruments() async {
  //   try {
  //     final db = await openDataBase();
  //     return await db.query(DataBaseConstant.instrumentsTable);
  //   } catch (e) {
  //     Utils.log(msg: "❌ Error fetching instruments: $e");
  //     return [];
  //   }
  // }

  /// ✅ Delete all instruments
  Future<void> clearDatabase() async {
    try {
      final db = await openDataBase();
      await db.delete(DataBaseConstant.instrumentsTable);
      Utils.log(msg: "✅ Instruments table cleared.");
    } catch (e) {
      Utils.log(msg: "❌ Error clearing instruments table: $e");
    }
  }

  /// ✅ Close the database
  Future<void> closeDatabase() async {
    try {
      final db = await openDataBase();
      await db.close();
      Utils.log(msg: "✅ Database closed.");
    } catch (e) {
      Utils.log(msg: "❌ Error closing database: $e");
    }
  }
}
