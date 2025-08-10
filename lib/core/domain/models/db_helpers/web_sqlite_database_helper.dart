/*import 'dart:js_interop';

import 'package:quizgameflutterapp/core/domain/models/db_helpers/db_helper.dart';
import 'package:sqlite3/sqlite3.dart';

@JS()
external dynamic get initSQLite;

class WebSqliteDatabaseHelper implements DbHelper {
  Database? _database;

  @override
  Future<void> init() async {
    //web.window.initSQLite = allowInterop(initSQLite);
    final jsPromise = initSQLite.callAsFunction();
    _database = await jsPromise.toDart;
  }

  @override
  Future<void> closeConnection() async {
    _database?.dispose();
  }

  @override
  Future<Database?> getObject() async {
    return _database;
  }

  @override
  Future<void> dropAll() async {
    final tables = _database!.select(
      '''select name from sqlite_master where type='table' and name not like 'sqlite_%' ''',
    );
    _database!.execute('BEGIN TRANSACTION');
    try {
      for (final table in tables) {
        _database!.execute('DROP TABLE IF EXISTS ${table['name']}');
      }
      _database!.execute('COMMIT');
    } catch (e) {
      _database!.execute('ROLLBACK');
      rethrow;
    }
  }
}*/
