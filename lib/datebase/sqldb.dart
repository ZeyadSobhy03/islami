import 'dart:developer';

import 'package:islami/core/constant/constant.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SqlDb {
  static Database? _database;

  Future<Database?> get db async {
    if (_database == null) {
      _database = await initialDb();
      return _database;
    } else {
      return _database;
    }
  }

  initialDb() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'islami.db');

    var database = await openDatabase(
      path,
      onCreate: _createDb,
      version: 1,
      onUpgrade: _onUpgrade,
    );
    return database;
  }

  _createDb(Database db, int version) async {
    await db.execute('''
      CREATE TABLE "Suras" (
        "id" INTEGER PRIMARY KEY AUTOINCREMENT ,
        "suraNameAr" TEXT,
        "suraNameEn" TEXT,
        "versesNumber" INTEGER ,
        "suraIndex" INTEGER,
        "content" TEXT
       
      
        
        
      
      )
    ''');
    log('Database and Quran table created++++++++++++++++++++++++++++');
  }

  _onUpgrade(Database db, int oldVersion, int newVersion) async {
    log('Database Upgrade............................');
  }

  readData(String sql) async {
    Database? myDb = await db;
    List<Map> response = await myDb!.rawQuery(sql);
    return response;
  }

  insertInitialSuras(List<SuraDM> suras) async {
    Database? myDb = await db;
    Batch batch = myDb!.batch();

    for (var sura in suras) {
      batch.insert("Suras", {
        "suraNameAr":sura.suraNameAr,
        "suraNameEn":sura.suraNameEn,
        "versesNumber":sura.versesNumber,
        "suraIndex":sura.suraIndex,
        "content":""


      });
    }

    await batch.commit(noResult: true);
    log("Inserted ${suras.length} suras into SQLite ✔️");
  }

  deleteData(String sql) async {
    Database? myDb = await db;
    int response = await myDb!.rawDelete(sql);
    return response;
  }

  insertData(String sql) async {
    Database? myDb = await db;
    int response = await myDb!.rawInsert(sql);
    return response;
  }

  updateData(String sql) async {
    Database? myDb = await db;
    int response = await myDb!.rawUpdate(sql);
    return response;
  }
}
