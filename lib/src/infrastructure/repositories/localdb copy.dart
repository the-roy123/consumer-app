import 'dart:async';
import 'dart:convert';

import 'package:catcher_2/catcher_2.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalDb {
  static late Database _db;

  bool _isInitialize = false;
  //initialize db
  initDatabase() async {
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'dailymoo.db');
    var db = await openDatabase(path, version: 1, onCreate: _onCreate);
    return db;
  }

  Future<Database> get db async {
    if (_isInitialize) {
      return _db;
    }
    _db = await initDatabase();
    _isInitialize = true;
    return _db;
  }

  _onCreate(Database db, int version) async {
    //create local table
    await db.execute('''
      CREATE TABLE tbl_localjson(
        json text
      )
    ''');
    //create product table
    // await db.execute('''
    //   CREATE TABLE tbl_product (
    //             rpid text,
    //             id text,
    //             name text,
    //             pname text,
    //             icon text,
    //             category text,
    //             description text,
    //             package text,
    //             price text,
    //             view text,
    //             gid text,
    //             region text,
    //             isNew boolean,
    //             isBundle boolean,
    //             bundleProductIds text,
    //             baseprice text,
    //             nutritionUnit text
    //           )
    // ''').catchError((onError, stacktrace) {
    //   Catcher.reportCheckedError(onError, stacktrace);
    // });
    // //create nutration table
    // await db.execute('''
    //       CREATE TABLE tbl_nutrition (
    //             pid text,
    //             protein text,
    //             carbohydrateSugar text,
    //             fat text,
    //             calcium text,
    //             cddedVitaminA text,
    //             cddedVitaminD2 text,
    //             vitaminC text,
    //             sodiumNa text
    //           )
    //   ''').catchError((onError, stacktrace) {
    //   Catcher.reportCheckedError(onError, stacktrace);
    // });
    // //create category table
    // await db.execute('''
    //   CREATE TABLE tbl_category (
    //       name text,
    //       icon text
    //     )
    // ''').catchError((onError, stacktrace) {
    //   Catcher.reportCheckedError(onError, stacktrace);
    // });
  }

  Future<int> insertJson({required String data}) async {
    int _result = 0;
    try {
      var dbClient = await db;
      await dbClient.delete('tbl_localjson');
      _result = await dbClient.insert(
        'tbl_localjson',
        {
          "json": data,
        },
      );
    } catch (e, stacktrace) {
      Catcher2.reportCheckedError(e, stacktrace);
    }
    return _result;
  }

  Future<ProductCategory> getProductCategory() async {
    ProductCategory _result =
        new ProductCategory(category: [], regions: [], icons: [], products: []);
    try {
      var dbClient = await db;
      var resultMap = await dbClient.query('tbl_localjson');
      if (resultMap.isNotEmpty) {
        Map<String, dynamic> map =
            json.decode(resultMap.first['json'].toString());
        _result = ProductCategory.fromJson(map);
      }
    } catch (e, stacktrace) {
      Catcher2.reportCheckedError(e, stacktrace);
    }
    return _result;
  }

  // Future<List<Product>> getProduct() async {
  //   List<Product> _result = [];
  //   try {
  //     var dbClient = await db;
  //     var resultMap = await dbClient.query('tbl_product');
  //     resultMap.forEach((e) => Product.fromJson(e));
  //   } catch (e, stacktrace) {
  //     Catcher.reportCheckedError(e, stacktrace);
  //   }
  //   return _result;
  // }

}
